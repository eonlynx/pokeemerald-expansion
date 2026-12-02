# TCG Pocket Overhaul — Living Document

This document tracks the architecture overhaul that turns the FireRed TCG Pocket
implementation into a stable, explicit, testable engine. It is updated in every
phase commit. `docs/tcg.md` remains the original technical specification and is
updated once, at the end of the overhaul, when the architecture is final.

Last updated: Phase C.

---

## 1. Initial audit summary

### 1.1. Root causes found

1. **Doubles-battle leakage.** TCG is a 1v1 game, but the engine still accepted
   two-trainer/partner/doubles setups and the trainer data marked 103 parties as
   `Double Battle: Yes`. This produced extra battlers, doubled AI paths and
   send-out logic that did not belong to TCG Pocket.
2. **The hand was stored as synthetic `struct Pokemon` in `gParties`.** A card
   is not a party member. Projecting hand cards into
   `gParties[B_TRAINER_PLAYER]` forced the party menu to double as a hand menu,
   corrupted field/bench state, and made hand cards inherit RPG-only concepts
   (HP bars, fainted status, party ordering).
3. **The opening Active flow was split and had a fallback.** The intro printed a
   prompt, opened the party menu, waited in `WAIT_FOR_INITIAL_MON`, and could
   restore a remembered card through `TcgRestoreInitialActive`. That created
   double-menu paths, swallowed the Poké Ball send-out animation, and could
   leave the intro waiting forever if the fallback did not run.
4. **Card HP was not part of a single projection contract.** TCG HP is card
   metadata, not a species/level stat. `CreateTempMonFromCardId` calls
   `CreateMon(..., level 1, ...)`, which calculates level-1 vanilla stats, then
   overwrites `MON_DATA_MAX_HP`/`MON_DATA_HP`. `struct Pokemon` stores those
   fields, but `struct BoxPokemon` does **not** store `maxHP` or `HP`; it stores
   `hpLost` and recomputes stats from level/species/IVs. A party card that is
   copied to the PC therefore loses its card max HP, and `BoxMonToMon` can
   subtract a card-sized `hpLost` from a level-1 max HP, underflowing or clamping
   to 0. UI code then patched HP/status locally in Summary/PC instead of fixing
   the projection at the source.
5. **Old views and icon shortcuts survived the TCG conversion.** The legacy
   party menu still had TCG hand branches, the vanilla PC still had TCG-specific
   conditionals, and Trainer cards were rendered by loading item art over a
   placeholder Pokémon icon. Six per-slot item palettes could exhaust the GBA's
   16 OBJ palettes and corrupt or reset sprite graphics.
6. **Documentation drift.** `docs/tcg.md` still describes the hand as a
   `party_menu.c` feature and documents the old item-icon palette tags. It must
   be rewritten after the new architecture is complete.

### 1.2. Architecture decisions

- **`TcgHand` owns the hand.** A fixed `u16 cardId[10]` list with count and
  scroll. It never creates `struct Pokemon` and never writes `gParties`.
- **`TcgField` owns field metadata.** Card identity, evolution depth/stack and
  per-turn placement/evolution bookkeeping live here. `gParties` is only the
  engine-facing projection of the on-field Pokémon.
- **`TcgHandUi` owns the hand screen.** A dedicated 2x3 card grid with scroll,
  Summary, play/evolve/use actions and real card icons. It is not the party menu.
- **`TcgCardIcon` owns card icon rendering.** Pokémon cards use their species
  icon; Trainer Item/Supporter cards use their real `equivItemId` item icon.
  `SPECIES_UNOWN` is only a hidden 32x32 tile donor whose tile block is
  overwritten before the sprite becomes visible.
- **The battle lifecycle is explicit.** `TCG_PHASE_INTRO`,
  `TCG_PHASE_CHOOSE_ACTIVE` and `TCG_PHASE_BATTLE` replace implicit
  `activeMonPlaced` checks and restore fallbacks.
- **Card-to-Pokémon projection will be centralized.** Phase D introduces one
  contract that creates/projects card mons with card HP and status consistency,
  including the `BoxPokemon`/PC path. UI-specific HP patches are removed.
- **Old views are replaced, not patched.** Phase E audits every `HAND`/`DECK`
  entry point so TCG flows never reopen the unadapted party menu or vanilla PC.

---

## 2. Roadmap status

