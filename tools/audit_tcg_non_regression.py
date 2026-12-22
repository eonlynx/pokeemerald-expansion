#!/usr/bin/env python3
"""Automated non-regression checklist for every historical TCG fix.

Each row freezes a bug class that was already fixed in H3.xx and points at the
source-level evidence that must remain true. Runtime baselines live in
test/tcg/*.c (ROM harness) and build/tcg_host_test/main.c (host harness).
"""

import re
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
errors = []
rows = []


def read(path):
    return (ROOT / path).read_text(encoding="utf-8", errors="replace")


FILES = {
    "turn": read("src/tcg_turn.c"),
    "hand": read("src/tcg_hand.c"),
    "tcg": read("src/tcg.c"),
    "field": read("src/tcg_field.c"),
    "player": read("src/battle_controller_player.c"),
    "opp": read("src/battle_controller_opponent.c"),
    "controllers": read("src/battle_controllers.c"),
    "main": read("src/battle_main.c"),
    "visual": read("src/tcg_visual.c"),
    "iface": read("src/battle_interface.c"),
    "scripts": read("src/battle_script_commands.c"),
    "battle_message": read("src/battle_message.c"),
    "util": read("src/battle_util.c"),
    "resolution": read("src/battle_move_resolution.c"),
    "party": read("src/party_menu.c"),
    "summary": read("src/pokemon_summary_screen.c"),
    "msg": read("src/tcg_message.c"),
    "msg_h": read("include/tcg_message.h"),
    "tcg_h": read("include/tcg.h"),
    "visual_h": read("include/tcg_visual.h"),
    "iface_h": read("include/battle_interface.h"),
    "bench_ui": read("src/tcg_bench_ui.c"),
    "bench_ui_h": read("include/tcg_bench_ui.h"),
    "rules": read("src/tcg_trainer_rules.c"),
    "rules_calls": "\n".join(
        line for line in read("src/tcg_trainer_rules.c").splitlines()
        if "TCG_TRAINER_RULE(" in line
    ),
    "cards": read("src/tcg_trainer_cards.c"),
    "gimmick": read("src/battle_gimmick.c"),
    "anim": read("src/battle_anim.c"),
    "anim_mons": read("src/battle_anim_mons.c"),
    "gfx": read("src/battle_gfx_sfx_util.c"),
    "pokeball": read("src/pokeball.c"),
    "effects_h": read("include/constants/battle_move_effects.h"),
    "anim_h": read("include/constants/battle_anim.h"),
    "flow_test": read("test/tcg/tcg_flow.c"),
    "render_test": read("test/tcg/tcg_render_baseline.c"),
    "trainers_test": read("test/tcg/tcg_trainers.c"),
}


def add_row(row_id, scope, historical, checks, forbidden=()):
    missing = []
    for filename, snippet in checks:
        if snippet not in FILES[filename]:
            missing.append(f"{filename}: missing {snippet!r}")
    for filename, snippet in forbidden:
        if snippet in FILES[filename]:
            missing.append(f"{filename}: forbidden {snippet!r}")
    status = "PASS" if not missing else "FAIL"
    rows.append((row_id, scope, historical, status, missing))


def function_body(filename, signature):
    text = FILES[filename]
    start = text.find(signature)
    if start < 0:
        return ""
    brace = text.find("{", start)
    if brace < 0:
        return ""
    depth = 0
    for i in range(brace, len(text)):
        if text[i] == "{":
            depth += 1
        elif text[i] == "}":
            depth -= 1
            if depth == 0:
                return text[brace:i + 1]
    return ""


