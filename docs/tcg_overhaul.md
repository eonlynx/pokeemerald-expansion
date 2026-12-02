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
- **Card-to-Pokémon projection is centralized.** Phase D introduced one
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
| C | Explicit opening Active flow | ✅ Completed | `90b051c3a2` |
| D | Centralized card→Pokémon HP/status contract + TCG-only faints/prizes | ✅ Completed | This commit (hash backfilled at the start of Phase E) |
| E | Visual replacement audit + icon/palette budget | ⏳ Pending | — |
| F | Rules/state/effects audit vs `poketcg`/`poketcg2-en` | ⏳ Pending | — |
| G | Legacy cleanup, script cleanup, warnings, final docs | ⏳ Pending | — |

> A Git commit cannot contain its own hash. Phase D's hash is recorded in the
> Phase E documentation commit, and every later phase follows the same rule.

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

### 3.3. Phase C - Explicit opening Active flow (`90b051c3a2`)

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

### 3.4. Phase D - Card projection contract and TCG-only faints (this commit)

**Goal:** Make card HP/status consistent at the source and make faint / prize /
promotion resolution a single TCG-owned operation, both for attack damage and for
direct Trainer/Power damage.

**Implemented**
- Added `include/tcg_mon.h` / `src/tcg_mon.c` as the single card projection
  contract:
  - `CreateTempMonFromCardId()` is now the canonical `Pokemon` constructor for a
    card. It creates a level-1 mon, applies the card nickname, card max HP,
    current HP = max HP, status 0, card ID, moves/PP, and shiny flag. Setting
    max HP before HP forces `BoxPokemon.hpLost = 0`.
  - `TcgMon_InitBoxMonFromCard()` is the canonical direct `BoxPokemon`
    constructor and copies a card-created box, so `hpLost` starts at 0.
  - `TcgMon_ProjectBoxMon()` validates the card ID/species/nickname and
    reconstructs a card box through `CreateTempMonFromCardId()`, never through
    the vanilla level-1 `hpLost` arithmetic.
  - `TcgMon_GetCardMaxHp()` is the only fallback point for card HP (card value,
    then 50).
- `BoxMonToMon()` now delegates card boxes to `TcgMon_ProjectBoxMon()` before
  the vanilla copy/`CalculateMonStats` path. This fixes the real root cause:
  `BoxPokemon` has no max HP, so `hpLost` must never be subtracted from a
  level-1 recomputed max HP.
- `PopulateBoxWithDeck()` creates boxes through `TcgMon_InitBoxMonFromCard()`.
- Removed the Summary HP/status patches:
  - Deleted `RestoreSummaryMonHp()`.
  - `CopyMonToSummaryStruct()` now copies party mons directly and projects box
    cards through the contract (legacy zero-card-ID deck fallback retained).
  - `ExtractMonSkillStatsData()` now reads `MON_DATA_HP`/`MON_DATA_MAX_HP`
    directly; it no longer forces `cardInfo->maxHp` or full HP for box mode.
- `CalculateMonStatsCont()` now returns early for card mons, so core stat
  recalculation, healing or form-change paths cannot overwrite card max HP by
  interpreting the card ID (stored in EXP) as experience.
- Added `BATTLE_TYPE_TCG` (bit 14) and set it in
  `TcgBattle_NormalizeFormat()` so battle code can identify TCG battles
  explicitly without guessing from party state.
- Added the single TCG faint resolver:
  - `Tcg_ResolveFaints()` is idempotent and resolves both sides/slots.
  - `TcgResolveFaintSlot()` discards the whole evolution stack and energies,
    awards prizes once, promotes the first living Bench card, synchronizes
    `gTcgField`, updates `gBattleMons`, and handles Bench Out.
  - `TcgHandleDirectFaints()` now just calls `Tcg_ResolveFaints(FALSE)`.
  - `HandleFaintedMonActions()` routes all TCG battles to
    `Tcg_HandleFaintedMonActions()` before the vanilla faint state machine.
  - `Tcg_HandleFaintedMonActions()` queues at most one switch-in animation per
    promoted battler and never opens `openpartyscreen`.
  - Removed the old inline TCG prize/discard block from
    `HandleFaintedMonActions()`; the vanilla path is restored for link/recorded
    battles.
  - Bench-sniper damage now calls `Tcg_ResolveFaints(FALSE)` after setting HP to
    0 instead of duplicating prize/discard logic.
  - Sinkhole damage queues the TCG switch-in path with
    `Tcg_ResolveFaints(TRUE)`.
