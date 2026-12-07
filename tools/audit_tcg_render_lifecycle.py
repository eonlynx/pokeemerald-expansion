#!/usr/bin/env python3
"""Audit the Phase F single bench predicate and animation owner."""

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

if "bool32 TcgBench_IsVisible(u8 side)" not in iface or "TcgBench_IsVisible" not in iface_h:
    errors.append("missing TcgBench_IsVisible predicate")
if iface.count("TcgBench_IsVisible(") < 3:
    errors.append("bench visibility still uses more than one predicate")
if "TcgAnim_Acquire" not in visual_h or "bool32 TcgAnim_Acquire" not in visual:
    errors.append("missing TcgAnim_Acquire")
if "TcgAnim_Release" not in visual_h or "void TcgAnim_Release" not in visual:
    errors.append("missing TcgAnim_Release")

print("TCG render lifecycle audit (Phase F)")
if errors:
    for error in errors:
        print(f"  ERROR {error}")
    sys.exit(1)

print("OK: single bench predicate and animation acquire/release contracts are present")
