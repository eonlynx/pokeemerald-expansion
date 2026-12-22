#!/usr/bin/env python3
"""Audit the Phase F/H3.69 render lifecycle contracts."""

import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
errors = []


def read(path):
    return path.read_text(encoding="utf-8", errors="replace")


iface = read(ROOT / "src/battle_interface.c")
iface_h = read(ROOT / "include/battle_interface.h")
visual = read(ROOT / "src/tcg_visual.c")
visual_h = read(ROOT / "include/tcg_visual.h")
gimmick = read(ROOT / "src/battle_gimmick.c")
player = read(ROOT / "src/battle_controller_player.c")
msg = read(ROOT / "src/tcg_message.c")
msg_h = read(ROOT / "include/tcg_message.h")
bench_ui = read(ROOT / "src/tcg_bench_ui.c")
bench_ui_h = read(ROOT / "include/tcg_bench_ui.h")
anim = read(ROOT / "src/battle_anim.c")
anim_h = read(ROOT / "include/battle_anim.h")
gfx = read(ROOT / "src/battle_gfx_sfx_util.c")
controllers = read(ROOT / "src/battle_controllers.c")
card_icons = read(ROOT / "src/tcg_card_icons.c")

if "bool32 TcgBench_IsVisible(u8 side)" not in iface or "TcgBench_IsVisible" not in iface_h:
    errors.append("missing TcgBench_IsVisible predicate")
if iface.count("TcgBench_IsVisible(") < 3:
    errors.append("bench visibility still uses more than one predicate")
if "TcgAnim_Acquire" not in visual_h or "bool32 TcgAnim_Acquire" not in visual:
    errors.append("missing TcgAnim_Acquire")
if "TcgAnim_Release" not in visual_h or "void TcgAnim_Release" not in visual:
    errors.append("missing TcgAnim_Release")

# H3.69: both vanilla party-ball indicators must be hidden in TCG battles.
if "gBattleTypeFlags & BATTLE_TYPE_TCG" not in gimmick:
    errors.append("H3.69: UpdateIndicatorVisibilityAndType/CreateIndicatorSprite has no TCG guard")
if gimmick.count("BATTLE_TYPE_TCG") < 2:
    errors.append("H3.69: the indicator is not hidden both at creation and on refresh")
if "invisible = (gBattleTypeFlags & BATTLE_TYPE_TCG) ? TRUE : FALSE" not in gimmick:
    errors.append("H3.69: CreateIndicatorSprite does not start hidden in TCG")

# H3.69: Retreat must split the return half from the send-out half.
for name in ("TcgBattlerVisual_HoldSwitchAfterReturn",
             "TcgBattlerVisual_ReleaseSwitch",
             "TcgBattlerVisual_IsSwitchHeld"):
    if name not in visual_h or name not in visual:
        errors.append(f"H3.69: missing switch-hold contract {name}")
if "sTcgSwitchHoldMask" not in visual or "sTcgSwitchSentMask" not in visual:
    errors.append("H3.69: smoke task does not track hold/sent masks")
if "sTcgSwitchHoldMask & (1u << side)" not in visual:
    errors.append("H3.69: return half does not wait for the caller's release")
if "TcgBattlerVisual_HoldSwitchAfterReturn(B_SIDE_PLAYER)" not in player:
    errors.append("H3.69: player Retreat does not hold the switch after the return half")
if "Task_TcgPlayerRetreatPresentation" not in player:
    errors.append("H3.69: missing player Retreat presentation task")
if "TcgBattlerVisual_ReleaseSwitch(B_SIDE_PLAYER)" not in player:
    errors.append("H3.69: player Retreat never releases the send-out")
if "TcgUi_ShowMessageEx(B_WIN_MSG, go, 60);" in player:
    errors.append("H3.69: Retreat still queues the send-out line before the release")

# H3.74: bench must wait for the vanilla party-status trays to finish.
if "PartyStatusSummary_IsActive" not in iface:
    errors.append("H3.74: missing PartyStatusSummary activity predicate")
if "PartyStatusSummary_IsActive())" not in iface:
    errors.append("H3.74: TcgBench_IsVisible ignores the party-status trays")
if "!PartyStatusSummary_IsActive()" not in iface:
    errors.append("H3.74: hide-task completion does not re-evaluate bench visibility")