- Added `BattleScript_TcgFaintedMon`, which jumps directly to the send-out part
  of the existing faint script, skipping the party screen.

**Removed**
- Summary `fullHp`/`zeroStatus` overrides and `RestoreSummaryMonHp()`.
- The old TCG prize/discard/promotion block inside
  `HandleFaintedMonActions()`.
- Duplicate bench-sniper prize/discard logic in `ApplyModifiersAfterDmgRoll`.

**Invariants guaranteed**
- A card box projected to `struct Pokemon` always has card max HP, current HP
  derived from `hpLost` (clamped, never underflowed to 0), and status 0.
- Direct damage and normal attack faints resolve through the same function.
- A faint is discarded and scored exactly once; the slot is cleared before any
  later faint pass sees it.
- TCG promotion never opens the vanilla party menu; the switch-in animation
  comes from `BattleScript_TcgFaintedMon`.
- Evolution stacks, energies and `gTcgField` metadata move with the promoted
  card.
- No TCG Pocket rule changed: 20-card decks, Energy Zone, 3 Bench slots, prize
  values/targets, no deck-out and status rules remain exactly as documented in
  `docs/tcg.md`.

**Verification**
- `arm-none-eabi-gcc -fsyntax-only` on `tcg_mon.c`, `tcg.c`, `pokemon.c`,
  `pokemon_summary_screen.c`, `battle_util.c`, `battle_main.c`,
  `battle_controller_player.c`, `pokemon_storage_system.c`, `tcg_field.c`,
  `tcg_hand_ui.c` and `tcg_trainer_cards.c`: no errors.
- `battle_main.c` only emits the known charmap substitute-macro warnings.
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

**Phase D contract implemented:**
- One creation API for card mons (`CreateTempMonFromCardId`) that always applies
  card HP, status 0, card ID, nickname and moves after `CreateMon`.
- One projection API (`TcgMon_ProjectBoxMon` via `BoxMonToMon`) for
  party/box/PC/summary views that derives max HP from the card ID (the single
  source of truth), never from level-1 base stats.
- One box constructor (`TcgMon_InitBoxMonFromCard`) that starts with
  `hpLost = 0` and status 0.
- Per-screen HP/status patches removed from
  `src/pokemon_summary_screen.c`; `src/item_menu.c` and
  `src/pokemon_storage_system.c` already use the creation/projection path.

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

## 5. Hidden-failure risk register

Every known hidden failure from the initial audit is assigned to a phase. No item
is allowed to remain unassigned. "D" is the current phase; E/F/G are tracked
debts, not forgotten work. This includes the explicitly named items:
`CreateTask()` returning 0, `AllocateMonSpritesGfx()` NULL checks, the
`AddItemIconSprite()` heap template, the double prize/discard between
`TcgHandleDirectFaints()` and `HandleFaintedMonActions()`, orphan evolutions in
`ValidateDeck()`, and the destructive `itemId <= 25` cleanup in
`EnsureStarterDeckCardsInBag()`.

