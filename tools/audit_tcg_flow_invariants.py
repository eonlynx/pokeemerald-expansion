#!/usr/bin/env python3
"""Audit the H3.61-H3.68 flow/rule/UX invariants."""

import re
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
errors = []


def read(path):
    return path.read_text(encoding="utf-8", errors="replace")


turn = read(ROOT / "src/tcg_turn.c")
opp = read(ROOT / "src/battle_controller_opponent.c")
tcg = read(ROOT / "src/tcg.c")
scripts = read(ROOT / "src/battle_script_commands.c")
iface = read(ROOT / "src/battle_interface.c")
player = read(ROOT / "src/battle_controller_player.c")
main = read(ROOT / "src/battle_main.c")
msg_h = read(ROOT / "include/tcg_message.h")
msg = read(ROOT / "src/tcg_message.c")
battle_message = read(ROOT / "src/battle_message.c")

# H3.61 turn ownership.
if "TcgOpponent_CancelPendingTasks()" not in turn:
    errors.append("H3.61: TcgTurn_End does not cancel opponent tasks")
if "currentTurnSide != B_SIDE_OPPONENT" not in opp:
    errors.append("H3.61: opponent tasks lack the side guard")
if "gTcgBattleState.turnStarted && side != gTcgBattleState.currentTurnSide" not in tcg:
    errors.append("H3.61: AttachTurnEnergyToSlot lacks the side guard")

# H3.62 draw feedback.
if "TcgEffect_ShowDraw(side, 1, FALSE)" not in tcg:
    errors.append("H3.62: BeginTcgTurn does not announce the draw")
if "TcgEffect_ShowDraw(B_SIDE_PLAYER, 1, FALSE)" not in player:
    errors.append("H3.62: opening draw has no message")

# H3.63 vanilla effectiveness messages.
for result in ("MOVE_RESULT_SUPER_EFFECTIVE", "MOVE_RESULT_NOT_VERY_EFFECTIVE",
               "MOVE_RESULT_EXTREMELY_EFFECTIVE", "MOVE_RESULT_MOSTLY_INEFFECTIVE"):
    marker = f"case {result}:\n            if (gBattleTypeFlags & BATTLE_TYPE_TCG)"
    if marker not in scripts:
        errors.append(f"H3.63: {result} still prints the vanilla message")

# H3.64 printer/message ordering.
if "TcgMessage_IsBusy()" not in scripts:
    errors.append("H3.64: battle script messages do not wait for the TCG queue")

# H3.65 empty Between Turns message.
if "TcgHasBetweenTurnEffects" not in tcg:
    errors.append("H3.65: checkup does not gate Between Turns")

# H3.66 outcome before promotion.
if "gameDecided" not in tcg:
    errors.append("H3.66: faint resolver lacks the outcome-first guard")
elif tcg.find("gameDecided") > tcg.find("TcgPromoteBenchToActive(side, promote)"):
    errors.append("H3.66: promotion happens before the win/loss guard")

# H3.67 bench visibility.
if "opponentOpeningTurnActive" not in iface or "BATTLE_TYPE_TCG) ? TRUE" not in iface:
    errors.append("H3.67: bench visibility is not permanent in TCG")

# H3.68 unused-energy prompt. Attaching the leftover Energy is the common
# intent, so the Yes option is the default selection.
if "Energy unused! Attach" not in player or "TcgPlayer_ShowEnergyFightPrompt" not in player:
    errors.append("H3.68: FIGHT does not prompt for unused Energy")
energy_prompt = player[player.find("static void TcgPlayer_ShowEnergyFightPrompt(enum BattlerId battler)\n{"):]
energy_prompt = energy_prompt[:energy_prompt.find("\n}")]
if "gMultiUsePlayerCursor = 0;\n    BattleCreateYesNoCursorAt(0);" not in energy_prompt:
    errors.append("H3.68: unused Energy prompt does not default to Yes")

