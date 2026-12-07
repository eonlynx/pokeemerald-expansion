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

print(f"Trainer rules: {len(rules)}; player cases: {len(player_cases)}; "
      f"opponent cases: {len(opponent_cases)}")
if errors:
    for error in errors:
        print(f"  ERROR {error}")
    sys.exit(1)

print("OK: 48 Trainer rules have 1:1 player/opponent execution cases")
