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
player = read(ROOT / "src/battle_controller_player.c")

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

print("TCG turn/message ownership audit (Phase E)")
if errors:
    for error in errors:
        print(f"  ERROR {error}")
    sys.exit(1)

print("OK: turn ownership and owner-tagged message contracts are present")