| Phase | Scope | Status | Commit |
|:--|:--|:--|:--|
| A | Normalize every TCG battle to singles | ✅ Completed | `a6999abfc2` |
| B | Decouple `TcgHand`/`TcgField` from `gParties` | ✅ Completed | `b9d1709073` |
| C | Explicit opening Active flow | ✅ Completed | This phase commit (hash backfilled at the start of Phase D) |
| D | Centralized card→Pokémon HP/status contract | ⏳ Next | — |
| E | Visual replacement audit + icon/palette budget | ⏳ Pending | — |
| F | Rules/state/effects audit vs `poketcg`/`poketcg2-en` | ⏳ Pending | — |
| G | Legacy cleanup, script cleanup, warnings, final docs | ⏳ Pending | — |

> A Git commit cannot contain its own hash. Phase C's hash is recorded in the
> Phase D documentation commit, and every later phase follows the same rule.

---

## 3. Phase change log

### 3.1. Phase A — Singles normalization (`a6999abfc2`)

**Goal:** TCG is strictly 1v1. The engine must never create battlers 2/3 or
drive partner/doubles branches for a TCG battle.

**Implemented**
- Added `TcgBattle_NormalizeFormat()` and called it from:
  - `CB2_InitBattleInternal`
  - `InitBattleControllers`
  - `BattleSetup_StartTrainerBattle`
  - `BattleSetup_StartRematchBattle`
  - `BattleSetup_StartScriptedDoubleWildBattle`
- Added asserts in `InitBattleControllers` and `BattleStartClearSetData` that
  only two battlers exist.
- Removed two-trainer/partner/doubles branches, the rematch doubles branch,
  the scripted double-wild flag path, the second-wild `TryFormChange`, and the
  old `isHandView ? PARTY_LAYOUT_SINGLE` band-aid.
- Data fix: every `Double Battle: Yes` in `src/data/trainers.party` (77) and
  `src/data/trainers_frlg.party` (26) changed to `No`.

**Invariants guaranteed**
- A non-link, non-recorded TCG battle has exactly two battlers.
- No TCG battle reaches doubles-only party/controller logic.
- Scripted `double_battle` macros are neutralized even before Phase G removes
  them from the map scripts.

**Verification**
- Full build before the no-build rule: `EXIT 0`, `pokefirered.gba` 33,554,432
  bytes, EWRAM 232,996/262,144 B (88.88%), IWRAM 28,636/32,768 B (87.39%),
  ROM 25,219,328/33,554,432 B (75.16%).
- `git diff --check` clean.

### 3.2. Phase B — Hand/field decoupling (`b9d1709073`)

**Goal:** Stop using `gParties` as the hand and stop using the party menu as the
hand UI.

**Modules created**
- `include/tcg_hand.h`, `src/tcg_hand.c`: canonical 10-card hand.
- `include/tcg_field.h`, `src/tcg_field.c`: field slot metadata, play/evolve
  rules and engine projection.
- `include/tcg_hand_ui.h`, `src/tcg_hand_ui.c`: dedicated hand UI with 2x3 grid,
  scroll, actions, Summary and real icons.
- `include/tcg_card_icons.h`, `src/tcg_card_icons.c`: Pokémon/Trainer icon
  creation, hidden Unown tile donor, six-slot item palette pool with reuse.

**Removed**
- `SyncHandToPartyMenu`, `RestoreFieldFromPartyMenu`, `sIsFieldPartyBackedUp`
- `gTcgBattleState.viewingHandInPartyMenu`, `playerFieldParty`,
  `playerFieldPartyCount`, `playerHand`, `playerHandCount`, `handScrollOffset`
- `TryPlaceOrEvolveFromHand`, `RemoveCardFromPlayerHandAt`,
  `ResetTcgPartyMenuState`
- All TCG hand branches in `src/party_menu.c` (~443 lines), including
  `TAG_PARTY_ITEM_ICON`, hand scroll arrows and hand item-icon helpers.

**Integration**
- `battle_controller_player.c` opens `TcgHandUi` for both the normal HAND action
  and the opening Active choice.
- `CompleteWhenUsedHand` and `CompleteInitialActiveSelection` synchronize
  `TcgField` and the battler projection after the UI closes.
- `tcg.c` initializes/resets `TcgHand`/`TcgField`; powers, discard recovery and
  Trainer effects use `TcgHand_*`.
- `tcg_trainer_cards.c` operates on the hand API and the field projection.

**Invariants guaranteed**
- Hand cards never produce `struct Pokemon` and never enter
  `gParties[B_TRAINER_PLAYER]`.
- Trainer Item/Supporter cards always render their real `equivItemId` icon.
- `party_menu.c` only handles the on-field party (switch, faint replacement,
  Summary).

**Verification**
- `arm-none-eabi-gcc -fsyntax-only` on all new/modified files: no errors.
- `git diff --check` clean.
- Full build intentionally deferred by the no-build rule.

### 3.3. Phase C — Explicit opening Active flow (this commit)

