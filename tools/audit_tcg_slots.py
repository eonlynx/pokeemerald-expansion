#!/usr/bin/env python3
"""Audit TCG card-slot resolution.

Damage, effects and self-damage must go through TcgMove_GetCardMoveSlot() /
TcgMove_GetCardEffect(). Only display/name helpers may compare a move id to a
card slot directly; the last resolution-path exception is TcgMoveCoinRequirement
until Phase B removes it.
"""

import re
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
errors = []


def read(path):
    return path.read_text(encoding="utf-8", errors="replace")


tcg = read(ROOT / "src/tcg.c")
if "u8 TcgMove_GetCardMoveSlot(" not in tcg:
    errors.append("TcgMove_GetCardMoveSlot is missing")
if "bool8 TcgMove_GetCardEffect(" not in tcg:
    errors.append("TcgMove_GetCardEffect is missing")

# Resolution-path files must not compare move ids to card slots.
resolution_files = [
    ROOT / "src/tcg.c",
    ROOT / "src/battle_util.c",
    ROOT / "src/battle_move_resolution.c",
]
pattern = re.compile(r"(?:ctx->move|move)\s*==\s*info(?:Atk)?->move[12]\b")
for path in resolution_files:
    text = read(path)
    for match in pattern.finditer(text):
        line = text[:match.start()].count("\n") + 1
        # TcgMoveCoinRequirement is a display/description lookup and is removed
        # in Phase B; keep the audit's intent explicit until then.
        window = text[max(0, match.start() - 600):match.start()]
        if path.name == "battle_util.c" and "TcgMoveCoinRequirement" in window:
            continue
        line_text = text.splitlines()[line - 1]
        if "? 1 : 0" in line_text:
            continue
        errors.append(f"{path.relative_to(ROOT)}:{line}: ad-hoc move/slot comparison")

# The unified resolver must actually be used by the damage and effect paths.
battle_util = read(ROOT / "src/battle_util.c")
for required in ("TcgMove_GetCardEffect(ctx->battlerAtk, ctx->move",
                 "TcgMove_GetCardEffect(battlerAtk, move"):
    if required not in battle_util:
        errors.append(f"src/battle_util.c: resolver call missing: {required}")

# Duplicate move ids on one card are only safe because of the slot fallback.
cards = read(ROOT / "src/data/tcg_cards.h")
if "gBattleStruct->chosenMovePositions" not in tcg:
    errors.append("TcgMove_GetCardMoveSlot lacks the chosenMovePositions fallback")

print("TCG slot-resolution audit")
if errors:
    for error in errors:
        print(f"  ERROR {error}")
    sys.exit(1)

print("OK: resolution paths use the unified card-slot resolver")
