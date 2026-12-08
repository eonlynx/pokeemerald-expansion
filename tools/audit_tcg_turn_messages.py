#!/usr/bin/env python3
"""Audit the Phase E turn/message ownership contracts."""

import re
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
errors = []


def read(path):
    return path.read_text(encoding="utf-8", errors="replace")


turn = read(ROOT / "src/tcg_turn.c")
header = read(ROOT / "include/tcg_turn.h")
msg = read(ROOT / "src/tcg_message.c")
msg_h = read(ROOT / "include/tcg_message.h")
tcg_h = read(ROOT / "include/tcg.h")
player = read(ROOT / "src/battle_controller_player.c")
opp = read(ROOT / "src/battle_controller_opponent.c")
main = read(ROOT / "src/battle_main.c")
battle_message = read(ROOT / "src/battle_message.c")

for name in ("TcgTurn_StartSide", "TcgTurn_EndSide", "TcgTurn_AssertOwnership",
             "TcgTurn_SetBusyOwner", "TcgTurn_Supervise"):
    if name not in header or name not in turn:
        errors.append(f"missing turn contract {name}")

if "busyOwner" not in turn:
    errors.append("busyOwner is not maintained by tcg_turn.c")
if "TcgMessage_Cancel" not in msg_h or "bool32 TcgMessage_Cancel" not in msg:
    errors.append("missing owner-scoped TcgMessage_Cancel")
if "owner" not in msg_h:
    errors.append("message queue has no owner field")
if "Energy unused! Attach" not in player or "MON_DATA_NICKNAME" not in player:
    errors.append("H3.68 prompt does not interpolate the Active name")

# H3.71: banner -> draw -> generated Energy, for both sides.
player_order = ("if (turnWillStart)\n        TcgTurn_ShowBanner(B_SIDE_PLAYER);\n"
                "    turnJustStarted = TcgTurn_Begin(B_SIDE_PLAYER);")
if player_order not in player:
    errors.append("H3.71: player turn does not queue the banner before BeginTcgTurn")
if "TcgTurn_ShowBanner(B_SIDE_OPPONENT);" not in opp:
    errors.append("H3.71: opponent turn never queues its banner")
opp_begin = opp.find("TcgTurn_Begin(B_SIDE_OPPONENT);")
opp_guard = opp.rfind("if (TcgMessage_IsBusy())", 0, opp_begin)
if opp_begin < 0 or opp_guard < 0:
    errors.append("H3.71: opponent TcgTurn_Begin is not gated on the banner message")

# H3.71: opening +1 draw line completes before Choose a Basic Pok?mon.
draw = main.find("TcgEffect_ShowDraw(B_SIDE_PLAYER, 1, FALSE);")
choose = main.find("PrepareStringBattle(STRINGID_TCG_CHOOSE_INITIAL")
if draw < 0 or choose < 0 or draw > choose:
    errors.append("H3.71: intro does not draw the Turn 1 card before Choose a Basic")
if "openingTurnDrawDone" not in main or "TcgMessage_IsBusy()" not in main[draw:choose]:
    errors.append("H3.71: intro does not wait for the draw message before Choose a Basic")

# H3.71: no Prize-draw text anywhere.
for marker in ("drew a Prize", "drew\\na Prize", "TCG_TEXT_PRIZE_DREW", "TCG_TEXT_PRIZES_SUFFIX"):
    if marker in player or marker in msg_h:
        errors.append(f"H3.71: Prize-draw message still present ({marker})")

# H3.71: the player's turn-start task must not replay the rival attachment.
if "lastAttachedEnergyType[B_SIDE_OPPONENT]" in player:
    errors.append("H3.71: player turn-start still builds the rival attachment message")

# H3.71: the rival attachment line must finish printing before B_WIN_MSG clears.
attach_wait = ("if (TcgMessage_IsBusy())\n"
               "                return;\n"
               "            if (++data[8] < 60)")
