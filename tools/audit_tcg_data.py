#!/usr/bin/env python3
"""Audit the generated TCG card, move, trainer-party and trainer-deck data.

Checks that are easy to regress after a regeneration:
  - every trainer party species has a card of the exact same species;
  - every post-game fallback species has a permanent surrogate card whose
    attacks/HP/type are copied from its Kanto donor;
  - every distinct TCG attack has exactly one move ID and one move effect;
  - moves_info.h effects/types match the card data;
  - card descriptions fit the Bag window and no rarity-based shiny flag exists;
  - 624 unique trainer decks with a bijective trainer map;
  - the first three quarters of the trainer order use monotype decks and no
    trainer deck has more than two types.
"""

import re
import subprocess
import sys
from collections import Counter, defaultdict
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
sys.path.insert(0, str(ROOT / "tools"))

from tcg_species_fallback import FALLBACK, STAGE_TO_CARD_TYPE

CARDS = ROOT / "src/data/tcg_cards.h"
ITEMS = ROOT / "src/data/items.h"
MOVES = ROOT / "src/data/moves_info.h"
TRAINERS = ROOT / "src/data/trainers_frlg.h"
VARIANTS = ROOT / "src/data/trainer_variant_decks.h"
MAP = ROOT / "src/data/trainer_tcg_decks.h"

# The TCG layer deliberately reuses vanilla move IDs for animations. These are
# the current card/slot counts whose printed TCG damage lives on a vanilla
# STATUS or zero-power move, so the resolution pipeline must use card data
# instead of the moves_info category. Leech Seed is no longer part of this
# class: its card prints 20 damage, so its shared row is DAMAGE_CATEGORY_SPECIAL
# (H3.58). The remaining slots are still guarded by the TCG status-path bypass.
EXPECTED_TCG_DAMAGE_SLOTS = 119
EXPECTED_TCG_DAMAGE_CARDS = 112
EXPECTED_TCG_DAMAGE_MOVES = 71

ERRORS = []


def error(message):
    ERRORS.append(message)


def parse_cards():
    text = CARDS.read_text(encoding="utf-8")
    strings = {}
    for m in re.finditer(r'static const u8 (sCard[A-Za-z0-9_]+)\[\] = _\("((?:\\.|[^"\\])*)"\);', text):
        strings[m.group(1)] = m.group(2)

    cards = {}
    for m in re.finditer(r"\n    \[(\d+)\] = \{\n(.*?)\n    \},", text, re.S):
        cid = int(m.group(1))
        body = m.group(2)

        def field(name):
            found = re.search(r"\.%s\s*=\s*([^,\n]+)," % name, body)
            return found.group(1).strip() if found else None

        def string_field(name):
            ref = field(name)
            return strings.get(ref, "") if ref else ""

        def cost_field(name):
            found = re.search(r"\.%s\s*=\s*(\{[^\n]*\})," % name, body)
            return found.group(1) if found else ""

        def move_name_field(slot):
            ref = field("move%dName" % slot)
            return strings.get(ref, "") if ref and ref != "NULL" else ""

        set_code = field("setCode")
        cards[cid] = {
            "id": cid,
            "setCode": set_code.strip("'") if set_code else None,
            "setNumber": field("setNumber"),
            "name": string_field("name"),
            "description": string_field("description"),
            "equivItem": field("equivItemId"),
            "species": field("species"),
            "pre": field("preEvoSpecies"),
            "type": field("cardType"),
            "energy": field("energyType"),
            "weakness": field("weaknessType"),
            "retreat": field("retreatCost"),
            "hp": field("maxHp"),
            "power": field("pokemonPowerId"),
            "move1": field("move1"),
            "move2": field("move2"),
            "move1Name": move_name_field(1),
            "move2Name": move_name_field(2),
            "move1Description": string_field("move1Description"),
            "move2Description": string_field("move2Description"),
            "move1Damage": field("move1Damage"),
            "move2Damage": field("move2Damage"),
            "move1Effect": field("move1Effect"),
            "move2Effect": field("move2Effect"),
            "move1Cost": cost_field("move1Cost"),
            "move2Cost": cost_field("move2Cost"),
            "shiny": field("isRareShiny"),
            "weight": field("encounterWeight"),
        }
    return cards


def parse_item_pockets():
    text = ITEMS.read_text(encoding="utf-8")
    pockets = {}
    for m in re.finditer(r"\[(ITEM_[A-Z0-9_]+)\] =\s*\{(.*?)\n    \},", text, re.S):
        pocket = re.search(r"\.pocket = (POCKET_[A-Z_]+)", m.group(2))
        if pocket:
            pockets[m.group(1)] = pocket.group(1)
    return pockets


