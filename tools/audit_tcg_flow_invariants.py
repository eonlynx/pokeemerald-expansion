#!/usr/bin/env python3
"""Audit the H3.61-H3.68 flow/rule/UX invariants."""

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

# H3.68 unused-energy prompt.
if "Energy unused! Attach" not in player or "TcgPlayer_ShowEnergyFightPrompt" not in player:
    errors.append("H3.68: FIGHT does not prompt for unused Energy")

print("TCG flow/rule/UX invariant audit (H3.61-H3.68)")
if errors:
    for error in errors:
        print(f"  ERROR {error}")
    sys.exit(1)

print("OK: H3.61-H3.68 invariants are present")