if attach_wait not in opp:
    errors.append("H3.71: opponent attach message can be cleared mid-print")

# H3.72: Active send-out wording and ordering.
for marker in ("to the Active Spot!",):
    if marker in battle_message:
        errors.append(f"H3.72: vanilla send-out wording still present ({marker})")
if "TcgMessage_BuildOpponentSentOut" not in msg_h or "TcgMessage_BuildOpponentSentOut" not in opp:
    errors.append("H3.72: rival Active send-out message is not owned by the TCG flow")
if "opponentSentOutAnnounced" not in opp or "opponentSentOutAnnounced" not in tcg_h:
    errors.append("H3.72: rival send-out announcement is not once-per-duel")
# sent-out -> banner -> BeginTcgTurn inside the opponent task.
sent = opp.find("TcgMessage_BuildOpponentSentOut")
banner = opp.find("TcgTurn_ShowBanner(B_SIDE_OPPONENT);")
begin = opp.find("TcgTurn_Begin(B_SIDE_OPPONENT);")
if not (0 <= sent < banner < begin):
    errors.append("H3.72: opponent order is not sent-out -> banner -> draw")
# Bench placement wording is shared.
if "on the bench!" not in msg or "TcgMessage_BuildOpponentPlace" not in opp:
    errors.append("H3.72: bench placement wording is not shared")
# Cursor must not enter an unrevealed rival field.
if "TcgOpponentFieldIsSelectable" not in player or "TcgOpponentFieldIsSelectable()" not in player:
    errors.append("H3.72: field cursor is not blocked from an empty rival side")
# No Prize text at all, and the TCG defeat line exists.
for marker in ("took all", "ALL_PRIZES", "drew a Prize", "Prizes!"):
    if marker in msg or marker in msg_h or marker in player:
        errors.append(f"H3.72: Prize/victory TCG text still present ({marker})")
if "Player defeated {B_TRAINER1_NAME_WITH_CLASS}" not in battle_message:
    errors.append("H3.72: TCG battle-close text is missing")

# H3.82: FireRed prefix convention. "Foe "/"Wild " open a sentence,
# "foe "/"wild " are used inside one. The vanilla prefix table is the single
# authority; TCG strings must not reintroduce the later-generation wording.
for prefix in ('_("Foe ")', '_("foe ")', '_("Wild ")', '_("wild ")',):
    if prefix not in battle_message:
        errors.append(f"H3.82: vanilla prefix table is missing {prefix}")
if "sText_FoePkmnPrefix[] = _(\"The opposing \")" in battle_message:
    errors.append("H3.82: vanilla Foe prefix still uses 'The opposing'")
if "sText_WildPkmnPrefix[] = _(\"The wild \")" in battle_message:
    errors.append("H3.82: vanilla Wild prefix still uses 'The wild'")

tcg_sources = "\n".join((
    msg,
    msg_h,
    player,
    opp,
    read(ROOT / "src/tcg.c"),
    read(ROOT / "src/tcg_field.c"),
    read(ROOT / "src/tcg_trainer_cards.c"),
    read(ROOT / "src/tcg_trainer_rules.c"),
    read(ROOT / "src/tcg_visual.c"),
))
bad_prefix = re.search(r'"[^"\n]*(?:The opposing|the opposing|The wild|the wild)[^"\n]*"', tcg_sources)
if bad_prefix:
    errors.append(f"H3.82: TCG message string still uses '{bad_prefix.group(0)}'")
mid_foe = re.search(r'"[^"\n]* Foe [^"\n]*"', tcg_sources)
if mid_foe:
    errors.append(f"H3.82: uppercased 'Foe' appears mid-sentence in {mid_foe.group(0)}")