# H3.75/H3.76: attach-then-FIGHT restores the BG layer after the animation, and
# the rival-first opening retires both trays.
controllers = read(ROOT / "src/battle_controllers.c")
if "if (TcgAnim_IsBusy() || !IsBattleAnimScriptIdle())" not in player:
    errors.append("H3.75: attach-then-FIGHT does not wait for the animation")
if "TcgAnim_RestoreBattleVisuals();" not in player:
    errors.append("H3.75: attach-then-FIGHT does not restore the battle layer")
if "BtlController_HideAllPartyStatusSummaries" not in controllers:
    errors.append("H3.76: missing both-sides party-tray hide helper")

# H3.79: one owner for the interactive battle layer and the shared popup palette.
if "void TcgAnim_RestoreBattleLayer(void)" not in visual or "TcgAnim_RestoreBattleLayer" not in visual_h:
    errors.append("H3.79: missing TcgAnim_RestoreBattleLayer contract")
if "TcgAnim_RestoreBattleLayerForAnimation(" not in player:
    errors.append("H3.79/H4.7: attach-then-FIGHT does not use the restore helper")
if "TcgAnim_ChangesBackground(animationId)" not in visual:
    errors.append("H4.7: background restore helper lost its animation whitelist")
if "TcgUi_ClearWindowWithBattleFill(B_WIN_MSG);" not in visual:
    errors.append("H4.7: background restore does not rebuild the B_WIN_MSG window")
if "BattlePutTextOnWindow(sTcgPrintedText, windowId | B_WIN_COPYTOVRAM);" not in read(ROOT / "src/tcg_message.c"):
    errors.append("H4.7: TcgMessage_Print still fills/copies the window twice")
if "EnsureAbilityPopUpPalette" not in iface:
    errors.append("H3.79: shared popup palette has no single owner")
if "moveInfoSpriteId == MAX_SPRITES\n         && GetSpriteTileStartByTag(TAG_LAST_BALL_WINDOW)" not in iface:
    errors.append("H3.79: ability popup palette can still be freed under a window")
gimmick = read(ROOT / "src/battle_gimmick.c")
if "if (gBattleTypeFlags & BATTLE_TYPE_TCG)\n        return;" not in gimmick:
    errors.append("H3.79: TCG still reserves unused gimmick-indicator palettes")

# H3.83: the rival retreat uses the same two-half hold/release as the player.
opp = read(ROOT / "src/battle_controller_opponent.c")
if "TcgBattlerVisual_HoldSwitchAfterReturn(B_SIDE_OPPONENT)" not in opp:
    errors.append("H3.83: rival Retreat does not hold the switch after the return half")
if "TcgBattlerVisual_ReleaseSwitch(B_SIDE_OPPONENT)" not in opp:
    errors.append("H3.83: rival Retreat never releases the send-out")
if "sTcgOpponentRetreatSentOut" not in opp or "case 7:" not in opp or "case 8:" not in opp:
    errors.append("H3.83: rival Retreat has no two-line presentation state")

# H3.84: every animation exit restores the Active sprite's idle transform.
if "TcgRestoreActiveSprite" not in visual:
    errors.append("H3.84: missing universal Active-sprite restore helper")
if "ResetSpriteRotScale(spriteId)" not in visual:
    errors.append("H3.84: Active restore does not reset the affine matrix/scale")
if "TcgRestoreActiveSprite(b)" not in visual:
    errors.append("H3.84: TcgAnim_RestoreBattleVisuals does not restore every battler")

# H3.86: the whole healthbox/bench OAM group stays behind BG0.
if "void TcgBattle_EnsureHealthboxPriority(void)" not in iface or "TcgBattle_EnsureHealthboxPriority" not in iface_h:
    errors.append("H3.86: missing TcgBattle_EnsureHealthboxPriority owner")
if "TcgBattle_EnsureHealthboxPriority();" not in iface:
    errors.append("H3.86: healthbox priority is not reasserted on restore")
if "TcgBattle_EnsureHealthboxPriority();" not in visual:
    errors.append("H3.86: TcgAnim_RestoreBattleVisuals does not reassert box priority")
scripts = read(ROOT / "src/battle_script_commands.c")
if "TcgBattle_EnsureHealthboxPriority();" not in scripts:
    errors.append("H3.86: opening a battle window does not push the boxes behind BG0")
