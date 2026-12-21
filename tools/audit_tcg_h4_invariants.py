#!/usr/bin/env python3
"""Audit the H4 hardening invariants (H4.1-H4.5).

Covers the contracts that were added across the Phase 1-5 H4 series:
  * every RULE_DAMAGE/RULE_POST card slot has one unique TcgAttackRule row and
    every rule phase used by the table is implemented;
  * the retired generic TCG effects are gone and the legacy single-target Bench
    sniper is restricted to the two explicitly interactive moves;
  * OBJ palette allocation stays bounded and fails closed;
  * the player flow watchdog and its deterministic ROM tests remain wired;
  * stack/card conservation helpers and the retry-safe pending-card cleanup
    remain present;
  * the H4.5 limited-card redesigns keep their updated catalog text.
"""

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


cards = read(ROOT / "src/data/tcg_cards.h")
moves = read(ROOT / "src/data/moves_info.h")
rules_c = read(ROOT / "src/tcg_attack_rules.c")
rules_h = read(ROOT / "include/tcg_attack_rules.h")
effects_h = read(ROOT / "include/constants/battle_move_effects.h")
tcg_c = read(ROOT / "src/tcg.c")
tcg_h = read(ROOT / "include/tcg.h")
battle_util = read(ROOT / "src/battle_util.c")
controller = read(ROOT / "src/battle_controller_player.c")
trainer_cards = read(ROOT / "src/tcg_trainer_cards.c")
trainer_rules = read(ROOT / "src/tcg_trainer_rules.c")
resolution = read(ROOT / "src/battle_move_resolution.c")
flow_h = read(ROOT / "include/tcg_flow.h")
flow_c = read(ROOT / "src/tcg_flow.c")
card_icons = read(ROOT / "src/tcg_card_icons.c")
bench_ui = read(ROOT / "src/tcg_bench_ui.c")
interface = read(ROOT / "src/battle_interface.c")
flow_test = read(ROOT / "test/tcg/tcg_flow.c")
trainer_test = read(ROOT / "test/tcg/tcg_trainers.c")
effects_test = read(ROOT / "test/tcg/tcg_effects_baseline.c")

# ---------------------------------------------------------------------------
# 1. TcgAttackRule coverage and phase handlers
# ---------------------------------------------------------------------------
blocks = {
    int(m.group(1)): m.group(2)
    for m in re.finditer(r"\n    \[(\d+)\] = \{\n(.*?)\n    \},", cards, re.S)
}


def field(body, name):
    m = re.search(r"\." + name + r"\s*=\s*([^,\n]+),", body)
    return m.group(1).strip() if m else None


card_rule_slots = set()
bench_sniper_slots = set()
for cid, body in blocks.items():
    for slot in (1, 2):
        if field(body, f"move{slot}Name") in (None, "NULL"):
            continue
        effect = field(body, f"move{slot}Effect")
        if effect in ("EFFECT_TCG_RULE_DAMAGE", "EFFECT_TCG_RULE_POST"):
            card_rule_slots.add((cid, slot - 1))
        if effect == "EFFECT_TCG_BENCH_SNIPER":
            bench_sniper_slots.add((cid, slot - 1))

arr_start = rules_c.find("static const struct TcgAttackRule sTcgAttackRules[] = {")
arr_end = rules_c.find("\n};", arr_start)
if arr_start < 0 or arr_end < 0:
    errors.append("H4.4: TcgAttackRule table is missing from src/tcg_attack_rules.c")
    rule_array = ""
else:
    rule_array = rules_c[arr_start:arr_end]

card_constants = {}
for line in read(ROOT / "include/constants/tcg_cards.h").splitlines():
    m = re.match(r"#define\s+(CARD_[A-Z0-9_]+)\s+(\d+)\s*$", line)
    if m:
        card_constants[m.group(1)] = int(m.group(2))