# H3.61-H3.68: turn ownership, draw/checkup messages, pruning and bench.
add_row(
    "NR-01", "Turn ownership and cross-turn attach", "H3.61",
    [
        ("turn", "TcgOpponent_CancelPendingTasks();"),
        ("opp", "currentTurnSide != B_SIDE_OPPONENT"),
        ("tcg", "gTcgBattleState.turnStarted && side != gTcgBattleState.currentTurnSide"),
    ],
)
add_row(
    "NR-02", "Draw feedback and banner order", "H3.62, H3.71",
    [
        ("tcg", "TcgEffect_ShowDraw(side, 1, FALSE)"),
        ("player", "TcgEffect_ShowDraw(B_SIDE_PLAYER, 1, FALSE)"),
        ("player", "if (turnWillStart)\n        TcgTurn_ShowBanner(B_SIDE_PLAYER);\n    turnJustStarted = TcgTurn_Begin(B_SIDE_PLAYER);"),
        ("opp", "TcgTurn_ShowBanner(B_SIDE_OPPONENT);"),
        ("player", "TcgTurn_Begin(B_SIDE_PLAYER)"),
    ],
)
add_row(
    "NR-03", "No vanilla effectiveness message in TCG", "H3.63",
    [
        ("scripts", "case MOVE_RESULT_SUPER_EFFECTIVE:\n            if (gBattleTypeFlags & BATTLE_TYPE_TCG)\n                break;"),
        ("scripts", "case MOVE_RESULT_NOT_VERY_EFFECTIVE:\n            if (gBattleTypeFlags & BATTLE_TYPE_TCG)\n                break;"),
    ],
)
add_row(
    "NR-04", "Printer waits and printer-safe message clear", "H3.64, H3.71, H3.75",
    [
        ("scripts", "if ((gBattleTypeFlags & BATTLE_TYPE_TCG) && TcgMessage_IsBusy())"),
        ("opp", "if (TcgMessage_IsBusy())\n                return;\n            if (++data[8] < 60)"),
        ("player", "if (TcgAnim_IsBusy() || !IsBattleAnimScriptIdle())"),
        ("player", "TcgAnim_RestoreBattleVisuals();"),
    ],
)
add_row(
    "NR-05", "Empty checkup does not print Between Turns", "H3.65",
    [
        ("tcg", "static bool32 TcgHasBetweenTurnEffects(void)"),
        ("tcg", "if (TcgHasBetweenTurnEffects())\n        TcgUi_ShowMessage(B_WIN_MSG, TCG_TEXT_BETWEEN_TURNS);"),
    ],
)
add_row(
    "NR-06", "Outcome first; Bench Out has priority", "H3.66",
    [
        ("tcg", "bool32 gameDecided = FALSE;"),
        ("tcg", "bool8 playerOut = !TcgSideHasLivingPokemon(B_SIDE_PLAYER);"),
        ("tcg", "bool8 opponentOut = !TcgSideHasLivingPokemon(B_SIDE_OPPONENT);"),
        ("tcg", "if (playerOut || opponentOut)"),
    ],
)
add_row(
    "NR-07", "Permanent Bench predicate and party-tray ordering", "H3.67, H3.74",
    [
        ("iface", "bool32 TcgBench_IsVisible(u8 side)"),
        ("iface", "bool32 PartyStatusSummary_IsActive(void)"),
        ("iface", "if ((gBattleTypeFlags & BATTLE_TYPE_TCG) && PartyStatusSummary_IsActive())"),
        ("iface", "opponentOpeningTurnActive"),
        ("iface_h", "TcgBench_IsVisible"),
    ],
)
add_row(
    "NR-08", "Unused-Energy prompt names the Active", "H3.68",
    [
        ("player", "Energy unused! Attach"),
        ("player", "TcgPlayer_ShowEnergyFightPrompt"),
        ("player", "MON_DATA_NICKNAME"),
    ],
)
add_row(
    "NR-09", "Hidden party indicators and two-half Retreat", "H3.69, H3.83",
    [
        ("gimmick", "invisible = (gBattleTypeFlags & BATTLE_TYPE_TCG) ? TRUE : FALSE"),
        ("visual", "sTcgSwitchHoldMask"),
        ("visual", "TcgBattlerVisual_HoldSwitchAfterReturn"),
        ("player", "TcgBattlerVisual_HoldSwitchAfterReturn(B_SIDE_PLAYER)"),
        ("player", "TcgBattlerVisual_ReleaseSwitch(B_SIDE_PLAYER)"),
        ("opp", "TcgBattlerVisual_HoldSwitchAfterReturn(B_SIDE_OPPONENT)"),
        ("opp", "TcgBattlerVisual_ReleaseSwitch(B_SIDE_OPPONENT)"),
    ],
)
add_row(
    "NR-10", "Intro order, both trays hidden, no Prize spam", "H3.71, H3.72, H3.75-H3.77",
    [
        ("main", "TcgEffect_ShowDraw(B_SIDE_PLAYER, 1, FALSE);"),
        ("main", "PrepareStringBattle(STRINGID_TCG_CHOOSE_INITIAL"),
        ("main", "openingTurnDrawDone"),
        ("controllers", "BtlController_HideAllPartyStatusSummaries"),
        ("opp", "BtlController_HideAllPartyStatusSummaries"),
        ("opp", "opponentSentOutAnnounced = TRUE"),
    ],
    forbidden=[
        ("player", "lastAttachedEnergyType[B_SIDE_OPPONENT]"),
        ("msg_h", "TCG_TEXT_PRIZE_DREW"),
        ("msg", "took all"),
    ],
)
add_row(
    "NR-11", "FireRed prefix, full move name, send-out, no crit", "H3.72, H3.82, H3.87, H3.88",
    [
        ("battle_message", 'const u8 sText_FoePkmnPrefix[] = _("Foe ");'),
        ("battle_message", 'const u8 sText_WildPkmnPrefix[] = _("Wild ");'),
        ("battle_message", "TcgMove_GetCardMoveName"),
        ("battle_message", "Player defeated {B_TRAINER1_NAME_WITH_CLASS}"),
        ("msg", "TcgMessage_GetSlotNameMid"),
        ("util", "if (gBattleTypeFlags & BATTLE_TYPE_TCG)\n        return FALSE;"),
        ("scripts", "never prints the vanilla critical-hit line"),
    ],
    forbidden=[
        ("battle_message", "to the Active Spot!"),
        ("battle_message", 'sText_FoePkmnPrefix[] = _("The opposing ")'),
        ("tcg", '": no effect!"'),
    ],
)
add_row(
    "NR-12", "Rival field cursor gating and unified bench placement", "H3.72",
    [
        ("player", "TcgOpponentFieldIsSelectable"),
        ("player", "!TcgOpponentFieldIsSelectable()"),
        ("msg", 'on the bench!'),
        ("msg", "TcgMessage_BuildOpponentPlace"),
    ],
)
add_row(
    "NR-13", "HAND 7-10 tables and empty-hand summary bounds", "H3.73, H3.91",
    [
        ("party", "#define TCG_HAND_WINDOW_COUNT (TCG_HAND_MAX + 1)"),
        ("party", "sTcgTrainerIconSpriteIds[TCG_HAND_WINDOW_COUNT]"),
        ("party", "sTcgHandMons[TCG_HAND_MAX]"),
        ("party", "sizeof(struct PartyMenuBox[TCG_HAND_MAX])"),
        ("party", "return sViewingTcgHand ? TCG_HAND_MAX : PARTY_SIZE;"),
        ("party", "handCount = TcgHand_GetCount()"),
        ("party", "(handCount > 0) ? (handCount - 1) : 0"),
        ("party", "startIndex > maxIndex"),
        ("party", "gPartyMenu.slotId >= TCG_HAND_MAX"),
        ("summary", "if (monIndex > maxMonIndex)"),
    ],
)
add_row(
    "NR-14", "Rival-first start tolerates no player Active", "H3.73, H3.77",
    [
        ("turn", "GetMonData(GetBattlerMon(battler), MON_DATA_SPECIES) != SPECIES_NONE"),
        ("player", "#if defined(TCG_DEBUG_ASSERTS)"),
    ],
)
add_row(
    "NR-15", "Battle heap cleanup and battle-boundary sprite reset", "H3.78, H3.78b, H3.80",
    [
        ("main", "FreeMonSpritesGfx();\n        FreeBattleSpritesData();\n        FreeBattleResources();\n        MoveSaveBlocks_ResetHeap();"),
        ("main", "TcgBattle_ResetAllRuntimeState();"),
        ("iface", "void TcgBattle_ResetAllRuntimeState(void)"),
        ("iface", "DestroyTcgHealthboxPair(&gHealthboxSpriteIds[b])"),
        ("iface", "gBattlerSpriteIds[b] = MAX_SPRITES;"),
        ("iface", "if (gSprites[healthboxSpriteId].oam.affineParam < MAX_SPRITES)"),
        ("iface_h", "void TcgBattle_ResetAllRuntimeState(void);"),
        ("pokeball", "gHealthboxSpriteIds[battler] >= MAX_SPRITES"),
        ("opp", "healthboxId >= MAX_SPRITES"),
    ],
)
add_row(
    "NR-16", "Bench-sniper post-animation, pre-attack selection and no lock", "H3.81, H3.92, H3.94",
    [
        ("util", "static void TcgApplyBenchSniper("),
        ("util", "TcgBenchSniper_IsConfirmed()"),
        ("util", "TcgBenchSniper_GetTarget()"),
        ("util", "TcgEffect_ShowNoEffect"),
        ("player", "TcgPlayer_StartBenchSniperSelection"),
        ("player", "TcgBenchSniper_SetTarget"),
        ("player", "TcgPlayer_EmitSelectedMove"),
        ("resolution", "TcgAttackRules_IsBenchOnly"),
        ("controllers", "TcgAnim_EnsureActiveVisible"),
    ],
)
add_row(
    "NR-17", "Active sprite idle transform and visibility restore", "H3.84, H3.94",
    [
        ("visual", "static void TcgRestoreActiveSprite(enum BattlerId battler)"),
        ("visual", "ResetSpriteRotScale(spriteId)"),
        ("visual", "TcgRestoreActiveSprite(b)"),
        ("visual", "void TcgAnim_EnsureActiveVisible(void)"),
        ("visual", "gSprites[spriteId].invisible = FALSE;"),
        ("visual", "gSprites[spriteId].oam.priority = 1;"),
    ],
)
add_row(
    "NR-18", "Power target selector and stale move-command cleanup", "H3.85, H3.89b",
    [
        ("tcg", "bool8 TcgPower_NeedsFieldTarget"),
        ("tcg", "bool8 TcgPower_IsValidTarget"),
        ("player", "TcgPlayer_StartPowerTargetSelection"),
        ("tcg_h", "TCG_FIELD_ACTION_POWER_TARGET"),
        ("tcg", "pendingPowerTargetSlot"),
        ("player", "TcgPlayer_ClearPendingMoveCommand(battler);"),
        ("player", "if (TcgPromotion_IsPending())"),
        ("player", "TcgPlayer_ClearPendingMoveCommand(enum BattlerId battler)\n{"),
    ],
)
add_row(
    "NR-19", "YES/NO-only priority sweep and unique field actions", "H3.86, H3.89c, H3.89d",
    [
        ("iface", "void TcgBattle_EnsureHealthboxPriority(void)"),
        ("iface", "void TcgBench_SetGroupPriority(u8 priority)"),
        ("scripts", "if ((gBattleTypeFlags & BATTLE_TYPE_TCG) && !(flags & WINDOW_CLEAR)"),
        ("scripts", "xStart == 24 && yStart == 8 && xEnd == 29 && yEnd == 13"),
        ("tcg_h", "#define TCG_FIELD_ACTION_PROMOTE_ACTIVE 5"),
        ("tcg_h", "#define TCG_FIELD_ACTION_RETREAT "),
        ("tcg_h", "#define TCG_FIELD_ACTION_POWER_TARGET"),
    ],
)
add_row(
    "NR-20", "KO promotion commits once, never loops", "H3.89, H3.89b",
    [
        ("player", "pendingPromotionSide == 0xFF && gBattleOutcome == 0"),
        ("player", "TcgPlayer_FindFirstLivingBench()"),
        ("player", "TcgPromotion_SelectBenchSlot(fallback)"),
        ("tcg", "gTcgBattleState.pendingPromotionSide = 0xFF;"),
        ("tcg", "bool8 TcgPromotion_SelectBenchSlot(u8 slot)"),
    ],
)
add_row(
    "NR-21", "Hygiene: no dead promotion slot or raw trace", "H3.90",
    [
        ("tcg_h", "pendingPowerId"),
        ("player", "TCG_LOG(\"[TCG-PROMO]"),
    ],
    forbidden=[
        ("tcg_h", "pendingPromotionSlot"),
        ("player", "pendingPromotionSlot"),
    ],
)
add_row(
    "NR-22", "Energy Burn is continuous, not a manual Power", "H3.92",
    [
        ("tcg", "bool8 TcgSlotHasEnergyBurn(u8 side, u8 slot)"),
        ("tcg", "if (TcgSlotHasEnergyBurn(side, 0))"),
        ("util", "if (TcgSlotHasEnergyBurn(atkSide, 0))"),
        ("tcg", "bool8 TcgPowerIsManuallyActivatable(u16 powerId)"),
    ],
    forbidden=[
        ("tcg", "case 15: // Energy Burn\n        return TRUE;"),
    ],
)
add_row(
    "NR-23", "Power classification and corrected Power effects", "H3.93",
    [
        ("tcg", "case 13: // Poison Mist"),
        ("tcg", "gTcgBattleState.poisonMistTurns = 2;"),
        ("tcg", "case 26: // Magnet"),
        ("tcg", "case 8: // Heal"),
        ("tcg", "case 14: // Gather Fire"),
        ("tcg", "case 19: // Rebirth"),
        ("tcg", "TcgPowerIsManuallyActivatable"),
        ("tcg_h", "bool8 TcgSideCanReceiveStatus(u8 side, u8 slot)"),
    ],
)
add_row(
    "NR-24", "Attack parity, Blind/Disable and frozen Bench allowlist", "H3.93, H3.94, H4.0",
    [
        ("util", "EFFECT_TCG_BLIND_TARGET"),
        ("util", "EFFECT_TCG_DISABLE_MOVE"),
        ("tcg", "TcgMove_GetCardMoveName"),
    ],
)
add_row(
    "NR-25", "Special/general animation split and Safari remaps", "H3.51-H3.54, H3.59",
    [
        ("visual", "Task_TcgSwitchSmoke"),
        ("visual", "B_ANIM_SWITCH_OUT_PLAYER_MON"),
        ("visual", "StartSendOutAnim("),
        ("visual", "bool32 TcgAnim_ChangesBackground"),
        ("visual", "B_ANIM_STRONG_WINDS"),
        ("visual", "TcgAnim_Acquire"),
        ("visual", "TcgAnim_Release"),
    ],
    forbidden=[
        ("rules_calls", "B_ANIM_POKEBLOCK_THROW"),
        ("rules_calls", "B_ANIM_SAFARI_REACTION"),
        ("rules_calls", "B_ANIM_SILPH_SCOPED"),
    ],
)
add_row(
    "NR-26", "Trainer, Power and Energy animation tables remain valid", "H3.52, H3.59, H3.93",
    [
        ("rules", "static const struct TcgTrainerRule sTcgTrainerRules[]"),
        ("tcg", "u8 TcgPowerAnimation(u16 powerId)"),
        ("visual", "u8 TcgEnergy_GetAnimation(u8 energyType)"),
        ("visual", "B_ANIM_BEAK_BLAST_SETUP"),
        ("visual", "B_ANIM_MAGIC_ROOM"),
    ],
)
add_row(
    "NR-27", "Post-animation effect phase and zero-damage healthbar skip", "H3.58, H3.59, H3.81",
    [
        ("util", "void TcgMove_ApplyPostAnimationEffect"),
        ("util", "TcgEffect_FlushMessages()"),
        ("resolution", "dmgUpdate == 0"),
        ("effects_h", "EFFECT_TCG_HEAL_USER"),
        ("effects_h", "EFFECT_TCG_DISCARD_USER_ENERGY"),
        ("tcg", "TcgMove_GetCardMoveSlot"),
    ],
)
add_row(
    "NR-28", "Animation species poisoning and hand clamping guards", "H3.60",
    [
        ("anim", "gBattlerPositions[i] != B_POSITION_ABSENT"),
        ("anim", "species >= NUM_SPECIES"),
        ("anim_mons", "if (species >= NUM_SPECIES)"),
        ("gfx", "partyIndex < PARTY_SIZE"),
        ("turn", "TcgClampHandState()"),
        ("turn", "TcgSanitizeBattleSpecies()"),
        ("tcg", "bool8 TcgOpponentHandAdd(u16 cardId)"),
        ("tcg", "void TcgClampHandState(void)"),
        ("tcg", "void TcgSanitizeBattleSpecies(void)"),
    ],
)
add_row(
    "NR-29", "Five-card opening hand and first-turn draw invariant", "H3.50, H3.59",
    [
        ("tcg", "TcgHand_RepairOpeningHand();"),
        ("tcg", "CARD_MYSTERIOUS_FOSSIL"),
        ("tcg", "CARD_CLEFAIRY_DOLL"),
        ("tcg", "gBattleTurnCounter == 0"),
    ],
)
add_row(
    "NR-30", "Palette ownership and gimmick indicator budget", "H3.70, H3.79",
    [
        ("iface", "EnsureAbilityPopUpPalette"),
        ("iface", "TAG_ABILITY_POP_UP"),
        ("visual", "void TcgAnim_RestoreBattleLayer(void)"),
        ("visual_h", "TcgAnim_RestoreBattleLayer"),
        ("gimmick", "if (gBattleTypeFlags & BATTLE_TYPE_TCG)\n        return;"),
    ],
)
add_row(
    "NR-31", "Bench icon visibility, palette rebind and OAM subpriority", "H3.55-H3.58",
    [
        ("iface", "static void UpdateTcgBenchIcon(u8 side, u8 slot, struct Pokemon *mon, u8 healthboxId, bool32 visible)"),
        ("iface", "LoadMonIconPalettePersonality(species, personality);"),
        ("iface", "if (palNum == 0xFF)"),
        ("iface", "gSprites[iconId].oam.paletteNum = palNum;"),
        ("iface", "void TcgBench_RestoreGroupPriority(void)"),
        ("iface", "TcgBench_ApplyGroupPriority(1);"),
        ("iface", "TcgBench_ApplyGroupPriority(sTcgBenchPriorityOverrideValue);"),
    ],
)
add_row(
    "NR-32", "AI handshake recovery, stale submit sentinel and bounded hand", "H3.46, H3.48, H3.50",
    [
        ("opp", "if (sTcgOpponentActionSubmitted\n     && (gBattleControllerExecFlags & (1u << battler)))"),
        ("opp", "TcgMessage_IsBusyRaw()"),
        ("opp", "sTcgOpponentActionSubmitted = FALSE;"),
        ("tcg", "if (cardId == 0 || gTcgBattleState.opponentHandCount >= 10)"),
        ("tcg_h", "#define DEFAULT_DECK_NAME_LENGTH 16"),
    ],
)

