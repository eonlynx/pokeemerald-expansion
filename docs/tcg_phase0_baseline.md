# TCG Overhaul Phase 0 Baseline (H4.0)

This document records the Phase 0 audit and test baseline. Phase 0 does not
change functional game code. The tests listed here intentionally expose the
open H4.1, H4.3 and H4.4 bugs; they stay red until their implementation phases
fix them.

## 1. Test layers and runner

- **Native host harness:** `build/tcg_host_test/` is ignored by git and
  compiles the real pure TCG modules (`tcg_hand.c`, `tcg_turn.c`, `tcg_field.c`,
  `tcg_trainer_rules.c`, `tcg_trainer_cards.c`) with minimal host stubs.
- **Static audits:** every `tools/audit_*.py` plus `tools/validate_all_decks.py`
  runs through `tools/run_tcg_audits.py`.
- **ROM tests:** `test/tcg/*.c` use the project test runner. `test/tcg/` and
  `build/tcg_host_test/` cover the same open bugs where the pure modules allow.
- **Unified entry point:** `tools/run_tcg_tests.py` builds/runs the native
  harness, runs `tools/run_tcg_audits.py`, and runs `mgba-rom-test` when the
  emulator tool and a test ROM/ELF are present. Missing ROM artifacts are
  reported as `SKIP`, never as a silent pass.

Command:

```text
py -3 tools/run_tcg_tests.py
```

The native baseline currently reports **75 checks, 5 failures**. The five
failures are intentional and belong to H4.3/H4.4 below.

## 2. Open baseline tests that must fail now

| Phase | Test | Current bug exposed |
|:--|:--|:--|
| **H4.1** | `test/tcg/tcg_render_baseline.c`: `TcgAnim_Reset restores Active visibility, position and priority` | `TcgAnim_Reset()` leaves the Active sprite hidden, displaced (`x2`/`y2`) and at priority 0. |
| **H4.1** | `test/tcg/tcg_render_baseline.c`: `Bench icon palette reload must not bind a missing palette (0xFF)` | `UpdateTcgBenchIcon()` assigns the failed `IndexOfSpritePaletteTag()` result `0xFF`; in the 4-bit OAM field this becomes OBJ bank 15 instead of preserving bank 0. |
| **H4.3** | `test/tcg/tcg_effects_baseline.c` + host harness: `failed consumed Trainer card stays in hand or discard` | A failed consumed Trainer card (`Bill's Teleporter`, `Sleep!`) is removed from hand and never discarded or returned, so it disappears. |
| **H4.4** | `test/tcg/tcg_effects_baseline.c` + host harness: `Sleep and Imakuni? must respect status immunity` | `Sleep!` and `Imakuni?` call status setters without checking `TcgSideCanReceiveStatus()`, bypassing Thick Skinned. |
| **H4.4** | `test/tcg/tcg_effects_baseline.c` + host harness: `Sleep precondition rejects a status-immune Active` | `TcgTrainerRules_CanUse(CARD_SLEEP, ...)` does not reject a status-immune Active. |
| **H4.4** | `test/tcg/tcg_effects_baseline.c`: `Go Underground must not block Power damage/counters` | `TcgPowerDamageSlot()` blocks damage from Pokémon Powers when the target is a Benched Dugtrio/Diglett with Go Underground; Go Underground only blocks attack damage. |

Passing baseline invariants already present in `test/tcg/` and the host
harness: ten-slot hand bounds and conservation, turn ownership/duplicate start
rejection, unique field-action ids, animation acquire/release exclusivity,
healthbox/Bench OAM priority and subpriority, YES/NO group priority scope,
cursor palette separation, and the two existing `test/tcg/tcg_invariants.c`
checks.

## 3. Frozen Bench attack allowlist

The 21 multi-target, own-Bench or switch-Bench attacks that still use the
single-target `EFFECT_TCG_BENCH_SNIPER` model are frozen in
`test/tcg/bench_attack_allowlist.json` (version 1, frozen by H4.0, resolved in
H4.4). `tools/audit_tcg_effect_parity.py` fails when an unlisted attack appears
or when a listed attack disappears without an explicit allowlist version bump.

