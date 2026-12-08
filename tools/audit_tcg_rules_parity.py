#!/usr/bin/env python3
"""Audit parity between the 48 Trainer rules and their execution cases."""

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


constants_text = read(ROOT / "include/constants/tcg_cards.h")
alias = {}
for name, target in re.findall(r"^#define\s+(CARD_[A-Z0-9_]+)\s+(CARD_[A-Z0-9_]+)\b", constants_text, re.M):
    alias[name] = target


def canonical(card):
    seen = set()
    while card in alias and card not in seen:
        seen.add(card)
        card = alias[card]
    return card


rules = {canonical(card) for card in re.findall(
    r"TCG_TRAINER_RULE\((CARD_[A-Z0-9_]+),", read(ROOT / "src/tcg_trainer_rules.c"))}
trainer_cards = read(ROOT / "src/tcg_trainer_cards.c")
player_cases = {canonical(card) for card in re.findall(
    r"case (CARD_[A-Z0-9_]+):", function_body(trainer_cards, "ExecuteTrainerCardEffect("))}
opponent_cases = {canonical(card) for card in re.findall(
    r"case (CARD_[A-Z0-9_]+):", function_body(trainer_cards, "ExecuteOpponentTrainerCardEffect("))}

for label, cases in (("player", player_cases), ("opponent", opponent_cases)):
    for card in sorted(rules - cases):
        errors.append(f"{card}: missing {label} execution case")
    for card in sorted(cases - rules):
        errors.append(f"{card}: {label} execution case without a rules entry")

if len(rules) != 48:
    errors.append(f"expected 48 Trainer rules, found {len(rules)}")

constants = set(re.findall(r"^#define\s+(CARD_[A-Z0-9_]+)\s+\d+", constants_text, re.M))
for card in sorted(rules - constants):
    errors.append(f"{card}: not defined in include/constants/tcg_cards.h")

# H3.93: a Trainer whose printed text moves a Benched Pokemon must not use the
# no-target path. This catches a selector regression even when the execution
# case still exists.
card_ids = {name: int(value) for name, value in re.findall(
    r"^#define\s+(CARD_[A-Z0-9_]+)\s+(\d+)\b", constants_text, re.M)}
card_ids.update({name: card_ids[target] for name, target in alias.items() if target in card_ids})
card_strings = {m.group(1): m.group(2) for m in re.finditer(
    r'static const u8 (sCard[A-Za-z0-9_]+)\[\] = _\("((?:\\.|[^"\\])*)"\);',
    read(ROOT / "src/data/tcg_cards.h"))}
card_desc = {}
card_type = {}
for m in re.finditer(r"\n    \[(\d+)\] = \{\n(.*?)\n    \},", read(ROOT / "src/data/tcg_cards.h"), re.S):
    body = m.group(2)
    desc_ref = re.search(r"\.description\s*=\s*([^,\n]+),", body)
    type_ref = re.search(r"\.cardType\s*=\s*([^,\n]+),", body)
    if desc_ref:
        card_desc[int(m.group(1))] = card_strings.get(desc_ref.group(1).strip(), "")
    if type_ref:
        card_type[int(m.group(1))] = type_ref.group(1).strip()

rule_targets = {}
for card, target in re.findall(r"TCG_TRAINER_RULE\((CARD_[A-Z0-9_]+),\s*(TCG_TRAINER_TARGET_[A-Z_]+),", read(ROOT / "src/tcg_trainer_rules.c")):
    rule_targets[canonical(card)] = target

for card, target in sorted(rule_targets.items()):
    cid = card_ids.get(card)
    desc = card_desc.get(cid, "")
    if "bench" not in desc.lower():
        continue
    if target == "TCG_TRAINER_TARGET_NONE":
        errors.append(f"{card}: Bench text but no target selector")
    elif target == "TCG_TRAINER_TARGET_OWN_BENCH":
        continue
    elif target == "TCG_TRAINER_TARGET_OPP_BENCH":
        continue
    elif target in ("TCG_TRAINER_TARGET_OWN_ANY", "TCG_TRAINER_TARGET_OPP_ANY"):
        continue
    elif target == "TCG_TRAINER_TARGET_DISCARD" and "discard" in desc.lower():
        # Revive/Max Revive/Pokemon Flute choose the source in the discard pile
        # and only place the result on the Bench.
        continue
    else:
        errors.append(f"{card}: Bench text uses {target}")

print(f"Trainer rules: {len(rules)}; player cases: {len(player_cases)}; "
      f"opponent cases: {len(opponent_cases)}")
if errors:
    for error in errors:
        print(f"  ERROR {error}")
    sys.exit(1)

print("OK: 48 Trainer rules have 1:1 player/opponent execution cases")