add_row(
    "NR-33", "HAND 7-10 animation, sprite bounds and Bench arrow layer", "H3.91, H4.7",
    [
        ("party", "In HAND, slots 6/7/8/9 are real cards"),
        ("party", "if (spriteId < MAX_SPRITES && gSprites[spriteId].inUse)"),
        ("bench_ui", "gSprites[sTcgBenchArrowSpriteId].subpriority = TCG_BENCH_SUBPRIO_ARROW;"),
        ("iface", "void TcgBench_SetGroupPriority(u8 priority)"),
    ],
)
add_row(
    "NR-34", "H4.7 coin-first Trainers, message layer, healthbox cache and rival turns", "H4.7",
    [
        ("cards", "The effect now chooses deterministically"),
        ("player", "optionCardId = sTcgTrainerPickerCards[cursor];"),
        ("tcg", "STATUS1_POISON | STATUS1_TOXIC_POISON | STATUS1_BURN | STATUS1_SLEEP"),
        ("msg", "void TcgMessage_BuildOpponentEvolve(u8 slot, u8 *line)"),
        ("msg", "BattlePutTextOnWindow(sTcgPrintedText, windowId | B_WIN_COPYTOVRAM);"),
        ("iface", "struct TcgHealthboxNickCache"),
        ("visual", "void TcgAnim_RestoreBattleLayerForAnimation(u16 animationId)"),
        ("opp", "TcgMessage_BuildOpponentEvolve(slot, line);"),
        ("opp", "if (TcgTableAnimationActive(0) || TcgAnim_IsBusy() || !IsBattleAnimScriptIdle())"),
    ],
)

