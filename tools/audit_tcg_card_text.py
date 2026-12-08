#!/usr/bin/env python3
"""Audit TCG text width and the PKMN -> Pokemon normalization.

Widths are computed from the real FireRed FONT_NORMAL glyph table
(gFontNormalLatinGlyphWidths). The table is indexed by glyph id; for the Latin
font the glyph id is the ASCII byte minus 0x20, while the accented e uses
CHAR_e_ACUTE (0x1B). Control codes in braces are zero-width.

Window budgets:
  * card memo (description)          18 tiles = 144 px
  * move description (x = 6)         20 tiles = 160 px - 6 px = 154 px
  * Power description                18 tiles = 144 px
  * battle message box               26 tiles = 208 px
  * action prompt                     14 tiles = 112 px
"""

import re
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
errors = []


def read(path):
    return path.read_text(encoding="utf-8", errors="replace")


fonts = read(ROOT / "src/fonts.c")
match = re.search(r"gFontNormalLatinGlyphWidths\[\]\s*=\s*\{(.*?)\};", fonts, re.S)
if not match:
    print("ERROR: gFontNormalLatinGlyphWidths not found")
    sys.exit(1)
widths = [int(x) for x in re.findall(r"\d+", match.group(1))][:96]


def text_width(text):
    total = 0
    for ch in text:
        if ch == "é":
            total += widths[0x1B]
        elif ch == "É":
            total += widths[0x06]
        elif 0x20 <= ord(ch) < 0x7F:
            total += widths[ord(ch) - 0x20]
        else:
            total += 6
    return total


def visible(line):
    return re.sub(r"\{[^}]*\}", "", line)


def check_lines(label, value, budget):
    for line in value.split("\\n"):
        line = visible(line)
        if not line:
            continue
        w = text_width(line)
        if w > budget:
            errors.append(f"{label}: {line!r} is {w}px > {budget}px")


cards = read(ROOT / "src/data/tcg_cards.h")
strings = {
    m.group(1): m.group(2)
    for m in re.finditer(r'static const u8 (sCard[A-Za-z0-9_]+)\[\] = _\("((?:\\.|[^"\\])*)"\);', cards)
}

budgets = {
    "sCardDesc": 144,
    "sCardM1Desc": 154,
    "sCardM2Desc": 154,
    "sCardPwrDesc": 144,
    "sCardName": 144,
    "sCardM1Name": 144,
    "sCardM2Name": 144,
    "sCardPwrName": 144,
}
counts = {k: 0 for k in budgets}
for key, value in strings.items():
    for prefix, budget in budgets.items():
        if key.startswith(prefix + "_"):
            counts[prefix] += 1
            check_lines(key, value, budget)
            break

msg = read(ROOT / "include/tcg_message.h")
macros = re.findall(r'#define\s+(TCG_TEXT_[A-Z0-9_]+)\s+COMPOUND_STRING\("((?:\\.|[^"\\])*)"\)', msg)
prompt_names = {
    "TCG_TEXT_SELECT_PKMN",
    "TCG_TEXT_CHOOSE_PKMN",
    "TCG_TEXT_CHOOSE_FOE_PKMN",
    "TCG_TEXT_DO_WHAT_WITH",
    "TCG_TEXT_FOE_IN_PLAY",
}
for name, value in macros:
    budget = 112 if (name in prompt_names or name.endswith("_PROMPT")) else 208
    check_lines(name, value, budget)

# H3.93b: FireRed's UI convention is POKéMON (all caps + é); mixed-case
# Pokémon appears only in a few dialogue/credits lines. The GBC PKMN
# abbreviation must not remain in TCG display strings. The only allowed
# exception is the 9-tile stage label, where "Stage 1 POKéMON" is 68 px and
# would overflow the 63 px budget, so it keeps the short {PKMN} placeholder.
for path in [ROOT / "include/tcg_message.h", ROOT / "src/tcg_message.c",
             ROOT / "src/tcg.c", ROOT / "src/battle_controller_player.c",
             ROOT / "src/pokemon_summary_screen.c", ROOT / "src/party_menu.c"]:
    text = read(path)
    for line_no, line in enumerate(text.splitlines(), 1):
        is_literal = 'COMPOUND_STRING("' in line or '_("' in line
        if not is_literal:
            continue
        if "Pokémon" in line:
            errors.append(f"{path.name}:{line_no}: TCG literal uses mixed-case Pokémon instead of POKéMON")
        if "{PKMN}" in line:
            allowed = path.name == "pokemon_summary_screen.c" and any(
                tag in line for tag in ("Basic {PKMN}", "Stage 1 {PKMN}", "Stage 2 {PKMN}"))
            if not allowed:
                errors.append(f"{path.name}:{line_no}: TCG UI still uses {{PKMN}}")

print("Card text widths (FONT_NORMAL px):")
for prefix, budget in budgets.items():
    print(f"  {prefix:14s} {counts[prefix]:4d} strings, budget {budget}px")
print(f"  battle macros   {len(macros):4d} macros, budgets 208px/112px")
print(f"  POKéMON width   {text_width('POKéMON')}px  "
      f"(Pokémon {text_width('Pokémon')}px, PKMN {text_width('PKMN')}px)")

if errors:
    print("\nErrors:")
    for error in errors:
        print(f"  ERROR {error}")
    sys.exit(1)
print("\nOK: every TCG display line fits its FireRed window budget")