**Goal:** The opening Active must be chosen by one explicit phase and one UI,
then hand control back to the intro so the normal Poké Ball send-out animation
plays without reopening a menu.

**Implemented**
- Added `enum TcgBattlePhase` (`TCG_PHASE_INTRO`, `TCG_PHASE_CHOOSE_ACTIVE`,
  `TCG_PHASE_BATTLE`) and `gTcgBattleState.phase`.
- Replaced the two intro states
  `BATTLE_INTRO_STATE_WAIT_FOR_TCG_CHOOSE_INITIAL_TEXT` and
  `BATTLE_INTRO_STATE_WAIT_FOR_INITIAL_MON` with one explicit
  `BATTLE_INTRO_STATE_TCG_CHOOSE_ACTIVE`.
- `PlayerOpenInitialActiveHand` now asserts that the battle is still in
  `TCG_PHASE_INTRO`, moves to `TCG_PHASE_CHOOSE_ACTIVE`, and opens
  `TcgHandUi_Open(TCG_HAND_CHOOSE_ACTIVE)`.
- After the player places a Basic, the intro state waits for `TcgHandUi` to close
  and the battle screen to be rebuilt, copies the mon to `gBattleMons`, sets
  `TCG_PHASE_BATTLE`, and returns to `PRINT_PLAYER_SEND_OUT_TEXT`. The existing
  intro then prints the send-out text and emits
  `BtlController_EmitIntroTrainerBallThrow`.
- Renamed the hand modes to `TCG_HAND_PLAY` / `TCG_HAND_CHOOSE_ACTIVE`.
- Renamed `OpenHandPartyMenuFromBattle` to `OpenTcgHandFromBattle` and
  `Task_OpenHandPartyMenuAfterFade` to `Task_OpenTcgHandAfterFade`.

**Removed**
- `TcgRestoreInitialActive` (declaration and definition).
- `gTcgBattleState.initialActiveCardId`.
- The `!gTcgBattleState.activeMonPlaced` branch in
  `PlayerHandleChooseAction`.
- `TcgField_PlayFromHand` (orphaned legacy entry point from the party-menu era).

**Invariants guaranteed**
- No TCG flow opens the party menu to choose the opening Active.
- The opening hand cannot be cancelled into a stuck intro.
- The Phase C flow never calls `PlayerHandleChooseAction` during the choice;
  an assert documents the invariant.
- The Poké Ball send-out animation is the first animation after the hand closes.

**Verification**
- `arm-none-eabi-gcc -fsyntax-only` on `tcg.c`, `tcg_field.c`, `battle_main.c`,
  `battle_controller_player.c`, `tcg_hand_ui.c`, `party_menu.c` and
  `tcg_trainer_cards.c`: no errors.
- `battle_main.c` only emits the known charmap string-length warnings caused by
  the syntax-check substitute macros, not by Phase C.
- `git diff --check` clean.
- No full build, per the no-build rule.

---

## 4. Mandatory directives and phase mapping

### Directive 1 — Living project documentation

`docs/tcg_overhaul.md` is created and updated in every phase commit with:

1. Initial audit summary and architecture decisions.
2. Roadmap status with completed hashes and the current phase.
3. Per-phase change log, removed patches and guaranteed invariants.

### Directive 2 — Root-cause fix for HP 0 / fainted cards (Phase D)

**Finding:** the problem is not one missing `SetMonData` call. It is a lossy
projection between three different models:

- `struct TcgCardInfo.maxHp` is the authoritative TCG HP.
- `struct Pokemon` has `hp` and `maxHP` fields, so
  `CreateTempMonFromCardId` can override them after `CreateMon`.
- `struct BoxPokemon` has neither field. It stores `hpLost:14` and recomputes
  stats from level/species/IVs through `BoxMonToMon`/`CalculateMonStats`.
  `BoxMonToMon` does `maxHP (level-1 vanilla) - hpLost`; when `hpLost` was
  calculated from card HP, the subtraction can underflow, clamp to 0, or produce
  an inconsistent max HP. Summary/PC then patched `MON_DATA_HP` and
  `MON_DATA_STATUS` locally to hide the symptom.

**Phase D contract to implement:**
- One creation API for card mons that always applies card HP, status 0, card ID,
  nickname and moves after `CreateMon`.
- One projection API for party/box/PC/summary views that derives max HP from the
  card ID (the single source of truth), never from level-1 base stats.
- One helper that prepares a `BoxPokemon`/summary view from a card ID without
  relying on `struct Pokemon.hp` surviving storage.
- Remove the per-screen HP/status patches in
  `src/pokemon_summary_screen.c`, `src/item_menu.c` and any PC/Bag equivalent
  once the contract is in place.

