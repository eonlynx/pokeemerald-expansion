#!/usr/bin/env python3
"""Audit the H3.90 hygiene pass: no dead TCG helpers or orphaned state."""

import re
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
errors = []


def read(path):
    return path.read_text(encoding="utf-8", errors="replace")


tcg_sources = sorted((ROOT / "src").glob("tcg*.c"))
tcg_sources += [
    ROOT / "src/battle_controller_player.c",
    ROOT / "src/battle_controller_opponent.c",
    ROOT / "src/battle_interface.c",
    ROOT / "src/battle_gimmick.c",
]
texts = {path: read(path) for path in tcg_sources if path.exists()}
all_text = "\n".join(texts.values())
all_text += "\n" + "\n".join(read(path) for path in (ROOT / "include").glob("*.h"))

# Static Tcg helpers must have a caller besides their own definition.
definition = re.compile(r"^static\s+(?:[\w\*]+\s+)+(\w+)\s*\([^;]*\)\s*$", re.M)
for path, text in texts.items():
    for match in definition.finditer(text):
        name = match.group(1)
        if not name.startswith("Tcg"):
            continue
        if len(re.findall(r"\b" + re.escape(name) + r"\b", all_text)) <= 1:
            errors.append(f"dead static helper {path.name}: {name}")

# Exported Tcg helpers must be used somewhere as well.
exported = re.compile(r"^(?!static)(?:[\w\*]+\s+)+(Tcg\w+)\s*\([^;]*\)\s*$", re.M)
for path, text in texts.items():
    for match in exported.finditer(text):
        name = match.group(1)
        if len(re.findall(r"\b" + re.escape(name) + r"\b", all_text)) <= 1:
            errors.append(f"dead exported helper {path.name}: {name}")

# State flags that were written but never read are failed-attempt residue.
for orphan in ("pendingPromotionSlot",):
    if orphan in all_text:
        errors.append(f"orphaned state flag still present: {orphan}")

# Diagnostic traces must go through TCG_LOG (compiled out at TCG_DEBUG_LOGS=0).
for path, text in texts.items():
    if "[TCG-PROMO]" in text and "TCG_LOG(" not in text:
        errors.append(f"unconditional TCG-PROMO trace in {path.name}")

print("TCG dead-code/hygiene audit (H3.90)")
if errors:
    for error in errors:
        print(f"  ERROR {error}")
    sys.exit(1)

print("OK: no dead TCG helpers or orphaned promotion state")
