#!/usr/bin/env python3
"""Audit TCG hand bounds and animation-species boundaries.

H3.60 crash: gAnimBattlerSpecies was built for four battler slots in a
two-battler format, and HandleSpeciesGfxDataChange wrote gParties through a raw
gBattlerPartyIndexes value. A stale party slot supplied species 9539 to
GetBattlerYDelta and Oak/Bill animations exposed it. This script keeps the
source-level guards from regressing.
"""

import re
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
errors = []


def read(path):
    return path.read_text(encoding="utf-8", errors="replace")


# 1. No direct opponent-hand push outside the bounded helper.
for path in list(ROOT.glob("src/*.c")) + list(ROOT.glob("src/**/*.c")):
    text = read(path)
    for match in re.finditer(r"gTcgBattleState\.opponentHand\s*\[\s*gTcgBattleState\.opponentHandCount\s*\+\+\s*\]", text):
        line = text[:match.start()].count("\n") + 1
        errors.append(f"{path.relative_to(ROOT)}:{line}: direct opponentHand push; use TcgOpponentHandAdd()")

# 2. No raw gParties write through gBattlerPartyIndexes without a bounds guard.
gfx = read(ROOT / "src/battle_gfx_sfx_util.c")
if re.search(r"gParties\[[^\]]*\]\s*\[\s*gBattlerPartyIndexes", gfx):
    errors.append("src/battle_gfx_sfx_util.c: raw gParties[gBattlerPartyIndexes] write remains")
if "partyIndex < PARTY_SIZE" not in gfx and "gBattlerPartyIndexes[battlerAtk] < PARTY_SIZE" not in gfx:
    errors.append("src/battle_gfx_sfx_util.c: GHOST_UNVEIL path lacks the PARTY_SIZE guard")

# 3. Animation species cache only includes present battlers and clamps species.
anim = read(ROOT / "src/battle_anim.c")
if "gBattlerPositions[i] != B_POSITION_ABSENT" not in anim:
    errors.append("src/battle_anim.c: gAnimBattlerSpecies still reads absent battlers")
if "species >= NUM_SPECIES" not in anim:
    errors.append("src/battle_anim.c: animation species is not range-checked")

mons = read(ROOT / "src/battle_anim_mons.c")
if "if (species >= NUM_SPECIES)" not in mons:
    errors.append("src/battle_anim_mons.c: GetBattlerYDelta/Elevation lacks the species clamp")

# 4. Trainer animations must not use the ghost-unveil script, which writes a
#    vanilla opponent party slot and is not valid for TCG Trainer cards.
rules = read(ROOT / "src/tcg_trainer_rules.c")
if "B_ANIM_SILPH_SCOPED" in rules:
    errors.append("src/tcg_trainer_rules.c: Trainer rules still use B_ANIM_SILPH_SCOPED (GHOST_UNVEIL)")

# 5. Turn boundary must clamp hand state and sanitize species.
turn = read(ROOT / "src/tcg_turn.c")
for required in ("TcgClampHandState()", "TcgSanitizeBattleSpecies()"):
    if required not in turn:
        errors.append(f"src/tcg_turn.c: TcgTurn_Begin does not call {required}")

# 6. H3.73: summary navigation must be bounded for the TCG hand, including an
#    empty hand (0 - 1 must never become 255) and empty slots inside the range.
party = read(ROOT / "src/party_menu.c")
summary = read(ROOT / "src/pokemon_summary_screen.c")
if "handCount = TcgHand_GetCount()" not in party or "(handCount > 0) ? (handCount - 1) : 0" not in party:
    errors.append("H3.73: hand summary max index is not clamped for an empty hand")
if "startIndex > maxIndex" not in party:
    errors.append("H3.73: hand summary start slot is not clamped")
if "gPartyMenu.slotId >= TCG_HAND_MAX" not in party:
    errors.append("H3.73: Summary action does not reject empty hand slots")
if "if (monIndex > maxMonIndex)\n            monIndex = maxMonIndex;" not in summary:
    errors.append("H3.73: summary screen does not clamp the selected index")
if "MON_DATA_SPECIES) == SPECIES_NONE" not in summary:
    errors.append("H3.73: summary navigation does not skip empty slots")

# 7. H4.5: HAND slot 6 (seventh card) must not enter the vanilla Confirm
#    path. gPartyMenu.task is not set for battle hand menus, so treating slot 6
#    as Confirm called a null/stale task and reset the game on A.
if "static bool8 IsPartyMenuConfirmSlot(s8 slot)" not in party:
    errors.append("H4.5: missing HAND-safe Confirm slot predicate")
if "return !sViewingTcgHand && slot == PARTY_SIZE;" not in party:
    errors.append("H4.5: HAND slot 6 still aliases the vanilla Confirm slot")
if "if (IsPartyMenuConfirmSlot(*slotPtr))" not in party:
    errors.append("H4.5: HandleChooseMonSelection does not use the Confirm predicate")
if "if (*slotPtr == PARTY_SIZE)\n    {\n        gPartyMenu.task(taskId);" in party:
    errors.append("H4.5: unguarded PARTY_SIZE Confirm call remains in party menu")
if "bool8 Test_IsPartyMenuConfirmSlot(bool8 viewingTcgHand, s8 slot)" not in party:
    errors.append("H4.5: missing ROM test hook for the HAND Confirm predicate")

print("TCG hand/animation boundary audit")
if errors:
    for error in errors:
        print(f"  ERROR {error}")
    print(f"FAILED with {len(errors)} error(s)")
    sys.exit(1)

print("OK: hand writes are bounded and animation species are validated")