add_row(
    "NR-35", "Bench HP cache and bounded message/animation waits", "H4.5",
    [
        ("iface", "struct TcgBenchHpTextCache"),
        ("iface", "cache->tileNum == tileNum"),
        ("iface", "StringCompare(cache->text, text) == 0"),
        ("msg", "sTcgPrintedText[len - 1] == CHAR_PROMPT_CLEAR"),
        ("controllers", "TCG_STRING_WAIT_TIMEOUT_FRAMES"),
        ("controllers", "DeactivateTextPrinterOnWindow(B_WIN_MSG);"),
        ("controllers", "TCG_MOVE_ANIM_TIMEOUT_FRAMES"),
        ("controllers", "BattleAnim_AbortAll();"),
        ("anim", "BattleAnim_CancelCompletionTasks();"),
        ("anim", "gAnimScriptCallback = Nop;"),
        ("gfx", "taskId >= NUM_TASKS || !gTasks[taskId].isActive"),
        ("gfx", "if (gAnimScriptActive)\n        gAnimScriptCallback();"),
    ],
)

add_row(
    "NR-36", "Active healthbox card-number cache", "H4.5",
    [
        ("iface", "struct TcgHealthboxCardCache"),
        ("iface", "cache->tileNum == tileNum"),
        ("iface", "StringCompare(cache->text, text) == 0"),
        ("iface", "TcgHealthboxCardCache_Reset();"),
    ],
)