rule_rows = {}
used_damage_kinds = set()
used_post_kinds = set()
rule_array_nocomments = re.sub(r"//[^\n]*", "", rule_array)
for m in re.finditer(r"RULE\((.*?)\),", rule_array_nocomments, re.S):
    args = [a.strip() for a in m.group(1).split(",")]
    if len(args) != 12:
        errors.append(f"H4.4: malformed RULE entry with {len(args)} args: {m.group(0)[:80]}")
        continue
    try:
        card_id = int(args[0]) if args[0].isdigit() else card_constants[args[0]]
        key = (card_id, int(args[1]))
    except (ValueError, KeyError):
        errors.append(f"H4.4: non-numeric RULE key: {m.group(0)[:80]}")
        continue
    if key in rule_rows:
        errors.append(f"H4.4: duplicate TcgAttackRule entry for card {key[0]} slot {key[1]}")
    rule_rows[key] = args
    if args[2] != "TCG_DMG_NONE":
        used_damage_kinds.add(args[2])
    if args[7] != "TCG_POST_NONE":
        used_post_kinds.add(args[7])

missing_rules = sorted(card_rule_slots - set(rule_rows))
extra_rules = sorted(set(rule_rows) - card_rule_slots)
if missing_rules:
    errors.append(f"H4.4: rule card slots without a TcgAttackRule row: {missing_rules[:10]}")
if extra_rules:
    errors.append(f"H4.4: TcgAttackRule rows without a RULE_* card slot: {extra_rules[:10]}")
if len(rule_rows) < 179:
    errors.append(f"H4.4/H4.5: expected at least 179 rule rows, found {len(rule_rows)}")

for key, args in rule_rows.items():
    card = blocks.get(key[0])
    if card is None:
        errors.append(f"H4.4: rule row card {key[0]} is outside the catalog")
        continue
    move = field(card, f"move{key[1] + 1}")
    if move in (None, "MOVE_NONE"):
        errors.append(f"H4.4: rule row {key} points at an empty move slot")
    # Unknown enum tokens are compile errors, but keep the audit explicit.
    for token in (args[2], args[7], args[8], args[9], args[10], args[11]):
        if token.startswith("TCG_") and token not in rules_h:
            errors.append(f"H4.4: rule row {key} uses undeclared token {token}")

modify_body = function_body(rules_c, "s32 TcgAttackRules_ModifyDamage(")
apply_post_body = function_body(rules_c, "void TcgAttackRules_ApplyPost(")
for kind in sorted(used_damage_kinds):
    if kind not in modify_body:
        errors.append(f"H4.4: damage kind {kind} has no ModifyDamage branch")
for kind in sorted(used_post_kinds):
    if kind not in apply_post_body:
        errors.append(f"H4.4: post kind {kind} has no ApplyPost branch")
if "TCG_DMG_" in rules_h and "TCG_POST_" in rules_h:
    pass
else:
    errors.append("H4.4: TcgAttackRule kind enums are missing")

# Retired generic effects must not come back in data or the enum.
for retired in (
    "EFFECT_TCG_SHIELD_NEXT_TURN",
    "EFFECT_TCG_DRAW_CARD",
    "EFFECT_TCG_SWITCH_OPPONENT",
    "EFFECT_TCG_FORCE_SWITCH",
    "EFFECT_TCG_INFLICT_BURN",
    "EFFECT_TCG_PLUS_20_NEXT_TURN",
    "EFFECT_TCG_COIN_OR_NOTHING",
    "EFFECT_TCG_DISCARD_ALL_ENERGY",
    "EFFECT_TCG_SCALING_BENCH",
    "EFFECT_TCG_SCALING_DAMAGE_TARGET",
):
    for label, text in (("effects enum", effects_h), ("tcg.h", tcg_h),
                        ("catalog", cards), ("moves_info", moves)):
        if retired in text:
            errors.append(f"H4.5: retired effect {retired} still appears in {label}")

if bench_sniper_slots != {(179, 0), (289, 0), (295, 1)}:
    errors.append(
        "H4.5: EFFECT_TCG_BENCH_SNIPER must be limited to Spark and Dark Mind, "
        f"found {sorted(bench_sniper_slots)}"
    )
