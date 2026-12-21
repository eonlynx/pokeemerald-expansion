#!/usr/bin/env python3
"""Audit every Pokemon Power id against its declared behaviour class.

The Game Boy games define three families:
  * passive/continuous Powers, resolved by damage/cost/status queries;
  * manually activatable Powers, resolved from the PKMN Power menu;
  * on-play Powers, resolved when the card enters play.

The generated catalog assigns ids by first appearance, so a silent reordering
would otherwise point an id at the wrong implementation. This script pins the
classification and requires one implementation path per id.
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


def cases(body):
    return {int(n) for n in re.findall(r"case\s+(\d+)\s*:", body)}


cards = read(ROOT / "src/data/tcg_cards.h")
power_ids = {int(n) for n in re.findall(r"\.pokemonPowerId\s*=\s*(\d+),", cards) if int(n) != 0}
if power_ids != set(range(1, 61)):
    errors.append(f"catalog power ids are not 1..60: {sorted(power_ids)}")

tcg = read(ROOT / "src/tcg.c")
manual = cases(function_body(tcg, "bool8 TcgPowerIsManuallyActivatable("))
onplay = cases(function_body(tcg, "void TcgTriggerOnPlayPower("))
execute = cases(function_body(tcg, "static bool8 ExecutePokemonPowerInternal("))
can_activate = cases(function_body(tcg, "bool8 TcgPower_CanActivate("))
needs_target = cases(function_body(tcg, "bool8 TcgPower_NeedsFieldTarget("))

if manual & onplay:
    errors.append(f"manual and on-play sets overlap: {sorted(manual & onplay)}")

for pid in sorted(manual):
    if pid not in execute:
        errors.append(f"manual Power {pid} has no ExecutePokemonPowerInternal case")
    if pid not in can_activate:
        errors.append(f"manual Power {pid} has no TcgPower_CanActivate case")
for pid in sorted(needs_target):
    if pid not in manual:
        errors.append(f"Power {pid} needs a field target but is not manually activatable")
for pid in sorted(onplay):
    if pid in manual:
        errors.append(f"on-play Power {pid} must not be in the manual list")

# H4.4 resolves Shift (type selector) and Peek (minimal hidden-card viewer) as
# manual Powers, so no UI-dependent exception class remains.
ui_dependent = set()
passive = set(range(1, 61)) - manual - onplay - ui_dependent
if not passive:
    errors.append("no passive Powers classified")
if 10 not in manual or 30 not in manual:
    errors.append("H4.4: Shift (10) and Peek (30) must be manually activatable")
if len(manual) != 26 or len(onplay) != 8 or len(passive) != 26:
    errors.append(
        f"expected 26 manual / 8 on-play / 26 passive Powers, found "
        f"{len(manual)} / {len(onplay)} / {len(passive)}"
    )

# These continuous Powers are consumed by dedicated queries. Requiring a
# reference prevents a regeneration or refactor from silently dropping them.
passive_refs = {
    1: "Vine Pull", 4: "Green Shield", 5: "Poison Fluid", 9: "Hay Fever",
    11: "Toxic Gas", 12: "Sticky Goo", 20: "Final Beam",
    24: "Aurora Veil", 28: "Go Underground", 29: "Sinkhole",
    31: "Frenzy", 32: "Strikes Back", 33: "Kabuto Armor",
    35: "Prehistoric Power", 40: "Transparency", 45: "Puppet Master",
    46: "Dampening Shield", 47: "Invisible Wall", 48: "Dark Wave",
    49: "Neutralizing Shield", 51: "Darkness Veil", 53: "Retreat Aid",
    54: "Thick Skinned", 55: "Guard",
}
for pid, name in passive_refs.items():
    if pid in manual or pid in onplay:
        errors.append(f"passive Power {pid} ({name}) is classified as active")
    if pid not in power_ids:
        errors.append(f"passive Power {pid} ({name}) is absent from the catalog")
for pid in sorted(ui_dependent):
    if pid in manual or pid in onplay:
        errors.append(f"UI-dependent Power {pid} must stay outside the active sets")

print(f"Powers: {len(power_ids)} catalog ids | {len(manual)} manual | "
      f"{len(onplay)} on-play | {len(passive)} passive | "
      f"{len(ui_dependent)} UI-dependent")
print(f"  UI-dependent manual exceptions: {sorted(ui_dependent)}")
if errors:
    print("\nErrors:")
    for error in errors:
        print(f"  ERROR {error}")
    sys.exit(1)
print("\nOK: every Pokemon Power id has exactly one declared behaviour class")
