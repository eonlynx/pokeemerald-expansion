#!/usr/bin/env python3
"""Audit the declared phase of every TCG move effect.

The Recover/Leech Seed class of bugs came from side effects running inside the
damage roll instead of the post-animation canceler. This script makes the phase
explicit and prevents an effect from silently moving to the wrong switch.
"""

import re
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
errors = []


def read(path):
    return path.read_text(encoding="utf-8", errors="replace")


def function_body(text, signature):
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


battle_util = read(ROOT / "src/battle_util.c")
post_body = function_body(battle_util, "void TcgMove_ApplyPostAnimationEffect(")
damage_body = function_body(battle_util, "s32 ApplyModifiersAfterDmgRoll(")
health_body = function_body(read(ROOT / "src/battle_move_resolution.c"), "CancelerHealthBarUpdate(")
canuse_body = function_body(read(ROOT / "src/tcg.c"), "bool8 TcgMove_CanUse(")

post = set(re.findall(r"case (EFFECT_TCG_[A-Z0-9_]+):", post_body))
damage = set(re.findall(r"case (EFFECT_TCG_[A-Z0-9_]+):", damage_body))
canuse = set(re.findall(r"case (EFFECT_TCG_[A-Z0-9_]+):", canuse_body))
cards_text = read(ROOT / "src/data/tcg_cards.h")
used = set(re.findall(r"\.move[12]Effect\s*=\s*(EFFECT_TCG_[A-Z0-9_]+)", cards_text))
enum_ids = set(re.findall(r"^\s*(EFFECT_TCG_[A-Z0-9_]+)\s*,", read(ROOT / "include/constants/battle_move_effects.h"), re.M))

# TCG-to-TCG synonyms are resolved before classification.
alias = {m.group(1): m.group(2) for m in re.finditer(
    r"^#define\s+(EFFECT_TCG_[A-Z0-9_]+)\s+(\S+)",
    read(ROOT / "include/tcg.h"), re.M)}


def resolve(effect):
    seen = set()
    while effect in alias and effect not in seen:
        seen.add(effect)
        effect = alias[effect]
    return effect


post = {resolve(e) for e in post}
damage = {resolve(e) for e in damage}
canuse = {resolve(e) for e in canuse}
used = {resolve(e) for e in used}

overlap = post & damage
if overlap:
    errors.append(f"effects declared in both damage and post-animation phases: {sorted(overlap)}")

# H3.81: Bench damage/field-swap effects must not mutate the Benched party or
# resolve faints inside the damage roll. They run in the post-animation phase
# so the normal faint/turn handshake owns the result.
for effect in ("EFFECT_TCG_BENCH_SNIPER", "EFFECT_TCG_FORCE_SWITCH"):
    resolved = resolve(effect)
    if resolved not in post:
        errors.append(f"{effect} must run in the post-animation phase")
    if resolved in damage:
        errors.append(f"{effect} still runs inside the damage roll")
if "Tcg_ResolveFaints" in damage_body:
    errors.append("the damage roll must not resolve faints")
bench_body = function_body(battle_util, "static void TcgApplyBenchSniper(")
if not bench_body:
    errors.append("TcgApplyBenchSniper is missing")
else:
    if "Tcg_ResolveFaints" in bench_body:
        errors.append("TcgApplyBenchSniper must not resolve faints itself")
    if "TcgBenchSniper_IsConfirmed" not in bench_body or "TcgBenchSniper_GetTarget" not in bench_body:
        errors.append("TcgApplyBenchSniper must use the pre-attack confirmed Bench target")
    if "TcgBenchSniper_Apply" not in bench_body:
        errors.append("TcgApplyBenchSniper does not apply the selected Bench target")
    if "TcgEffect_ShowNoEffect" not in bench_body:
        errors.append("TcgApplyBenchSniper does not close cleanly with no legal target")

# H3.94: the player target is chosen in FIGHT, before the move line/animation.
controller = read(ROOT / "src/battle_controller_player.c")
choose_body = function_body(controller, "void HandleInputChooseMove(")
if "TcgPlayer_StartBenchSniperSelection" not in choose_body:
    errors.append("HandleInputChooseMove does not open the Bench selector before the attack")
if choose_body.find("TcgPlayer_StartBenchSniperSelection") > choose_body.find("TcgPlayer_EmitSelectedMove(battler);"):
    errors.append("HandleInputChooseMove emits the move before the Bench selector")
selector_body = function_body(controller, "static void Task_HandleFieldSelection(enum BattlerId battler)\n")
if "TcgBenchSniper_SetTarget" not in selector_body or "TcgPlayer_EmitSelectedMove" not in selector_body:
    errors.append("the Bench selector must confirm the target and then emit the move")
if "PlayerHandleChooseMove(battler);" not in selector_body:
    errors.append("the Bench selector must allow B to cancel back to FIGHT")

# H3.94 Group B: Bench-only attacks must not play an Active-only animation.
resolution = read(ROOT / "src/battle_move_resolution.c")
anim_body = function_body(resolution, "static enum CancelerResult CancelerMoveAnimation(")
if "EFFECT_TCG_BENCH_SNIPER" not in anim_body or "tcgDamage == 0" not in anim_body:
    errors.append("CancelerMoveAnimation does not skip the Active animation for Bench-only attacks")

# H3.94: the Active visibility guarantee runs at animation completion.
controllers = read(ROOT / "src/battle_controllers.c")
do_anim = function_body(controllers, "static void Controller_DoMoveAnimation(")
if "TcgAnim_EnsureActiveVisible" not in do_anim:
    errors.append("Controller_DoMoveAnimation does not restore Active visibility at completion")

for effect in sorted(used):
    if effect not in post and effect not in damage:
        errors.append(f"card effect {effect} has no phase handler")

if "TcgEffect_FlushMessages()" not in post_body:
    errors.append("TcgMove_ApplyPostAnimationEffect does not flush deferred messages")
if "dmgUpdate == 0" not in health_body:
    errors.append("CancelerHealthBarUpdate does not skip zero-damage updates")

# Effects that are only legal in the precondition switch must not appear in
# card data (they would be selectable but do nothing).
canuse_only = canuse - post - damage
for effect in sorted(canuse_only & used):
    errors.append(f"{effect} is CanUse-only but is used by a card")

print(f"TCG effects: {len(enum_ids)} enum / {len(used)} used by cards")
print(f"  damage roll: {len(damage)}")
print(f"  post-animation: {len(post)}")
print(f"  can-use only: {len(canuse_only)}")
for effect in sorted(canuse_only):
    print(f"    {effect}")

if errors:
    print("\nErrors:")
    for error in errors:
        print(f"  ERROR {error}")
    sys.exit(1)

print("\nOK: every TCG effect has exactly one declared phase")
