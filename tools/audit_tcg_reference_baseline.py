#!/usr/bin/env python3
"""Audit the frozen TCG 1 / TCG 2 reference cross-check baseline.

The baseline is versioned in test/tcg/reference_crosscheck_baseline.json. When
the local reference decompilations are present, this script recomputes the
card-set counts, exact-label data/attack/animation differences and catalog
mapping differences. Catalog-side effect counts and confirmed discrepancy slots
are always recomputed so Phase 4 cannot silently drift from the frozen list.
"""

import glob
import json
import os
import re
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
sys.path.insert(0, str(ROOT / "tools"))
os.chdir(ROOT)

import tcg_asm_parser

BASELINE_PATH = ROOT / "test/tcg/reference_crosscheck_baseline.json"
ALLOWLIST_PATH = ROOT / "test/tcg/bench_attack_allowlist.json"
BASELINE_VERSION = 2
errors = []

baseline = json.loads(BASELINE_PATH.read_text(encoding="utf-8"))
if baseline.get("version") != BASELINE_VERSION:
    errors.append(
        f"reference baseline version is {baseline.get('version')!r}, "
        f"expected {BASELINE_VERSION}"
    )


def read_reference(path):
    raw = Path(path).read_bytes()
    try:
        return raw.decode("utf-8")
    except UnicodeDecodeError:
        return raw.decode("latin-1")


def load_reference_texts(root):
    texts = {}
    for tf in glob.glob(str(ROOT / root / "src/text/**/*.asm"), recursive=True):
        content = read_reference(tf)
        for block in re.split(r"\n(?=[A-Za-z0-9_]+:)", content):
            lines = block.strip().splitlines()
            if not lines:
                continue
            m = re.match(r"^([A-Za-z0-9_]+):", lines[0])
            if not m:
                continue
            parts = []
            for line in lines[1:]:
                s = line.strip()
                mt = re.match(r'^(?:text|line)\s+"([^"]*)"', s)
                if mt:
                    parts.append(mt.group(1))
                elif s.startswith("done"):
                    break
            if parts and m.group(1) not in texts:
                texts[m.group(1)] = " ".join(parts)
    return texts


def parse_reference_cards(root, files):
    texts = load_reference_texts(root)
    cards = {}
    blocks = 0
    for rel in files:
        content = read_reference(ROOT / rel)
        for chunk in re.split(r"\n(?=[A-Za-z0-9_]+Card:)", content):
            lines = chunk.strip().splitlines()
            if not lines:
                continue
            m = re.match(r"^([A-Za-z0-9_]+)Card:", lines[0])
            if not m:
                continue
            blocks += 1
            label = m.group(1)
            if label in cards:
                continue
            card = {
                "label": label,
                "attacks": [],
                "power": None,
                "type": None,
                "hp": None,
                "stage": None,
                "weakness": None,
                "resistance": None,
                "retreat": None,
                "name_lbl": None,
                "trainer_desc": None,
            }
            cur = None
            after = False
            for raw in lines[1:]:
                code, _, comment = raw.partition(";")
                code = code.strip()
                comment = comment.strip().lower()
                if not code:
                    if comment in ("attack 1", "attack 2", "pokemon power"):
                        cur = {
                            "name_lbl": None,
                            "damage": 0,
                            "category": "DAMAGE_NORMAL",
                            "anim": None,
                        }
                        card["attacks"].append(cur)
                    continue
                if comment == "type":
                    card["type"] = code.split()[1]
                elif comment == "name" and cur is None:
                    card["name_lbl"] = code.split()[1]
                elif comment == "hp":
                    card["hp"] = int(code.split()[1])
                elif comment == "stage":
                    card["stage"] = code.split()[1]
                elif comment == "retreat cost":
                    after = True
                    card["retreat"] = int(code.split()[1])
                elif comment == "weakness":
                    card["weakness"] = code.split()[1]
                elif comment == "resistance":
                    card["resistance"] = code.split()[1]
                elif card["type"] == "TYPE_TRAINER" and comment == "description":
                    if code.startswith("tx"):
                        card["trainer_desc"] = code.split()[1]
                elif cur is not None and not after:
                    p = code.split(None, 1)
                    if comment == "name":
                        cur["name_lbl"] = p[1] if p and p[0] == "tx" else None
                    elif comment == "damage":
                        cur["damage"] = int(p[1])
                    elif comment == "category":
                        cur["category"] = p[1]
                    elif comment == "animation":
                        cur["anim"] = p[1]
            card["attacks"] = [a for a in card["attacks"] if a["name_lbl"]]
            card["power"] = next(
                (a for a in card["attacks"] if a["category"] == "POKEMON_POWER"), None
            )
            card["attacks"] = [
                a for a in card["attacks"] if a["category"] != "POKEMON_POWER"
            ]
            cards[label] = card
    return cards, texts, blocks