| Card id | Card | Move | Family | Active damage |
|--:|:--|:--|:--|--:|
| 14 | Butterfree | Whirlwind | switch | 20 |
| 22 | Arbok | Terror Strike | switch | 10 |
| 24 | Dark Arbok | Poison Vapor | multi-bench | 10 |
| 53 | Venomoth | Stir Up Twister | switch | 20 |
| 100 | Rapidash | Kick Away | switch | 20 |
| 156 | Dark Starmie | Spinning Shower | multi-bench | 0 |
| 173 | Articuno | Blizzard | own-bench | 50 |
| 189 | Raichu | Gigashock | multi-bench | 30 |
| 190 | Dark Raichu | Surprise Thunder | multi-bench | 30 |
| 203 | Electrode | Chain Lightning | multi-bench | 20 |
| 222 | Dugtrio | Earthquake | own-bench | 70 |
| 223 | Dugtrio | Earth Wave | multi-bench | 30 |
| 236 | Dark Machoke | Knock Back | switch | 30 |
| 237 | Machamp | Fling | switch | 50 |
| 242 | Graveler | Boulder Smash | multi-bench | 30 |
| 243 | Graveler | Earthquake | own-bench | 50 |
| 253 | Dark Marowak | Bone Headbutt | switch | 20 |
| 312 | Pidgey | Whirlwind | switch | 10 |
| 314 | Pidgeotto | Whirlwind | switch | 20 |
| 316 | Pidgeot | Gale | switch | 20 |
| 332 | Dark Clefable | Dark Song | multi-bench | 20 |

## 4. Historical non-regression checklist

Every previously fixed TCG bug class is captured in two machine-readable
places:

- `test/tcg/non_regression_checklist.tsv`: human-readable NR-01..NR-32 matrix
  with the historical phase and automated guard.
- `tools/audit_tcg_non_regression.py`: executes the source-level guards and
  verifies the TSV has no missing or unbacked row.

The matrix covers the historical failures explicitly requested for Phase 0:
message ownership/order and printer waits, healthbox lifecycle and priority,
sprite/OAM priorities, both halves of player/rival Retreat and switch, the
rival-first intro and tray ordering, KO promotion cleanup/fallback, Bench Out
priority, HAND 7-10 tables and Summary bounds, continuous Energy Burn,
interactive Bench-sniper selection, absolute Active visibility after
animations, window/textbox palette ownership, and all earlier H3.x guards.
Runtime baselines in `test/tcg/*.c` and the host harness complement the static
rows for the behaviors that can execute outside the GBA.

## 5. Quick animation and layer audit additions for Phase 1

The Phase 0 pass also found these concrete animation/render risks not fully
covered by the earlier hotfixes. They are recorded here as the Phase 0
baseline and were resolved in H4.1 (see `docs/tcg_overhaul.md` section 100):

1. **Bench selection arrow palette failure:** `TcgBenchUi_EnsureArrowGraphics()`
   does not check the return of `LoadSpritePalette()`. On OBJ palette
   exhaustion it latches `sTcgBenchArrowSheetLoaded = TRUE`, so the arrow can
   stay missing, and it clones the live BG0 tile 1 instead of a static asset.
2. **Bench arrow not in the layer ownership:** `TcgBenchUi_UpdateArrow()`
   always writes `oam.priority = 0`; it is not included in
   `TcgBench_SetGroupPriority()`, `TcgBench_RestoreGroupPriority()`,
   `TcgBattle_EnsureHealthboxPriority()`, or the YES/NO sweep.
3. **Unchecked healthbox ids in the generic animation hook:**
   `UpdateOamPriorityInAllHealthboxes()` indexes `gSprites[]` with
   `gHealthboxSpriteIds[i]`, the linked right half, and the healthbar id without
   validating `MAX_SPRITES`/`SPRITE_NONE`/`inUse`. A stale or failed healthbox
   can cause an out-of-bounds priority write.
4. **Animation acquire/queue state overloaded:** `TcgAnim_Acquire()` and
   `TcgAnim_Release()` reuse `sTcgAnimCount`, which is also the queued-request
   count consumed by `Task_TcgAnimQueue()`. The exclusive animation owner
   should use a separate flag, and queue overflow should not silently discard
   the oldest request.
5. **Reset/restore asymmetry:** `TcgAnim_Reset()` does not run the Active
   sprite restore (covered by the H4.1 failing baseline), and
   `TcgAnim_RestoreBattleVisuals()` returns early when `gMain.callback2` is not
   `BattleMainCB2`. Phase 1 should make both paths leave sprites, blend
   registers, Bench group and palette ownership in one deterministic state.
6. **Timeout path cancellation:** the Energy and animation queue timeouts call
   `TcgAnim_Reset()` while an animation may still own sprite slots; Phase 1
   should verify that releasing the animation owner also releases its temporary
   palettes/tiles before the menu layer is rebuilt.

## 6. Reference cross-check

The catalog and rules were also cross-checked against both reference
decompilations, `poketcg` (TCG 1) and `poketcg2-en` (TCG 2). The frozen
discrepancy inventory and the Phase 4 resolution checklist are in
`docs/tcg_phase4_checklist.md` and
`test/tcg/reference_crosscheck_baseline.json`.
