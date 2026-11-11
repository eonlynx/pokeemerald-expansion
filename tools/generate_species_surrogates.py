#!/usr/bin/env python3
"""Create permanent TCG cards for post-game species used by FRLG trainers.

These cards keep the post-game species name/icon (e.g. Sentret) but copy the
HP, type, weakness, retreat cost and attacks of a Kanto donor card of the same
stage/theme.  They are encounterWeight 0, so they never appear as random wild
cards; they exist so a trainer's vanilla Johto/Hoenn party can be represented
by a card of the exact same species with a real TCG moveset.

Run after tools/generate_tcg_data.py and before
tools/update_moves_and_items.py / tools/generate_trainer_variant_decks.py.
"""

import re
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
sys.path.insert(0, str(ROOT / "tools"))

from tcg_species_fallback import FALLBACK, SPECIES_ORDER, STAGE_TO_CARD_TYPE

CARDS = ROOT / "src/data/tcg_cards.h"
CONSTANTS = ROOT / "include/constants/tcg_cards.h"

ARRAY_MARKER = "// TCG species surrogates"
ENTRY_MARKER = "// TCG species surrogate cards"
CONST_MARKER = "// TCG species surrogate constants"

ENTRY_RE = re.compile(r"\n    \[(\d+)\] = \{\n(.*?)\n    \},", re.S)


def remove_previous(text):
    """Remove a previous surrogate pass so the script is idempotent."""
    if ARRAY_MARKER in text:
        start = text.index(ARRAY_MARKER)
        end = text.index("const struct TcgCardInfo gTcgCards", start)
        text = text[:start] + text[end:]
    if ENTRY_MARKER in text:
        start = text.index(ENTRY_MARKER)
        end = text.index("\n};", start)
        text = text[:start] + text[end:]
    return text


def parse_cards(text):
    cards = {}
    for m in ENTRY_RE.finditer(text):
        cards[int(m.group(1))] = m.group(2)
    return cards


def field(body, name):
    m = re.search(r"\.%s\s*=\s*([^,\n]+)," % name, body)
    return m.group(1).strip() if m else None


def parse_strings(text):
    strings = {}
    for m in re.finditer(r'static const u8 (sCard[A-Za-z0-9_]+)\[\] = _\("((?:\\.|[^"\\])*)"\);', text):
        strings[m.group(1)] = m.group(2)
    return strings


def choose_donor(cards, base_species, stage):
    wanted_type = STAGE_TO_CARD_TYPE[stage]
    candidates = []
    for cid, body in cards.items():
        if field(body, "species") != base_species:
            continue
        candidates.append((cid, body))
    if not candidates:
        raise SystemExit(f"No donor card found for {base_species}")

    for cid, body in candidates:
        if field(body, "cardType") == wanted_type:
            return cid, body
    return candidates[0]