# H3.71 turn/message ordering and message suppression.
if ("if (turnWillStart)\n        TcgTurn_ShowBanner(B_SIDE_PLAYER);\n"
    "    turnJustStarted = TcgTurn_Begin(B_SIDE_PLAYER);") not in player:
    errors.append("H3.71: player banner is not queued before the draw")
if "TcgTurn_ShowBanner(B_SIDE_OPPONENT);" not in opp:
    errors.append("H3.71: opponent banner is missing")
if "lastAttachedEnergyType[B_SIDE_OPPONENT]" in player:
    errors.append("H3.71: rival attachment is replayed during the player turn")
for marker in ("drew a Prize", "drew\\na Prize", "TCG_TEXT_PRIZE_DREW", "TCG_TEXT_PRIZES_SUFFIX"):
    if marker in player or marker in msg_h:
        errors.append(f"H3.71: Prize-draw text still present ({marker})")
draw = main.find("TcgEffect_ShowDraw(B_SIDE_PLAYER, 1, FALSE);")
choose = main.find("PrepareStringBattle(STRINGID_TCG_CHOOSE_INITIAL")
if draw < 0 or choose < 0 or draw > choose:
    errors.append("H3.71: intro draw is not before Choose a Basic Pok?mon")
if "if (TcgMessage_IsBusy())\n                return;\n            if (++data[8] < 60)" not in opp:
    errors.append("H3.71: opponent attach message is not printer-gated")

# H3.72 presentation and field-selection contracts.
if "TcgMessage_BuildOpponentSentOut" not in opp:
    errors.append("H3.72: rival send-out message is missing")
if "TcgOpponentFieldIsSelectable" not in player:
    errors.append("H3.72: unrevealed rival field is still selectable")
if "on the bench!" not in msg:
    errors.append("H3.72: bench placement message is not unified")
for marker in ("took all", "ALL_PRIZES"):
    if marker in msg or marker in msg_h or marker in player:
        errors.append(f"H3.72: Prize victory text still present ({marker})")
if "Player defeated {B_TRAINER1_NAME_WITH_CLASS}" not in battle_message:
    errors.append("H3.72: TCG defeat message is missing")
if "to the Active Spot!" in battle_message:
    errors.append("H3.72: vanilla Active Spot wording still present")

# H3.73: rival-first initialization must not sync absent battlers, and the
# opening-hand asserts must stay debug-only instead of resetting the game.
if "GetMonData(GetBattlerMon(battler), MON_DATA_SPECIES) != SPECIES_NONE" not in turn:
    errors.append("H3.73: turn start still syncs battlers without an Active")
if player.count("#if defined(TCG_DEBUG_ASSERTS)") < 2:
    errors.append("H3.73: opening-hand/action-menu asserts are still fatal in release")

# H3.74: Bench visibility must wait for the vanilla party-status trays.
if "PartyStatusSummary_IsActive" not in iface:
    errors.append("H3.74: Bench visibility does not wait for PartyStatusSummary")
if "PartyStatusSummary_IsActive())" not in iface or "UpdateTcgBenchHealthboxes();" not in iface:
    errors.append("H3.74: Bench is not refreshed when the trays finish")

# H3.75: the Energy-attach YES path must wait for the animation and restore the
# BG layer before the move menu is built.
if "if (TcgAnim_IsBusy() || !IsBattleAnimScriptIdle())" not in player:
    errors.append("H3.75: attach-then-FIGHT does not wait for the animation")
if "TcgAnim_RestoreBattleVisuals();" not in player or "TcgPlayer_OpenFightMenu(data[1]);" not in player:
    errors.append("H3.75: attach-then-FIGHT does not restore before opening the menu")

# H3.76/H3.77: the rival-first opening retires both vanilla trays and relies on
# the shared intro send-out wording.
controllers = read(ROOT / "src/battle_controllers.c")
if "BtlController_HideAllPartyStatusSummaries" not in controllers or "BtlController_HideAllPartyStatusSummaries" not in opp:
    errors.append("H3.76: rival-first opening does not hide both party trays")