add_row(
    "NR-37", "Bench HP animation layer and icon/HP blink parity", "H4.5",
    [
        ("iface", "gSprites[spriteId].oam.priority = TcgBench_GetEffectivePriority();"),
        ("iface", "UpdateTcgBenchIcon(side, slot, mon, leftId, !blinkTarget);"),
        ("iface", "HideTcgBenchHp(side, slot);"),
    ],
)

add_row(
    "NR-38", "Power from the move list cancels CHOOSEMOVE and hides Move Info", "H4.5",
    [
        ("player", "void TcgPlayer_CancelPendingMoveSelection(enum BattlerId battler)"),
        ("player", "BtlController_EmitTwoReturnValues(battler, B_COMM_TO_ENGINE, B_ACTION_EXEC_SCRIPT, 0xFFFF);"),
        ("player", "void TcgPlayer_HideMoveSelectionUi(void)"),
        ("player", "TcgPlayer_HideMoveSelectionUi();\n    TcgBenchUi_HideSelection();"),
        ("player", "TcgPlayer_CancelPendingMoveSelection(battler);"),
        ("iface", "gBattleStruct == NULL\n     || gBattleStruct->moveInfoSpriteId >= MAX_SPRITES"),
        ("flow_test", "TcgPlayer_CancelPendingMoveSelection(B_BATTLER_0);"),
        ("render_test", "TryToHideMoveInfoWindow();"),
    ],
)