visible_body = iface[iface.find("void SetHealthboxSpriteVisible"):]
visible_body = visible_body[:visible_body.find("\n}")]
if "TcgBattle_EnsureHealthboxPriority();" not in visible_body:
    errors.append("H3.86: SetHealthboxSpriteVisible does not reassert group priority")

# H3.91: the HAND view supports TCG_HAND_MAX cards. Every per-slot or
# per-window table must cover all hand slots/windows, never a hardcoded 6.
party = read(ROOT / "src/party_menu.c")
party_data = read(ROOT / "src/data/party_menu.h")
if "static EWRAM_DATA u8 sTcgTrainerIconSpriteIds[TCG_HAND_WINDOW_COUNT];" not in party:
    errors.append("H3.91: trainer-icon sprite table is not sized for every hand window")
if "for (i = 0; i < TCG_HAND_WINDOW_COUNT; i++)" not in party:
    errors.append("H3.91: trainer-icon tracking still clears only PARTY_SIZE entries")
if "static EWRAM_DATA struct Pokemon sTcgHandMons[TCG_HAND_MAX];" not in party:
    errors.append("H3.91: hand projection is not sized to TCG_HAND_MAX")
if "Alloc(sizeof(struct PartyMenuBox[TCG_HAND_MAX]))" not in party:
    errors.append("H3.91: party menu boxes are not sized to TCG_HAND_MAX")
if "return sViewingTcgHand ? TCG_HAND_MAX : PARTY_SIZE;" not in party:
    errors.append("H3.91: hand slot count is not TCG_HAND_MAX")
if "sTcgHandPartyMenuWindowTemplate[]" not in party_data:
    errors.append("H3.91: hand window template is missing")
if "TCG_HAND_MAX + 1" not in party:
    errors.append("H3.91: hand windows do not cover the message window")
if "#define TCG_HAND_WINDOW_COUNT (TCG_HAND_MAX + 1)" not in party:
    errors.append("H3.91: hand window count alias is missing")

# Phase 1 (H4.1): sprite/palette/priority/arrow/animation closure guards.
reset_body = visual[visual.find("void TcgAnim_Reset(void)"):]
reset_body = reset_body[:reset_body.find("\n}")]
if "TcgRestoreAllActiveSprites();" not in reset_body:
    errors.append("H4.1: TcgAnim_Reset does not restore every Active sprite")
if "TcgUi_RestoreBattlePalettes();" not in reset_body:
    errors.append("H4.1: TcgAnim_Reset does not restore the battle palettes")
if "sTcgAnimOwned = FALSE;" not in reset_body:
    errors.append("H4.1: TcgAnim_Reset does not release the animation owner")
restore_body = visual[visual.find("void TcgAnim_RestoreBattleVisuals(void)"):]
restore_body = restore_body[:restore_body.find("\n}")]
if "if (gMain.callback2 != BattleMainCB2)" in restore_body:
    errors.append("H4.1: TcgAnim_RestoreBattleVisuals still skips callback transitions")
if "TcgRestoreAllActiveSprites();" not in restore_body or "TcgUi_RestoreBattlePalettes();" not in restore_body:
    errors.append("H4.1: TcgAnim_RestoreBattleVisuals does not normalize sprites/palettes")
if "static EWRAM_DATA bool8 sTcgAnimOwned;" not in visual:
    errors.append("H4.1: animation owner flag is not independent from the queue count")
if "sTcgAnimOwned || sTcgAnimCount != 0" not in visual:
    errors.append("H4.1: TcgAnim_Acquire still overloads sTcgAnimCount")
if "if (sTcgAnimCount >= TCG_ANIM_QUEUE_SIZE)\n        return FALSE;" not in visual:
    errors.append("H4.1: queue overflow still silently drops the oldest request")
if "TcgAnim_ResetForTimeout" not in visual or "BattleAnim_AbortAll();" not in visual:
    errors.append("H4.1: timeout reset does not abort temporary animation assets")
abort_body = anim[anim.find("void BattleAnim_AbortAll(void)"):]
abort_body = abort_body[:abort_body.find("\n}")]
for marker in ("FreeSpriteTilesByTag(tag);", "UnloadAllSpritePalettes();",
               "gAnimVisualTaskCount = 0;", "gAnimSoundTaskCount = 0;",
               "BattleAnim_ResetAll();"):
    if marker not in abort_body:
        errors.append(f"H4.1: BattleAnim_AbortAll misses {marker}")