def parse_moves():
    text = MOVES.read_text(encoding="utf-8")
    moves = {}
    for m in re.finditer(r"\n    \[(MOVE_[A-Z0-9_]+)\] =\n    \{(.*?)\n    \},", text, re.S):
        body = m.group(2)

        def field(name):
            found = re.search(r"\.%s\s*=\s*([^,\n]+)," % name, body)
            return found.group(1).strip() if found else None

        name = re.search(r'\.name = COMPOUND_STRING\("([^"]*)"\)', body)
        power_text = field("power") or ""
        power_match = re.search(r"\b(\d+)\b", power_text)
        moves[m.group(1)] = {
            "name": name.group(1) if name else None,
            "effect": field("effect"),
            "type": field("type"),
            "power": int(power_match.group(1)) if power_match else 0,
            "category": field("category"),
            "ternary_effect": bool(re.search(r"\.effect\s*=\s*[^\n,]*\?", body)),
        }
    return moves


def parse_trainers():
    text = TRAINERS.read_text(encoding="utf-8")
    matches = list(re.finditer(r"\[DIFFICULTY_NORMAL\]\[(TRAINER_[A-Z0-9_]+)\]\s*=\s*\{", text))
    trainers = []
    for i, match in enumerate(matches):
        end = matches[i + 1].start() if i + 1 < len(matches) else len(text)
        trainers.append({
            "id": match.group(1),
            "species": re.findall(r"\.species = (SPECIES_[A-Z0-9_]+)", text[match.end():end]),
        })
    return trainers


def parse_decks():
    text = VARIANTS.read_text(encoding="utf-8")
    decks = {}
    for m in re.finditer(r"\n    \[(\d+)\] = \{\n(.*?)\n    \},", text, re.S):
        cards = re.search(r"\.cards = \{([^}]+)\}", m.group(2))
        decks[int(m.group(1))] = [int(x.strip()) for x in cards.group(1).split(",") if x.strip()]
    map_text = MAP.read_text(encoding="utf-8")
    trainer_map = [int(v) for _, v in re.findall(r"\[(\d+)\] = (\d+)", map_text)]
    return decks, trainer_map


def check_cards(cards, item_pockets):
    if len(cards) != 463:
        error(f"Expected 463 cards, found {len(cards)}")
    by_set = defaultdict(list)
    for cid, card in cards.items():
        for line in card["description"].split("\\n"):
            if len(line) > 18:
                error(f"Card {cid} description line too long: {line!r}")
        if "Base Set" in card["description"]:
            error(f"Card {cid} still uses Base Set text")
        if card["shiny"] == "TRUE":
            error(f"Card {cid} is rarity-based shiny")
        if not card["setCode"] or card["setNumber"] is None:
            error(f"Card {cid} has no set-local number")
        else:
            by_set[card["setCode"]].append(int(card["setNumber"]))
    for set_code, numbers in by_set.items():
        if sorted(numbers) != list(range(1, len(numbers) + 1)):
            error(f"Set {set_code} numbers are not contiguous/unique: {sorted(numbers)[:20]}")

    trainer_items = {}
    trainer_count = 0
    for cid, card in cards.items():
        if not card["type"].startswith("CARD_TYPE_TRAINER_"):
            continue
        trainer_count += 1
        item = card["equivItem"]
        if item in (None, "ITEM_NONE"):
            error(f"Trainer {cid} has no icon item (equivItemId)")
            continue
        if item in trainer_items:
            error(f"Trainer {cid} reuses icon {item} from Trainer {trainer_items[item]}")
        pocket = item_pockets.get(item)
        if pocket in ("POCKET_POKE_BALLS", "POCKET_KEY_ITEMS", "POCKET_TM_HM"):
            error(f"Trainer {cid} uses forbidden FireRed pocket icon {item} ({pocket})")
        trainer_items[item] = cid
    if trainer_count != 48:
        error(f"Expected 48 Trainer cards, found {trainer_count}")
    if len(trainer_items) != trainer_count:
        error(f"Expected one unique icon per Trainer, found {len(trainer_items)} for {trainer_count}")