def norm(value):
    return re.sub(r"[^a-z0-9]+", " ", (value or "").lower()).strip()


def card_name(card, texts):
    return norm(texts.get(card["name_lbl"], card["name_lbl"]))


# Catalog-side checks always run.
catalog_text = (ROOT / "src/data/tcg_cards.h").read_text(
    encoding="utf-8", errors="replace"
)
strings = {
    m.group(1): m.group(2)
    for m in re.finditer(
        r'static const u8 (sCard[A-Za-z0-9_]+)\[\] = _\("((?:\\.|[^"\\])*)"\);',
        catalog_text,
    )
}


def unquote(ref):
    return strings.get(ref, ref)


catalog = {}
for cid_s, body in re.findall(
    r"\n    \[(\d+)\] = \{\n(.*?)\n    \},", catalog_text, re.S
):
    cid = int(cid_s)

    def field(name):
        found = re.search(r"\.%s\s*=\s*([^,\n]+)," % name, body)
        return found.group(1).strip() if found else None

    catalog[cid] = {
        "name": unquote(field("name")),
        "move1Name": unquote(field("move1Name"))
        if field("move1Name") != "NULL"
        else None,
        "move2Name": unquote(field("move2Name"))
        if field("move2Name") != "NULL"
        else None,
        "move1Effect": field("move1Effect"),
        "move2Effect": field("move2Effect"),
    }

base_ids = [cid for cid in catalog if cid <= 431]
surrogate_ids = [cid for cid in catalog if cid > 431]
if len(base_ids) != baseline["catalog"]["base_cards"]:
    errors.append(
        f"catalog base card count is {len(base_ids)}, "
        f"expected {baseline['catalog']['base_cards']}"
    )
if len(surrogate_ids) != baseline["catalog"]["species_surrogates"]:
    errors.append(
        f"catalog surrogate count is {len(surrogate_ids)}, "
        f"expected {baseline['catalog']['species_surrogates']}"
    )
if len(catalog) != baseline["catalog"]["total_cards"]:
    errors.append(
        f"catalog total is {len(catalog)}, expected {baseline['catalog']['total_cards']}"
    )

allowlist = json.loads(ALLOWLIST_PATH.read_text(encoding="utf-8"))
if allowlist.get("version") != 2 or allowlist.get("entries"):
    errors.append("bench_attack_allowlist.json must be version 2 with 0 pending entries")

effect_counts = {}
for cid in base_ids:
    card = catalog[cid]
    for slot in (1, 2):
        if card[f"move{slot}Name"]:
            effect = card[f"move{slot}Effect"]
            effect_counts[effect] = effect_counts.get(effect, 0) + 1
if effect_counts != baseline["catalog_effect_slot_counts"]:
    errors.append(
        "catalog effect slot counts changed; update the Phase 4 baseline and bump its version"
    )
    expected = baseline["catalog_effect_slot_counts"]
    for effect in sorted(set(effect_counts) | set(expected)):
        if effect_counts.get(effect) != expected.get(effect):
            errors.append(
                f"  {effect}: current={effect_counts.get(effect)} baseline={expected.get(effect)}"
            )

resolved = baseline.get("resolved_effect_discrepancies", [])
if len(resolved) != 32:
    errors.append(f"expected 32 resolved effect discrepancies, found {len(resolved)}")
rules_c = read_reference(ROOT / "src/tcg_attack_rules.c")
if "sTcgAttackRules[]" not in rules_c or "TcgAttackRules_ModifyDamage" not in rules_c:
    errors.append("H4.4 attack rule table/resolver is missing from src/tcg_attack_rules.c")
for entry in resolved:
    cid = int(entry["card_id"])
    card = catalog.get(cid)
    if card is None:
        errors.append(f"effect discrepancy card {cid} is missing from the catalog")
        continue
    name_field = "move1Name" if card["move1Name"] == entry["move"] else "move2Name"
    effect_field = "move1Effect" if name_field == "move1Name" else "move2Effect"
    if card[name_field] != entry["move"]:
        errors.append(
            f"effect discrepancy card {cid} {entry['card']}: move {entry['move']!r} not found"
        )
    elif card[effect_field] != entry["resolved_effect"]:
        errors.append(
            f"resolved effect discrepancy card {cid} {entry['card']} / {entry['move']}: "
            f"expected {entry['resolved_effect']}, found {card[effect_field]}"
        )