| ID | Hidden failure / evidence | Impact | Phase | Required resolution |
|:--|:--|:--|:--|:--|
| D-1 | `struct BoxPokemon` has no `hp`/`maxHP`; it stores `hpLost`. `BoxMonToMon` subtracts `hpLost` from a level-1 recomputed max HP, so card damage underflows/clamps to 0. Summary/PC patched HP/status locally. | Cards appear fainted or with wrong HP after a PC/Summary round-trip. | **D ✅ Completed** | One creation/projection contract. `CreateTempMonFromCardId` is the only card creation path; `BoxMonToMon` delegates card boxes to it; `hpLost=0`, `status=0`, real card max HP. Remove Summary HP/status patches. |
| D-2 | `TcgHandleDirectFaints()` and `HandleFaintedMonActions()` both discard, award prizes and clear energies for the same 0-HP card. | Double prizes/discard, possible instant loss/win. | **D ✅ Completed** | One idempotent `Tcg_ResolveFaints()` used by direct damage and normal faints. Resolution checks species/HP, clears the slot, awards once and queues at most one animation per promoted battler. |
| D-3 | `HandleFaintedMonActions()` executes `BattleScript_HandleFaintedMon`, which reaches `openpartyscreen BS_FAINTED` for trainer battles. | Vanilla party menu opens during TCG promotion. | **D ✅ Completed** | TCG path uses `BattleScript_TcgFaintedMon`, which jumps directly to the send-out animation; no `openpartyscreen`. |
| D-4 | Promotion copies the bench mon to slot 0 and swaps energies/stacks, but does not resync `gTcgField.slots[side][0]` and the promoted bench slot. | `TcgField` evolution/action metadata points at the fainted card after promotion. | **D ✅ Completed** | `Tcg_ResolveFaints()` syncs both active and promoted slots through `TcgField_SyncSlotFromMon`. |
| D-5 | `GetBoxMonData(box, MON_DATA_MAX_HP)` returns 0 because `BoxPokemon` has no max HP field. | Any UI reading a box mon's max HP directly shows 0. | **D ✅ / E** | D centralizes projection; E audits every UI read and forbids direct box max-HP reads. |
| D-6 | `CreateTask()` returns `0` when the 16-task table is full. TCG calls in `tcg_hand_ui.c`, `battle_controller_player.c` and `battle_controller_opponent.c` use the ID without checking. | Corrupts task 0, softlocks hand/trainer/turn flows. | **E (UI tasks) / G (battle tasks)** | E adds a checked task helper for `TcgHandUi`; G replaces all remaining unchecked TCG `CreateTask` calls with a shared failure path. |
| D-7 | `AllocateMonSpritesGfx()` in `reshow_battle_screen.c` does not check either `AllocZeroed` result before dereferencing. | NULL dereference/crash after a fragmented heap when returning from hand/PC. | **E** | Check both allocations; fail into a safe return-to-battle path instead of dereferencing NULL. |
| D-8 | `AddItemIconSprite()` allocates a `struct SpriteTemplate` on the heap, stores it in `sprite->template`, then frees it immediately. It also leaks loaded sheet/palette tags when sprite creation fails. | Dangling template pointer and palette/tile leaks in Bag/PC/Summary. | **E** | Replace the heap template with a static/templated path (or keep it alive until sprite destruction) and free tags on every failure path. |
| D-9 | `TcgCardIcon` has only six item-palette slots and a nearest-palette fallback that can return palette 0. PC/Bag still use separate item-icon paths. | Wrong item colors, OBJ palette exhaustion, VRAM corruption in 20-card decks. | **E** | Extend the bounded allocator to PC/Bag; build a shared atlas/quantized palette pool; assert invalid fallbacks. |
| D-10 | `TcgHandUi_OpenInternal` ignores `CreateTask` failure; `TcgHandUi_OpenSummary` destroys the task and can fail to recreate it on return. | Hand UI never runs or cannot reopen after Summary. | **E** | Checked task creation with a recoverable close path and a deterministic Summary return. |
| D-11 | Start Menu has no `HAND` entry; `MENU_ACTION_POKEMON` currently calls `ShowDeckStorageSystem` (DECK). | Player cannot open the TCG hand outside battle; menu labels are misleading. | **E** | Audit every HAND/DECK entry point and wire them to `TcgHandUi` / adapted deck view respectively. |
| D-12 | `ValidateDeck()` checks size, Basic, quantities and species copies but not orphan evolutions (Stage 1 without its Basic, Stage 2 without its Stage 1). | Invalid decks can be set current and become unplayable. | **F** | Add evolution-line validation matching `tools/validate_all_decks.py` and keep the runtime/data validators in sync. |
| D-13 | `EnsureStarterDeckCardsInBag()` deletes every `itemId <= 25` from `POCKET_ITEMS_LEG` on every call. | Destroys legitimate legacy items and is not idempotent by save version. | **G** | Gate the migration behind a one-time save flag and delete only known obsolete starter entries, never a raw ID range. |
| D-14 | 18 map scripts still contain `double_battle` macros. | Scripts request doubles before `TcgBattle_NormalizeFormat()` neutralizes them. | **G** | Remove/replace the macros and add a data check that no TCG map script requests doubles. |
| D-15 | `docs/tcg.md` still documents the hand as `party_menu.c`, `TAG_PARTY_ITEM_ICON`, `LoadTcgHandIconPalettes` and `WAIT_FOR_INITIAL_MON`. | Documentation contradicts the shipped architecture. | **G** | Rewrite the affected sections after Phase F; keep this living document as the phase tracker until then. |
| D-16 | `TcgBattle_NormalizeFormat()` skips link/recorded battles; TCG link behavior is undefined and can still use vanilla faint/party logic. | Link/recorded TCG battles can diverge from 1v1 TCG rules. | **F** | Decide and document link support; either normalize a dedicated TCG link path or reject TCG link battles explicitly. |
| D-17 | `CreateMon(..., level 1, ...)` computes vanilla stats, then `SetMonCardId` writes the card ID into EXP; `GetLevelFromMonExp` interprets that ID as experience. | Box projection can compute a bogus level/stats before the card HP override. | **D ✅ / F** | D normalizes card projection to level 1 and card HP; F audits any remaining level/EXP reads for card mons. |
| D-18 | `TcgCardIcon` uses `SPECIES_UNOWN` as a hidden tile donor. If the tile overwrite or palette load fails, the sprite can become visible as Unown. | Visible placeholder art violates the Trainer-card icon rule. | **E** | Fail closed: destroy the sprite and return `MAX_SPRITES` rather than exposing the donor; add a visual assertion/check. |
| D-19 | `TcgHandleDirectFaints()` only updates data; callers must refresh battler sprites/healthboxes. Any new caller that forgets leaves stale graphics. | Stale 0-HP Active or old sprite after direct damage. | **D ✅ / E** | D documents and centralizes data resolution; E adds a single refresh helper used by every direct-faint caller. |
| D-20 | `TcgField_PlayBasic()` updates `gPartiesCount` only for the player; opponent party count is maintained elsewhere. | Bench/party counts can drift for the opponent after trainer effects. | **F** | Audit every `gPartiesCount` writer and make field slot counts derive from `TcgField_GetCount()` for both sides. |
| D-21 | `TcgHandUi` palette slot tags (`55200+`) and window/palette indices are fixed constants shared with other UI paths. | Tag collisions can corrupt item or mon icon palettes. | **E** | Reserve a dedicated tag range and assert tag uniqueness at UI open. |
| D-22 | `TcgHandUi` destroys/recreates graphics around Summary; if `ShowPokemonSummaryScreen` fails or returns without the callback, the hand stays closed. | Softlock after Summary. | **E** | Add a close/reopen fallback and keep the hand task state explicit. |
| D-23 | `ValidateDeck()` accepts card ID 0 gaps as long as total count is 20; some callers may write partially filled decks. | A deck can pass with 20 counted cards but invalid zero holes depending on caller. | **F** | Validate every slot 0..19 is non-zero and belongs to an owned card; keep the script validator as the reference. |
| D-24 | `HandleFaintedMonActions()` uses `gBattleMons[...].hp == 0` as its only faint test and has no TCG resolved marker. | Any path that zeroes party data without zeroing `gBattleMons` can replay a faint. | **D ✅ Completed** | The shared resolver is idempotent on party data; `HandleFaintedMonActions` routes TCG battles to it before the vanilla test. |

---

## 6. Non-negotiable invariants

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

## 7. Known documentation drift in `docs/tcg.md`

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
- Section 11, "Deck Summary HP/Status": the `CopyMonToSummaryStruct()` HP/status
  override no longer exists; card HP now comes from `TcgMon_ProjectBoxMon()`.
- Section 12.2: the "full build + syntax" verification paragraph predates the
  no-build rule; Phase C and later record syntax-only verification until the
  user resumes full builds.

---

## 8. Verification log

| Phase | Verification |
|:--|:--|
| A | Full build `EXIT 0`; sizes recorded above; `git diff --check` clean. |
| B | Syntax-only on all new/modified files; `git diff --check` clean; no full build. |
| C | Syntax-only on all modified files; known charmap warnings only in `battle_main.c`; `git diff --check` clean; no full build. |
| D | Syntax-only on the new contract and all modified files; known charmap warnings only in `battle_main.c`; `git diff --check` clean; no full build. |
d. |