def check_moves(cards, moves):
    types = {
        "ENERGY_GRASS": "TYPE_GRASS",
        "ENERGY_FIRE": "TYPE_FIRE",
        "ENERGY_WATER": "TYPE_WATER",
        "ENERGY_LIGHTNING": "TYPE_ELECTRIC",
        "ENERGY_PSYCHIC": "TYPE_PSYCHIC",
        "ENERGY_FIGHTING": "TYPE_FIGHTING",
        "ENERGY_DARKNESS": "TYPE_DARK",
        "ENERGY_METAL": "TYPE_STEEL",
        "ENERGY_COLORLESS": "TYPE_NORMAL",
    }
    uses = defaultdict(list)
    for cid, card in cards.items():
        for slot in (1, 2):
            move = card[f"move{slot}"]
            if move in (None, "MOVE_NONE", "MOVE_RETREAT"):
                continue
            uses[move].append({
                "card": cid,
                "name": card[f"move{slot}Name"],
                "effect": card[f"move{slot}Effect"],
                "cost": card[f"move{slot}Cost"] or "",
            })

    for move, entries in uses.items():
        if move not in moves:
            error(f"{move} is used by a card but missing from moves_info.h")
            continue
        names = {entry["name"] for entry in entries}
        effects = {entry["effect"] for entry in entries}
        if len(names) != 1:
            error(f"{move} is shared by different attack names: {sorted(names)}")
        if len(effects) != 1:
            error(f"{move} is shared by different effects: {sorted(effects)}")
        if moves[move]["effect"] not in effects:
            error(f"{move} moves_info effect {moves[move]['effect']} not in {sorted(effects)}")
        if moves[move]["ternary_effect"]:
            error(f"{move} still has a conditional .effect expression")
        visible = moves[move]["name"] or ""
        for name in names:
            if visible and name[:len(visible)] != visible:
                error(f"{move} moves_info name {visible!r} does not match card attack {name!r}")

        counts = Counter()
        for entry in entries:
            for energy, number in re.findall(r"\[(ENERGY_[A-Z]+)\] = (\d+)", entry["cost"]):
                if energy != "ENERGY_COLORLESS":
                    counts[energy] += int(number)
        if counts:
            best = max(counts.values())
            allowed = {types[energy] for energy, number in counts.items() if number == best}
        else:
            allowed = {"TYPE_NORMAL"}
        if moves[move]["type"] not in allowed:
            error(f"{move} type {moves[move]['type']} not in canonical {sorted(allowed)}")


def check_tcg_damage_mapping(cards, moves):
    affected = []
    for cid, card in cards.items():
        for slot in (1, 2):
            move = card[f"move{slot}"]
            if move in (None, "MOVE_NONE", "MOVE_RETREAT"):
                continue
            raw_damage = card[f"move{slot}Damage"]
            try:
                damage = int(raw_damage or 0)
            except ValueError:
                error(f"Card {cid} slot {slot} has invalid move damage {raw_damage!r}")
                continue
            if damage <= 0:
                continue
            move_data = moves.get(move)
            if move_data is None:
                error(f"Card {cid} slot {slot} uses {move} with damage, but the move entry is missing")
                continue
            if move_data["category"] == "DAMAGE_CATEGORY_STATUS" or move_data["power"] == 0:
                effect = card[f"move{slot}Effect"] or ""
                if effect != "EFFECT_HIT" and not effect.startswith("EFFECT_TCG_"):
                    error(f"Card {cid} slot {slot} ({move}) has TCG damage but non-TCG effect {effect}")
                affected.append((cid, slot, move, damage, move_data["power"], move_data["category"]))

    card_count = len({row[0] for row in affected})
    move_count = len({row[2] for row in affected})
    if len(affected) != EXPECTED_TCG_DAMAGE_SLOTS:
        error(f"Expected {EXPECTED_TCG_DAMAGE_SLOTS} TCG-damage/status slots, found {len(affected)}")
    if card_count != EXPECTED_TCG_DAMAGE_CARDS:
        error(f"Expected {EXPECTED_TCG_DAMAGE_CARDS} cards with TCG-damage/status slots, found {card_count}")
    if move_count != EXPECTED_TCG_DAMAGE_MOVES:
        error(f"Expected {EXPECTED_TCG_DAMAGE_MOVES} distinct TCG-damage/status moves, found {move_count}")
    print(f"TCG damage on vanilla STATUS/0-power moves: {len(affected)} slots | "
          f"{card_count} cards | {move_count} moves")
    return affected


def check_tcg_heal_effect(cards):
    healers = []
    for cid, card in cards.items():
        for slot in (1, 2):
            if card[f"move{slot}Effect"] != "EFFECT_TCG_HEAL_USER":
                continue
            description = card[f"move{slot}Description"]
            if "Heals 20 HP" not in description:
                error(f"Card {cid} slot {slot} uses EFFECT_TCG_HEAL_USER "
                      f"but its text is {description!r}")
            healers.append((cid, slot))
    print(f"TCG heal-user moves: {len(healers)} slots, all validated at 20 HP")
    return healers