if "EFFECT_TCG_RULE_DAMAGE" not in effects_h or "EFFECT_TCG_RULE_POST" not in effects_h:
    errors.append("H4.4: RULE move effects are missing from the battle effect enum")

# ---------------------------------------------------------------------------
# 2. Bounded OBJ palette allocation and fail-closed icon/bench paths
# ---------------------------------------------------------------------------
for marker in (
    "#define TCG_ITEM_PALETTE_COLORS 16",
    "TAG_TCG_ITEM_PAL",
    "palNum = LoadSpritePalette(&spritePalette);",
    "if (palNum == 0xFF)",
    "if (palNum == 0xFF)\n        {\n            DestroySprite",
    "FreeSpritePaletteByTag(TAG_TCG_ITEM_PAL)",
):
    if marker not in card_icons:
        errors.append(f"H4.1: shared item palette guard missing marker {marker!r}")
if card_icons.count("LoadSpritePalette(") != 1:
    errors.append("H4.1: TcgCardIcon must load exactly one shared OBJ palette")
if "FreeAllSpritePalettes();" not in flow_test:
    errors.append("H4.1/H4.2: tcg_flow.c fixture must release OBJ palettes between tests")
for marker in (
    "if (IndexOfSpritePaletteTag(TAG_TCG_BENCH_ARROW_PAL) == 0xFF)",
    "if (LoadSpritePalette(&palette) == 0xFF)",
    "FreeSpriteTilesByTag(TAG_TCG_BENCH_ARROW_TILE)",
):
    if marker not in bench_ui:
        errors.append(f"H4.1: bench arrow palette fail-closed guard missing {marker!r}")
if "if (palNum == 0xFF)" not in interface or "gSprites[iconId].oam.paletteNum = palNum;" not in interface:
    errors.append("H4.1: UpdateTcgBenchIcon does not guard the palette bank")
if "gSprites[iconId].oam.paletteNum =\n            IndexOfSpritePaletteTag" in interface:
    errors.append("H4.1: UpdateTcgBenchIcon still assigns the palette tag directly")

# ---------------------------------------------------------------------------
# 3. Player flow watchdog and deterministic flow tests
# ---------------------------------------------------------------------------
for marker in (
    "struct TcgFlowGuard",
    "TCG_FLOW_PLAYER_HANG_FRAMES",
    "TCG_FLOW_PLAYER_RECOVER_FRAMES",
    "TCG_FLOW_PLAYER_UI_RETURN_FRAMES",
    "TCG_FLOW_DIGGER_MAX_FLIPS",
    "TcgFlowGuard_Update",
    "TcgPlayerFlow_TickWatchdog",
):
    if marker not in flow_h:
        errors.append(f"H4.2: flow contract missing {marker}")
if "TcgFlowGuard_Update" not in flow_c or "TcgFlowGuard_Arm" not in flow_c:
    errors.append("H4.2: flow guard implementation is incomplete")
for marker in (
    "TcgPlayerFlow_BeginWatch",
    "TcgPlayerFlow_TickWatchdog",
    "TcgFlowGuard_Update",
    "TCG_FLOW_PLAYER_RECOVER_FRAMES",
):
    if marker not in controller:
        errors.append(f"H4.2: player flow watchdog wiring missing {marker}")
for marker in (
    "TcgPlayerFlow_BeginWatch",
    "TcgPlayerFlow_TickWatchdog",
    "TcgPlayerFlow_SetStage",
    "FreeAllSpritePalettes",
):
    if marker not in flow_test:
        errors.append(f"H4.2: tcg_flow.c lacks deterministic watchdog coverage {marker}")
host_main = ROOT / "build/tcg_host_test/main.c"
if host_main.is_file():
    host_text = read(host_main)
    for marker in ("TcgFlowGuard_Update", "TcgFlowGuard_Arm", "TestFlowGuardDeadlineAndProgress"):
        if marker not in host_text:
            errors.append(f"H4.2: native harness lacks watchdog coverage {marker}")