def main():
    cards_text = CARDS.read_text(encoding="utf-8")
    const_text = CONSTANTS.read_text(encoding="utf-8")

    cards_text = remove_previous(cards_text)
    if CONST_MARKER in const_text:
        start = const_text.index(CONST_MARKER)
        end = const_text.index("#define NUM_TCG_CARDS", start)
        const_text = const_text[:start] + const_text[end:]

    cards = parse_cards(cards_text)
    if not cards:
        raise SystemExit("No cards parsed; run tools/generate_tcg_data.py first")

    strings = parse_strings(cards_text)
    next_id = max(cards) + 1

    new_arrays = []
    new_entries = []
    new_consts = []

    for surrogate_number, species in enumerate(SPECIES_ORDER, 1):
        info = FALLBACK[species]
        donor_id, donor_body = choose_donor(cards, info["base"], info["stage"])
        desc = "Promo Pokémon\\nNo Rarity"

        cid = next_id
        next_id += 1
        enum = "CARD_" + species.replace("SPECIES_", "")

        new_arrays.append(f'static const u8 sCardName_{cid}[] = _("{info["name"]}");')
        new_arrays.append(f'static const u8 sCardDesc_{cid}[] = _("{desc}");')

        body = donor_body
        body = re.sub(r"\.cardId\s*=\s*\d+,", f".cardId = {cid},", body)
        body = re.sub(r"\.setCode\s*=\s*'[^']*',", ".setCode = 'X',", body)
        body = re.sub(r"\.setNumber\s*=\s*\d+,", f".setNumber = {surrogate_number},", body)
        body = re.sub(r"\.name\s*=\s*sCardName_\d+,", f".name = sCardName_{cid},", body)
        body = re.sub(r"\.species\s*=\s*SPECIES_[A-Z0-9_]+,", f".species = {species},", body)
        body = re.sub(r"\.preEvoSpecies\s*=\s*SPECIES_[A-Z0-9_]+,", f".preEvoSpecies = {info['pre']},", body)
        body = re.sub(r"\.equivItemId\s*=\s*ITEM_[A-Z0-9_]+,", ".equivItemId = ITEM_NONE,", body)
        body = re.sub(r"\.cardType\s*=\s*CARD_TYPE_[A-Z0-9_]+,", f".cardType = {STAGE_TO_CARD_TYPE[info['stage']]},", body)
        body = re.sub(r"\.encounterWeight\s*=\s*\d+,", ".encounterWeight = 0,", body)
        body = re.sub(r"\.isRareShiny\s*=\s*(TRUE|FALSE),", ".isRareShiny = FALSE,", body)
        body = re.sub(r"\.description\s*=\s*sCardDesc_\d+,", f".description = sCardDesc_{cid},", body)

        new_entries.append(f"    // {info['name']} (surrogate for {info['base']}, donor card {donor_id})")
        new_entries.append(f"    [{cid}] = {{\n{body}\n    }},")
        new_consts.append(f"#define {enum} {cid}")

    # Insert string arrays before the card table.
    table_start = cards_text.index("const struct TcgCardInfo gTcgCards")
    cards_text = (
        cards_text[:table_start]
        + ARRAY_MARKER + "\n"
        + "\n".join(new_arrays) + "\n\n"
        + cards_text[table_start:]
    )

    # Insert card entries before the closing table brace (the last "\n};").
    table_start = cards_text.index("const struct TcgCardInfo gTcgCards")
    table_end = cards_text.index("\n};", table_start)
    cards_text = (
        cards_text[:table_end]
        + "\n" + ENTRY_MARKER + "\n"
        + "\n".join(new_entries)
        + cards_text[table_end:]
    )

    total = next_id - 1
    cards_text = re.sub(r"const u16 gTcgCardCount = NUM_TCG_CARDS;",
                        "const u16 gTcgCardCount = NUM_TCG_CARDS;", cards_text)

    # Constants: insert before NUM_TCG_CARDS and update the count.
    num_match = re.search(r"#define NUM_TCG_CARDS\s+\d+", const_text)
    if not num_match:
        raise SystemExit("NUM_TCG_CARDS not found")
    const_text = (
        const_text[:num_match.start()]
        + CONST_MARKER + "\n"
        + "\n".join(new_consts) + "\n\n"
        + f"#define NUM_TCG_CARDS {total}"
        + const_text[num_match.end():]
    )

    CARDS.write_text(cards_text, encoding="utf-8", newline="\n")
    CONSTANTS.write_text(const_text, encoding="utf-8", newline="\n")

    # Keep the unused-card report honest: the 32 surrogates are intentionally
    # not part of the 215 base decks; they are used by trainer parties/decks.
    report = ROOT / "tools/unused_deck_cards.txt"
    if report.exists():
        report_text = report.read_text(encoding="utf-8")
        marker = "# Species surrogates (432..463) are intentionally not part of the base decks."
        if marker not in report_text:
            report.write_text(
                report_text.rstrip() + "\n\n" + marker + "\n",
                encoding="utf-8", newline="\n")

    print(f"[OK] Added {len(SPECIES_ORDER)} species surrogate cards ({max(cards)+1}..{total}).")


if __name__ == "__main__":
    main()