# H3.88: "<Trainer> sent out <Pokemon>!" uses the bare Pokemon name. The
# Trainer already identifies the side, so no Foe/foe prefix belongs there.
sentout = msg[msg.find("void TcgMessage_BuildOpponentSentOut("):]
sentout = sentout[:sentout.find("\n}")]
if "TcgMessage_GetSlotName(" in sentout:
    errors.append("H3.88: sent-out line still uses a prefixed slot name")
if "sent out Foe " in tcg_sources or "sent out foe " in tcg_sources:
    errors.append("H3.88: sent-out string still embeds a Foe prefix")
if "{B_OPPONENT_MON1_NAME}" not in battle_message:
    errors.append("H3.88: vanilla trainer sent-out text does not use the bare mon name")
if "TcgMessage_GetSlotNameMid" not in msg_h or "TcgMessage_GetSlotNameMid" not in msg:
    errors.append("H3.82: mid-sentence slot-name helper is missing")
if "TcgMessage_GetSlotNameEx" not in msg_h or "TcgMessage_GetSlotNameEx" not in msg:
    errors.append("H3.82: explicit capitalizePrefix slot-name helper is missing")
if "TcgMessage_GetSlotNameEx(side, slot, out, TRUE)" not in msg:
    errors.append("H3.82: sentence-start slot-name helper does not capitalize")
if "TcgMessage_GetSlotNameEx(side, slot, out, FALSE)" not in msg:
    errors.append("H3.82: mid-sentence slot-name helper does not lower the prefix")
if "TcgMessage_LowercaseSidePrefix" not in msg_h or "TcgMessage_LowercaseSidePrefix" not in msg:
    errors.append("H3.82: mid-sentence prefix lowering helper is missing")
tcg_c = read(ROOT / "src/tcg.c")
if "TcgMessage_GetSlotNameMid(otherSide, source, sTcgMovedDamageFrom)" not in tcg_c:
    errors.append("H3.82: moved-damage 'from' name is not mid-sentence")
if "TcgMessage_GetSlotNameMid(otherSide, s, sTcgMovedDamageTo)" not in tcg_c:
    errors.append("H3.82: moved-damage 'to' name is not mid-sentence")
if "StringCopy(lowerNick, (targetNick != NULL) ? targetNick : COMPOUND_STRING(\"\"));" not in msg:
    errors.append("H3.82: player Trainer result does not lower the target prefix")
if "StringCopy(ownNameMid, ownName);" not in msg:
    errors.append("H3.82: rival Trainer result does not lower its own prefix")

# H3.82/H3.87: full card attack names, natural no-effect lines and no vanilla
# critical-hit message in TCG.
tcg_core = read(ROOT / "src/tcg.c")
if "TcgMove_GetCardMoveName" not in battle_message or "TcgMove_GetCardMoveName" not in tcg_core:
    errors.append("H3.82: the used-move line does not use the full card attack name")
if "\": no effect!\"" in tcg_core:
    errors.append("H3.82: telegraphic ': no effect!' line still present")
if "It had no effect on " not in tcg_core:
    errors.append("H3.82: no-effect line is not the natural FireRed form")
util = read(ROOT / "src/battle_util.c")
commands = read(ROOT / "src/battle_script_commands.c")
crit_start = util.find("static bool32 IsCriticalHit(struct DamageContext *ctx)\n{")
crit_body = util[crit_start:] if crit_start >= 0 else ""
crit_body = crit_body[:crit_body.find("\n}")]
if "BATTLE_TYPE_TCG" not in crit_body:
    errors.append("H3.87: TCG can still roll a vanilla critical hit")
if "never prints the vanilla critical-hit line" not in commands:
    errors.append("H3.87: Cmd_critmessage does not suppress 'A critical hit!' in TCG")

print("TCG turn/message ownership audit (Phase E + H3.71/H3.72/H3.82/H3.87)")
if errors:
    for error in errors:
        print(f"  ERROR {error}")
    sys.exit(1)

print("OK: turn ownership and owner-tagged message contracts are present")