# ---------------------------------------------------------------------------
# 4. Card/stack conservation and selector cleanup contracts
# ---------------------------------------------------------------------------
return_body = function_body(tcg_c, "bool8 TcgReturnSlotToHand(")
for marker in ("fieldCardStack", "fieldCardDepth", "TCG_HAND_MAX", "TcgClearFieldCardStack"):
    if marker not in return_body:
        errors.append(f"H4.3/H4.4: TcgReturnSlotToHand lost stack/capacity guard {marker}")
for marker in (
    "CollectFieldSlotCards",
    "TcgHand_ReturnCard",
    "RecordDiscardedCard",
    "TcgTrainerCards_CancelPendingUse",
    "TcgTrainerRules_ShouldConsume",
):
    if marker not in trainer_cards and marker not in trainer_rules:
        errors.append(f"H4.3: trainer conservation marker missing {marker}")
if "TcgPlayer_StartBenchSniperSelection" not in controller or "TcgBenchSniper_Begin" not in controller:
    errors.append("H3.94/H4.5: pre-attack Bench selector wiring is missing")
if "TcgAttackRules_IsBenchOnly" not in controller or "TcgAttackRules_IsBenchOnly" not in resolution:
    errors.append("H4.4/H4.5: rule Bench-only animation selection is missing")
for marker in ("TcgPower_SelectionRequired", "TcgPower_BuildSelectionList", "TcgPower_CancelPendingUse"):
    if marker not in controller and marker not in tcg_c:
        errors.append(f"H4.4: Power selection marker missing {marker}")
for marker in (
    "Trainer_ExpectConservation",
    "TcgTrainerCards_BuildSelectionList",
    "CARD_POKEMON_RETRANSFER",
    "CARD_HERE_COMES_TEAM_ROCKET",
    "CARD_CHALLENGE",
    "CARD_POKEDEX",
):
    if marker not in trainer_test:
        errors.append(f"H4.3/H4.5: tcg_trainers.c lacks coverage marker {marker}")
if "H4.3: a failed consumed Trainer card stays in hand or discard" not in effects_test:
    errors.append("H4.3: failed-Trainer conservation baseline is missing")

# ---------------------------------------------------------------------------
# 5. H4.5 limited-card redesign descriptions and dead fallback removal
# ---------------------------------------------------------------------------
if "Default utility" in tcg_c:
    errors.append("H4.5: dead default Power fallback is still present")
for name, needle in (
    ("Firegiver", "Burns foe"),
    ("Trickery", "top 2"),
    ("Peek", "Reveal top card"),
    ("Matter Exchange", "Draw 2"),
    ("Special Delivery", "draw 2"),
    ("Clairvoyance", "draw 1"),
):
    if needle not in cards:
        errors.append(f"H4.5: redesigned {name} description is missing {needle!r}")
for needle in ("Discard 1 Energy", "Draw 1 per Dark", "Look at top 4", "Shuffle Evolution"):
    if needle not in cards:
        errors.append(f"H4.5: redesigned Trainer description is missing {needle!r}")
if "TcgReorderPriority" in trainer_cards:
    errors.append("H4.5: dead TcgReorderPriority helper is still present")
if "TcgApplyBenchSniper" not in battle_util:
    errors.append("H3.94: legacy Bench sniper single-target path disappeared unexpectedly")

print("TCG H4 hardening invariants (H4.1-H4.5)")
print(f"  TcgAttackRule rows: {len(rule_rows)} | card RULE slots: {len(card_rule_slots)}")
print(f"  legacy Bench sniper slots: {len(bench_sniper_slots)}")
if errors:
    print("\nErrors:")
    for error in errors:
        print(f"  ERROR {error}")
    sys.exit(1)
print("\nOK: attack-rule coverage, palette/flow/conservation and H4.5 cleanups hold")