if "void BattleAnim_AbortAll(void);" not in anim_h:
    errors.append("H4.1: BattleAnim_AbortAll is not declared")
if "void TcgUi_RestoreBattlePalettes(void);" not in msg_h or "void TcgUi_RestoreBattlePalettes(void)" not in msg:
    errors.append("H4.1: central battle-palette restore helper is missing")
palette_body = msg[msg.find("void TcgUi_RestoreBattlePalettes(void)"):]
palette_body = palette_body[:palette_body.find("\n}")]
for palette_id in ("BG_PLTT_ID(0)", "BG_PLTT_ID(1)", "BG_PLTT_ID(5)"):
    if palette_id not in palette_body:
        errors.append(f"H4.1: central palette restore misses {palette_id}")
for fn_name in ("TcgUi_ClearWindowWithBattleFill", "TcgMessage_ResetInternal"):
    body = msg[msg.find("void " + fn_name + "("):]
    if body.find("\n{") < 0:
        body = msg[msg.find("static void " + fn_name + "("):]
    body = body[:body.find("\n}")]
    if "TcgUi_RestoreBattlePalettes();" not in body:
        errors.append(f"H4.1: {fn_name} does not restore the battle palettes")
if "void TcgMessage_ResetForBattleEnd(void)" not in msg_h or "void TcgMessage_ResetForBattleEnd(void)" not in msg:
    errors.append("H4.5: missing palette-free battle-end message reset")
if "TcgStatus_ClearPendingIcons();\n        sTcgUiSuspended = FALSE;" not in msg:
    errors.append("H4.5: battle-end message reset still restores battle palettes")
if "TcgUi_RestoreBattlePalettes();" not in visual:
    errors.append("H4.1: animation restore paths do not restore the battle palettes")
if "TcgBenchUi_SetPriority" not in bench_ui_h or "void TcgBenchUi_SetPriority(u8 priority)" not in bench_ui:
    errors.append("H4.1: Bench arrow has no owned OAM priority setter")
if "TcgBenchUi_SetPriority(priority);" not in iface:
    errors.append("H4.1: healthbox/Bench priority owner misses TcgBenchUi_SetPriority")
if "static void TcgBench_ApplyGroupPriority(u8 priority)" not in iface:
    errors.append("H4.5: Bench group has no single OAM layer owner")
for marker in ("TCG_BENCH_SUBPRIO_ARROW", "TCG_BENCH_SUBPRIO_HP",
               "TCG_BENCH_SUBPRIO_ICON", "TCG_BENCH_SUBPRIO_FRAME"):
    if marker not in bench_ui_h:
        errors.append(f"H4.5: missing fixed Bench layer {marker}")
if "gSprites[hpId].subpriority = TCG_BENCH_SUBPRIO_HP;" not in iface:
    errors.append("H4.5: Bench HP does not use its owned front layer")
if "gSprites[iconId].subpriority = TCG_BENCH_SUBPRIO_ICON;" not in iface:
    errors.append("H4.5: Bench icon does not use its owned layer")
if "gSprites[leftId].subpriority = TCG_BENCH_SUBPRIO_FRAME;" not in iface:
    errors.append("H4.5: Bench frame does not use its owned back layer")
if "gSprites[sTcgBenchArrowSpriteId].subpriority = TCG_BENCH_SUBPRIO_ARROW;" not in bench_ui:
    errors.append("H4.5: Bench arrow does not use the front subpriority")
if "TcgBench_ApplyGroupPriority(1);" not in iface:
    errors.append("H4.5: RestoreGroupPriority does not apply canonical priority 1")
if "DestroySprite(&gSprites[sTcgBenchArrowSpriteId]);\n    sTcgBenchArrowSpriteId = MAX_SPRITES;" not in bench_ui:
    errors.append("H4.5: TcgBenchUi_Reset can leave a stale arrow sprite id")
if "static const u8 sTcgBenchArrowGfx[0x40]" not in bench_ui or "BG_CHAR_ADDR(0)" in bench_ui:
    errors.append("H4.1: arrow graphics still clone live BG0 VRAM instead of a static asset")