add_row(
    "NR-39", "Bench icon/HP/arrow share one OAM layer with fixed subpriority order", "H4.5",
    [
        ("bench_ui_h", "#define TCG_BENCH_SUBPRIO_ARROW 0"),
        ("bench_ui_h", "#define TCG_BENCH_SUBPRIO_HP    1"),
        ("bench_ui_h", "#define TCG_BENCH_SUBPRIO_ICON  2"),
        ("bench_ui_h", "#define TCG_BENCH_SUBPRIO_FRAME 3"),
        ("iface", "static void TcgBench_ApplyGroupPriority(u8 priority)"),
        ("iface", "gSprites[hpId].subpriority = TCG_BENCH_SUBPRIO_HP;"),
        ("iface", "gSprites[iconId].subpriority = TCG_BENCH_SUBPRIO_ICON;"),
        ("iface", "gSprites[leftId].subpriority = TCG_BENCH_SUBPRIO_FRAME;"),
        ("iface", "TcgBench_ApplyGroupPriority(1);"),
        ("bench_ui", "gSprites[sTcgBenchArrowSpriteId].subpriority = TCG_BENCH_SUBPRIO_ARROW;"),
        ("bench_ui", "sTcgBenchArrowSpriteId = MAX_SPRITES;"),
        ("render_test", "TEST(\"Baseline H4.5: Bench icon, HP and arrow keep one stable layer across priority transitions\")"),
    ],
)

add_row(
    "NR-40", "New duel clears the stale turn counter before intro Active placement", "H4.5",
    [
        ("turn", "gBattleTurnCounter = 0;"),
        ("tcg", "TcgTurn_Reset();"),
        ("turn", "u8 TcgEvolveTurnFailureReason(u8 side, u8 slot)"),
        ("turn", "gBattleTurnCounter == 1\n        && gTcgBattleState.firstTurnFirstPlayer"),
        ("tcg_h", "u8 TcgEvolveTurnFailureReason(u8 side, u8 slot);"),
        ("field", "return TcgEvolveTurnFailureReason(side, slot);"),
        ("flow_test", "TEST(\"TCG flow: new duel clears a stale turn counter before Active placement\")"),
        ("flow_test", "TEST(\"TCG flow: rival-first opening allows evolution on the rival's second turn\")"),
        ("flow_test", "gBattleTurnCounter = 2;\n    TcgTurn_Reset();\n    EXPECT_EQ(gBattleTurnCounter, 0);"),
    ],
    forbidden=[
        ("tcg", "if (gBattleTurnCounter <= 1)"),
        ("field", "if (gBattleTurnCounter <= 1)"),
    ],
)

add_row(
    "NR-41", "Seventh HAND card is a card, not the vanilla Confirm button", "H4.5",
    [
        ("party", "static bool8 IsPartyMenuConfirmSlot(s8 slot)"),
        ("party", "return !sViewingTcgHand && slot == PARTY_SIZE;"),
        ("party", "if (IsPartyMenuConfirmSlot(*slotPtr))"),
        ("party", "bool8 Test_IsPartyMenuConfirmSlot(bool8 viewingTcgHand, s8 slot)"),
        ("party", "*slotPtr = GetPartyMenuCancelSlot();"),
        ("flow_test", "TEST(\"TCG flow: seventh HAND card is not the party Confirm slot\")"),
        ("flow_test", "EXPECT(!Test_IsPartyMenuConfirmSlot(TRUE, PARTY_SIZE));"),
    ],
    forbidden=[
        ("party", "if (*slotPtr == PARTY_SIZE)\n    {\n        gPartyMenu.task(taskId);"),
    ],
)

add_row(
    "NR-42", "Retreat from the move list cancels CHOOSEMOVE before opening the Bench selector", "H4.5",
    [
        ("player", "bool8 TcgPlayer_StartRetreatSelection(enum BattlerId battler)"),
        ("player", "if (TcgPlayer_StartRetreatSelection(battler))\n                    TcgPlayer_CancelPendingMoveSelection(battler);"),
        ("player", "gBattlerControllerFuncs[battler] = Task_HandleFieldSelection;\n    return TRUE;"),
        ("flow_test", "TEST(\"TCG flow: Retreat from the move list cancels the pending CHOOSEMOVE reply\")"),
        ("flow_test", "EXPECT(Test_TcgPlayer_IsFieldSelectionOwner(B_BATTLER_0));"),
        ("flow_test", "EXPECT_EQ(gTcgBattleState.selectedFieldSlot, 1);"),
    ],
    forbidden=[
        ("player", "TcgPlayer_StartRetreatSelection(battler);\n                return;"),
    ],
)