if "opponentSentOutAnnounced = TRUE" not in opp:
    errors.append("H3.77: opening turn does not reuse the intro send-out text")

# H3.78: a cancelled wild encounter must not leave battle heap allocations
# alive across MoveSaveBlocks_ResetHeap().
main_free = main.find("FreeMonSpritesGfx();")
main_reset = main.find("MoveSaveBlocks_ResetHeap();")
if main_free < 0 or main_reset < 0 or main_free > main_reset:
    errors.append("H3.78: battle gfx are not released before the heap reset")
if "FreeBattleResources();" not in main[:main_reset]:
    errors.append("H3.78: battle resources are not released before the heap reset")

# H3.79: render/palette ownership and lifecycle invariants.
visual = read(ROOT / "src/tcg_visual.c")
visual_h = read(ROOT / "include/tcg_visual.h")
gimmick = read(ROOT / "src/battle_gimmick.c")
if "void TcgAnim_RestoreBattleLayer(void)" not in visual or "TcgAnim_RestoreBattleLayer" not in visual_h:
    errors.append("H3.79: TcgAnim_RestoreBattleLayer single owner is missing")
if "EnsureAbilityPopUpPalette" not in iface:
    errors.append("H3.79: shared popup palette owner is missing")
if "if (gBattleTypeFlags & BATTLE_TYPE_TCG)\n        return;" not in gimmick:
    errors.append("H3.79: TCG still reserves the hidden gimmick-indicator palettes")

# H3.78b: every TCG-owned healthbox/bench sprite id is invalidated at battle
# start and at battle exit, and stale ids never index gSprites.
iface_h = read(ROOT / "include/battle_interface.h")
if "void TcgBattle_ResetAllRuntimeState(void);" not in iface_h:
    errors.append("H3.78b: TcgBattle_ResetAllRuntimeState is not declared")
if main.count("TcgBattle_ResetAllRuntimeState();") < 3:
    errors.append("H3.78b: battle start/exit paths do not reset TCG runtime state")

# H3.80: the sprite-id reset must run before BattleInitAllSprites() creates the
# Active healthboxes. InitTcgBattleState() runs after the intro sprites exist,
# so it must never invalidate gHealthboxSpriteIds/gBattlerSpriteIds.
init_tcg = tcg[tcg.find("void InitTcgBattleState(void)"):]
init_tcg = init_tcg[:init_tcg.find("\n}")]
if "TcgBattle_ResetAllRuntimeState();" in init_tcg:
    errors.append("H3.80: InitTcgBattleState resets sprite ids after the intro created them")
cb2_init = main[main.find("void CB2_InitBattle(void)"):]
cb2_init = cb2_init[:cb2_init.find("\n}")]
reset_at = cb2_init.find("TcgBattle_ResetAllRuntimeState();")
init_at = cb2_init.find("CB2_InitBattleInternal();")
if reset_at < 0 or init_at < 0 or reset_at > init_at:
    errors.append("H3.80: CB2_InitBattle does not reset TCG sprite ids before sprite init")
if "StartHealthboxSlideIn" in read(ROOT / "src/pokeball.c"):
    slide = read(ROOT / "src/pokeball.c")
    slide = slide[slide.find("void StartHealthboxSlideIn(enum BattlerId battler)"):]
    slide = slide[:slide.find("\n}")]
    if "gHealthboxSpriteIds[battler] >= MAX_SPRITES" not in slide:
        errors.append("H3.80: StartHealthboxSlideIn can index an invalid healthbox id")
if "healthboxId >= MAX_SPRITES" not in opp:
    errors.append("H3.80: rival intro can wait forever on a missing healthbox")