if "if (LoadSpritePalette(&palette) == 0xFF)" not in bench_ui:
    errors.append("H4.1: arrow palette load failure is not checked")
if "if (palNum == 0xFF)" not in iface or "gSprites[iconId].oam.paletteNum = palNum;" not in iface:
    errors.append("H4.1: UpdateTcgBenchIcon can still bind palette 0xFF")
if "gSprites[iconId].oam.paletteNum =\n            IndexOfSpritePaletteTag" in iface:
    errors.append("H4.1: UpdateTcgBenchIcon still assigns IndexOfSpritePaletteTag directly")
if "IndexOfSpritePaletteTag(POKE_ICON_BASE_PAL_TAG + gSpeciesInfo[species].iconPalIndex) == 0xFF" not in card_icons:
    errors.append("H4.1: TcgCardIcon_CreateSprite can still create a Pokemon icon without a palette")
if "healthboxLeftSpriteId >= MAX_SPRITES || !gSprites[healthboxLeftSpriteId].inUse" not in iface:
    errors.append("H4.1: UpdateOamPriorityInAllHealthboxes still indexes unchecked healthbox ids")
if "healthboxLeftSpriteId >= MAX_SPRITES || !gSprites[healthboxLeftSpriteId].inUse" not in iface[iface.find("TryToggleHealboxVisibility"):iface.find("UpdateOamPriorityInAllHealthboxes")]:
    errors.append("H4.1: TryToggleHealboxVisibility still indexes unchecked healthbox ids")

# H4.5 follow-up: Bench HP labels must use the same unchanged-text cache as
# healthbox nicknames so repeated animation refreshes cannot clear pixels.
if "struct TcgBenchHpTextCache" not in iface:
    errors.append("H4.5: missing Bench HP text cache")
if "cache->tileNum == tileNum" not in iface or "StringCompare(cache->text, text) == 0" not in iface:
    errors.append("H4.5: DrawTcgBenchHp does not skip unchanged sprite/tile/text redraws")
if "TcgBenchHpTextCache_Reset();" not in iface:
    errors.append("H4.5: Bench HP cache is not reset at battle boundaries")
hp_hide = iface[iface.find("static void HideTcgBenchHp"):]
hp_hide = hp_hide[:hp_hide.find("\n}")]
if "sTcgBenchHpTextCache[side][slot - 1].valid = FALSE;" not in hp_hide:
    errors.append("H4.5: HideTcgBenchHp leaves a stale cache entry")
destroy_body = iface[iface.find("static void DestroyTcgBenchHpSprite"):]
destroy_body = destroy_body[:destroy_body.find("\n}")]
if "sTcgBenchHpTextCache[side][slot - 1].valid = FALSE;" not in destroy_body:
    errors.append("H4.5: DestroyTcgBenchHpSprite leaves a stale cache entry")

# H4.5 follow-up: Bench HP labels follow the single Bench group priority and
# Bench target blink hides/restores the icon together with the HP label.
if "gSprites[spriteId].oam.priority = TcgBench_GetEffectivePriority();" not in iface:
    errors.append("H4.5: Bench HP label does not follow the Bench group priority")
if "priority = gSprites[frameId].oam.priority;" not in iface:
    errors.append("H4.5: Bench group refresh does not follow the live frame priority")
if "UpdateTcgBenchIcon(side, slot, mon, leftId, !blinkTarget);" not in iface:
    errors.append("H4.5: Bench target blink does not hide the icon with the HP label")
if "bool8 blinkTarget = gTcgBattleState.fieldTargetBlinkState" not in iface:
    errors.append("H4.5: missing shared Bench icon/HP blink predicate")

# H4.5 follow-up: the active healthbox card number uses the same cache so
# repeated HEALTHBOX_LEVEL/ALL refreshes do not clear and reprint it.
if "struct TcgHealthboxCardCache" not in iface:
    errors.append("H4.5: missing active healthbox card-number cache")
if "cache->tileNum == tileNum" not in iface or "StringCompare(cache->text, text) == 0" not in iface:
    errors.append("H4.5: UpdateLvlInHealthbox does not skip unchanged card-number redraws")
if iface.count("TcgHealthboxCardCache_Reset();") < 3:
    errors.append("H4.5: card-number cache is not reset at battle/healthbox boundaries")