add_row(
    "NR-43", "Trainer draw/search cards avoid the attack-rose stat-change animation", "H4.5",
    [
        ("rules_calls", "TCG_TRAINER_RULE(CARD_PLUS_POWER,          TCG_TRAINER_TARGET_OWN_ACTIVE, B_ANIM_STATS_CHANGE)"),
        ("rules_calls", "TCG_TRAINER_RULE(CARD_BILL,                TCG_TRAINER_TARGET_NONE,       B_ANIM_HELD_ITEM_EFFECT)"),
        ("rules_calls", "TCG_TRAINER_RULE(CARD_PROFESSOR_OAK,       TCG_TRAINER_TARGET_NONE,       B_ANIM_RAINBOW)"),
        ("rules_calls", "TCG_TRAINER_RULE(CARD_COMPUTER_SEARCH,     TCG_TRAINER_TARGET_DECK,       B_ANIM_ITEM_STEAL)"),
        ("rules_calls", "TCG_TRAINER_RULE(CARD_POKE_RECEIVER,       TCG_TRAINER_TARGET_DECK,       B_ANIM_ITEM_STEAL)"),
        ("rules_calls", "TCG_TRAINER_RULE(CARD_POKEMON_FLUTE,       TCG_TRAINER_TARGET_DISCARD,    B_ANIM_AQUA_RING_HEAL)"),
        ("rules_calls", "TCG_TRAINER_RULE(CARD_IMAKUNI_CARD,        TCG_TRAINER_TARGET_NONE,       B_ANIM_MON_SCARED)"),
        ("rules_calls", "TCG_TRAINER_RULE(CARD_HERE_COMES_TEAM_ROCKET, TCG_TRAINER_TARGET_NONE,    B_ANIM_FOG_CONTINUES)"),
        ("rules", "return rule ? rule->animationId : B_ANIM_HELD_ITEM_EFFECT;"),
        ("trainers_test", "TEST(\"TCG trainers: only PlusPower uses the stat-change animation\")"),
        ("trainers_test", "EXPECT_EQ(TcgTrainerRules_GetAnimation(CARD_PLUS_POWER), B_ANIM_STATS_CHANGE);"),
    ],
    forbidden=[
        ("rules_calls", "TCG_TRAINER_RULE(CARD_IMAKUNI_CARD,        TCG_TRAINER_TARGET_NONE,       B_ANIM_STATS_CHANGE)"),
        ("rules_calls", "TCG_TRAINER_RULE(CARD_PROFESSOR_OAK,       TCG_TRAINER_TARGET_NONE,       B_ANIM_STATS_CHANGE)"),
        ("rules_calls", "TCG_TRAINER_RULE(CARD_BILL,                TCG_TRAINER_TARGET_NONE,       B_ANIM_STATS_CHANGE)"),
        ("rules_calls", "TCG_TRAINER_RULE(CARD_HERE_COMES_TEAM_ROCKET, TCG_TRAINER_TARGET_NONE,    B_ANIM_STATS_CHANGE)"),
        ("rules_calls", "B_ANIM_SNATCH_MOVE"),
        ("rules", "return rule ? rule->animationId : B_ANIM_STATS_CHANGE;"),
    ],
)

add_row(
    "NR-44", "Battle-end message reset does not restore battle palettes after the fade", "H4.5",
    [
        ("msg_h", "void TcgMessage_ResetForBattleEnd(void);"),
        ("msg", "void TcgMessage_ResetForBattleEnd(void)"),
        ("msg", "TcgMessage_ResetInternal(FALSE);"),
        ("msg", "TcgStatus_ClearPendingIcons();\n        sTcgUiSuspended = FALSE;"),
        ("tcg", "TcgMessage_ResetForBattleEnd();"),
        ("main", "if (gBattleTypeFlags & BATTLE_TYPE_TCG)\n            TcgMessage_ResetForBattleEnd();\n        BeginFastPaletteFade(3);"),
        ("render_test", "TEST(\"Baseline H4.5: battle-end message reset keeps faded palettes black\")"),
        ("render_test", "TcgMessage_ResetForBattleEnd();\n    EXPECT_EQ(gPlttBufferFaded[BG_PLTT_ID(0)], 0x7FFF);"),
    ],
    forbidden=[
        ("tcg", "TcgTurn_Reset();\n    TcgMessage_Reset();\n    TcgAnim_Reset();"),
    ],
)

add_row(
    "NR-45", "Status healthbox icons wait for the queued status message", "H4.5",
    [
        ("tcg", "static EWRAM_DATA u32 sTcgStatusIconDirtyMask;"),
        ("tcg", "void TcgStatus_FlushPendingIcons(void)"),
        ("tcg", "sTcgStatusIconDirtyMask |= (1u << battler);"),
        ("tcg_h", "bool32 TcgStatus_IsIconRefreshPending(enum BattlerId battler);"),
        ("iface", "&& !TcgStatus_IsIconRefreshPending(battler))"),
        ("msg", "TcgUi_End();\n            TcgStatus_FlushPendingIcons();"),
        ("msg", "TcgUi_End();\n        TcgStatus_FlushPendingIcons();"),
        ("flow_test", "TEST(\"TCG flow: status healthbox icon waits for the queued status message\")"),
        ("flow_test", "TcgField_RefreshVisuals();\n    EXPECT(TcgStatus_IsIconRefreshPending(B_BATTLER_0));"),
    ],
    forbidden=[
        ("tcg", "gBattleMons[battler].status1 = status;\n    SetMonData(GetBattlerMon(battler), MON_DATA_STATUS, &gBattleMons[battler].status1);\n    TcgStatus_RefreshIcon(battler);"),
    ],
)

add_row(
    "NR-46", "Unused Energy attach prompt defaults to Yes", "H4.5",
    [
        ("player", "// Default to YES: attaching the unused Energy before FIGHT is the common\n    // intent, so A immediately attaches and continues to the move menu.\n    gMultiUsePlayerCursor = 0;\n    BattleCreateYesNoCursorAt(0);"),
        ("player", "void Test_TcgPlayer_ShowEnergyFightPrompt(enum BattlerId battler)"),
        ("flow_test", "TEST(\"TCG flow: unused Energy prompt defaults to Yes\")"),
        ("flow_test", "Test_TcgPlayer_ShowEnergyFightPrompt(B_BATTLER_0);\n    EXPECT_EQ(gMultiUsePlayerCursor, 0);"),
    ],
    forbidden=[
        ("player", "gMultiUsePlayerCursor = 1;\n    BattleCreateYesNoCursorAt(1);\n\n    gBattlerControllerFuncs[battler] = TcgPlayer_EnergyFightPromptInput;"),
    ],
)

