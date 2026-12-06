#!/usr/bin/env python3
"""Audit TCG move flow safety.

Checks every move definition in src/data/moves_info.h and every TCG card
attack slot in src/data/tcg_cards.h for the combination that used to stall
the battle engine after the attack animation:

  * a DAMAGE_CATEGORY_STATUS move row carrying printed damage, and/or
  * a TCG effect id that aliases a vanilla battle-move effect.

The fix gives every TCG effect its own enum value (inert BattleScript_EffectHit)
and forces card attacks through the TCG post-animation pipeline. This script
is the regression gate for that invariant.
"""

import re
import sys
from collections import Counter, defaultdict
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
MOVES = ROOT / "src/data/moves_info.h"
CARDS = ROOT / "src/data/tcg_cards.h"
EFFECT_ENUM = ROOT / "include/constants/battle_move_effects.h"
EFFECT_TABLE = ROOT / "src/data/battle_move_effects.h"
TCG_H = ROOT / "include/tcg.h"

errors = []
warnings = []


def read(path):
    return path.read_text(encoding="utf-8", errors="replace")


# ---------------------------------------------------------------------------
# 1. Move definitions
# ---------------------------------------------------------------------------
moves_text = read(MOVES)
move_pattern = re.compile(r"\[(MOVE_[A-Z0-9_]+)\]\s*=\s*\{(.*?)\n    \},", re.S)
moves = {}
for match in move_pattern.finditer(moves_text):
    body = match.group(2)

    def field(name, default=None):
        found = re.search(rf"\.{name}\s*=\s*([^,\n]+)", body)
        return found.group(1).strip() if found else default

    def number(name, default=0):
        raw = field(name, str(default))
        found = re.search(r"\d+", raw or "")
        return int(found.group(0)) if found else default

    effect = field("effect")
    if effect is None:
        continue
    moves[match.group(1)] = {
        "effect": effect,
        "category": field("category", "DAMAGE_CATEGORY_STATUS"),
        "power": number("power"),
        "strikeCount": number("strikeCount", 1),
        "multiHit": field("multiHit", "FALSE") == "TRUE",
        "twoTurn": field("twoTurnEffect", "FALSE") == "TRUE",
        "battleAnimScript": field("battleAnimScript"),
    }

# ---------------------------------------------------------------------------
# 2. TCG effect ownership: every EFFECT_TCG_* must be a real enum value, never
#    a #define alias of a vanilla effect.
# ---------------------------------------------------------------------------
tcg_h_text = read(TCG_H)
alias_lines = re.findall(r"^#define\s+(EFFECT_TCG_[A-Z0-9_]+)\s+(\S+)", tcg_h_text, re.M)
alias_map = {name: target for name, target in alias_lines}
vanilla_aliases = [(name, target) for name, target in alias_lines
                   if not target.startswith("EFFECT_TCG_")]
for name, target in vanilla_aliases:
    errors.append(f"{name} aliases vanilla effect {target}")


def resolve_effect(effect):
    seen = set()
    while effect in alias_map and effect not in seen:
        seen.add(effect)
        effect = alias_map[effect]
    return effect

enum_ids = re.findall(r"^\s*(EFFECT_[A-Z0-9_]+)\s*,", read(EFFECT_ENUM), re.M)
enum_set = set(enum_ids)
tcg_effect_ids = [name for name in enum_ids if name.startswith("EFFECT_TCG_")]
if len(tcg_effect_ids) != len(set(tcg_effect_ids)):
    errors.append("duplicate EFFECT_TCG_* enum identifiers")

table_text = read(EFFECT_TABLE)
table_ids = set(re.findall(r"\[(EFFECT_[A-Z0-9_]+)\]\s*=", table_text))
for effect in tcg_effect_ids:
    if effect not in table_ids:
        errors.append(f"{effect} missing from src/data/battle_move_effects.h")

tcg_moves = {name: data for name, data in moves.items()
             if data["effect"].startswith("EFFECT_TCG_")}
for name, data in tcg_moves.items():
    if resolve_effect(data["effect"]) not in enum_set:
        errors.append(f"{name} uses unknown effect {data['effect']}")

# ---------------------------------------------------------------------------
# 3. Card attack slots
# ---------------------------------------------------------------------------
cards_text = read(CARDS)
card_entries = re.findall(r"^    \[(\d+)\] = \{\n(.*?)^    \},", cards_text, re.S | re.M)
slots = []
for index, entry in card_entries:
    for slot in (1, 2):
        move = re.search(rf"\.move{slot}\s*=\s*(MOVE_[A-Z0-9_]+)", entry)
        damage = re.search(rf"\.move{slot}Damage\s*=\s*(\d+)", entry)
        effect = re.search(rf"\.move{slot}Effect\s*=\s*(EFFECT_[A-Z0-9_]+)", entry)
        if not (move and damage and effect) or move.group(1) == "MOVE_NONE":
            continue
        slots.append({
            "card": f"card[{index}]",
            "slot": slot,
            "move": move.group(1),
            "damage": int(damage.group(1)),
            "effect": effect.group(1),
        })