# H4.5 follow-up: leaving the move list for a Power/menu return must hide the
# Move Info hint safely and clear move-selection presentation state.
if "void TcgPlayer_HideMoveSelectionUi(void)" not in player:
    errors.append("H4.5: missing move-selection UI hide helper")
if "TryToHideMoveInfoWindow();" not in player:
    errors.append("H4.5: move-selection UI hide helper does not hide Move Info")
if "gBattleStruct == NULL\n     || gBattleStruct->moveInfoSpriteId >= MAX_SPRITES" not in iface:
    errors.append("H4.5: TryToHideMoveInfoWindow indexes a missing/sentinel move-info sprite")
if "if (spriteId == MAX_SPRITES)\n            return;" not in iface:
    errors.append("H4.5: TryToAddMoveInfoWindow indexes a failed sprite creation")

# H4.5 follow-up: direct engine prints strip page-wait controls and the shared
# printer wait has a bounded TCG escape before completing the controller.
msg_print = msg[msg.find("void TcgMessage_Print("):]
msg_print = msg_print[:msg_print.find("\n}")]
if "CHAR_PROMPT_CLEAR" not in msg_print or "CHAR_PROMPT_SCROLL" not in msg_print:
    errors.append("H4.5: TcgMessage_Print does not strip trailing prompt controls")
if "BattlePutTextOnWindow(sTcgPrintedText" not in msg_print:
    errors.append("H4.5: TcgMessage_Print does not print the sanitized copy")
if "TCG_STRING_WAIT_TIMEOUT_FRAMES" not in controllers:
    errors.append("H4.5: missing bounded TCG string-wait watchdog")
wait_body = controllers[controllers.find("void Controller_WaitForString"):]
wait_body = wait_body[:wait_body.find("\n}")]
if "DeactivateTextPrinterOnWindow(B_WIN_MSG);" not in wait_body:
    errors.append("H4.5: string-wait timeout does not release the stuck printer")
if "BtlController_Complete(battler);" not in wait_body:
    errors.append("H4.5: string-wait timeout does not complete the controller")

# H4.5 follow-up: resetting an animation cancels its completion driver, guards
# lost task creation, and has a bounded move-animation controller escape.
if "void BattleAnim_CancelCompletionTasks(void)" not in gfx or "BattleAnim_CancelCompletionTasks" not in anim_h:
    errors.append("H4.5: missing animation completion-task cancellation helper")
reset_anim = anim[anim.find("void BattleAnim_ResetAll(void)"):]
reset_anim = reset_anim[:reset_anim.find("\n}")]
if "BattleAnim_CancelCompletionTasks();" not in reset_anim:
    errors.append("H4.5: BattleAnim_ResetAll leaves stale completion tasks")
if "gAnimScriptCallback = Nop;" not in reset_anim:
    errors.append("H4.5: BattleAnim_ResetAll leaves the old script callback active")
special = gfx[gfx.find("void InitAndLaunchSpecialAnimation"):]
special = special[:special.find("\n}")]
if "taskId >= NUM_TASKS" not in special or "specialAnimActive = 0;" not in special:
    errors.append("H4.5: InitAndLaunchSpecialAnimation does not fail open when task table is full")
for task_name in ("Task_ClearBitWhenBattleTableAnimDone", "Task_ClearBitWhenSpecialAnimDone"):
    body = gfx[gfx.find("static void " + task_name + "(u8 taskId)\n{"):]
    body = body[:body.find("\n}")]
    if "if (gAnimScriptActive)\n        gAnimScriptCallback();" not in body:
        errors.append(f"H4.5: {task_name} still drives an inactive/NULL script")
if "TCG_MOVE_ANIM_TIMEOUT_FRAMES" not in controllers or "BattleAnim_AbortAll();" not in controllers:
    errors.append("H4.5: missing bounded TCG move-animation watchdog")

print("TCG render lifecycle audit (Phase F + H3.69/H3.74/H3.75/H3.76/H3.79/H3.83/H3.84/H3.86/H3.91 + H4.1 + H4.5)")
if errors:
    for error in errors:
        print(f"  ERROR {error}")
    sys.exit(1)

print("OK: bench/animation contracts and H3.69 indicator/Retreat splits are present")
