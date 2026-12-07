#!/usr/bin/env python3
"""Run the complete TCG static-audit and deck-validation suite."""

import subprocess
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
TOOLS = ROOT / "tools"

scripts = sorted(TOOLS.glob("audit_*.py"))
scripts.append(TOOLS / "validate_all_decks.py")

failed = []
for script in scripts:
    print(f"\n=== {script.name} ===")
    result = subprocess.run(
        [sys.executable, str(script)],
        cwd=ROOT,
        text=True,
        encoding="utf-8",
        errors="replace",
    )
    if result.returncode != 0:
        failed.append(script.name)

print("\n=== TCG audit summary ===")
for script in scripts:
    status = "FAIL" if script.name in failed else "PASS"
    print(f"  {status:4} {script.name}")

if failed:
    print(f"\nFAILED: {', '.join(failed)}")
    sys.exit(1)

print(f"\nPASS: {len(scripts)} TCG audit/validation scripts")