# H3.89d: field-action ids must be unique. TCG_FIELD_ACTION_POWER_TARGET was
# added as 5 in 8da46fc2a6, colliding with PROMOTE_ACTIVE and hijacking the KO
# promotion confirm.
tcg_h = read(ROOT / "include/tcg.h")
field_actions = re.findall(r"^#define (TCG_FIELD_ACTION_[A-Z_]+)\s+(\d+)", tcg_h, re.M)
seen_values = {}
for name, value in field_actions:
    if value in seen_values:
        errors.append(f"H3.89d: {name} collides with {seen_values[value]} (value {value})")
    else:
        seen_values[value] = name

# H3.85: a Power with a card-text target opens the field selector, and no
# Power/Trainer/item may leave a stale move command for the next FIGHT press.
tcg_h = read(ROOT / "include/tcg.h")
if "bool8 TcgPower_NeedsFieldTarget" not in tcg or "TcgPower_NeedsFieldTarget" not in tcg_h:
    errors.append("H3.85: missing TcgPower_NeedsFieldTarget")
if "bool8 TcgPower_IsValidTarget" not in tcg or "TcgPower_IsValidTarget" not in tcg_h:
    errors.append("H3.85: missing TcgPower_IsValidTarget")
if "TcgPlayer_StartPowerTargetSelection" not in player:
    errors.append("H3.85: player Power target selector is missing")
if "TCG_FIELD_ACTION_POWER_TARGET" not in player or "TCG_FIELD_ACTION_POWER_TARGET" not in tcg_h:
    errors.append("H3.85: Power target field action is not wired")
if "pendingPowerTargetSlot" not in tcg or "pendingPowerTargetSlot" not in tcg_h:
    errors.append("H3.85: Power target slot is not stored")
if "TcgPlayer_ClearPendingMoveCommand" not in player:
    errors.append("H3.85: pending move command is not cleared")
if "TcgPlayer_ClearPendingMoveCommand(battler);" not in player:
    errors.append("H3.85: return-to-menu does not clear the pending move command")
# H3.89b: the cleanup must run only after the promotion check; running it in
# the shared return path broke the post-KO promotion confirm.
choose_action = player.find("static void PlayerHandleChooseAction")
promotion_check = player.find("if (TcgPromotion_IsPending())", choose_action)
move_clear = player.find("TcgPlayer_ClearPendingMoveCommand(battler);", choose_action)
if choose_action < 0 or promotion_check < 0 or move_clear < 0 or move_clear < promotion_check:
    errors.append("H3.89b: pending move cleanup runs before the promotion check")

# H4.5: selecting a Power from the engine move list must complete the pending
# CHOOSEMOVE reply (cancel sentinel) so the next FIGHT opens a fresh move list,
# and leaving for the action menu must hide the Move Info hint.
if "void TcgPlayer_CancelPendingMoveSelection(enum BattlerId battler)" not in player:
    errors.append("H4.5: missing pending move-selection cancel reply helper")
if "B_ACTION_EXEC_SCRIPT, 0xFFFF" not in player:
    errors.append("H4.5: move-selection cancel reply does not send the 0xFFFF sentinel")
if "TcgPlayer_CancelPendingMoveSelection(battler);" not in player:
    errors.append("H4.5: Power from the move menu does not cancel the CHOOSEMOVE reply")
if "void TcgPlayer_HideMoveSelectionUi(void)" not in player:
    errors.append("H4.5: missing move-selection UI cleanup helper")
if "TcgPlayer_HideMoveSelectionUi();\n    TcgBenchUi_HideSelection();" not in player:
    errors.append("H4.5: returning to the main menu does not hide Move Info/move UI")
if "gBattleStruct->moveInfoSpriteId >= MAX_SPRITES" not in iface:
    errors.append("H4.5: TryToHideMoveInfoWindow indexes the move-info sentinel")

# H3.89: a confirmed Bench promotion must always commit and clear the pending
# KO state, never bounce back into the selector.
if "pendingPromotionSide == 0xFF && gBattleOutcome == 0" not in player:
    errors.append("H3.89: promotion confirm does not restore a cleared pending side")
if "TcgPlayer_FindFirstLivingBench()" not in player:
    errors.append("H3.89: promotion confirm has no legal-Bench fallback")
