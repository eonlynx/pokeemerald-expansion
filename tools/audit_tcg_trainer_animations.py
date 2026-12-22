#!/usr/bin/env python3
"""Audit TCG Trainer card animations.

Every Trainer card must have a rule entry and every rule must request a general
battle animation that exists in sBattleAnims_General. Animations whose script
loads a background must also be listed in TcgAnim_ChangesBackground(), otherwise
the post-animation visual restore can erase the effect before the player sees
it (the PlusPower failure in H3.59).
"""

import re
import sys
from collections import Counter
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
ANIM_H = ROOT / "include/constants/battle_anim.h"
ANIM_C = ROOT / "src/battle_anim.c"
ANIM_S = ROOT / "data/battle_anim_scripts.s"
RULES = ROOT / "src/tcg_trainer_rules.c"
CARDS = ROOT / "src/data/tcg_cards.h"
CARDS_H = ROOT / "include/constants/tcg_cards.h"
VISUAL = ROOT / "src/tcg_visual.c"

errors = []
warnings = []

# B_ANIM_STATS_CHANGE is the attack-rose stat-up visual. It is reserved for
# Trainer effects that really modify battle stats (PlusPower); draw, search,
# support and status cards must use a general animation that matches their
# effect instead.
STATS_CHANGE_ALLOWED = {"CARD_PLUS_POWER"}


def read(path):
    return path.read_text(encoding="utf-8", errors="replace")


# B_ANIM_* numeric ids
anim_ids = {}
for name, value in re.findall(r"^#define\s+(B_ANIM_[A-Z0-9_]+)\s+(\d+)\b", read(ANIM_H), re.M):
    anim_ids[name] = int(value)

# sBattleAnims_General designated entries
anim_c = read(ANIM_C)
general = {}
for name, script in re.findall(
        r"^\s*\[(B_ANIM_[A-Z0-9_]+)\]\s*=\s*(gBattleAnimGeneral_[A-Za-z0-9_]+)\s*,",
        anim_c, re.M):
    general[name] = script

# General animation script bodies, to find background loaders.
scripts = {}
for match in re.finditer(r"^(gBattleAnimGeneral_[A-Za-z0-9_]+)::[^\n]*\n(.*?)(?=^\S|^\s*\.section|\Z)",
                         read(ANIM_S), re.M | re.S):
    scripts[match.group(1)] = match.group(2)

# Trainer rules
rules = []
for card, anim in re.findall(
        r"TCG_TRAINER_RULE\((CARD_[A-Z0-9_]+),\s*[^,]+,\s*(B_ANIM_[A-Z0-9_]+)\)",
        read(RULES)):
    rules.append((card, anim))

# CARD_* name -> id
card_ids = {}
for name, value in re.findall(r"^#define\s+(CARD_[A-Z0-9_]+)\s+(\d+)\b", read(CARDS_H), re.M):
    card_ids[name] = int(value)

# Background list in TcgAnim_ChangesBackground()
visual = read(VISUAL)
bg_block = re.search(r"bool32 TcgAnim_ChangesBackground\(u16 animId\).*?switch \(animId\)(.*?)default:",
                     visual, re.S)
bg_anims = set(re.findall(r"case (B_ANIM_[A-Z0-9_]+):", bg_block.group(1))) if bg_block else set()

# Trainer cards in the generated card table
cards = read(CARDS)
trainer_cards = set()
for entry in re.findall(r"^    \[\d+\] = \{\n(.*?)^    \},", cards, re.S | re.M):
    cid = re.search(r"\.cardId = (\d+)", entry)
    ctype = re.search(r"\.cardType = (CARD_TYPE_TRAINER_[A-Z_]+)", entry)
    if cid and ctype:
        trainer_cards.add(int(cid.group(1)))

rule_cards = {card_ids.get(card, card) for card, _ in rules}

print(f"B_ANIM ids: {len(anim_ids)}")
print(f"General animations defined: {len(general)}")
print(f"Trainer rules: {len(rules)}")
print(f"Trainer cards in data: {len(trainer_cards)}")
print(f"Background-changing animations listed: {len(bg_anims)}")

for card, anim in rules:
    if anim not in anim_ids:
        errors.append(f"{card}: unknown animation id {anim}")
        continue
    if anim not in general:
        errors.append(f"{card}: {anim} has no sBattleAnims_General entry")
        continue
    script = general[anim]
    if script not in scripts:
        errors.append(f"{card}: {anim} points at missing script {script}")
        continue
    if "Background" in scripts[script] and anim not in bg_anims:
        errors.append(f"{card}: {anim} loads a background but is missing from TcgAnim_ChangesBackground")
    if anim == "B_ANIM_STATS_CHANGE" and card not in STATS_CHANGE_ALLOWED:
        errors.append(f"{card}: B_ANIM_STATS_CHANGE is reserved for stat-boost effects like PlusPower")
    if anim == "B_ANIM_SNATCH_MOVE":
        errors.append(f"{card}: B_ANIM_SNATCH_MOVE is a move-specific animation and must not be used for Trainer cards")

if "return rule ? rule->animationId : B_ANIM_STATS_CHANGE;" in read(RULES):
    errors.append("default Trainer animation fallback must not request B_ANIM_STATS_CHANGE")

# Card-id based coverage: the generated data indexes rules by card id, and two
# rules can legitimately share an item (e.g. aliases), so compare by id set.
missing_rules = sorted(trainer_cards - rule_cards)
if missing_rules:
    warnings.append(f"Trainer cards without a rule entry: {missing_rules}")
extra_rules = sorted(rule_cards - trainer_cards)
if extra_rules:
    warnings.append(f"Rules pointing at non-trainer/unknown cards: {extra_rules}")

anim_counts = Counter(anim for _, anim in rules)
print("\nAnimation usage:")
for anim, count in anim_counts.most_common():
    print(f"  {count:3} {anim}")

if warnings:
    print("\nWarnings:")
    for warning in warnings:
        print(f"  WARN {warning}")

if errors:
    print("\nErrors:")
    for error in errors:
        print(f"  ERROR {error}")
    print(f"\nFAILED with {len(errors)} error(s)")
    sys.exit(1)

print("\nOK: every Trainer rule has a defined, visible, effect-appropriate general animation")
