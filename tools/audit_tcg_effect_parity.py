#!/usr/bin/env python3
"""Compare generated attack effects with the poketcg2-en descriptions.

The card generator is heuristic, so this audit is the safety net: it reads the
authoritative ASM text through tools/tcg_asm_parser.py and checks the clear
single-effect families that have a dedicated handler. Multi-target or combined
effects that the current enum cannot express are reported, not failed, so they
stay visible in the audit output.
"""

import os
import re
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
sys.path.insert(0, str(ROOT / "tools"))
os.chdir(ROOT)

import tcg_asm_parser

errors = []
reports = []

texts = tcg_asm_parser.load_texts()
cards = tcg_asm_parser.parse_cards(texts)
generated_text = (ROOT / "src/data/tcg_cards.h").read_text(encoding="utf-8")
strings = {m.group(1): m.group(2) for m in re.finditer(
    r'static const u8 (sCard[A-Za-z0-9_]+)\[\] = _\("((?:\\.|[^"\\])*)"\);', generated_text)}

generated = {}
for m in re.finditer(r"\n    \[(\d+)\] = \{\n(.*?)\n    \},", generated_text, re.S):
    cid = int(m.group(1))
    body = m.group(2)

    def field(name):
        found = re.search(r"\.%s\s*=\s*([^,\n]+)," % name, body)
        return found.group(1).strip() if found else None

    moves = {}
    for slot in (1, 2):
        name_ref = field("move%dName" % slot)
        effect = field("move%dEffect" % slot)
        damage = field("move%dDamage" % slot)
        if name_ref and effect:
            moves[strings.get(name_ref, name_ref)] = (effect, int(damage or 0))
    generated[cid] = moves

for index, card in enumerate(cards):
    cid = index + 1
    moves = generated.get(cid, {})
    for attack in card["attacks"]:
        name = texts.get(attack["name_lbl"], attack["name_lbl"])
        if name not in moves:
            continue
        effect, damage = moves[name]
        desc = " ".join(texts.get(x, x) for x in attack["desc_lbls"]).lower()
        label = f"{cid} {texts.get(card['name_lbl'])} / {name}"

        if "tries to attack during" in desc and effect != "EFFECT_TCG_BLIND_TARGET":
            errors.append(f"{label}: printed coin-to-attack but effect is {effect}")
        if "can't use that attack" in desc and effect != "EFFECT_TCG_DISABLE_MOVE":
            errors.append(f"{label}: printed attack disable but effect is {effect}")

        multi_bench = (
            "each of your opponent's benched" in desc
            or "each benched pok" in desc
            or "each of them" in desc
        )
        own_bench = "each of your own benched" in desc
        switch = "switches it with the defending" in desc or "switch the defending" in desc
        if (multi_bench or own_bench or switch) and effect == "EFFECT_TCG_BENCH_SNIPER":
            kind = "own-bench" if own_bench else ("switch" if switch else "multi-bench")
            reports.append((cid, texts.get(card["name_lbl"]), name, damage, kind))

print(f"Attack effect parity: {len(cards)} ASM cards checked")
if reports:
    print(f"  multi-target/switch Bench attacks still using the single-target model: {len(reports)}")
    for cid, card, move, damage, kind in reports:
        print(f"    {cid:3d} {card:18s} {move:16s} {kind:11s} active={damage}")

if errors:
    print("\nErrors:")
    for error in errors:
        print(f"  ERROR {error}")
    sys.exit(1)
print("\nOK: every Blind/Disable attack matches its ASM description")