# A card slot is safe when the resolution pipeline can tell, from card data
# alone, that it owns its effect (damage > 0 or a non-HIT TCG effect), which
# is exactly what TcgMove_UsesCardEffect() checks to bypass vanilla status
# paths, or when it is a plain damaging HIT.
for slot in slots:
    move = moves.get(slot["move"])
    if move is None:
        errors.append(f"{slot['card']} move{slot['slot']} references unknown {slot['move']}")
        continue
    slot["category"] = move["category"]
    slot["power"] = move["power"]
    slot["uses_card_effect"] = slot["damage"] > 0 or slot["effect"] != "EFFECT_HIT"
    slot["status_damage"] = (move["category"] == "DAMAGE_CATEGORY_STATUS"
                             and slot["damage"] > 0)
    slot["vanilla_dispatch"] = move["effect"] != "EFFECT_HIT" and not move["effect"].startswith("EFFECT_TCG_")
    if slot["status_damage"] and not slot["uses_card_effect"]:
        errors.append(
            f"{slot['card']} move{slot['slot']} {slot['move']}: status category with "
            f"damage {slot['damage']} cannot bypass the status path"
        )
    if slot["vanilla_dispatch"]:
        errors.append(
            f"{slot['card']} move{slot['slot']} {slot['move']}: still dispatches vanilla "
            f"effect {move['effect']}"
        )
    # A card attack with zero damage and EFFECT_HIT is a no-op that never
    # enters the TCG effect pipeline; flag it as data to review.
    if slot["damage"] == 0 and slot["effect"] == "EFFECT_HIT":
        warnings.append(f"{slot['card']} move{slot['slot']} {slot['move']}: zero-damage EFFECT_HIT slot")
    if move.get("battleAnimScript") is None:
        errors.append(f"{slot['card']} move{slot['slot']} {slot['move']}: no battleAnimScript")

# Every TCG effect used by a card must have a handler in the damage phase or the
# post-animation phase. An unhandled effect would leave the move without its
# result and, in the worst case, without the state transition that closes it.
battle_util = read(ROOT / "src/battle_util.c")
handled_effects = {resolve_effect(effect) for effect in re.findall(r"case (EFFECT_TCG_[A-Z0-9_]+):", battle_util)}
for slot in slots:
    if slot["effect"] != "EFFECT_HIT" and resolve_effect(slot["effect"]) not in handled_effects:
        errors.append(f"{slot['card']} move{slot['slot']} {slot['move']}: "
                      f"unhandled effect {slot['effect']}")

# Duplicate move IDs on one card make the shared move row ambiguous. The engine
# now resolves that with TcgMove_GetCardMoveSlot(), but keep the data visible.
by_card = {}
for slot in slots:
    by_card.setdefault(slot["card"], {})[slot["slot"]] = slot["move"]
ambiguous = [card for card, pair in by_card.items()
             if pair.get(1) is not None and pair.get(1) == pair.get(2)]
if ambiguous:
    warnings.append(f"Cards with the same move in both slots: {ambiguous}")

discard_slots = [s for s in slots if s["effect"] == "EFFECT_TCG_DISCARD_USER_ENERGY"]
zero_damage_discard = [s for s in discard_slots if s["damage"] == 0]
print(f"Discard-user-Energy slots: {len(discard_slots)} "
      f"(zero damage: {len(zero_damage_discard)})")

# ---------------------------------------------------------------------------
# 4. Report
# ---------------------------------------------------------------------------
print(f"Moves parsed: {len(moves)}")
print(f"TCG moves (effect EFFECT_TCG_*): {len(tcg_moves)}")
print(f"TCG effect ids: {len(tcg_effect_ids)}")
print(f"Card attack slots: {len(slots)}")
print(f"Distinct moves used by card attacks: {len({s['move'] for s in slots})}")
print(f"Non-HIT card slots: {sum(1 for s in slots if s['effect'] != 'EFFECT_HIT')}")
status_damage = [s for s in slots if s["status_damage"]]
print(f"STATUS-category slots with card damage > 0: {len(status_damage)}")
print("Distinct STATUS-category moves with card damage > 0: "
      f"{len({s['move'] for s in status_damage})}")

# Historical report: before H3.58 Leech Seed was DAMAGE_CATEGORY_STATUS. That
# is the exact combination that entered the vanilla status path with printed
# damage and a vanilla-aliased effect.
heal_user = [s for s in slots if s["effect"] == "EFFECT_TCG_HEAL_USER"]
heal_user_status_damage = [s for s in heal_user
                           if s["move"] in ("MOVE_LEECH_SEED",) and s["damage"] > 0]
print(f"Pre-fix Leech Seed pattern (STATUS + EFFECT_TCG_HEAL_USER + damage): "
      f"{len(heal_user_status_damage)} card slots, moves "
      f"{sorted({s['move'] for s in heal_user_status_damage})}")
print(f"Pre-fix STATUS-category + card damage > 0 slots (with Leech Seed): "
      f"{len(status_damage) + len(heal_user_status_damage)}")
print(f"Pre-fix distinct moves in that class (with Leech Seed): "
      f"{len({s['move'] for s in status_damage} | {s['move'] for s in heal_user_status_damage})}")

print("\nMoves using EFFECT_TCG_HEAL_USER:")
for name, data in sorted(tcg_moves.items()):
    if data["effect"] == "EFFECT_TCG_HEAL_USER":
        print(f"  {name:38} {data['category']:28} power={data['power']}")

print("\nEffect usage across card slots:")
for effect, count in Counter(s["effect"] for s in slots).most_common():
    print(f"  {count:4} {effect}")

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

print("\nOK: no status/damage or vanilla-alias stall pattern remains")