def check_species_coverage(cards, trainers):
    card_species = {card["species"] for card in cards.values()}
    missing = set()
    for trainer in trainers:
        for species in trainer["species"]:
            if species not in card_species:
                missing.add((trainer["id"], species))
    if missing:
        for trainer_id, species in sorted(missing):
            error(f"{trainer_id} has {species}, but no card of that species exists")


def choose_donor(cards, base_species, stage):
    wanted_type = STAGE_TO_CARD_TYPE[stage]
    candidates = [cid for cid, card in cards.items() if card["species"] == base_species]
    for cid in candidates:
        if cards[cid]["type"] == wanted_type:
            return cid
    return candidates[0] if candidates else None


def check_surrogates(cards):
    by_species = defaultdict(list)
    for cid, card in cards.items():
        by_species[card["species"]].append(cid)

    for species, info in FALLBACK.items():
        ids = [cid for cid in by_species.get(species, []) if cid > 431]
        if len(ids) != 1:
            error(f"{species} has {len(ids)} surrogate cards")
            continue
        cid = ids[0]
        card = cards[cid]
        if card["name"] != info["name"]:
            error(f"{species} surrogate name is {card['name']!r}, expected {info['name']!r}")
        if card["type"] != STAGE_TO_CARD_TYPE[info["stage"]]:
            error(f"{species} surrogate has wrong stage {card['type']}")
        if card["pre"] != info["pre"]:
            error(f"{species} surrogate has pre-evo {card['pre']}, expected {info['pre']}")

        donor_id = choose_donor(cards, info["base"], info["stage"])
        if donor_id is None:
            error(f"{species} has no donor card for {info['base']}")
            continue
        donor = cards[donor_id]
        for field in ("move1", "move2", "move1Damage", "move2Damage",
                      "move1Effect", "move2Effect", "energy", "weakness",
                      "retreat", "hp", "power"):
            if card[field] != donor[field]:
                error(f"{species} surrogate {field} differs from donor {donor_id}")


def check_trainer_decks(cards, trainers, decks, trainer_map):
    if len(decks) != 624:
        error(f"Expected 624 trainer decks, found {len(decks)}")
    signatures = [tuple(sorted(deck)) for deck in decks.values()]
    if len(set(signatures)) != len(signatures):
        error("Trainer decks contain duplicate signatures")
    if sorted(trainer_map) != list(range(624)):
        error("Trainer-to-deck map is not a bijection")
    if len(set(trainer_map)) != 624:
        error("Trainer-to-deck map contains duplicate values")

    mono_until = (len(trainers) * 3) // 4
    for trainer_index, slot in enumerate(trainer_map):
        deck = decks.get(slot)
        if deck is None:
            error(f"Trainer {trainer_index} maps to missing deck slot {slot}")
            continue
        pokemon = [cards[cid] for cid in deck if cid in cards and cards[cid]["species"] != "SPECIES_NONE"]
        energy = {card["energy"] for card in pokemon if card["energy"] != "ENERGY_COLORLESS"}
        if len(energy) > 2:
            error(f"Trainer {trainer_index} deck has {len(energy)} types")
        if trainer_index < mono_until and len(energy) > 1:
            error(f"Early trainer {trainer_index} does not have a monotype deck")


def main():
    cards = parse_cards()
    item_pockets = parse_item_pockets()
    moves = parse_moves()
    trainers = parse_trainers()
    decks, trainer_map = parse_decks()

    check_cards(cards, item_pockets)
    check_moves(cards, moves)
    check_tcg_damage_mapping(cards, moves)
    check_tcg_heal_effect(cards)
    check_species_coverage(cards, trainers)
    check_surrogates(cards)
    check_trainer_decks(cards, trainers, decks, trainer_map)

    result = subprocess.run([sys.executable, str(ROOT / "tools/validate_all_decks.py")],
                            cwd=ROOT, capture_output=True, text=True)
    if result.returncode != 0:
        error("tools/validate_all_decks.py failed")

    print(f"Cards: {len(cards)} | Moves used: {len({m for c in cards.values() for m in (c['move1'], c['move2']) if m not in (None, 'MOVE_NONE', 'MOVE_RETREAT')})}")
    print(f"Trainers: {len(trainers)} | Trainer decks: {len(decks)} | Map bijection: {sorted(trainer_map) == list(range(624))}")
    if ERRORS:
        print(f"[FAIL] {len(ERRORS)} data audit errors")
        for message in ERRORS[:80]:
            print("  -", message)
        raise SystemExit(1)
    print("[PASS] Card, move, surrogate, trainer-party and trainer-deck audit")


if __name__ == "__main__":
    main()