if "TcgPromotion_SelectBenchSlot(fallback)" not in player:
    errors.append("H3.89: promotion fallback does not commit the promotion")
if "gTcgBattleState.pendingPromotionSide = 0xFF;" not in tcg:
    errors.append("H3.89: successful promotion does not clear the pending side")

# H3.80c: a healthbox is two linked OAM halves. Both must be destroyed before
# the id is invalidated, otherwise half a box can stay on screen.
if "static void DestroyTcgHealthboxPair(u8 *spriteIdPtr)" not in iface:
    errors.append("H3.80c: healthbox pair teardown helper is missing")
reset_fn_c = iface[iface.find("void TcgBattle_ResetAllRuntimeState(void)"):]
reset_fn_c = reset_fn_c[:reset_fn_c.find("\n}")]
if "DestroyTcgHealthboxPair(&gHealthboxSpriteIds[b])" not in reset_fn_c:
    errors.append("H3.80c: runtime reset does not destroy each healthbox pair")
reset_fn = iface[iface.find("void TcgBattle_ResetAllRuntimeState(void)"):]
reset_fn = reset_fn[:reset_fn.find("\n}")]
for marker in ("gHealthboxSpriteIds[b] = MAX_SPRITES;",
               "gBattlerSpriteIds[b] = MAX_SPRITES;",
               "sTcgBenchRightSpriteIds[side] = MAX_SPRITES;",
               "sTcgBenchIconSpriteIds[side][slot] = MAX_SPRITES;",
               "sTcgBenchHpSpriteIds[side][slot] = MAX_SPRITES;",
               "sTcgWildShortcutSpriteIds[side] = MAX_SPRITES;"):
    if marker not in reset_fn:
        errors.append(f"H3.78b: runtime reset misses {marker}")
if "if (gSprites[healthboxSpriteId].oam.affineParam < MAX_SPRITES)" not in iface:
    errors.append("H3.78b: healthbox visibility still indexes a stale affineParam")

# H4.2: player flow watchdog, bounded Digger and message-queue headroom.
flow = read(ROOT / "src/tcg_flow.c")
flow_h = read(ROOT / "include/tcg_flow.h")
cards_src = read(ROOT / "src/tcg_trainer_cards.c")
flow_test = read(ROOT / "test/tcg/tcg_flow.c")
for marker in ("struct TcgFlowGuard", "TCG_FLOW_PLAYER_RECOVER_FRAMES", "TCG_FLOW_DIGGER_MAX_FLIPS",
               "bool32 TcgFlowGuard_Update", "void TcgFlowGuard_Arm",
               "void TcgPlayerFlow_BeginWatch", "void TcgPlayerFlow_EndWatch",
               "TcgPlayerFlow_Recover"):
    if marker not in flow_h and marker not in flow and marker not in player:
        errors.append(f"H4.2: missing flow watchdog marker {marker}")
for marker in ("Task_TcgPlayerMonitor", "TcgPlayerFlow_Recover", "TcgPlayerFlow_Recover(",
               "TcgPlayerFlow_BeginWatch(TCG_FLOW_WAIT_DECK",
               "TcgPlayerFlow_BeginWatch(TCG_FLOW_WAIT_HAND",
               "TcgPlayerFlow_BeginWatch(TCG_FLOW_WAIT_SUMMARY",
               "TcgPlayerFlow_BeginWatch(TCG_FLOW_WAIT_INTRO_HAND",
               "TcgPlayerFlow_BeginWatch(TCG_FLOW_WAIT_RETREAT",
               "TcgPlayerFlow_BeginWatch(TCG_FLOW_WAIT_POWER",
               "TcgPlayerFlow_BeginWatch(TCG_FLOW_WAIT_TRAINER",
               "TcgPlayerFlow_BeginWatch(TCG_FLOW_WAIT_TURN_START"):
    if marker == "TcgPlayerFlow_Recover":
        if "static void TcgPlayerFlow_Recover" not in player:
            errors.append("H4.2: player flow recovery owner is missing")
    elif marker not in player:
        errors.append(f"H4.2: player controller misses {marker}")
