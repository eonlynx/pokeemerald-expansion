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
if "TcgAnim_RestoreBattleLayer();" not in player:
    errors.append("H3.79: attach-then-FIGHT does not use the restore helper")
if "EnsureAbilityPopUpPalette" not in iface:
    errors.append("H3.79: shared popup palette has no single owner")
if "moveInfoSpriteId == MAX_SPRITES\n         && GetSpriteTileStartByTag(TAG_LAST_BALL_WINDOW)" not in iface:
    errors.append("H3.79: ability popup palette can still be freed under a window")
gimmick = read(ROOT / "src/battle_gimmick.c")
if "if (gBattleTypeFlags & BATTLE_TYPE_TCG)\n        return;" not in gimmick:
    errors.append("H3.79: TCG still reserves unused gimmick-indicator palettes")

print("TCG render lifecycle audit (Phase F + H3.69/H3.74/H3.75/H3.76/H3.79)")
if errors:
    for error in errors:
        print(f"  ERROR {error}")
    sys.exit(1)

print("OK: bench/animation contracts and H3.69 indicator/Retreat splits are present")