# Reference-side checks run when both local decompilations are present.
ref1 = ROOT / "poketcg"
ref2 = ROOT / "poketcg2-en"
if ref1.is_dir() and ref2.is_dir():
    t1, texts1, blocks1 = parse_reference_cards(
        "poketcg", ["poketcg/src/data/cards.asm"]
    )
    t2, texts2, blocks2 = parse_reference_cards(
        "poketcg2-en",
        ["poketcg2-en/src/data/cards1.asm", "poketcg2-en/src/data/cards2.asm"],
    )
    n1 = {k: v for k, v in t1.items() if "ENERGY" not in (v["type"] or "")}
    n2 = {k: v for k, v in t2.items() if "ENERGY" not in (v["type"] or "")}
    names1 = {card_name(c, texts1) for c in n1.values()}
    names2 = {card_name(c, texts2) for c in n2.values()}

    actual_sets = {
        "poketcg": {
            "raw_card_blocks": blocks1,
            "non_energy_cards": len(n1),
            "unique_names": len(names1),
        },
        "poketcg2_en": {
            "raw_card_blocks": blocks2,
            "non_energy_cards": len(n2),
            "unique_names": len(names2),
        },
    }
    if actual_sets != baseline["reference_card_sets"]:
        errors.append(
            f"reference card-set counts differ from baseline: {actual_sets}"
        )
    only1 = sorted(names1 - names2)
    only2 = sorted(names2 - names1)
    if only1 != baseline["tcg1_only_names"]:
        errors.append(f"TCG1-only card names differ: {only1}")
    if only2 != baseline["tcg2_only_names"]:
        errors.append(f"TCG2-only card names differ from frozen baseline ({len(only2)} names)")

    def attack_names(card, texts):
        return [texts.get(a["name_lbl"], a["name_lbl"]) for a in card["attacks"]]

    for diff in baseline["card_data_differences"]:
        label = diff["card"]
        if label not in t1 or label not in t2:
            errors.append(f"reference difference card {label} is missing from a decomp")
            continue
        a, b = t1[label], t2[label]
        field_name = diff["field"]
        if field_name == "attacks":
            va, vb = attack_names(a, texts1), attack_names(b, texts2)
        elif field_name == "power":
            va, vb = a["power"] is not None, b["power"] is not None
        else:
            va, vb = a.get(field_name), b.get(field_name)
        if va != diff["tcg1"] or vb != diff["tcg2"]:
            errors.append(
                f"reference difference {label}.{field_name}: "
                f"current TCG1={va!r} TCG2={vb!r}, baseline TCG1={diff['tcg1']!r} TCG2={diff['tcg2']!r}"
            )

    for diff in baseline["animation_differences"]:
        label = diff["card"]
        if label not in t1 or label not in t2:
            errors.append(f"animation difference card {label} is missing from a decomp")
            continue
        def find_anim(card, texts):
            for attack in card["attacks"]:
                if norm(texts.get(attack["name_lbl"], attack["name_lbl"])) == norm(diff["move"]):
                    return attack["anim"]
            return None
        va, vb = find_anim(t1[label], texts1), find_anim(t2[label], texts2)
        if va != diff["tcg1"] or vb != diff["tcg2"]:
            errors.append(
                f"animation difference {label} / {diff['move']}: "
                f"current TCG1={va!r} TCG2={vb!r}, baseline TCG1={diff['tcg1']!r} TCG2={diff['tcg2']!r}"
            )

    # Catalog base cards follow TCG2 parse order.
    source_cards = tcg_asm_parser.parse_cards(tcg_asm_parser.load_texts())
    merged_texts = tcg_asm_parser.load_texts()
    if len(source_cards) != 431:
        errors.append(f"expected 431 TCG2 base cards, parsed {len(source_cards)}")
    name_diffs = {int(x["card_id"]): x for x in baseline["catalog_name_differences"]}
    for cid, source in enumerate(source_cards, 1):
        source_name = merged_texts.get(source["name_lbl"], source["name_lbl"])
        current_name = catalog[cid]["name"]
        if cid in name_diffs:
            expected = name_diffs[cid]
            if current_name != expected["catalog_name"] or source_name != expected["reference_name"]:
                errors.append(
                    f"catalog name difference {cid}: current={current_name!r} "
                    f"source={source_name!r} differs from baseline"
                )
        elif current_name != source_name:
            errors.append(
                f"unlisted catalog name difference {cid}: " f"source={source_name!r} catalog={current_name!r}"
            )
    print("Reference sources present: TCG1 and TCG2 checks executed.")
else:
    print("Reference sources not present: catalog-side baseline checks only.")

print(f"TCG reference baseline v{BASELINE_VERSION}")
print(f"  catalog cards: {len(catalog)} ({len(base_ids)} base + {len(surrogate_ids)} surrogates)")
print(f"  resolved effect discrepancies: {len(resolved)}")
print(f"  card data differences: {len(baseline['card_data_differences'])}")
print(f"  animation differences: {len(baseline['animation_differences'])}")
print(f"  name differences: {len(baseline['catalog_name_differences'])}")

if errors:
    print("\nErrors:")
    for error in errors:
        print(f"  ERROR {error}")
    sys.exit(1)
print("\nOK: catalog and reference cross-check match baseline v2 (all discrepancies resolved)")
