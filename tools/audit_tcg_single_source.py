#!/usr/bin/env python3
"""Audit the Phase D single-source contracts."""

import re
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
errors = []


def read(path):
    return path.read_text(encoding="utf-8", errors="replace")


files = ["src/tcg.c", "src/tcg_field.c", "src/tcg_trainer_cards.c", "src/battle_util.c"]
for rel in files:
    text = read(ROOT / rel)
    if "activeEnergyCount" in text:
        errors.append(f"{rel}: activeEnergyCount mirror still referenced")
    matches = re.findall(r"SetMonData\([^;]*MON_DATA_HP", text)
    allowed = 1 if rel == "src/tcg.c" else 0  # implementation of TcgCard_SetHp
    if len(matches) > allowed:
        errors.append(f"{rel}: {len(matches) - allowed} direct MON_DATA_HP write(s) outside TcgCard_SetHp")

tcg = read(ROOT / "src/tcg.c")
field = read(ROOT / "src/tcg_field.c")
header = read(ROOT / "include/tcg.h")
for name in ("TcgCard_SetHp", "TcgCard_Heal", "TcgCard_Damage"):
    if name not in header or name not in tcg:
        errors.append(f"missing HP contract {name}")
for name in ("TcgField_Project", "TcgField_AssertSlot"):
    if name not in read(ROOT / "include/tcg_field.h") or name not in field:
        errors.append(f"missing field contract {name}")
if "fieldSlot->depth" not in field:
    errors.append("TcgField_CanEvolve does not read the field-slot depth")

# H3.77: turn start must tolerate a side without an Active during the rival's
# opening turn.
turn = read(ROOT / "src/tcg_turn.c")
if "GetMonData(GetBattlerMon(battler), MON_DATA_SPECIES) != SPECIES_NONE" not in turn:
    errors.append("H3.77: TcgTurn_Begin does not skip battlers without an Active")

print("TCG single-source audit (Phase D + H3.77)")
if errors:
    for error in errors:
        print(f"  ERROR {error}")
    sys.exit(1)

print("OK: field/HP/energy single-source contracts are present")
