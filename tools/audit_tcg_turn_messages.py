#!/usr/bin/env python3
"""Audit the Phase E turn/message ownership contracts."""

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

print("TCG turn/message ownership audit (Phase E + H3.71/H3.72)")
if errors:
    for error in errors:
        print(f"  ERROR {error}")
    sys.exit(1)

print("OK: turn ownership and owner-tagged message contracts are present")