if "static void Task_TcgPlayerMonitor(u8 taskId)" not in player:
    errors.append("H4.2: Task_TcgPlayerMonitor is not implemented")
if "if (gTcgBattleState.phase == TCG_PHASE_CHOOSE_ACTIVE" not in player:
    errors.append("H4.2: PlayerHandleChooseAction does not handle stale CHOOSE_ACTIVE")
digger_start = cards_src.find("static void TcgResolveDigger(")
digger_body = cards_src[digger_start:digger_start + 900] if digger_start >= 0 else ""
if digger_start < 0 or "TCG_FLOW_DIGGER_MAX_FLIPS" not in digger_body:
    errors.append("H4.2: TcgResolveDigger is not bounded")
if "while (TRUE)" in digger_body:
    errors.append("H4.2: TcgResolveDigger still has an unbounded loop")
if "TCG_MSG_QUEUE_SIZE      24" not in msg or "TCG_EFFECT_MSG_SIZE     24" not in msg:
    errors.append("H4.2: message/effect queue headroom was not raised for chained effects")
if "FreeAllSpritePalettes();" not in flow_test:
    errors.append("H4.2: tcg_flow.c fixture does not free OBJ palettes between tests")
for name in ("tcg_render_baseline.c", "tcg_invariants.c", "tcg_flow.c"):
    if not (ROOT / "test/tcg" / name).is_file():
        errors.append(f"H4.2: missing green ROM suite {name}")

# H4.5: battle setup must clear the previous duel's gBattleTurnCounter before
# the intro Active placement stamps turnMonPlaced. InitTcgBattleState calls
# TcgTurn_Reset, which resets it to 0.
if "gBattleTurnCounter = 0;" not in turn:
    errors.append("H4.5: TcgTurn_Reset does not clear gBattleTurnCounter")
tcg_src = read(ROOT / "src/tcg.c")
init_start = tcg_src.find("void InitTcgBattleState(void)")
init_body = tcg_src[init_start:init_start + 600] if init_start >= 0 else ""
if "TcgTurn_Reset();" not in init_body:
    errors.append("H4.5: InitTcgBattleState does not call TcgTurn_Reset before intro placement")
if "u8 TcgEvolveTurnFailureReason(u8 side, u8 slot)" not in turn:
    errors.append("H4.5: evolution turn ownership is not centralized")
if "TcgEvolveTurnFailureReason(side, slot)" not in read(ROOT / "src/tcg_field.c"):
    errors.append("H4.5: evolution failure reason duplicates turn rules")

# H4.5: Retreat picked from the engine move list must complete the pending
# CHOOSEMOVE reply (cancel sentinel) while the Bench field selector keeps
# ownership; otherwise the next FIGHT reply skips the selector.
if "bool8 TcgPlayer_StartRetreatSelection(enum BattlerId battler)" not in player:
    errors.append("H4.5: retreat field selection helper does not report success")
if "if (TcgPlayer_StartRetreatSelection(battler))\n                    TcgPlayer_CancelPendingMoveSelection(battler);" not in player:
    errors.append("H4.5: Retreat from the move menu does not cancel the CHOOSEMOVE reply")
if "TcgPlayer_StartRetreatSelection(battler);\n                return;" in player:
    errors.append("H4.5: Retreat still leaves the CHOOSEMOVE reply pending")
if "gBattlerControllerFuncs[battler] = Task_HandleFieldSelection;\n    return TRUE;" not in player:
    errors.append("H4.5: successful Retreat does not keep Task_HandleFieldSelection as owner")

print("TCG flow/rule/UX invariant audit (H3.61-H3.79, H3.78b, H4.2)")
if errors:
    for error in errors:
        print(f"  ERROR {error}")
    sys.exit(1)

print("OK: H3.61-H3.79 invariants are present")