### Directive 3 — Visual audit and full old-view replacement (Phase E)

Entry points to audit:
- Battle action `HAND` and opening Active `HAND`.
- Start Menu `HAND`.
- Overworld/Bag/Summary card views.
- `DECK` from battle, Start Menu and overworld.
- PC Storage, including `DEFAULT DECKS`, `CUSTOM DECKS`, `CURRENT DECK`.
- Faint replacement and switch flows (these may legitimately use the on-field
  party menu, but must never show hand cards).

Acceptance criteria:
- `HAND` always opens `TcgHandUi` except when the engine genuinely needs an
  on-field replacement.
- `DECK` always opens the adapted PC deck view, never an unadapted vanilla box.
- `TcgHandUi` keeps the familiar party-menu presentation (grid, cursor, Summary
  on START) while showing real card icons and card metadata.
- The deck view keeps the familiar PC structure and uses a bounded, reusable
  icon palette allocator that never exhausts the 16 OBJ palettes or corrupts
  VRAM. Extend `TcgCardIcon` to PC/Bag with a build-time or runtime atlas and
  palette quantizer if needed.

### Directive 4 — Rules/state/effects audit against `poketcg`/`poketcg2-en` (Phase F)

Audit areas:
- Turn state machine: draw, Energy Zone, attach, attack, retreat, end turn,
  first-turn restrictions and side alternation.
- Special conditions: Poison, Burn, Sleep, Paralysis, Confusion, including
  checkup order, cure rules, bench immunity and evolution/retreat cures.
- Evolution, retreat cost, Bench placement, prizes, win/loss and direct faints.
- Pokémon Powers and Trainer Item/Supporter effects, including targeting,
  cancellation, discard and "no effect" paths.
- No accidental RPG behavior: no vanilla recoil, no stat stages, no abilities,
  no held-item effects, no deck-out loss, no Energy cards in the deck.

TCG Pocket filter (always applied):
- 20-card decks.
- One automatic Energy per turn from the deck's type pool, no Energy cards.
- 3 Bench slots.
- 3 Prize Points to win (card-specific prize values).
- No deck-out loss; hand limit 10.
- Maximum 2 copies per card and per species; at least 1 real Basic.

Cleanup:
- Remove orphaned functions, stale flags, old patches and compiler warnings.
- Verify all new code builds without warnings once full builds resume.

---

## 5. Non-negotiable invariants

1. TCG battles are 1v1 with two battlers; battlers 2/3 never drive TCG logic.
2. The hand is `TcgHand`; it never writes `gParties` and never creates synthetic
   `struct Pokemon` entries.
3. `gParties` is only the engine projection of the field.
4. Trainer Item/Supporter cards render their real `equivItemId` icon; no visible
   Unown or placeholder art.
5. The opening Active is chosen in `TCG_PHASE_CHOOSE_ACTIVE` through
   `TcgHandUi`, then the intro plays the Poké Ball send-out without reopening a
   menu.
6. `TcgHandUi` and the adapted deck view respect the GBA OBJ palette/tile budget.
7. TCG Pocket rules override vanilla RPG rules whenever they conflict.
8. `docs/tcg.md` is the final source of truth and is rewritten at the end of the
   overhaul; this document tracks the work until then.

---

## 6. Known documentation drift in `docs/tcg.md`

These sections are stale and will be rewritten in Phase G:

- Section 5, "Hand View (`src/party_menu.c`)": the hand no longer uses the party
  menu. Replace with `TcgHandUi`.
- Section 8, "Hand Management & Scroll Indicators (`src/party_menu.c`)": the
  scroll arrows and hand navigation now live in `src/tcg_hand_ui.c`.
- Section 11, "Hand Icon Palettes": `TAG_PARTY_ITEM_ICON` and
  `LoadTcgHandIconPalettes` no longer exist. Replace with the `TcgCardIcon`
  palette pool.
- Section 11, "Initial Active": replace the `WAIT_FOR_INITIAL_MON` description
  with `TCG_PHASE_CHOOSE_ACTIVE` and `BATTLE_INTRO_STATE_TCG_CHOOSE_ACTIVE`.
- Section 12.2: the "full build + syntax" verification paragraph predates the
  no-build rule; Phase C and later record syntax-only verification until the
  user resumes full builds.

---

## 7. Verification log

| Phase | Verification |
|:--|:--|
| A | Full build `EXIT 0`; sizes recorded above; `git diff --check` clean. |
| B | Syntax-only on all new/modified files; `git diff --check` clean; no full build. |
| C | Syntax-only on all modified files; known charmap warnings only in `battle_main.c`; `git diff --check` clean; no full build. |