add_row(
    "NR-47", "Opening hand repair and battle init never inject cards outside the active deck", "H4.6",
    [
        ("hand", "void TcgHand_RepairOpeningHand(void)"),
        ("hand", "every entry must already belong to the active duel deck."),
        ("hand", "never pad the deck back to 15 or substitute a card from outside the deck."),
        ("tcg", "// Use only the selected deck's cards. Never substitute another default"),
        ("tcg", "playerCards = custom->cards;"),
        ("tcg", "Build both zones from the current\n    // deck's positions only: skip holes/invalid IDs without inventing cards,"),
        ("tcg", "TcgHand_RepairOpeningHand();"),
        ("flow_test", "TEST(\"TCG flow: opening-hand repair never injects cards outside the current deck\")"),
        ("flow_test", "EXPECT_EQ(TcgHand_GetCount(), 6);\n    EXPECT_EQ(gTcgBattleState.playerDeckRemainingCount, 14);"),
        ("flow_test", "EXPECT(!Flow_HandHasCard(CARD_BULBASAUR_LV12));"),
        ("flow_test", "TEST(\"TCG flow: battle init uses only the selected deck without foreign cards\")"),
        ("flow_test", "EXPECT_EQ(remaining, DECK_SIZE);"),
    ],
    forbidden=[
        ("hand", "CARD_BULBASAUR_LV12"),
        ("hand", "while (gTcgBattleState.playerDeckRemainingCount < 15)"),
        ("tcg", "playerCards = ValidateDeck(custom) ? custom->cards : gDefaultDecks[0].cards;"),
        ("tcg", "if (!TcgHand_AddCard(CARD_BULBASAUR_LV12))"),
        ("tcg", "gTcgBattleState.playerDeckRemaining[count++] = CARD_BULBASAUR_LV12;"),
        ("tcg", "u16 fallbackCard = GetCardIdFromSpecies(SPECIES_BULBASAUR);"),
    ],
)

add_row(
    "NR-48", "Rival seen cards and unlocked deck recipes never mark Pokedex caught", "H4.6",
    [
        ("tcg", "void SyncTcgPokedexFlags(void)"),
        ("tcg", "for (u32 i = 0; i < ARRAY_COUNT(gSaveBlock1Ptr->dexCaught); i++)\n        gSaveBlock1Ptr->dexCaught[i] = 0;"),
        ("tcg", "// Rebuild the TCG owned/caught flags from the player's collection only."),
        ("tcg", "rival battle sightings"),
        ("tcg", "u8 deckIndex = 0xFF;\n        u16 follower = GetTcgFollowerSpecies();"),
        ("tcg", "deckIndex = 18; // Rival's Pallet recipe"),
        ("tcg", "deckIndex = 19; // Rival's Cerulean recipe"),
        ("tcg", "deckIndex = 20; // Rival at Silph recipe"),
        ("tcg", "deckIndex = 21; // Champion Blue recipe"),
        ("tcg", "TcgPokedex_MarkSeenCard(cardId);"),
        ("flow_test", "TEST(\"TCG Pokedex: rival seen cards and unlocked decks never become caught\")"),
        ("flow_test", "TcgSetFieldCardStack(B_SIDE_OPPONENT, 0, CARD_BULBASAUR_LV12);\n    EXPECT(GetSetPokedexFlag(bulbasaurDex, FLAG_GET_SEEN));\n    EXPECT(!GetSetPokedexFlag(bulbasaurDex, FLAG_GET_CAUGHT));"),
        ("flow_test", "UnlockGymLeaderDeck(TRAINER_RIVAL_SILPH_BULBASAUR);\n    EXPECT(gSaveBlock1Ptr->unlockedDefaultDecksMask & (1u << 20));\n    EXPECT_EQ(GetUnlockedDefaultDeckIndexForBox(0), 20);"),
    ],
    forbidden=[
        ("tcg", "SyncTcgPokedexDeck("),
        ("tcg", "SyncTcgPokedexDefaultDeck("),
        ("tcg", "TcgPokedex_MarkOwnedCard(deck->cards[i]);"),
        ("tcg", "deckIndex = 30;"),
    ],
)

CHECKLIST = ROOT / "test/tcg/non_regression_checklist.tsv"
if not CHECKLIST.exists():
    errors.append("missing versioned non-regression checklist test/tcg/non_regression_checklist.tsv")
else:
    checklist_ids = []
    for line in CHECKLIST.read_text(encoding="utf-8").splitlines():
        if not line or line.startswith("#"):
            continue
        checklist_ids.append(line.split("\t", 1)[0])
    row_ids = [row[0] for row in rows]
    for row_id in row_ids:
        if row_id not in checklist_ids:
            errors.append(f"checklist file is missing row {row_id}")
    for row_id in checklist_ids:
        if row_id not in row_ids:
            errors.append(f"checklist row {row_id} has no automated check")

print(f"TCG non-regression checklist: {len(rows)} historical bug classes")
for row_id, scope, historical, status, missing in rows:
    print(f"  {status:4} {row_id} [{historical}] {scope}")
    for message in missing:
        print(f"       {message}")
        errors.append(f"{row_id}: {message}")

if errors:
    print("\nErrors:")
    for error in errors:
        print(f"  ERROR {error}")
    sys.exit(1)

print("\nOK: every historical TCG regression class has an automated guard")
