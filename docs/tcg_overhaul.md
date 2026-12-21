# TCG Pocket Overhaul — Living Document

This document tracks the architecture overhaul that turns the FireRed TCG Pocket
implementation into a stable, explicit, testable engine. It is updated in every
phase commit. `docs/tcg.md` remains the original technical specification and is
updated once, at the end of the overhaul, when the architecture is final.

Last updated: H4.1 (Phase 1 sprites, palettes, priorities and animations).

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
- **Dense TCG views use a shared item palette atlas.** Trainer item icons are
  remapped into one 15-color OBJ palette, so a 20-card deck cannot exhaust the
  16 OBJ palette slots. Mon icon palettes are loaded on demand and failed closed
  if no slot remains.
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
| D | Centralized card→Pokémon HP/status contract + TCG-only faints/prizes | ✅ Completed | `737871a169` |
| E | Visual replacement audit + icon/palette budget | ✅ Completed | `cc5aacb538` |
| F | Rules/state/effects audit vs `poketcg`/`poketcg2-en` | ✅ Completed | `7c7fe24655` + follow-up `1a4e9528fd` |
| G | Legacy cleanup, battle text audit, warnings, final docs | ✅ Completed | `f215400573` |
| H | Direct parity audit against `poketcg/` and `poketcg2-en/` | ✅ Completed | This commit |

> A Git commit cannot contain its own hash. Phase F's follow-up hash
> (`1a4e9528fd`) and Phase G's hash (`f215400573`) are recorded here; the
> Phase H hash is available from `git log`.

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
- Scripted `double_battle` macros were neutralized by the format normalizer; a
  later audit confirmed no `double_battle` macros remain under `data/`.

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

### 3.4. Phase D - Card projection contract and TCG-only faints (`737871a169`)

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

### 3.5. Phase E - Visual replacement, shared icon atlas and UI hardening (`cc5aacb538`)

**Goal:** Remove the remaining TCG view/palette hazards: real item icons in
HAND/DECK/Bag, a bounded OBJ palette budget, no dangling sprite templates, and
fail-closed UI task creation.

**Implemented**
- Rebuilt `TcgCardIcon` around one shared 15-color item atlas:
  - Builds the atlas once from the Trainer cards' item palettes with a median-cut
    quantizer.
  - Remaps each item icon's 4bpp pixels into the atlas at copy time.
  - Loads exactly one OBJ palette for all Trainer item icons (`TAG_TCG_ITEM_PAL`).
  - Fails closed: if the shared palette or a mon icon palette cannot be loaded,
    the sprite is destroyed/not created; the hidden Unown donor is never left
    visible.
- PC deck view now uses the shared item atlas and remaps its Trainer icons before
  the VRAM copy. The old 12-tag item palette pool and nearest-color fallback were
  removed from `pokemon_storage_system.c`.
- PC mon icon palettes are loaded on demand per displayed species instead of
  loading the entire mon palette table; if no OBJ palette slot is available, the
  icon is skipped rather than rendered with a wrong palette.
- Fixed the `SpriteTemplate` lifetime bug in:
  - `AddItemIconSprite()` and `AddCustomItemIconSprite()` (heap/stack template
    freed while `sprite->template` still pointed at it),
  - the Bag Pokémon-card icon path (stack template),
  - `CreateMonIconSprite()` in `pokemon_icon.c` (stack template),
  - the PC storage mon icon wrapper (stack template).
  All now copy the template into an EWRAM-backed per-sprite template array.
- `AllocateMonSpritesGfx()` now returns `bool32`, checks both `AllocZeroed`
  results and frees partial allocations on failure. `ReshowBattleScreenAfterMenu()`
  checks the result and returns to the field instead of rebuilding a battle with
  NULL sprite buffers.
- `TcgHandUi_OpenInternal()` checks `CreateTask()`'s result/function before
  using the task ID. On failure it frees UI graphics, avoids task 0, restores
  `TCG_PHASE_INTRO` for an opening retry when needed, and returns to the battle
  reshow path.
- Entry-point audit:
  - Battle `HAND`, opening Active `HAND` → `TcgHandUi`.
  - Battle `DECK`, Start Menu DECK (`MENU_ACTION_POKEMON`, already labeled
    "DECK") → adapted PC deck storage.
  - Overworld Bag TCG pockets → real Pokémon/item icons; no vanilla party view.
  - Faint replacement/switch may use the on-field party menu by design, but
    never shows hand cards.
- Bag Trainer icons keep per-visible-slot item palettes (small, bounded list)
  with the real `equivItemId` art; the shared atlas covers the dense HAND/PC
  views.
- HAND and DECK share the exact same `TcgCardIcon` atlas, remap path and
  per-sprite static template storage. There is no separate hand-only palette
  pool, so the HAND fix and the DECK fix cannot drift apart.
- "Move Items" review: the vanilla PC mode preallocated only `MAX_ITEM_ICONS`
  (3) dedicated item palette slots and fixed tile sheets, then reused them per
  moving item. It could not scale to a 20-card deck and was unreachable from the
  TCG PC menu; Phase G removed it entirely (D-25).
- Card movement/PC audit: box-to-box and deck copies preserve the card ID in
  EXP; Summary from PC/box uses the card projection contract, and hand Summary
  uses `CreateTempMonFromCardId`. No HP/status field is manually carried across
  storage. D-25/D-26 were closed in Phase G.

**Removed**
- `TcgCardIcon`'s six-slot item palette pool and nearest-palette fallback.
- PC's `sItemPalTags` / `sLoadedItemIds` 12-palette item pool.
- Heap/stack `SpriteTemplate` lifetimes in the item/bag/mon icon paths.

**Invariants guaranteed**
- Trainer Item/Supporter cards always use `equivItemId` art.
- The hidden Unown tile donor is never visible; palette/tile failure is
  fail-closed.
- Dense TCG views use at most one shared item palette; mon icon palettes are
  loaded only for species actually displayed and are skipped if unavailable.
- No sprite keeps a pointer to a stack/heap template that has been freed.
- A full task table cannot make `TcgHandUi` hijack task 0.
- TCG entry points never open the vanilla party menu as a hand/deck view.

**Verification**
- `arm-none-eabi-gcc -fsyntax-only` on `tcg_card_icons.c`, `pokemon_icon.c`,
  `item_icon.c`, `item_menu_icons.c`, `pokemon_storage_system.c`,
  `battle_gfx_sfx_util.c`, `reshow_battle_screen.c`, `tcg_hand_ui.c`,
  `battle_main.c`, `battle_controller_player.c` and
  `pokemon_summary_screen.c`: no errors.
- `battle_main.c` only emits the known charmap substitute-macro warnings.
- `git diff --check` clean.
- No full build, per the no-build rule.

### 3.6. Phase F - Rules, state machine, effects and deck validation (`7c7fe24655` + `1a4e9528fd`)

**Goal:** Audit the TCG Pocket rules against `docs/tcg.md`, `poketcg/` and
`poketcg2-en/`, fix runtime discrepancies, and close the Phase F risk items
without importing vanilla RPG behavior.

**Rules confirmed first (from `docs/tcg.md` and the TCG Pocket filter):**
- 20-card decks, 1 automatic Energy per turn, no Energy cards in the deck.
- The player going first gets no Energy and cannot attack on turn 1.
- 3 Bench slots; 3 Prize Points (card-specific values; trainer battles use the
  documented asymmetric target).
- No deck-out loss; hand limit 10.
- Max 2 copies per card and per species; at least 1 real Basic (Fossils and
  Clefairy Doll do not count).
- One Supporter per turn.
- Poison 10, Burn 20 + 50% cure, Sleep 50% wake, Paralysis one turn, Confusion
  50% attack failure with no recoil; Bench immune to Special Conditions.
- Evolution one stage at a time, not on either first turn, not on the turn the
  Basic was played; damage counters stay, Energy stays on the slot, status is
  cured. Retreat cures status and costs Energy; one retreat per turn.

**Audit findings and corrections**
- **Deck validation (D-12):** `ValidateDeck()` now enforces evolution integrity:
  Stage 1 needs a Basic with its `preEvoSpecies`; Stage 2 needs a Stage 1 of its
  `preEvoSpecies` and that Stage 1's Basic. This mirrors
  `tools/validate_all_decks.py`.
- **D-23 (zero holes):** re-audited; the existing `totalCards == DECK_SIZE`
  check already rejects zero gaps because it counts only non-zero slots. No code
  change was needed; the risk is closed as a false positive.
- **Retreat limit:** `HandleAction_Switch()` now sets `retreatedThisTurn = TRUE`
  even when the retreat cost is zero. Previously a zero-cost retreat could be
  repeated in the same turn.
- **Evolution KO:** `TcgField_Evolve()` now sets HP to 0 when accumulated damage
  is greater than or equal to the new card's max HP, instead of leaving an
  artificial 10 HP. It immediately runs `Tcg_ResolveFaints(FALSE)` so the KO,
  prizes and Bench promotion resolve before the hand UI closes.
- **Devolution KO:** `TcgApplyCardPreservingDamage()` uses the same 0-HP clamp;
  the existing direct-faint resolver handles the resulting KO.
- **Master Ball:** now looks only at the top 7 cards, takes a Pokémon and
  shuffles the remaining deck. It no longer searches the entire deck.
- **Pokémon Trader:** now actually trades: it removes a Pokémon card from the
  hand, searches the deck for a Pokémon, puts the hand card into the deck and
  shuffles. If there is no Pokémon in hand or deck, the card is returned.
- **Link/recorded TCG (D-16):** `CB2_InitBattle()` now fails closed back to the
  field for `BATTLE_TYPE_LINK`, `BATTLE_TYPE_RECORDED_LINK` and
  `BATTLE_TYPE_RECORDED`. These protocols still use the vanilla party/RPG
  format and must not enter the card battle state.
- **Level/EXP reads (D-17):** audited. Card mons keep `MON_DATA_LEVEL == 1`;
  `CalculateMonStatsCont()` already returns early for card mons, so the card ID
  stored in EXP cannot be interpreted as experience. Other `GetLevelFromMonExp`
  users are vanilla-only paths.
- **Party counts (D-20):** auditioned `gPartiesCount` writers. Initial trainer
  parties, Revive/Max Revive, faint promotion and field placement keep the
  player/opponent counts consistent; no change was required.
- **Turn/Energy:** confirmed the first-turn Energy suppression condition,
  first-player attack lock, one attach per turn, automatic opponent attach,
  opening-hand Basic guarantee and no deck-out behavior.
- **Status/Checkup:** confirmed Poison 10, Burn 20 + cure coin, Sleep 50% wake
  (TCG sleep bypasses vanilla sleep counters), Paralysis full attack/retreat
  block for one turn, Confusion 50% failure without recoil, and Bench immunity.
- **Damage:** confirmed TCG damage uses the card's flat damage and returns
  before vanilla type/stat/ability/item modifiers; weakness is flat +20 only on
  the Active, and Bench damage is unmodified.
- **RPG residuals:** `GetBattlerAbility()` and `GetBattlerHoldEffect()` already
  return `ABILITY_NONE` / `HOLD_EFFECT_NONE` globally. Added explicit clearing
  of `ability`/`item` when card mons are projected into `BattlePokemon`
  (`PokemonToBattleMon`, `SyncBattlerStructFromPartyMon`, controller requests,
  switch-in data and `CopyMonAbilityAndTypesToBattleMon`) as defence in depth.
- **Task safety:** player/opponent TCG trainer and turn-message `CreateTask()`
  calls now validate the returned function; failure restores the pending card
  and returns to the action menu instead of writing through task 0. HAND already
  had the same guard.
- **Starter migration (D-13):** the destructive `itemId <= 25` legacy-pocket
  deletion was removed. Legacy items remain available in their gray pocket.
- **Double battle scripts (D-14):** re-audited; no `double_battle` macros remain
  under `data/`. The previous "18 scripts" finding is a stale false positive.
- **Move Items safety (D-25):** palette/sprite allocation was hardened in Phase
  F and the dead mode was fully removed in Phase G.
- **Mon icon allocation (D-26):** the template lifetime was fixed in Phase F and
  the fatal allocation was replaced with a checked path in Phase G.
- **Trainer/Power audit:** all 48 Trainer cards still have player and opponent
  dispatchers; Supporter 1/turn and Hay Fever are enforced. All 60 Power IDs have
  an implementation. Remaining approximations are recorded below.

**Remaining known approximations (kept explicit)**
- Pokémon Trader now performs a real hand/deck trade and shuffle, but selects
  the first Pokémon in hand automatically instead of opening a hand picker.
- Pokédex still draws instead of reordering the top 5.
- Challenge still draws 2 instead of the optional Bench-fill mode.
- Computer Error keeps the simplified simultaneous draw presentation.
- A Trainer card whose effect resolves with no effect is currently returned to
  hand instead of being discarded. Blocked/cancelled plays correctly stay in
  hand; this conservative behavior avoids accidental card loss but is not a
  perfect discard-on-resolution rule.
- Some Power targets are auto-selected; Puppet Master remains player-side only.
- Trainer animations are generic battle animations chosen for visual fit.
- The 2-copy limit follows the documented per-card/per-species rule, which is
  slightly stricter than a raw per-card-name interpretation.

**Verification**
- `arm-none-eabi-gcc -fsyntax-only` on `tcg.c`, `tcg_field.c`,
  `tcg_trainer_cards.c`, `battle_util.c`, `battle_main.c`,
  `battle_controllers.c`, `battle_script_commands.c`, `pokemon.c`,
  `pokemon_storage_system.c`, `pokemon_icon.c`,
  `battle_controller_player.c` and `battle_controller_opponent.c`: no errors.
- `battle_main.c` only emits the known charmap substitute-macro warnings.
- `git diff --check` clean.
- No full build, per the no-build rule.

---

### 3.7. Phase G — Battle text, dead code and final docs (this commit)

**Goal:** Remove the remaining dead paths (D-25, D-26), finish the battle-text
audit, protect task creation in combat/UI flows, and leave one source of truth
for the final architecture.

**Battle-text audit**
- Audited `include/tcg_battle_text.h`, `src/battle_message.c`,
  `src/battle_util.c`, `src/tcg.c`, `src/tcg_trainer_cards.c`,
  `src/battle_controller_player.c`, `src/battle_controller_opponent.c` and
  `src/tcg_hand_ui.c`.
- Removed inline battle literals from damage effects, the Sinkhole message,
  opponent Potion/Full Heal/Energy Removal results, trainer fallbacks and the
  action-menu labels. All now use `TCG_TEXT_*`.
- Coin flips use the shared macros; multi-coin attacks report
  `Coin flip: N/3 heads!` instead of only the last result.
- Prizes are no longer silent: pending prizes are queued and displayed at the
  next player turn as `drew a Prize!`, `drew N Prizes!`, `took all the Prizes!`
  or the corresponding foe messages.
- Bench Out displays a dedicated player/opponent message before the outcome is
  applied.
- Poison, Burn, Paralysis, Sleep and Confusion print `{Name} is now ...` lines.
- A failed retreat prints `Unable to Retreat.`; Pokémon Power activation prints
  `"{Name}'s\n{Power}!"`.
- Removed macros that had no call site and added the missing Power, prize,
  coin-count, Burn, Bench Out and menu macros. Every remaining `TCG_TEXT_*`
  macro is referenced by shipped code.
- Audited every static message line after stripping format tokens: no line
  exceeds the two-line battle windows, and no `{B_*}`/`{STR_VAR_*}` placeholder
  is passed directly to `BattlePutTextOnWindow`.

**D-25 — Move Items removed**
- Deleted `OPTION_MOVE_ITEMS`, the `OPTION_MOVE_ITEMS` branches, the item-icon
  sprite/palette/animation section, item-mode tasks, item-only menu/message
  entries and the `MAX_ITEM_ICONS` state.
- Preserved `OPTION_SELECT_MON`, custom/default deck selection, card adding and
  the TCG summary flows. `GiveChosenBagItem()` keeps only the custom-deck card
  path.
- The PC menu remains `DEFAULT DECKS`, `CUSTOM DECKS`, `CURRENT DECK`,
  `SEE YA!`.

**D-26 — checked mon-icon allocation**
- `CreateMonIconSprite()` and `CreateTaggedMonIcon()` now use
  `CreateSpriteUnchecked()` and return `MAX_SPRITES` on failure.
- Palette/sheet failures free their tags before returning.
- `gSprites` has a reserved slot at `MAX_SPRITES`, so callers that store and
  index the returned ID cannot write past the array.
- Callers in storage, hand/battle card icons, bench healthboxes and shared UI
  were audited; storage party icons now tolerate `NULL` sprite creation instead
  of dereferencing it.

**Task safety**
- Checked task creation in player/opponent TCG trainer and turn flows, PC main
  menu/init/box tasks, party status summaries, send-out animation, EXP update,
  Oak/Old Man choose-Pokémon and ball bounce.
- Full task tables now fail closed: pending cards return to hand, PC callbacks
  exit cleanly, send-out runs immediately, and no code writes through task 0.

**Cleanup**
- Removed the Spanish `struct TcgDeck` comment from `include/global.h`.
- Removed the dead Move Items declarations, state, tags, tasks, menu strings and
  window; no orphaned item-mode symbols remain.
- `docs/tcg.md` was rewritten to the final architecture. This document records
  the phase history and closes the risk register.

**Verification**
- `arm-none-eabi-gcc -fsyntax-only` on every touched module, including
  `battle_controllers.c`, `battle_controller_oak_old_man.c`,
  `battle_interface.c`, `pokemon_storage_system.c`, `pokemon_icon.c`,
  `battle_util.c`, `tcg.c`, both battle controllers and `tcg_hand_ui.c`.
- Known charmap substitute-macro warnings only in `battle_main.c`.
- `git diff --check` clean.
- No full build, per the no-build rule.

---

### 3.8. Phase H — Reference parity against `poketcg/` and `poketcg2-en/`

**Goal:** Inspect the local decompilations directly, compare their duel text and
effect code with our implementation, and fix real gaps without importing GB2
rules that conflict with TCG Pocket.

**Reference sources inspected**
- `poketcg/src/text/text1.asm`: duel labels such as `UnableToRetreatText`,
  `DrewNPrizesText`, `Poison`, `BetweenTurns`, `RetreatedToTheBench`,
  `PokemonEvolvedIntoPokemon`, `PlacedOnTheBench`, `PlacedInTheArena`,
  `ShufflesTheDeck`.
- `poketcg2-en/src/text/text1.asm`: the expanded GB2 English text set,
  including `ReceivedXDamageDueToPoisonText`, `IsStillAsleepText`,
  `DrewXPrizesText`, `ChooseEnergyCardToRemoveText`, `MasterBall`, `Recycle`,
  `PokemonRecall`, `Pokedex`, `ComputerError` and `Digger` descriptions.
- `poketcg2-en/src/engine/duel/effect_commands.asm` and
  `effect_functions2.asm`: Trainer effect dispatch and implementations.
- `poketcg2-en/src/engine/duel/effect_functions1.asm`: status, poison,
  paralysis, sleep and attack secondary-effect helpers.
- `poketcg2-en/src/data/cards1.asm` / `cards2.asm`: card records, effect
  command labels and descriptions.
- `poketcg/src/engine/duel/core.asm`: `MainDuelLoop`, `HandleTurn`,
  `CheckAbleToRetreat`, `DuelMenu_Retreat`, `DuelMenu_Done`,
  `HandleBetweenTurnsEvents`.

**Real findings and fixes**
- **Recycle (D-27):** Reference `Recycle_AddToHandEffect` moves the chosen card
  to the hand and immediately returns it to the top of the deck. Our code added
  it to the hand. Fixed: the card now goes on top of the deck; the result text
  was updated and the tail case fails closed.
- **Pokémon Recall / Retransfer (D-28):** Reference
  `PokemonRecall_AddToHandEffect` puts an Evolution card from the discard pile
  on top of the deck. Our code added it to the hand. Fixed for both sides.
- **Imposter Professor Oak:** Reference GB2 draws 7, but this project is TCG
  Pocket; the project contract is **5 cards**. Kept at 5 (not 7), with the card
  description and result text corrected from the old 4.
- **Computer Error (D-29):** Reference `ComputerError_DrawEffect` ends the turn
  after both draws. Our implementation continued to the attack menu. Fixed:
  both player and opponent flows now emit `B_ACTION_NOTHING_FAINTED` after the
  effect, ending the turn without attacking. The fixed draw remains 5 per the
  TCG Pocket contract (the reference's “up to 5” choice UI is not available).
- **Digger (D-30):** Reference alternates coin flips until a tail, damaging that
  duelist's Active. Our code resolved one flip. Fixed with
  `TcgResolveDigger()` and a corrected result message.
- **Pokédex (D-31):** Reference `Pokedex_OrderDeckCardsEffect` reorders the top
  five cards without drawing. Our code drew one card. Fixed to a
  card-advantage-neutral automatic reorder (Basics first, then Evolutions, then
  Trainers). A manual five-card ordering UI is not part of the current battle
  window set and is recorded as the remaining approximation.
- **The Boss's Way (D-32):** Reference searches only for an Evolution card with
  “Dark” in its name. Our search accepted any Evolution. Fixed with a name
  filter for both sides.
- **Master Ball:** The player already used the top 7; the opponent searched the
  whole deck. Fixed the opponent to the same top-7 rule and shuffle.
- **Rocket's Sneak Attack / Rocket's Trap (D-33):** The player and opponent
  branches moved the wrong side's hand cards. Fixed: Sneak Attack removes a
  Trainer card from the opposing hand; Rocket's Trap moves three cards from the
  opposing hand.
- **Sleep / Bill's Teleporter / Poké Receiver (D-34):** Tail results still
  reported success and showed false result text. These now fail closed to
  “no effect” and return the pending card.
- **Item Finder:** No recovered Trainer in the discard now fails closed instead
  of drawing a replacement Trainer from the deck.
- **Damage preservation (D-35):** `ApplyCardToSlotPreservingDamage()` clamped a
  lethal damage transfer to 10 HP. It now clamps to 0 and lets the direct-faint
  resolver handle the KO.
- **Battle text parity:** Added `Between Turns.`, sleep wake/still asleep,
  paralysis cure, Knock Out, retreat-to-Bench, evolved-into, placed-on-Bench /
  in-Arena, shuffle-deck, Recycle/Recall, Computer Error, Imposter Oak,
  Rocket's Sneak/Trap and no-Bench messages.
- **Reference sequences confirmed:** start-of-turn draw, once-per-turn Energy,
  retreat checks (`CheckAbleToRetreat`), end-turn status/checkup ordering,
  prize draw messages, and the distinction between “no effect” and a resolved
  effect.

**Remaining approximations (documented, not silent)**
- Pokédex auto-orders instead of opening a five-card manual ordering UI.
- Computer Error draws a fixed 5 for both sides instead of offering “up to 5”
  to each player; the turn-end rule is now correct.
- Challenge keeps the AI-declines path (draw 2); the accepted-Bench-fill branch
  is not implemented.
- Manual card selection for Recycle, Recall, Item Finder, Master Ball, Pokémon
  Trader and similar cards remains automatic (first legal card).
- GB2-only prize-face-up effects (Here Comes Team Rocket) are adapted to the
  TCG Pocket prize-point model as a draw-2 effect.
- Trainer animations remain the shared generic table.

**Verification**
- `arm-none-eabi-gcc -fsyntax-only` on `tcg.c`, `tcg_field.c`,
  `tcg_trainer_cards.c`, `battle_util.c`, both battle controllers and the
  touched data header.
- **Full build:** `make firered -j12` completed with `EXIT 0`.
  `pokefirered.gba`: 33,554,432 bytes. EWRAM 240,792/262,144 B (91.85%),
  IWRAM 28,440/32,768 B (86.79%), ROM 25,215,584/33,554,432 B (75.15%).
  SHA-256: `75AD224B1834A9E72DD5FCD6EEE8B1E87BD205DC90FF31DE020907F172BBD721`.
- Removed the last unused-file warning (`TcgHealFieldParty`) and rebuilt:
  `EXIT 0`. Only the standard linker RWX-segment warning remains.
- `git diff --check` clean.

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

### Phase G - Final audit, battle literals and cleanup

**Battle text/literal audit (mandatory):**
- Review every TCG-specific battle string that does not exist in vanilla:
  coin flips (heads/tails and multi-coin results), prize gain ("won 1 prize",
  "won 2 prizes"), Energy generation/attachment/merging, evolution on the field,
  Trainer/Power effects, retreat blocking, Bench Out, and direct-faint results.
- Every message must be defined in `include/tcg_battle_text.h` /
  `src/battle_message.c` through the canonical `TCG_TEXT_*` / `STRINGID_TCG_*`
  path. No critical event may resolve silently.
- Check for truncated strings, broken placeholders (`{B_...}`,
  `{STR_VAR_...}`), wrong line lengths and text that overflows the narrow battle
  windows.
- Confirm each message has a visible confirmation/pause where the player needs
  to acknowledge a rule-changing event.

**Other Phase G work:**
- Remove orphaned functions, stale flags, old patches and compiler warnings.
- If exact item-icon colors are required, replace the runtime median-cut item
  atlas with a curated build-time atlas/quantizer (Phase E guarantees shape and
  palette safety; the current atlas is intentionally quantized).
- Rewrite `docs/tcg.md` so it matches the final architecture and the living
  document's history.

---

## 5. Hidden-failure risk register

Every known hidden failure from the initial audit was assigned to a phase and is
now closed. The register has 35 entries (`D-1` through `D-35`); all are
completed. Phase H added `D-27` through `D-35` from the direct GB2 reference
inspection. Historical highlights:
`CreateTask()` returning 0, `AllocateMonSpritesGfx()` NULL checks, the
`AddItemIconSprite()` heap template, the double prize/discard between
`TcgHandleDirectFaints()` and `HandleFaintedMonActions()`, orphan evolutions in
`ValidateDeck()`, the destructive `itemId <= 25` starter cleanup, the dead Move
Items mode and the fatal mon-icon allocation.

| ID | Hidden failure / evidence | Impact | Phase | Required resolution |
|:--|:--|:--|:--|:--|
| D-1 | `struct BoxPokemon` has no `hp`/`maxHP`; it stores `hpLost`. `BoxMonToMon` subtracts `hpLost` from a level-1 recomputed max HP, so card damage underflows/clamps to 0. Summary/PC patched HP/status locally. | Cards appear fainted or with wrong HP after a PC/Summary round-trip. | **D ✅ Completed** | One creation/projection contract. `CreateTempMonFromCardId` is the only card creation path; `BoxMonToMon` delegates card boxes to it; `hpLost=0`, `status=0`, real card max HP. Remove Summary HP/status patches. |
| D-2 | `TcgHandleDirectFaints()` and `HandleFaintedMonActions()` both discard, award prizes and clear energies for the same 0-HP card. | Double prizes/discard, possible instant loss/win. | **D ✅ Completed** | One idempotent `Tcg_ResolveFaints()` used by direct damage and normal faints. Resolution checks species/HP, clears the slot, awards once and queues at most one animation per promoted battler. |
| D-3 | `HandleFaintedMonActions()` executes `BattleScript_HandleFaintedMon`, which reaches `openpartyscreen BS_FAINTED` for trainer battles. | Vanilla party menu opens during TCG promotion. | **D ✅ Completed** | TCG path uses `BattleScript_TcgFaintedMon`, which jumps directly to the send-out animation; no `openpartyscreen`. |
| D-4 | Promotion copies the bench mon to slot 0 and swaps energies/stacks, but does not resync `gTcgField.slots[side][0]` and the promoted bench slot. | `TcgField` evolution/action metadata points at the fainted card after promotion. | **D ✅ Completed** | `Tcg_ResolveFaints()` syncs both active and promoted slots through `TcgField_SyncSlotFromMon`. |
| D-5 | `GetBoxMonData(box, MON_DATA_MAX_HP)` returns 0 because `BoxPokemon` has no max HP field. | Any UI reading a box mon's max HP directly shows 0. | **D ✅ / E ✅ Completed** | D centralizes projection; E audits every UI read and forbids direct box max-HP reads. |
| D-6 | `CreateTask()` returns `0` when the 16-task table is full. TCG and shared battle/UI calls used the ID without checking. | Corrupts task 0, softlocks hand/trainer/turn/PC flows. | **E ✅ / F ✅ / G ✅ Completed** | HAND, TCG trainer/turn flows, PC init/menu/box, party status summaries, send-out animation, EXP update, Oak/Old Man and ball bounce all validate the returned function and fail closed without writing through task 0. |
| D-7 | `AllocateMonSpritesGfx()` in `reshow_battle_screen.c` does not check either `AllocZeroed` result before dereferencing. | NULL dereference/crash after a fragmented heap when returning from hand/PC. | **E ✅ Completed** | Check both allocations; fail into a safe field-return path instead of dereferencing NULL. |
| D-8 | `AddItemIconSprite()` allocates a `struct SpriteTemplate` on the heap, stores it in `sprite->template`, then frees it immediately. It also leaks loaded sheet/palette tags when sprite creation fails. | Dangling template pointer and palette/tile leaks in Bag/PC/Summary. | **E ✅ Completed** | Replace the heap template with a static/templated path (or keep it alive until sprite destruction) and free tags on every failure path. |
| D-9 | `TcgCardIcon` has only six item-palette slots and a nearest-palette fallback that can return palette 0. PC/Bag still use separate item-icon paths. | Wrong item colors, OBJ palette exhaustion, VRAM corruption in 20-card decks. | **E ✅ Completed** | Use the shared quantized atlas for HAND/PC, keep Bag per-visible-slot palettes bounded, and fail closed when no palette slot is available. |
| D-10 | `TcgHandUi_OpenInternal` ignores `CreateTask` failure; `TcgHandUi_OpenSummary` destroys the task and can fail to recreate it on return. | Hand UI never runs or cannot reopen after Summary. | **E ✅ Completed** | Checked task creation with a recoverable close path and a deterministic Summary return. |
| D-11 | Start Menu has no `HAND` entry; `MENU_ACTION_POKEMON` calls `ShowDeckStorageSystem` and is already labeled "DECK". | No TCG spec requires a Start Menu hand; label and destination already agree. | **E ✅ Completed** | Entry-point audit confirmed Battle/opening HAND use `TcgHandUi`, Start Menu DECK opens the adapted PC deck view, and no vanilla party view is used as HAND/DECK. |
| D-12 | `ValidateDeck()` checks size, Basic, quantities and species copies but not orphan evolutions (Stage 1 without its Basic, Stage 2 without its Stage 1). | Invalid decks can be set current and become unplayable. | **F ✅ Completed** | Add evolution-line validation matching `tools/validate_all_decks.py` and keep the runtime/data validators in sync. |
| D-13 | `EnsureStarterDeckCardsInBag()` deleted every `itemId <= 25` from `POCKET_ITEMS_LEG` on every call. | Destroyed legitimate legacy items and was not idempotent by save version. | **F ✅ Completed** | Removed the destructive ID-range cleanup entirely; legacy items remain in their gray pocket. Starter-card auto-heal is unchanged. |
| D-14 | The audit claimed 18 map scripts still contained `double_battle` macros. | Stale finding. | **F ✅ Completed (false positive)** | Re-audited: `git grep double_battle -- data` returns 0 map scripts. No script change is required. |
| D-15 | `docs/tcg.md` documented the hand as `party_menu.c`, `TAG_PARTY_ITEM_ICON`, `LoadTcgHandIconPalettes` and `WAIT_FOR_INITIAL_MON`. | Documentation contradicted the shipped architecture. | **G ✅ Completed** | `docs/tcg.md` was rewritten around `TcgHand`, `TcgField`, `TcgHandUi`, `TcgCardIcon` and `TcgMon`, with the final battle/prize/text/PC contracts. |
| D-16 | `TcgBattle_NormalizeFormat()` skips link/recorded battles; TCG link behavior is undefined and can still use vanilla faint/party logic. | Link/recorded TCG battles can diverge from 1v1 TCG rules. | **F ✅ Completed** | Blocked link/recorded battles at CB2_InitBattle; they now return to the field instead of entering the card battle state. |
| D-17 | `CreateMon(..., level 1, ...)` computes vanilla stats, then `SetMonCardId` writes the card ID into EXP; `GetLevelFromMonExp` interprets that ID as experience. | Box projection can compute a bogus level/stats before the card HP override. | **D ✅ / F ✅ Completed** | D normalizes card projection to level 1 and card HP; F audits any remaining level/EXP reads for card mons. |
| D-18 | `TcgCardIcon` uses `SPECIES_UNOWN` as a hidden tile donor. If the tile overwrite or palette load fails, the sprite can become visible as Unown. | Visible placeholder art violates the Trainer-card icon rule. | **E ✅ Completed** | Fail closed: destroy the sprite and return `MAX_SPRITES` rather than exposing the donor; add a visual assertion/check. |
| D-19 | `TcgHandleDirectFaints()` only updates data; callers must refresh battler sprites/healthboxes. Any new caller that forgets leaves stale graphics. | Stale 0-HP Active or old sprite after direct damage. | **D ✅ / E ✅ Completed** | D centralizes data resolution; E audited the three direct-faint callers and confirmed they refresh battler/bench graphics. Future callers must follow the same resolver + refresh pattern. |
| D-20 | `TcgField_PlayBasic()` updates `gPartiesCount` only for the player; opponent party count is maintained elsewhere. | Bench/party counts can drift for the opponent after trainer effects. | **F ✅ Completed** | Audited all writers; initial parties, Revive, faint promotion and field placement keep both counts consistent. No code change required. |
| D-21 | `TcgHandUi` palette slot tags (`55200+`) and window/palette indices are fixed constants shared with other UI paths. | Tag collisions can corrupt item or mon icon palettes. | **E ✅ Completed** | Reserve a dedicated tag range and assert tag uniqueness at UI open. |
| D-22 | `TcgHandUi` destroys/recreates graphics around Summary; if `ShowPokemonSummaryScreen` fails or returns without the callback, the hand stays closed. | Softlock after Summary. | **E ✅ Completed** | Add a close/reopen fallback and keep the hand task state explicit. |
| D-23 | `ValidateDeck()` accepts card ID 0 gaps as long as total count is 20; some callers may write partially filled decks. | A deck can pass with 20 counted cards but invalid zero holes depending on caller. | **F ✅ Completed** | Re-audited: totalCards counts only non-zero slots, so totalCards == DECK_SIZE already implies no holes. Closed as a false positive. |
| D-24 | `HandleFaintedMonActions()` uses `gBattleMons[...].hp == 0` as its only faint test and has no TCG resolved marker. | Any path that zeroes party data without zeroing `gBattleMons` can replay a faint. | **D ✅ Completed** | The shared resolver is idempotent on party data; `HandleFaintedMonActions` routes TCG battles to it before the vanilla test. |
| D-25 | Vanilla "Move Items" mode was unreachable from the TCG PC menu but still carried item-icon sheets, `MAX_ITEM_ICONS` (3) palettes and its own tasks. | Dead mode could not scale to a 20-card deck and kept extra allocation/palette paths alive. | **F ✅ Safety / G ✅ Completed** | The mode, its branches, item-icon sprites/palettes/tasks/messages and `MAX_ITEM_ICONS` state were removed. Deck selection, custom deck editing and card adding were preserved. |
| D-26 | `CreateMonIconSprite()` in `pokemon_icon.c` still called fatal `CreateSprite()` instead of a checked allocation. | A full sprite table crashed instead of failing closed. | **G ✅ Completed** | Converted to `CreateSpriteUnchecked()`, freed tags on load/sprite failure and returned `MAX_SPRITES`; callers were audited and storage party icons tolerate `NULL`. `gSprites[MAX_SPRITES]` is the reserved fail-closed slot. |
| D-27 | GB2 `Recycle` returns the chosen discard card to the top of the deck; our code added it to the hand. | Wrong card advantage and wrong result text. | **H ✅ Completed** | `Recycle` now puts the card on top of the deck and fails closed on tails. |
| D-28 | GB2 `Pokémon Recall` puts an Evolution card from the discard pile on top of the deck; our code added it to the hand. | Wrong card advantage. | **H ✅ Completed** | Both sides now put the Evolution card on top of the deck. |
| D-29 | GB2 `Computer Error` ends the turn after the draws; our implementation returned to the attack menu. | Extra attack after a turn-ending Trainer. | **H ✅ Completed** | Both controllers now emit `B_ACTION_NOTHING_FAINTED` after the result; fixed draws remain 5 per TCG Pocket. |
| D-30 | GB2 `Digger` alternates coin flips until a tail; our code resolved a single flip. | Wrong damage distribution. | **H ✅ Completed** | `TcgResolveDigger()` alternates flips and damages the side that gets tails. |
| D-31 | GB2 `Pokédex` reorders the top five cards without drawing; our code drew one. | Wrong card advantage. | **H ✅ Completed** | Automatic card-advantage-neutral reorder; manual five-card ordering UI remains a documented approximation. |
| D-32 | GB2 `The Boss's Way` searches only Dark Evolution cards; our search accepted any Evolution. | Wrong search pool. | **H ✅ Completed** | Name filter added for both sides. |
| D-33 | Rocket's Sneak Attack / Rocket's Trap moved the wrong side's hand cards. | Could shuffle the user's own hand or target the wrong side. | **H ✅ Completed** | Sneak Attack removes a Trainer from the opposing hand; Rocket's Trap moves three opposing hand cards. |
| D-34 | Sleep, Bill's Teleporter and Poké Receiver reported success on tails. | False result text and false state. | **H ✅ Completed** | Tails now fail closed and return the pending card. |
| D-35 | `ApplyCardToSlotPreservingDamage()` clamped lethal transferred damage to 10 HP. | Evolution/devolution KO could leave a 10-HP Pokémon alive. | **H ✅ Completed** | Damage now clamps to 0 and the direct-faint resolver handles the KO. |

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
8. `docs/tcg.md` is the final architecture source of truth; this document is the
   phase history and risk register.

---

## 7. Documentation status

`docs/tcg.md` was rewritten in Phase G and now matches the shipped
architecture. The previous drift is closed:

- Hand flows are documented as `TcgHandUi`, not `party_menu.c`.
- Icon palettes are documented as the shared `TcgCardIcon` atlas plus
  per-species mon icon palettes.
- The opening Active is documented as `TCG_PHASE_CHOOSE_ACTIVE`.
- Deck summary HP/status is documented through `TcgMon_ProjectBoxMon()`.
- The PC section reflects the removed Move Items mode.
- Verification is documented as syntax-only after the no-build rule.

---

## 8. Verification log

| Phase | Verification |
|:--|:--|
| A | Full build `EXIT 0`; sizes recorded above; `git diff --check` clean. |
| B | Syntax-only on all new/modified files; `git diff --check` clean; no full build. |
| C | Syntax-only on all modified files; known charmap warnings only in `battle_main.c`; `git diff --check` clean; no full build. |
| D | Syntax-only on the new contract and all modified files; known charmap warnings only in `battle_main.c`; `git diff --check` clean; no full build. |
| E | Syntax-only on the icon/atlas and UI hardening files; known charmap warnings only in `battle_main.c`; `git diff --check` clean; no full build. |
| F | Syntax-only on rules/deck/trainer/link files; known charmap warnings only in `battle_main.c`; `git diff --check` clean; no full build. |
| G | Syntax-only on every touched module, including text, storage, icons, controllers and shared battle UI; known charmap warnings only in `battle_main.c`; `git diff --check` clean; no full build. |
| H | Direct reference audit; syntax-only on `tcg.c`, `tcg_field.c`, `tcg_trainer_cards.c`, `battle_util.c`, both battle controllers. Full build `make firered -j12` `EXIT 0`; ROM 33,554,432 B; only the standard linker RWX warning; `git diff --check` clean. |

---

## 9. Final project summary

The overhaul is complete. TCG Pocket is implemented as a two-battler singles
rules layer on top of the FireRed engine:

- **State ownership is explicit.** `TcgHand` owns the hand, `TcgField` owns card
  identity/evolution stacks, `TcgMon` owns card ↔ Pokémon projection and
  `TcgBattleState` owns turns, Energy, prizes, pending effects and phases.
- **The opening is a real phase.** `TCG_PHASE_CHOOSE_ACTIVE` drives the opening
  Basic through the party-screen HAND. The real field party is explicitly backed
  up while the hand is projected and restored before the send-out continues.
- **Faints are TCG-only.** One idempotent resolver awards prizes, discards the
  evolution stack, clears Energy and promotes from the Bench. The faint script
  never opens the vanilla party screen.
- **Rules match the TCG Pocket model.** Flat card damage, Active-only weakness,
  one Energy per turn, one retreat per turn, evolution timing, Special
  Conditions, no deck-out loss and asymmetric prize targets are all enforced.
- **Visuals use the shared budget.** `TcgCardIcon` shares one quantized item
  palette; mon icons keep species palettes; all sprite/task/palette failures
  fail closed.
- **Text is centralized and audited.** Coin flips, multi-coin counts, Energy,
  prizes, Bench Out, statuses, retreat lock, Trainer results and Power
  activation all have explicit `TCG_TEXT_*` messages.
- **Dead legacy is gone.** The Move Items mode was removed, starter migration no
  longer destroys items, link/recorded battles fail closed and obsolete RPG
  ability/item data is cleared from card projections.
- **Documentation is current.** `docs/tcg.md` is the architecture reference;
  this document is the phase/risk history.
- **Phase H closed the reference gap.** Direct inspection of `poketcg/` and
  `poketcg2-en/` corrected Recycle, Pokémon Recall, Computer Error, Digger,
  Pokédex, The Boss's Way, Master Ball, Rocket's Sneak Attack/Rocket's Trap,
  coin-tail success reporting and lethal damage preservation. GB2-only draw 7
  was deliberately not imported: Imposter Oak remains at TCG Pocket's 5.

Remaining approximations are limited to UI-level manual selection/ordering and
the documented Trainer presentation choices in Phase H. They do not affect the
core battle contract. The repository is ready for a full ROM build and the
emulator smoke test.

### Post-Phase H fix: HAND party screen

The custom `TcgHandUi` overlay was retired from the battle flow. Battle HAND and
the opening Active now use the normal party screen through
`OpenHandPartyMenuInBattle()`, which backs up the real field and projects the
visible `TcgHand` cards into the party slots. The party boxes keep per-card HP,
show the printed card number where Level used to be, display `ITEM`/`SUPPORTER`
in the HP area for Trainer cards, and resolve Trainer item art through the
shared `TcgCardIcon` atlas. `TcgHand`, `TcgField` and `TcgBattleState` remain the
state owners.

---

## 10. Phase I refactor: turn, messages and Energy

### 10.1 Emulator findings and root-cause audit

The emulator pass exposed five coupled failure groups. They are not independent
UI bugs: most of them come from the battle engine and the TCG layer owning the
same turn at the same time, and from asynchronous text being scheduled without
a synchronous owner.

| Group | Observed failure | Root cause |
|:--|:--|:--|
| Turn/action concurrency | The opponent plays Professor Oak/Potion while the player is still choosing or sending out; some Trainer cards deadlock the duel. | `OpponentHandleChooseAction()` executes Trainer cards through `Task_OpponentTrainerCard()` during action selection. `HandleTurnActionSelectionState()` polls both battlers, so the player controller can still open a menu while the opponent task is running. There is no TCG turn lock. |
| Battle text | Colored/garbled letters, text painted over old text and advanced too quickly. | `BattlePutTextOnWindow()` starts an asynchronous printer and keeps a pointer to the source. TCG tasks use stack buffers (`u8 line[...]`) and advance on frame counters instead of waiting for the printer/input. There is no per-window cancel/clear/palette owner. |
| Energy | The first `ENERGY` choice reports "Energy was already attached this turn!". | `turnStarted`, `energyAttachedSide`, `energyAvailable` and `lastAttachedEnergyType` are reset in several places (`BeginTcgTurn`, `HandleEndTurnOrder`, `RunPokemonCheckup`, controller paths). Special turn endings can leave stale state and the active side can be polled with the previous side's Energy context. |
| Intro/fade | The opening hand opens twice (hand, black, hand). The player's Pokémon is already visible before the Poké Ball throw. | The intro fade, party-menu fade and reshow each manipulate the palette fade. The reshow path creates a player monster sprite as soon as the menu closes, and `StartSendOutAnim()` removes it later, after it has been visible. |
| Bench/PLAY | The bench healthbox is clipped; placing a Basic chooses slot 1 automatically with no message/sound/icon; `PLAY` ignores bench slots. | The bench is a pair of reused healthbox sprites with fixed 64-pixel halves and a manually filled 98-pixel rectangle. Placement uses `TcgField_FindBenchSlot()` with no slot-selection UI, and `Task_HandleFieldSelection()` only walks the two Active slots and skips empty bench slots. |
| Trainer rules | Full Heal does nothing and stays in hand; PlusPower cannot choose a target; some effects leave the field dirty. | Targeting is duplicated between `battle_controller_player.c` and `tcg_trainer_cards.c`. `Tcg_FindFirstTrainerTarget()` returns `0xFF` on an unusable card and the caller silently returns the card to hand. There is no single `canUse`/`consume` contract, and some animation mappings do not restore the battle background/palettes. |
| Summary/PC/HAND | Item-icon noise in DECK; stale Ability text; invisible Summary sprites in battle; white Trainer info panel; clipped SUPPORTER. | `CopyItemIconPicTo4x4Buffer()` writes 24x24 pixels into a 32x32 buffer without clearing the 0x200-byte destination. The Summary screen does not cancel old printers or redraw the Ability/Memo panels on every card switch. Battle Summary reuses `gMonSpritesGfxPtr` instead of freeing battle sprite gfx. The Trainer info branch paints the Ability window with a different background. `SUPPORTER` is drawn in the 24-pixel HP rectangle. |

### 10.2 Reference findings (`poketcg` / `poketcg2-en`)

- `poketcg2-en/src/engine/duel/effect_functions2.asm`
  - `Potion_PlayerSelection`: Potion selects any damaged Pokémon in the
    player's Play Area and no-ops cleanly when there is no damage.
  - `SuperPotion_DamageEnergyCheck`: Super Potion requires both damage and an
    attached Energy card; it discards one Energy when used.
  - `FullHeal_StatusCheck`: Full Heal only checks the Active/Arena card and is
    unusable when that card has no Special Condition.
  - `PlusPowerEffect`: PlusPower attaches to `PLAY_AREA_ARENA` only. It is not a
    free target-selection card. The project card text also says "Active
    Pokémon's attack...".
  - `Switch`, `Scoop Up`, `Mr. Fuji`, `Gust of Wind`, `Energy Removal`,
    `Super Energy Removal` and `Devolution Spray` use the Play Area selection
    screen for their own side or the opponent side as appropriate.
- `poketcg2-en/src/engine/duel/effect_commands.asm` separates initial usability
  checks (`EFFECTCMDTYPE_INITIAL_EFFECT_1/2`) from
  `EFFECTCMDTYPE_REQUIRE_SELECTION`. The project needs the same split: a
  `canUse` gate must run before the card leaves the hand.
- FRLG's `HandleTurnActionSelectionState()` asks every battler for an action in
  the same engine round. TCG therefore needs an explicit branch that auto-passes
  the inactive side without invoking its controller.
- `BattlePutTextOnWindow()` stores `currentChar` in the printer template; text
  must outlive the call. A central message owner is required.
- `CopyItemIconPicTo4x4Buffer()` copies three 0x60 strips into a 0x200 buffer,
  leaving the rightmost 8 pixels of each row untouched unless the caller clears
  the destination.

### 10.3 Seven-phase correction plan

1. **Phase 1 - turn sequencing, message queue and Energy.** Add `TcgTurn` and
   `TcgMessage`, auto-pass the inactive side in action selection, move opponent
   Trainer execution into a blocking turn sequence, show turn banners, unify
   Energy reset/generation/attachment.
2. **Phase 2 - intro and Poké Ball.** One fade owner, phase-aware reshow, trainer
   backsprite/empty field until the Ball opens, no duplicate hand open.
3. **Phase 3 - bench, placement and PLAY.** Dedicated three-slot bench panel
   with icons/HP/frame/selector; choose Bench 1/2/3 with message/sound; include
   empty bench slots in PLAY with an error sound; fix action-menu clipping.
4. **Phase 4 - 48 Trainer Cards.** Single rules table with target mode,
   usability, effect, animation and consume policy, audited against
   `poketcg`/`poketcg2-en` and adapted to the TCG Pocket rules in this project.
5. **Phase 5 - Summary, PC and HAND.** Zero the item-icon buffer, fix Ability
   clearing/printers, free battle sprite gfx before battle Summary, restore the
   standard Trainer info background, move/clip SUPPORTER.
6. **Phase 6 - AI, moves, Powers and reference parity audit.** Research and
   fix strategic AI behaviour, audit every move and Pokémon Power against
   `poketcg`/`poketcg2-en`, close mechanic gaps, proactively audit the TCG
   layer for the failure patterns already observed, and remove obsolete
   architecture.
7. **Phase 7 - blind spots and undetected regressions.** Search the whole TCG
   layer for interactions, UI edge cases, long-battle leaks, battle-exit/
   overworld transitions, save-state issues and other gaps not covered by the
   previous audits, and resolve them before documentation closes.
8. **Phase 8 - documentation and regression.** Update `docs/tcg.md`, close the
   phase log, run syntax-only checks and `git diff --check`, and record the
   manual smoke-test matrix and final comparison table.

#### Phase 6 scope (completed)

1. **Trainer AI (`poketcg/` and `poketcg2-en/`).** Read
   `engine/duel/ai/` to understand how the reference decides when to play
   Trainer cards, build the Bench, evolve, retreat and activate Pokémon Powers.
   The current opponent plays every Item/Supporter it can on the first turn,
   without checking whether the effect is useful. Replace that with a scoring
   policy:
   - `canUse` gate first (Potion only with damage, Full Heal only with a
     Special Condition, Energy Removal only with attached Energy, etc.);
   - benefit score per card and per target (heal amount, KO range, tempo,
     card advantage, Bench safety);
   - refuse cards whose best score is zero and keep them in hand;
   - at most one Supporter per turn, with a priority order;
   - strategic retreat and Bench-building checks instead of random play;
   - Power activation only when it changes the current turn or prevents a KO.
   The reference AI tables must be treated as behaviour references only; all
   decisions are adapted to our TCG Pocket rules and our own UI.
2. **Moves and Pokémon Powers.** Audit every implemented move and Power in
   `src/data/moves_info.h`, `src/tcg.c`, `src/battle_*.c` against
   `poketcg`/`poketcg2-en` (`effect_functions1.asm`,
   `effect_functions2.asm`, `cards1.asm`, `cards2.asm`). Look specifically for
   missed special cases:
   - Powers that may only be activated from the Bench or only as Active, and
     Powers that affect only the Bench or only the Active;
   - Powers/attacks with prerequisites (discard from hand, free Bench space,
     existing damage, specific coin flips, blocked by Special Conditions);
   - move effects based on damage counters, attached Energy, Bench damage,
     recoil/self-damage, delayed next-turn effects, etc.
   Any discrepancy must be corrected while respecting our Pokémon TCG Pocket
   rules.
3. **Behaviour and mechanic parity.** Build a card-by-card and attack-by-attack
   matrix against both reference projects: coin-flip timing, target selection,
   card discard/return, status timing, evolution/Devolution, Bench damage,
   forced switches, Energy acceleration/removal, Power timing, and win/loss
   conditions. Every difference must be classified as intentional (TCG Pocket
   adaptation), missing, or a bug. Implement the missing cases behind the
   existing rules tables, never with one-off branches.
4. **Proactive latent-bug hunt.** Audit the whole TCG layer for the same classes
   of defect already seen:
   - fade/state ownership and tasks that advance before a fade or animation
     finishes;
   - sprite/task/palette allocations that can fail and are used without a
     validity check;
   - stack buffers passed to asynchronous printers;
   - buffers that are written partially but never cleared;
   - stale `gBattlerSpriteIds`, `gHealthboxSpriteIds`, party-menu and
     trainer-slide IDs across reshow/menu transitions;
   - turn/energy/prize/phase invariants that can survive into the next turn;
   - input pressed on the frame a message or menu closes.
   Add cheap invariant checks and fail-closed recovery where a failure would
   otherwise softlock.
5. **Reference RNG and rule-order audit.** Compare the order in which the
   references resolve simultaneous effects (faint, prize, bench promotion,
   status, end-of-turn) and make our resolver deterministic and idempotent.
6. **Legacy cleanup.** Remove orphan functions, unused TCG UI paths (for
   example the old standalone hand UI if the party-screen hand fully replaces
   it), stale animation tables, dead flags/state fields and obsolete comments.
   Verify with compiler/linker reachability and `git grep` before deleting.
7. **Testability.** Extend the headless TCG tests with turn-order, Trainer
   usability, Evolution/Bench, prize and intro/reshow regression cases so the
   fixes above stay fixed.

#### Phase 7 scope (completed)

1. **Cross-card interactions.** Build a matrix of Power + attack + Trainer
   combinations that can resolve in the same turn and test cancellation,
   ordering and idempotence (e.g. Goop Gas + a Power, devolution + status,
   Bench damage + promotion, forced switch + pending damage, KO + prize).
2. **UI navigation edge cases.** Exhaustively navigate/cancel DECK, HAND,
   Summary, PC, target selection, Bench selection, trainer target selection and
   the intro/reshow flow; look for stale windows, double input, lost cards,
   softlocks and wrong return screens.
3. **Long-battle resource leaks.** Run long sequences of reshow, hand, deck,
   summary, Power and Trainer animations looking for sprite/task/palette/tile
   or heap leaks, and verify OAM/tile budget recovery.
4. **Battle exit and overworld transition.** Verify win/loss/draw, Bench Out,
   timeout, forfeit and save prompts return to the correct overworld state with
   the party, deck, flags and windows restored.
5. **Save/load and PC persistence.** Verify custom decks, box data, card
   ownership, current deck, battle state cleanup and restart after saving in
   the middle of the TCG flow.
6. **Fail-closed recovery.** Inject allocation/task/sprite failures where
   practical and confirm the game shows an error or returns safely instead of
   corrupting the field or softlocking.

#### Phase 8 deliverable (completed): exhaustive comparison table

At the end of Phase 8, `docs/tcg_overhaul.md` (and the corresponding section of
`docs/tcg.md`) must include an exhaustive comparison table between
`poketcg`/`poketcg2-en` and this project. Every row has five columns:

1. **Aspect / mechanic** - turn steps, draw/Energy, Evolution, retreat,
   between-turn checkup, move effects, Pok�mon Powers, the 48 Trainer Cards,
   Trainer AI, deck/prize rules, UI/view flow, save/PC state, icons/palettes,
   text ownership, intro/reshow, etc.
2. **`poketcg` / `poketcg2-en` behaviour** - the exact reference behaviour,
   including the source file or routine used as evidence.
3. **This project's behaviour** - the current implementation, not the intended
   roadmap.
4. **Expected change?** - `Yes` when the difference follows Pokémon TCG Pocket
   rules or the design/UI specifications in our `.md` files; `No` when it is an
   unwanted limitation or deviation.
5. **Correction priority** - for `No` rows only: **Critical**, **High**,
   **Medium** or **Low**, with a short reason.

The table must be generated from the Phase 6 and Phase 7 audits, not written
from memory, and every `No` row must either be fixed before Phase 8 closes or
be listed as an explicit, documented follow-up.

### 10.4 Phase 1 closure

Status: **completed**. Full ROM builds remain disabled for this round;
verification is `-fsyntax-only` plus `git diff --check`.

Implemented:

- `src/tcg_turn.c` / `include/tcg_turn.h`: active side, busy lock, banner,
  `TcgTurn_Begin`, `TcgTurn_End`, Energy reset and side toggle.
- `src/tcg_message.c` / `include/tcg_message.h`: persistent per-window copy,
  per-window printer cancellation, FRLG message palettes, sequential queue,
  trailing page-wait stripping, A/timer advance and input cooldown.
- `HandleTurnActionSelectionState` now auto-passes the inactive TCG side before
  invoking its controller.
- Opponent Trainer cards and the opponent action decision moved out of
  `OpponentHandleChooseAction` into `Task_TcgOpponentTurn` /
  `TcgOpponent_ContinueTurn`, protected by `TcgTurn_SetBusy`.
- Player and opponent turn banners are emitted through `TcgMessage`.
- `RunPokemonCheckup` no longer owns Energy/turn reset state; `TcgTurn_End`
  owns it after checkup.
- `BattlePutTextOnWindow` now acts as the low-level printer, while all TCG
  dynamic battle messages go through `TcgMessage` (queue for played/results,
  direct cancelled printer for prompts/errors).
- Unusable Trainer targets now produce `This card cannot be used right now!`
  instead of silently returning the card.

Files: `battle_main.c`, `battle_end_turn.c`, `battle_controller_player.c`,
`battle_controller_opponent.c`, `battle_util.c`, `tcg.c`, `tcg_field.c`,
`text.c`, `battle_message.c`, plus the new turn/message modules.

Verification: syntax-only passed for all touched files; `git diff --check`
clean. Emulator verification remains pending for this phase.

Commit: `f3970f13d4`.

### 10.5 Phase 2 closure

Status: **completed**. Full ROM builds remain disabled for this round;
verification is `-fsyntax-only` plus `git diff --check`.

Implemented:

- `PlayerInitialHandIsOpening()` in `battle_controller_player.c`: `TRUE` when
  `PlayerOpenInitialActiveHand()` starts the fade, `FALSE` immediately before
  `OpenHandPartyMenuInBattle()` replaces the battle screen.
- `battle_main.c` failsafe: `BATTLE_INTRO_STATE_TCG_CHOOSE_ACTIVE` no longer
  resets `phase` to `TCG_PHASE_INTRO` while the opening task is between the end
  of the fade and the hand menu. This removes the second fade and the second
  hand open/choice message.
- `reshow_battle_screen.c`: during `TCG_PHASE_CHOOSE_ACTIVE` the player battler
  is rebuilt as a trainer backsprite
  (`CreateTcgOpeningPlayerTrainerSprite`) instead of a monster sprite.
  `gBattlerSpriteIds[player]` is set to `MAX_SPRITES` so
  `StartSendOutAnim()` does not destroy an unrelated stale sprite; the trainer
  sprite is stored in `trainerSlideSpriteIds` for the intro ball-throw path.
- The player healthbox is explicitly created hidden during the opening Active
  choice. `Intro_TryShinyAnimShowHealthbox()` reveals it only after the Poké
  Ball animation, as before.
- `BtlController_HandleIntroTrainerBallThrow()` now fails closed when the
  trainer sprite is missing or invalid: it calls `StartSendOutAnim()` directly
  instead of dereferencing an unusable sprite slot.
- Trainer sprite creation failure leaves the field empty rather than revealing
  the chosen Pokémon early.

Resulting sequence: choose message → single fade out → HAND → fade in → field
with trainer backsprite and no player monster/healthbox → send-out text →
Poké Ball → monster and healthbox revealed.

Files: `battle_controller_player.c`, `battle_main.c`, `battle_controllers.c`,
`reshow_battle_screen.c`, `include/battle_controllers.h`.

Verification: syntax-only passed for all touched files; `git diff --check`
clean. Emulator verification remains pending for this phase.

Commit: `a3357b543c`.

### 10.6 Phase 3 closure

Status: **completed**. Full ROM builds remain disabled for this round;
verification is `-fsyntax-only` plus `git diff --check`.

Implemented:

- New `src/tcg_bench_ui.c` / `include/tcg_bench_ui.h` (`TcgBenchUi`) replaces
  the old `CreateTcgBenchHealthboxPair()`/`FillSpriteRectColor()` double
  healthbox. Each side has three slots, each with a segmented panel frame, a
  normal 32x32 `TcgCardIcon` (the same icon path used by HAND and DECK) and the
  current HP at the bottom-right of the icon. No scaling and no right-edge
  clipping.
- The selector is the same arrow as the battle action menu: its two BG tiles
  and palette are copied to an OBJ arrow sprite, so the cursor looks identical
  to the PLAY/HAND cursor.
- `gHealthboxSpriteIds[2/3]` are now always `MAX_SPRITES`; bench data is owned
  exclusively by `TcgBenchUi`. Show/hide of the panel follows the active
  healthbox, including the Pok� Ball reveal and faints.
- HAND -> SEND OUT for a Basic with an Active already in play opens a
  BENCH 1 / BENCH 2 / BENCH 3 / CANCEL menu. A confirms, B cancels, an occupied
  slot fails without consuming the card, and a successful placement plays the
  send-out sound, removes the card from the hand and sets a pending placement
  message.
- `CompleteWhenUsedHand()` queues
  `"{Player} placed\n{Card}\non Bench {N}!"` through `TcgMessage` before the
  action menu is rebuilt.
- PLAY selection now walks Active -> Bench 1 -> Bench 2 -> Bench 3 including
  empty slots. Left/right switches sides without skipping the current slot.
  Pressing A on an empty/fainted Bench slot plays `SE_FAILURE` and shows
  `That Bench slot is empty!` through `TcgMessage`, without opening the action
  submenu or softlocking.
- The main action menu is 13 tiles wide, its second column starts at
  `{CLEAR_TO 40}` and its cursor uses a 5-tile column offset. This keeps the
  final `N` of `END TURN` inside the window. `B_WIN_ACTION_PROMPT` was moved to
  base block `0x01d0` to make room.
- Bench placement metadata (`pendingPlacedCard`, `pendingPlacedSlot`) was added
  to `TcgBattleState`.

Files: `tcg_bench_ui.c`, `tcg_bench_ui.h`, `battle_interface.c`,
`battle_controller_player.c`, `party_menu.c`, `data/party_menu.h`,
`battle_bg.c`, `tcg.h`, `tcg_battle_text.h`.

Verification: syntax-only passed for all touched files; `git diff --check`
clean. Emulator verification remains pending for this phase.

Commit: `6f2e98dc98`.

### 10.7 Phase 4 closure

Status: **completed**. Full ROM builds remain disabled for this round;
verification is `-fsyntax-only` plus `git diff --check`.

Implemented:

- New `include/tcg_trainer_rules.h` / `src/tcg_trainer_rules.c` with one
  declarative entry for each of the 48 Trainer cards. Every entry defines:
  - target type (`NONE`, `OWN_ACTIVE`, `OWN_BENCH`, `OWN_ANY`, `OPP_ACTIVE`,
    `OPP_BENCH`, `OPP_ANY`, `DECK`, `DISCARD`, `HAND`);
  - `canUse` gate (shared predicate plus card-specific resource/target checks);
  - player and opponent execution pointers;
  - consume policy (`ON_USE` after validation, so a coin-flip tails still
    consumes a played card instead of returning it as a ghost);
  - safe animation id.
- HAND validates `TcgTrainerRules_CanUse()` before removing the card. An
  unusable card stays in hand and shows `This card cannot be used right now!`.
- The player target-selection UI now reads target type, side and validity from
  the rules table. Energy Removal and Super Energy Removal use `OPP_ANY` and
  can select the opposing Bench through `TcgBenchUi`. Gust of Wind uses
  `OPP_BENCH`; Switch/Scoop Up/Super Scoop Up/Mr. Fuji use `OWN_BENCH`;
  Potion/Super Potion use `OWN_ANY`; Full Heal, PlusPower and Defender use
  `OWN_ACTIVE` without a field cursor.
- PlusPower applies directly to the Active with no target prompt and reports
  through `TcgMessage`.
- Opponent Trainer selection now calls the same `canUse` gate, so the AI no
  longer plays Potion with no damaged target, Full Heal with no condition,
  Energy Removal with no Energy, etc.
- `Task_TcgTrainerActivate` and `Task_OpponentTrainerCard` use the rules
  animation, then reset BG scroll, reload the battle textbox/background and
  refill the battle windows before continuing. This removes the dirty
  weather/terrain/palette state left by some vanilla animations.
- `src/data/tcg_trainer_anims.h` was reduced to the same safe animation set;
  runtime now uses `TcgTrainerRules_GetAnimation()`.
- Fixed concrete effect defects found during the audit:
  - Full Heal is Active-only and requires a Special Condition/confusion.
  - Potion/Super Potion select any damaged Pokémon; Super Potion requires an
    attached Energy and discards one.
  - Energy Removal/Super Energy Removal use the chosen opposing slot instead
    of hard-coding the Active; Super Energy Removal takes its own Energy from
    any owned slot.
  - Switch/Gust of Wind/Devolution/Breeder/Scoop Up/Mr. Fuji now resync
    `TcgField` and the evolution stacks after moving, devolving or removing a
    Pokémon.
  - Gambler shuffles the returned hand before drawing.
  - Revive/Max Revive/Pokémon Flute exclude Mysterious Fossil and Clefairy
    Doll.
- Opponent Full Heal/Potion target selection now mirrors the same rules;
  opponent Super Potion ignores targets without Energy.

#### The 48 Trainer cards

`Target` uses the `TcgTrainerRules` enum. `canUse` lists the extra gate beyond
the target slot being alive. All cards consume on use after `canUse` passes.

| ID | Card | Kind | Target | canUse gate | Effect / adaptation |
|---:|:--|:--|:--|:--|:--|
| 382 | Super Potion | Item | OWN_ANY | damaged target with Energy | Heal 40, discard 1 Energy |
| 383 | Imakuni? | Supporter | NONE | own Active alive, not confused | Confuse own Active |
| 384 | Energy Removal | Item | OPP_ANY | foe slot has Energy | Discard 1 Energy from chosen foe |
| 385 | Professor Oak | Supporter | NONE | deck > 0 | Discard hand, draw 5 |
| 386 | Fossil Excavation | Item | DECK | Fossil in deck/discard, hand space | Recover Mysterious Fossil |
| 387 | Potion | Item | OWN_ANY | damaged target | Heal 20 |
| 388 | Gambler | Supporter | NONE | deck > 0 | Shuffle hand into deck, draw 8/1 |
| 389 | Revive | Item | DISCARD | Basic in discard, Bench space | Basic to Bench at half HP |
| 390 | Max Revive | Item | DISCARD | Basic in discard, Bench space | Basic to Bench at full HP |
| 391 | Super Scoop Up | Item | OWN_BENCH | Bench target | Coin heads: return Bench Pokémon to hand |
| 392 | Devolution Spray | Item | OWN_ANY | evolved target | Devolve one stage, cure, return top card |
| 393 | Item Finder | Item | DISCARD | hand >= 3, Item in discard | Discard 2, recover 1 Item |
| 394 | Challenge! | Item | NONE | deck > 0 | Draw 2 (Pocket draw branch; bench-fill branch not exposed yet) |
| 395 | Super Energy Rem. | Item | OPP_ANY | own Energy, foe target Energy | Discard 1 own + 2 from chosen foe |
| 396 | Moon Stone | Item | DECK | Colorless Evolution in deck | Search Colorless Evolution |
| 397 | Defender | Item | OWN_ACTIVE | Active alive | -20 damage from next foe attack |
| 398 | Gust of Wind | Item | OPP_BENCH | foe Bench target | Switch foe Bench to Active |
| 400 | Full Heal | Item | OWN_ACTIVE | Active has status/confusion | Cure all Special Conditions |
| 401 | Imposter Revenge | Supporter | HAND | hand >= 2 | Discard 1, foe shuffles and draws 4 |
| 402 | Imposter Prof Oak | Supporter | HAND | foe hand/deck | Foe shuffles hand, draws 5 |
| 403 | Sleep! | Item | NONE | foe Active alive, awake | Coin heads: Asleep |
| 404 | Computer Error | Supporter | NONE | either deck > 0 | Both draw 5, turn ends |
| 405 | Computer Search | Item | DECK | hand >= 3, deck > 0 | Discard 2, take 1 (auto top-card adaptation) |
| 406 | Digger | Item | NONE | both Actives alive | Coin until tails, 10 to that Active |
| 408 | Mr. Fuji | Supporter | OWN_BENCH | Bench target | Shuffle Bench Pokémon into deck |
| 409 | PlusPower | Item | OWN_ACTIVE | Active alive | +10 damage this turn, no target prompt |
| 410 | Switch | Item | OWN_BENCH | Bench target | Free switch with Active |
| 411 | Scoop Up | Item | OWN_BENCH | Bench target | Return Bench Pokémon to hand |
| 412 | Pokémon Trader | Supporter | HAND | Pokémon in hand and deck | Swap one hand Pokémon for one deck Pokémon (auto first) |
| 413 | Pokémon Retransfer | Item | DISCARD | Evolution in discard, deck space | Put Evolution on top of deck |
| 414 | Pokédex | Item | DECK | deck > 0 | Reorder top 5 (auto priority adaptation) |
| 415 | Pokémon Center | Item | NONE | any own Pokémon damaged | Heal all, discard Energy |
| 416 | Pokémon Breeder | Supporter | OWN_ANY | Basic target + matching Stage 2 in hand | Evolve Basic directly to Stage 2 |
| 417 | Pokémon Flute | Item | DISCARD | Basic in foe discard, foe Bench space | Place Basic on foe Bench |
| 418 | The Boss's Way | Supporter | DECK | Dark Evolution in deck | Search Dark Evolution |
| 419 | Goop Gas Attack | Item | NONE | always | Block Pokémon Powers for one turn |
| 420 | Bill | Supporter | NONE | deck > 0 | Draw 2 |
| 421 | Bill's Teleporter | Supporter | NONE | deck > 0 | Coin heads: draw 4 |
| 422 | Bill's PC | Item | DECK | Evolution in deck | Search Evolution Pokémon |
| 423 | Master Receiver | Item | DECK | Pokémon in deck | Top 7, take 1 Pokémon, shuffle |
| 424 | Lass | Supporter | HAND | Trainer in either hand | Shuffle Trainer cards from both hands into decks |
| 425 | Maintenance | Item | HAND | hand >= 3, deck > 0 | Shuffle 2 back, draw 1 |
| 426 | Poké Receiver | Item | DECK | Basic in deck | Coin heads: search Basic |
| 427 | Nightly Garbage Run | Item | DISCARD | Pokémon in discard, deck space | Shuffle up to 3 Pokémon back |
| 428 | Recycle | Item | DISCARD | discard > 0, deck space | Coin heads: put a card on top |
| 429 | Rocket Sneak Atk | Supporter | HAND | Trainer in foe hand | Shuffle 1 foe Trainer into deck |
| 430 | Team Rocket! | Supporter | NONE | deck > 0 | Draw 2 (Pocket adaptation) |
| 431 | The Rocket's Trap | Item | HAND | foe hand > 0 | Coin heads: shuffle 3 foe cards into deck |

Outstanding simplifications are explicitly listed above: Challenge's
bench-fill branch, Computer Search/Pokémon Trader/Pokédex automatic choice,
Master Receiver's top-7 choice, and Bill's PC/Moon Stone/The Boss's Way/Poké
Receiver taking the first matching card. They are functional, consume
correctly and never fail silently; full manual selection UI is deferred to
Phase 6.

Files: `tcg_trainer_rules.c`, `tcg_trainer_rules.h`, `tcg_trainer_cards.c`,
`battle_controller_player.c`, `battle_controller_opponent.c`, `party_menu.c`,
`tcg_trainer_anims.h`, `tcg_battle_text.h`, `tcg.h`.

Verification: syntax-only passed for all touched files; `git diff --check`
clean. Emulator verification remains pending for this phase.

Commit: `4943257d9a`.

### 10.8 Phase 5 closure

Status: **completed**. Full ROM builds remain disabled for this round;
verification is `-fsyntax-only` plus `git diff --check`.

Implemented:

- `CopyItemIconPicTo4x4Buffer()` now clears the full 0x200-byte
  destination before expanding the 24x24 item icon into its three strips.
  This removes the residual rightmost pixels around item icons in DECK/PC and
  also covers the Summary item-icon path.
- `party_menu.c` uses `DisplayTcgCardKind()` for `ITEM`/`SUPPORTER`. It measures
  the window width and string width and right-aligns the label with a margin,
  so `SUPPORTER` no longer clips at the right edge in HAND.
- Summary card switching now cancels only the previous Ability/Memo window
  printers (`DeactivateTextPrinterOnWindow`) and fills the Ability window before
  printing. Old Power text can no longer survive into a card without a Power.
- Battle Summary sprite loading no longer assumes
  `gMonSpritesGfxPtr->spritesGfx[]` is valid. If the battle buffer was released
  while HAND/DECK was open, the summary manager buffer is used instead, so the
  Pokémon or Trainer icon is actually drawn.
- Trainer ITEM/SUPPORTER Summary pages now keep the standard Pokémon info-panel
  background instead of the alternate egg/white card backdrop.
- Roadmap updated to eight phases:
  - Phase 6 now includes the full moves/Pokémon Powers audit and special-case
    matrix against `poketcg`/`poketcg2-en`;
  - new Phase 7 covers blind spots, cross-card interactions, UI edge cases,
    long-battle resource leaks, battle-exit/overworld transitions and save
    persistence;
  - documentation and the exhaustive comparison table moved to Phase 8.

Files: `item_icon.c`, `party_menu.c`, `pokemon_summary_screen.c`,
`docs/tcg_overhaul.md`.

Verification: syntax-only passed for all touched files; `git diff --check`
clean. Emulator verification remains pending for this phase.

Commit: `88a069101b`.

### 10.9 Phase 6 closure

Status: **completed**. Full ROM builds remain disabled for this round;
verification is `-fsyntax-only` plus `git diff --check`.

#### Reference AI location (resolved)

`poketcg` keeps its AI in `poketcg/src/engine/duel/ai/` (`core.asm`,
`trainer_cards.asm`, `energy.asm`, `retreat.asm`, `pkmn_powers.asm`,
`attacks.asm`, `hand_pokemon.asm`, `deck_ai.asm`, etc.).

`poketcg2-en` has **no `ai/` directory**. Its trainer AI is still present and
was located in full:

- `src/engine/bank05.asm`: `AIActionTable_*`, `AIDecidePlayPokemonCard`,
  `AIDecideEvolution`, `AIProcessEnergyCards`, `AITryToPlayEnergyCard`,
  `AIDecideWhetherToRetreat`, `AIDecideBenchPokemonToSwitchTo`,
  `AIProcessAttacks`, `AITryUseAttack`, `AIPickPrizeCards` and
  `AIPlayInitialBasicCards`.
- `src/engine/bank12.asm`: `AIMainTurnLogic`, `AITryPlayEnergyCard` and the
  Trainer phase pipeline (`AI_TRAINER_CARD_PHASE_01` through `_17`).
- `src/constants/deck_ai_constants.asm`: deck/AI action constants.
- `src/engine/bank08.asm`, `bank0e.asm`, `bank13.asm`: deck-specific AI
  decision helpers (Energy Removal/Retrieval/Search, etc.).

The reference flow is phase-driven: Trainer phases first, then Pokémon Powers,
Bench development/evolution, Energy, retreat, more Trainer phases, and finally
attack scoring. Our implementation follows the same priorities, adapted to
TCG Pocket.

#### Opponent AI implemented

- `BeginTcgTurn` no longer attaches the opponent Energy to the Active
  automatically. The AI chooses the target through `TcgOpponent_ChooseEnergySlot`.
- `TcgOpponent_ContinueTurn` is now an ordered tactical loop:
  1. evolve the best available Pokémon (Stage 2 and Active evolutions first);
  2. place a useful Basic, capped at two per turn, skipping purposeless
     Bench-filling when the Bench is already developed;
  3. activate a Pokémon Power only when its effect changes the board;
  4. score every Trainer in hand and use the best one above a threshold;
  5. attach Energy to the slot that enables the next attack or a key evolution;
  6. retreat only when the Active is in KO range or cannot attack and the
     Bench has a better option;
  7. attack with the best affordable move.
- `TcgOpponent_ScoreTrainer` covers all 48 supported Trainers: draw/search
  value scales with hand size, Potion/Super Potion with missing HP, Full Heal
  with status, Gust of Wind with a KO-able Bench target, PlusPower with the KO
  threshold, Energy Removal with attached Energy, Defender with low Active HP,
  Computer Error with a large foe hand, Goop Gas with a foe Power, etc.
- A score of 0 leaves the card in hand; the AI no longer dumps every card.
- `TcgTrainerRules_CanUse` still enforces one Supporter per turn and all target
  prerequisites.
- Field actions run through `Task_TcgOpponentFieldAction`, which waits for the
  message, refreshes sprites/healthboxes and resumes the turn. A failed action
  finishes the turn instead of retrying forever.
- `TcgOpponent_CanAttack` now checks the battle phase and Sleep/Paralysis.
- Evolution bookkeeping is side-aware (`turnMonPlaced`/`turnMonEvolved` indexed
  by `side * PARTY_SIZE + slot`) and applies to both sides.

#### Pokémon Powers audit

Dynamic/manual Powers made side-relative and corrected:
`2, 3, 6, 7, 8, 13, 14, 15, 16, 17, 19, 22, 23, 25, 26, 27, 34, 36, 37,
38, 39, 41, 43, 44, 50, 52, 56, 58, 60`.

On-play automatic Powers now trigger from `TcgField_PlayBasic` and
`TcgField_Evolve` via `TcgTriggerOnPlayPower`:
`6 Sneak Attack, 16 Firegiver, 19 Rebirth, 25 Quickfreeze, 27 Peal of Thunder,
39 Reel In, 57 Healing Wind, 60 Summon Minions`.

Passive Powers now enforced:
`4 Green Shield, 5 Poison Fluid, 9 Hay Fever, 11 Toxic Gas, 12 Sticky Goo,
24 Aurora Veil, 28 Go Underground, 31 Frenzy, 32 Strikes Back, 33 Kabuto Armor,
35 Prehistoric Power, 40 Transparency, 45 Puppet Master, 46 Dampening Shield,
47 Invisible Wall, 48 Dark Wave, 49 Neutralizing Shield, 51 Darkness Veil,
53 Retreat Aid, 54 Thick Skinned, 55 Guard`.

Key fixes:

- Every hardcoded `B_SIDE_PLAYER` inside `ExecutePokemonPower` was replaced by
  `side`/`otherSide`; the opponent can now use Powers without affecting the
  player's field.
- `powerUsedThisTurn` is indexed per side, not shared between both sides.
- Coin flips now consistently use `0 = heads` (Pollen Stench, Heal, Poison Mist,
  Quickfreeze, Prehistoric Dream, Fossil Guidance, Fossilize, Hypnosis,
  Helping Hand, Transparency, sleep recovery).
- `Helping Hand` is Bench-only and cures the owner's Active, not the Bench
  Pokémon itself.
- `Hay Fever` blocks Trainer Item cards while Dark Vileplume is Active.
- `Prehistoric Power` blocks evolution while Aerodactyl is in play.
- `Sticky Goo` (+2) and `Retreat Aid` (-1) now feed `GetTcgRetreatCost(side)`.
- `Thick Skinned` blocks all new Special Conditions.
- `Aurora Veil` blocks Bench attack damage.
- `Strikes Back` deals 10 counter damage after a real attack (never during AI
  scoring).

Deferred with explicit reasons (Phase 7 candidates, documented rather than
silently missing):

- `1 Vine Pull`, `18 Cowardice`, `20 Final Beam`, `29 Sinkhole`,
  `42 Power of Darkness`, `59 Step In`: require new UI/target/forced-switch
  flows or recursive faint handling.
- `10 Shift`: type-change is presentation-only in our engine.
- `21 Clairvoyance`, `30 Peek`: information-only Powers; no mechanical effect
  is needed for parity.
- Manual Bench-Power activation from the player UI: the engine and AI now
  support it, but the player action menu still exposes only the Active slot.
  This is a UI task for Phase 7.

#### Moves audit

All 16 `EFFECT_TCG_*` cases in `battle_util.c` were reviewed:

- Status and recoil coin requirements are now data-driven from each card's
  `move1Description`/`move2Description`: cards whose text says "Flip a coin"
  flip, while guaranteed Poison/Sleep/Paralysis/Confusion and guaranteed recoil
  cards no longer flip. Cards with missing descriptions keep the previous
  per-effect default.
- Fixed inverted coin flips in Paralysis, Confusion and Burn.
- Fixed sleep recovery (heads wakes up).
- Fixed Transparency and Pollen Stench heads handling.
- `EFFECT_TCG_FORCE_SWITCH` now swaps the card stacks and refreshes the TCG
  field, so the next evolution/faint resolves against the correct card.
- `EFFECT_TCG_BENCH_SNIPER` respects Aurora Veil and Go Underground.
- Status effects respect Thick Skinned.
- `EFFECT_TCG_ENERGY_BOOST` uses the attacker battler index instead of the
  side index.
- `EFFECT_TCG_SHIELD_NEXT_TURN` and PlusPower/Defender timing remain tied to
  the current/next turn as before.

Known simplifications kept explicit: Bench sniper and forced switch take the
first valid Bench target, Disable Move always disables move slot 0, and some
non-damaging effects still use their mapped vanilla effect. They are documented
for the Phase 8 comparison table instead of being hidden.

#### Legacy cleanup

Removed unused architecture after reference checks:

- `src/tcg_hand_ui.c`
- `include/tcg_hand_ui.h`
- `src/data/tcg_trainer_anims.h`
- the `tcg_hand_ui.h` include and `TcgHandUi_CloseFromBattle()` call in
  `src/tcg.c`.

`docs/tcg.md` now records the removal instead of describing the old overlay as
live architecture.

#### Files

`src/tcg.c`, `src/tcg_field.c`, `src/battle_util.c`,
`src/battle_controller_opponent.c`, `src/tcg_trainer_rules.c`,
`include/tcg.h`, `docs/tcg.md`, `docs/tcg_overhaul.md`, plus the three deleted
legacy files above.

Verification: `-fsyntax-only` passed for `tcg.c`, `tcg_field.c`,
`battle_util.c`, `battle_controller_opponent.c`, `tcg_trainer_rules.c`,
`battle_controller_player.c`, `tcg_trainer_cards.c`, `party_menu.c` and
`pokemon_summary_screen.c`. `git diff --check` clean. Emulator verification
remains pending.

Commit: `4eda2cff13`.

### 10.10 Phase 7 closure

Status: **completed**. Full ROM builds remain disabled for this round;
verification is `-fsyntax-only` plus `git diff --check`.

#### Trainer animation ownership confirmed

`TcgTrainerRules_GetAnimation()` still reads `rule->animationId` from the
single rules table in `src/tcg_trainer_rules.c`. All 48 Trainer entries pass
one of the safe `ANIM_*` aliases (`B_ANIM_SIMPLE_HEAL`, `B_ANIM_STATS_CHANGE`,
`B_ANIM_HELD_ITEM_EFFECT`, `B_ANIM_RESTORE_BG`,
`B_ANIM_SLIDE_OFFSCREEN`, `B_ANIM_ITEM_KNOCKOFF`,
`B_ANIM_PROTECTED_ITSELF`, `B_ANIM_MON_HIT`). A card absent from the table would
fall back to `ANIM_STAT`, not to an uninitialised animation. Removing
`tcg_trainer_anims.h` did not leave any card without an animation.

#### Player Bench Power UI

- The field `PLAY` flow already let the player select the Active or a Bench
  slot. For a Bench slot whose card has a manually activatable Power, the
  first submenu entry now reads `POWER` instead of `-----`.
- `TcgPlayer_TryUsePower()` centralises the Power checks and refresh logic for
  both the Active move menu and the new Bench entry.
- Bench-only Powers are enforced in the UI and engine:
  `52 Helping Hand`, `59 Step In`; `18 Cowardice` is Active-only.
- A failed or unavailable Bench Power returns to the submenu with the failure
  sound instead of leaving an invalid action selected.

#### Deferred Powers implemented safely

- **1 Vine Pull (Dark Ivysaur):** when the Active with this Power retreats, the
  first valid foe Benched Pokémon is switched in. Implemented for both the
  player retreat path and the AI retreat task via `TcgForceSwitchSide()`.
- **18 Cowardice (Tentacool/Qwilfish):** returns the Active to hand, discards
  its attached Energy, promotes the first healthy Benched Pokémon and refuses
  the Power when there is no Bench (avoiding an artificial Bench Out).
- **20 Final Beam (Dark Gyarados):** on KO, heads queues 20 damage to the foe
  Active. The damage is applied only after the current faint pass; if it causes
  another KO, `Tcg_ResolveFaints()` starts a finite new pass.
- **29 Sinkhole (Dark Dugtrio):** fixed the inverted coin (tails now damages the
  retreated Pokémon) and removed the incorrect Active-Special-Condition gate
  from a Benched Dugtrio's passive Power.
- **42 Power of Darkness (Gengar):** on-play heads returns a random foe Pokémon
  to its owner's hand. Returning the Active promotes a Bench Pokémon first.
- **59 Step In (Dragonite):** Bench Power that switches itself into the Active
  spot through `TcgForceSwitchSide()`.

`TcgReturnSlotToHand()` and `TcgForceSwitchSide()` are the shared safe
primitives. Both discard attached Energy, keep card stacks/Energy/turn metadata
aligned, update the Active Energy counter, and refresh `TcgField` plus the
engine battler projection.

#### Blind spots found and fixed

- **Prehistoric Power scope:** it now checks only the opposing **Active**
  Aerodactyl, not a benched one.
- **Pokémon Breeder vs Prehistoric Power:** `canUse`, player execution and AI
  execution now refuse Breeder while the opposing Active has Prehistoric
  Power, and Breeder also respects the “cannot evolve on the turn placed/first
  turn” rules and the 3-card stack limit.
- **Hay Fever scope:** Trainer Items are blocked only while Dark Vileplume is
  the opposing Active, matching the card text.
- **On-play hand shifts:** when playing a Pokémon, the card is removed from the
  hand before resolving the on-play Power. Gengar's Power of Darkness or Dark
  Slowbro's Reel In can now add cards to hand without making the subsequent
  removal delete the wrong card.
- **HAND Summary bounds:** Summary opened from HAND now uses the projected hand
  count as its max index instead of the battle-side party count, preventing an
  out-of-range/uninitialised card view after scrolling.
- **Sinkhole timing:** the pending damage still resolves after the switch
  script, so it cannot run in the middle of the switch animation.
- **Cancellation audit:** `B` on field selection, the Pokémon action submenu,
  the Bench-slot menu and HAND selection all return to the correct parent menu
  without consuming cards or leaving stale bench selections.
- **Battle exit cleanup:** `RestorePlayerPartyAfterBattle()` now resets
  `TcgBenchUi` explicitly, freeing its sprite tiles/palettes and monster icon
  palettes before the overworld callback takes over. TCG core has no dynamic
  allocations of its own; battle resources remain owned and freed by
  `FreeBattleResources()`.
- **Faint/promotion stacks:** forced switches, Step In, Cowardice and normal
  promotion all keep `fieldCardStack`, `fieldCardDepth`, Energy and the
  per-side turn arrays in sync.

#### Files

`src/tcg.c`, `src/tcg_field.c`, `src/battle_util.c`,
`src/battle_controller_player.c`, `src/battle_controller_opponent.c`,
`src/tcg_trainer_rules.c`, `src/tcg_trainer_cards.c`, `src/party_menu.c`,
`include/tcg.h`, `include/tcg_battle_text.h`, `docs/tcg_overhaul.md`.

Verification: `-fsyntax-only` passed for `tcg.c`, `tcg_field.c`,
`battle_util.c`, `battle_controller_player.c`,
`battle_controller_opponent.c`, `tcg_trainer_rules.c`,
`tcg_trainer_cards.c`, `party_menu.c`, `pokemon_summary_screen.c` and
`tcg_bench_ui.c`. `git diff --check` clean. Emulator verification remains
pending.

Commit: `77ab36d21e`.

### 10.11 Phase 8 closure and reference comparison

Status: **completed**. This phase closes the documentation, runs the data
validators, performs the authorized full ROM build and records the final
comparison matrix used by future maintenance.

#### Reference sources

- `poketcg/src/engine/duel/ai/` (`core.asm`, `trainer_cards.asm`,
  `energy.asm`, `retreat.asm`, `pkmn_powers.asm`, `attacks.asm`,
  `hand_pokemon.asm`, `deck_ai.asm`).
- `poketcg2-en/src/engine/bank05.asm` (`AIActionTable_*`,
  `AIDecidePlayPokemonCard`, `AIDecideEvolution`, `AIProcessEnergyCards`,
  `AIDecideWhetherToRetreat`, `AIDecideBenchPokemonToSwitchTo`,
  `AIProcessAttacks`, `AIPlayInitialBasicCards`).
- `poketcg2-en/src/engine/bank12.asm` (`AIMainTurnLogic` and Trainer phases
  01-17).
- `poketcg2-en/src/engine/duel/effect_commands.asm`,
  `effect_functions1.asm`, `effect_functions2.asm`, `special_attacks.asm`,
  `special_basic_cards.asm`, `special_evolutions.asm`.
- `poketcg2-en/src/constants/deck_ai_constants.asm`.

#### A. Systems comparison

| Aspect / mechanic | poketcg / poketcg2-en | This project | Expected? (Yes/No) | Priority |
|:--|:--|:--|:--|:--|
| Turn ownership | One side acts per turn; inactive side passes | `TcgTurn` owns active side/busy lock; inactive side emits `B_ACTION_NOTHING_FAINTED` immediately | Yes | - |
| Draw step | Draw at start of turn | Draw at start of every side turn, including turn 1 | Yes (Pocket draw rule) | - |
| Energy Zone | Energy cards/attachments from deck | No Energy cards; one generated Energy per turn from deck energy types | Yes (Pocket rule) | - |
| Energy attachment | Attach to a Pokémon; one per turn | One generated Energy to Active or Bench; player manual, AI scored | Yes | - |
| First turn | Reference first player can attack | First player cannot attack and gets no Energy; second player is normal | Yes (Pocket rule) | - |
| Turn 1 action matrix | Reference first-player restrictions | First side may draw, play Basics, use Items/Powers and retreat; cannot evolve, play Supporters, attach Energy or attack. Second side may do everything except evolve; Supporters limited to one. | Yes (Pocket rule) | - |
| Attack / turn end | Attack consumes the turn | Player and AI emit the attack action and complete; `HandleEndTurnOrder()` runs Pokémon Checkup, `TcgTurn_End()` and returns control to the other side; no main-menu return after attacking | Yes | - |
| Setup order / Turn 1 | Reference sets both Actives before the first turn | Coin flip decides: player-first keeps the rival trainer/Active hidden until the player presses END TURN; rival-first plays its whole Turn 1 before the player chooses an Active | Yes (project flow spec) | - |
| Opening hand | 7 cards / active setup | 5 cards, guaranteed Basic, player chooses Active through HAND | Yes (Pocket rule) | - |
| Opening reveal | Reference intro sequence | Trainer backsprite; player-first keeps the rival trainer on screen until END TURN; rival-first reveals and plays Turn 1 before the player's Active choice | Yes (project UI spec) | - |
| Evolution timing | Cannot evolve on placement turn or first turn; once per turn | Same rules, side-indexed for both players; Prehistoric Power blocks | Yes | - |
| Evolution stack | Under-card stack | `fieldCardStack`/`fieldCardDepth` preserve the full stack | Yes | - |
| Evolution damage | Damage counters persist | Damage persists across evolution; status clears | Yes | - |
| Devolution | Returns to previous evolution | Devolution Spray pops the stack and preserves damage | Yes | - |
| Retreat limit | Once per turn, cost paid on execution | Once per turn; zero-cost still consumes; status cured | Yes | - |
| Retreat modifiers | Sticky Goo/Retreat Aid etc. | `GetTcgRetreatCost(side)` applies Active Sticky Goo and field Retreat Aid | Yes | - |
| Poison checkup | 10 HP between turns | 10 HP through TCG checkup | Yes | - |
| Burn checkup | 20 HP + cure flip | 20 HP + heads cure | Yes | - |
| Sleep checkup | Flip to wake | Heads wakes; no attack while asleep | Yes | - |
| Paralysis | Lasts through owner's next turn | Cures at end of owner's next turn | Yes | - |
| Confusion | 50% attack failure, no recoil | 50% attack failure, no recoil | Yes | - |
| Weakness | +20/+30 depending on reference | Flat +20 only for Active; never Bench | Yes (Pocket damage rule) | - |
| Resistance | Reference has resistance | No resistance in TCG Pocket adaptation | Yes (Pocket rule) | - |
| Bench damage | Attack effects can hit Bench | Bench sniper and Power damage; Aurora Veil/Go Underground protect | Yes | - |
| Faints | Discard stack, promote Bench, prize | `Tcg_ResolveFaints()` single resolver; stack/Energy/prizes/promotion | Yes | - |
| Prizes | KO prizes | 1 standard, 2 rare shiny, 0 Clefairy Doll; trainer/wild targets | Yes | - |
| Bench Out | No Bench after KO loses | Explicit Bench Out message and immediate loss | Yes (Pocket rule) | - |
| Deck size | 60 cards in reference | 20 cards | Yes (Pocket rule) | - |
| Deck copies | 4 copies in reference | Max 2 per card/species; no evolution orphans; at least one Basic | Yes (project spec) | - |
| Energy cards in deck | Reference includes Energy | Intentionally absent | Yes (Pocket rule) | - |
| Hand limit / deck-out | 10-card hand; deck-out loss | 10-card hand; empty deck draw does nothing | Yes (Pocket rule) | - |
| Supporter limit | One Supporter per turn | `supporterUsedBySide` + `TcgTrainerRules_CanUse` | Yes | - |
| Trainer usability | Reference AI/phase checks | Shared `canUse` for player and AI; no card consumed without target/resource | Yes | - |
| 48 Trainer cards | GB1/GB2 Trainer pool | All 48 implemented for both sides; Phase 9 corrected search/trade/shuffle/description paths | Yes | - |
| Trainer targeting | Reference selection UI | Player targeted cards choose a target; some search/reorder cards auto-pick the first legal card | No (UI simplification) | Low |
| Pokedex | Manual reorder | Auto-prioritizes Basics/Evolutions/Trainers; never draws | No (UI simplification) | Low |
| Challenge | Accept/decline Bench-fill branch | AI-declines path, draws 2 | No (UI simplification) | Low |
| Computer Error | Up to 5 per player choice | Both draw 5 and turn ends | No (UI simplification) | Low |
| Imposter Professor Oak | Reference 7 cards | 5 cards (Pocket adaptation) | Yes (Pocket rule) | - |
| Master Ball | Top 7 search | Top 7 automatic first Pokémon | No (UI simplification) | Low |
| AI Trainer phases | Bank12 phase pipeline 01-17 | Ordered tactical loop with scores, one Supporter, Power/Energy/retreat phases | Yes (adapted) | - |
| AI Energy | Reference energy.asm scoring | `TcgOpponent_ChooseEnergySlot()` scores attack/evolution/type fit | Yes | - |
| AI evolution/Bench | Reference hand_pokemon/evolution | Evolve best first, cap Basics per turn, avoid dumping | Yes | - |
| AI retreat | Reference retreat.asm | Retreat when Active is in KO range or cannot attack and Bench is better | Yes | - |
| AI Powers | Reference pkmn_powers.asm | Only manually activatable, benefit-checked, once per turn | Yes | - |
| AI attacks | Reference attack scoring | Best affordable move by printed damage; status-aware | Yes | - |
| Move effects | 16 TCG effect families | All 16 handled; card descriptions determine coin vs guaranteed status/recoil | Yes | - |
| Coin flip convention | Reference varies by routine | Project convention explicitly `0 = heads`, `1 = tails` | Yes | - |
| Status immunity | Thick Skinned etc. | `TcgSideCanReceiveStatus()` blocks Poison/Sleep/Paralysis/Confusion/Burn | Yes | - |
| Force switch | Switch target and stacks | Swaps monsters, Energy, turn metadata and `fieldCardStack` | Yes | - |
| Bench sniper target | Player/AI target choice | First valid Bench target; Aurora Veil/Go Underground checked | No (targeting simplification) | Medium |
| Manual Powers | Active/bench rules in reference | Active + Bench UI; engine enforces Bench-only/Active-only | Yes | - |
| Passive Powers | Damage/retreat/status hooks | Green Shield, Poison Fluid, Hay Fever, Toxic Gas, Sticky Goo, Aurora Veil, Go Underground, Frenzy, Strikes Back, Kabuto Armor, Prehistoric Power, Transparency, Puppet Master, Dampening Shield, Invisible Wall, Dark Wave, Neutralizing Shield, Darkness Veil, Retreat Aid, Thick Skinned, Guard | Yes | - |
| On-play Powers | Trigger when played | `TcgTriggerOnPlayPower()` fires Sneak Attack, Firegiver, Rebirth, Quickfreeze, Peal, Reel In, Healing Wind, Summon Minions, Power of Darkness | Yes | - |
| Goop Gas/Toxic Gas | Block Powers | Goop Gas global turn counter; active Muk blocks all other Powers | Yes | - |
| Hay Fever | Blocks Trainer Items while active | Active-only check in `TcgTrainerRules_CanUse` | Yes | - |
| Prehistoric Power | Blocks Evolution while active | Active-only check in normal evolution and Breeder execution | Yes | - |
| Final Beam | On-KO coin damage | Queued after faint pass; finite recursive re-resolve | Yes | - |
| Sinkhole | Retreat coin damage | Tails damages retreated Pokémon after switch | Yes | - |
| Vine Pull | Force foe switch on retreat | Implemented for player and AI retreat | Yes | - |
| Cowardice | Return Active to hand | Shared safe primitive; refuses without Bench | Yes | - |
| Power of Darkness | On-play return foe to hand | On-play heads; promotes if Active was returned | Yes | - |
| Step In | Bench-to-Active switch | Bench-only manual Power | Yes | - |
| Shift / Clairvoyance / Peek | Informational or type display | No mechanical effect; not exposed as a dedicated UI panel | No (information-only) | Low |
| Hand UI | Reference hand overlay | Party-screen projection with six visible cards and scroll | Yes (project UI spec) | - |
| Deck/PC UI | Reference deck menus | TCG PC default/custom/current decks; Move Items removed | Yes (project UI spec) | - |
| Summary UI | Card details | Trainer restricted to info page; standard info panel; battle sprite fallback | Yes | - |
| Bench UI | Healthboxes/bench view | `TcgBenchUi` three slots with icons/HP/selection | Yes | - |
| Bench Power UI | Not in old project | `PLAY → Bench → POWER` | Yes (project UI spec) | - |
| Icons/palettes | Reference item icons | Shared `TcgCardIcon` atlas; 48 distinct Trainer icons; full 0x200 buffer clear; fail-closed palette/tile | Yes | - |
| Trainer animations | Reference per-card animation fit | Eight safe animation families, documented uniqueness exception; weather/form animations banned | Yes (documented exception) | - |
| Battle text | Reference text tables | Central `tcg_battle_text.h` + `TcgMessage` queue | Yes | - |
| Intro/fade/reshow | Reference intro | Single fade owner; trainer backsprite; no duplicate hand | Yes | - |
| Save/load | Reference SRAM save | Decks/boxes/current deck in SaveBlock1; battle cleanup on exit | Yes | - |
| Battle exit | Return to overworld | `RestorePlayerPartyAfterBattle()` restores party, resets TCG state and `TcgBenchUi` | Yes | - |
| Long-battle resources | Reference sprite/tile reuse | `TcgBenchUi_Reset()` at exit; no TCG heap allocations; battle buffers owned by vanilla | Yes | - |
| Link/recorded battles | Reference link support | TCG rejects link/recorded battles and fails closed | Yes (project format) | - |
| Simultaneous effects | Reference ordering | Single faint resolver; pending damage after faint; deterministic order | Yes | - |

The per-card matrix for all 48 Trainer Cards (target mode, `canUse` condition,
effect and consume policy) is section 10.7 of this document; Phase 8 re-audited
it against the current `TcgTrainerRules` table and found no missing card.

#### B. All 60 Pokémon Powers

Status legend: **Implemented** (manual/passive/on-play), **Informational**
(no mechanical effect), **Deferred** (documented limitation).

| ID | Power | Card | Reference behaviour | This project | Expected? | Priority |
|:--|:--|:--|:--|:--|:--|:--|
| 1 | Vine Pull | Dark Ivysaur | Force a foe Bench switch when retreating | Implemented for player/AI retreat | Yes | - |
| 2 | Solar Power | Venusaur | Remove special status from both Active | Implemented, side-relative | Yes | - |
| 3 | Energy Trans | Venusaur | Move Grass Energy between your Pokémon | Implemented Bench→Active | Yes | - |
| 4 | Green Shield | Metapod | Grass Pokémon ignore Weakness | Passive implemented | Yes | - |
| 5 | Poison Fluid | Kakuna | Poison attacker when hit | Passive implemented | Yes | - |
| 6 | Sneak Attack | Dark Golbat | 10 damage to a foe Bench when played | Manual + on-play | Yes | - |
| 7 | Pollen Stench | Dark Gloom | Heads Confuses foe, tails self | Implemented, corrected coin | Yes | - |
| 8 | Heal | Vileplume | Heads heals 10 | Implemented, corrected coin | Yes | - |
| 9 | Hay Fever | Dark Vileplume | Blocks Trainer Items while Active | Active-only `canUse` gate | Yes | - |
| 10 | Shift | Venomoth | Change type | Informational; no type-change UI | No (information-only) | Low |
| 11 | Toxic Gas | Muk | Nullify other Powers while Active | Implemented | Yes | - |
| 12 | Sticky Goo | Dark Muk | +2 foe Retreat Cost | Implemented Active-only | Yes | - |
| 13 | Poison Mist | Weezing | Heads poisons Defending | Implemented, immunity/coin | Yes | - |
| 14 | Gather Fire | Charmander | Move Fire Energy Bench→Active | Implemented | Yes | - |
| 15 | Energy Burn | Charizard | Convert attached Energy to Fire | Implemented | Yes | - |
| 16 | Firegiver | Moltres | Attach Fire Energy when played | On-play | Yes | - |
| 17 | Rain Dance | Blastoise | Attach extra Water Energy | Implemented | Yes | - |
| 18 | Cowardice | Tentacool/Qwilfish | Return this Active to hand before attacking | Implemented Active-only | Yes | - |
| 19 | Rebirth | Dark Starmie | Heal all damage by discarding Energy | On-play/manual | Yes | - |
| 20 | Final Beam | Dark Gyarados | Heads 20 damage when KO'd | Queued after faint pass | Yes | - |
| 21 | Clairvoyance | Omanyte | Reveal foe hand | Informational; no reveal panel | No (information-only) | Low |
| 22 | Prehistoric Dream | Omanyte | Heads +10 Fossil damage | Implemented, corrected coin | Yes | - |
| 23 | Fossil Guidance | Omanyte | Heads recover Fossil from discard | Implemented side-relative | Yes | - |
| 24 | Aurora Veil | Articuno | Protect Bench from attack damage | Implemented | Yes | - |
| 25 | Quickfreeze | Articuno | Heads paralyze when played | On-play/manual, immunity | Yes | - |
| 26 | Magnet | Magnemite | Heads search Magnemite | Implemented side-relative | Yes | - |
| 27 | Peal of Thunder | Zapdos | 30 damage to random foe when played | On-play/manual | Yes | - |
| 28 | Go Underground | Dugtrio | Prevent attack damage on Bench | Passive implemented | Yes | - |
| 29 | Sinkhole | Dark Dugtrio | Tails 20 damage on retreat | Fixed coin/timing | Yes | - |
| 30 | Peek | Mankey | Look at top deck/foe hand | Informational; no panel | No (information-only) | Low |
| 31 | Frenzy | Dark Primeape | +30 damage while Confused | Passive implemented | Yes | - |
| 32 | Strikes Back | Machamp | 10 counter damage when hit | Passive implemented | Yes | - |
| 33 | Kabuto Armor | Kabuto | Halve attack damage | Passive implemented | Yes | - |
| 34 | Fossilize | Kabuto | Heads devolves a Fossil evolution | Implemented manual, coin fixed | Yes | - |
| 35 | Prehistoric Power | Aerodactyl | Blocks Evolution while Active | Implemented Active-only + Breeder | Yes | - |
| 36 | Matter Exchange | Dark Kadabra | Discard 1, draw 1 | Implemented side-relative | Yes | - |
| 37 | Damage Swap | Alakazam | Move 10 damage from Active to Bench | Implemented side-relative | Yes | - |
| 38 | Strange Behavior | Slowbro | Move 10 damage from Bench to self | Implemented side-relative | Yes | - |
| 39 | Reel In | Dark Slowbro | Recover up to 3 Pokémon when played | On-play/manual | Yes | - |
| 40 | Transparency | Haunter | Heads prevent all damage | Passive implemented, coin fixed | Yes | - |
| 41 | Curse | Gengar | Move 10 damage between foe Pokémon | Implemented side-relative | Yes | - |
| 42 | Power of Darkness | Gengar | Heads return a foe Pokémon when played | On-play implemented | Yes | - |
| 43 | Play Tricks | Dark Gengar | Redistribute foe damage | Implemented side-relative | Yes | - |
| 44 | Long-Distance Hypnosis | Drowzee/Girafarig | Heads foe Sleep, tails self | Implemented coin/immunity | Yes | - |
| 45 | Puppet Master | Hypno | Clefairy Doll uses Hypno attacks | Implemented | Yes | - |
| 46 | Dampening Shield | Mr. Mime | Negate Weakness for both Active | Passive implemented | Yes | - |
| 47 | Invisible Wall | Mr. Mime | Block attacks of 30+ | Passive implemented | Yes | - |
| 48 | Dark Wave | Team GR's Mewtwo | Dark Pokémon +10 damage | Passive implemented | Yes | - |
| 49 | Neutralizing Shield | Mew | Block evolved attackers | Passive implemented | Yes | - |
| 50 | Trickery | Rattata | Heal 10 and cycle top card | Implemented side-relative | Yes | - |
| 51 | Darkness Veil | Dark Clefable | Dark Pokémon take -10 | Passive implemented | Yes | - |
| 52 | Helping Hand | Wigglytuff | Bench Power: heads cure Active status | Implemented Bench-only UI/engine | Yes | - |
| 53 | Retreat Aid | Dodrio | Reduce Active Retreat Cost by 1 | Field-wide passive | Yes | - |
| 54 | Thick Skinned | Snorlax/Ursaring | Immune to status | Implemented | Yes | - |
| 55 | Guard | Snorlax | Prevent foe retreat | Implemented | Yes | - |
| 56 | Evolutionary Light | Dark Dragonair | Search 1 Evolution per turn | Implemented side-relative | Yes | - |
| 57 | Healing Wind | Dragonite | Heal 20 each when played | On-play implemented | Yes | - |
| 58 | Special Delivery | Dragonite | Draw 1, put 1 on top | Implemented side-relative | Yes | - |
| 59 | Step In | Dragonite | Bench switches itself Active | Implemented Bench-only | Yes | - |
| 60 | Summon Minions | Dark Dragonite | Put up to 2 Basics from deck on Bench | On-play/manual | Yes | - |

#### C. Unresolved `No` rows

The only remaining `No` rows are deliberate, low-risk simplifications:

| Row | Reason | Priority |
|:--|:--|:--|
| Trainer auto-targeting for search/reorder cards (Pokedex, Challenge, Computer Error, Master Ball, some first-legal-card searches) | The project specifies automatic selection instead of a dedicated multi-card UI; effects consume and resolve correctly. | Low |
| Bench sniper / forced switch first-target selection | Attack resolution takes the first legal Bench target; no extra target cursor in the attack path. | Medium |
| Shift / Clairvoyance / Peek | Information-only Powers; no mechanical effect is required for the implemented battle rules. | Low |

No `High` or `Critical` rows remain.

#### D. Final verification

- `python tools/validate_all_decks.py`: **PASS** — 463 cards, 871 decks,
  624 Trainer mappings, 0 evolution orphans, 0 size/copy/Basic errors.
- `python tools/audit_tcg_data.py`: **PASS** — 463 cards, 394 moves,
  624 trainers/decks, bijection valid.
- `make firered -j12`: **EXIT 0**.
  - `pokefirered.gba` = 33,554,432 bytes.
  - EWRAM: 244,476 B / 256 KiB (93.26%).
  - IWRAM: 28,440 B / 32 KiB (86.79%).
  - ROM: 25,232,000 B / 32 MiB (75.20%).
  - Only the standard linker RWX-segment warning remains.
- Final smoke-test checklist is in `docs/tcg.md` section 10.

Commit: `ff258a3516`.

### 10.12 Phase 9 closure — icons, descriptions and effects

Status: **completed**. This phase re-opened the 1:1 content audit after the
closed build and found several stale claims and real effect mismatches.

#### A. Icon audit (48 Trainer cards)

Every Trainer maps to a distinct icon from the free TCG item pockets. The icon
set remains unique across the 48 Trainers and the two special Pokémon cards
that use item icons, and it never overlaps an active FireRed Poké Ball, Key
Item or legacy-item icon.

Final icon audit (Phase 9B): every Trainer icon now lives in an unused
`POCKET_TCG_ITEMS` / `POCKET_TCG_SUPPORTERS` slot. No Trainer uses an active
FireRed Poké Ball, Key Item or legacy Item pocket icon.

| Card | Final icon | Pocket | Selection reason |
|:--|:--|:--|:--|
| Imakuni? | Focus Band | TCG Supporter | Performer headband |
| Professor Oak | Cleanse Tag | TCG Supporter | Professor token |
| Challenge! | Choice Band | TCG Item | Challenge/choice |
| Imposter Prof Oak | Odd Incense | TCG Supporter | Disguise |
| Sleep! | Moomoo Milk | TCG Item | Sleep aid |
| Computer Error | Red Card | TCG Supporter | Error card |
| Item Finder | Scope Lens | TCG Item | Detection lens |
| Pokémon Trader | Linking Cord | TCG Supporter | Trade/link |
| Pokédex | Deep Sea Tooth | TCG Item | Scan/reference |
| Pokémon Breeder | Soothe Bell | TCG Item | Care/breeding |
| The Boss's Way | King's Rock | TCG Item | Boss/king |
| Master Receiver | Deep Sea Scale | TCG Item | Rare master item |
| Maintenance | Leftovers | TCG Item | Reuse |
| Nightly Garbage Run | Flame Orb | TCG Item | Incineration/relic |
| The Rocket's Trap | Iron Ball | TCG Item | Trap weight |
| All other 33 Trainers | unchanged TCG-pocket icons | TCG pockets | Already free and unique |

The generator metadata (`tools/generate_tcg_data.py`) and the generated
`src/data/tcg_cards.h` were updated together.

**Animation policy (documented exception):** the old compliance note claimed
48 unique animations, but the runtime safe table only had eight animation
families. Using weather/terrain/form animations for the sake of uniqueness was
rejected because those animations can leave BG/palette/scroll state dirty.
The actual policy is now explicit: **icons are 1:1 unique; Trainer animations
are grouped by the eight safe families** (heal, stat, item, restore, switch,
knock, protect, hit). This is the documented exception to the uniqueness rule,
not an unrecorded collision. `tools/tcg_compliance_audit.md` was corrected.

#### B. Trainer effect and description audit

Real effect fixes:

- **Computer Search:** after discarding 2 it now actually searches the deck
  for any card and shuffles; it previously drew the top card.
- **Poké Receiver:** no longer falls back to a random draw when heads and no
  Basic exists; the search fails cleanly.
- **Master Ball:** player execution now fails cleanly if the top 7 contain no
  Pokémon, instead of always claiming success.
- **Pokémon Trader (opponent):** now removes a Pokémon from the AI hand and
  puts it into the deck before taking the replacement; it previously only
  drew a card.
- **Fossil Excavation (opponent):** now checks the opponent deck as well as the
  discard, then shuffles.
- **Mr. Fuji, Nightly Garbage Run, Gambler, Maintenance, Lass, Rocket Sneak
  Attack, The Rocket's Trap:** now shuffle the affected deck where the card
  text says “shuffle”. Several paths previously appended the cards to the
  bottom without shuffling.
- **Pokémon Breeder:** now marks the evolution turn and fires on-play Powers
  (for example Gengar's Power of Darkness), and removes the evolution card from
  hand before the on-play Power can alter hand indices.
- **Descriptions corrected to the implemented behavior:** Potion/Super Potion
  can heal any of your Pokémon; Energy Removal/Super Energy Removal can target
  any foe Pokémon; Goop Gas blocks all Pokémon Powers, not only Active ones;
  Challenge documents the declined-challenge draw; Digger documents the
  alternating coin flips; Recycle and Pokémon Retransfer describe placing a
  card on top of the deck; Imposter Prof Oak/Computer Error/Recall text matches
  the actual draw/top-deck behavior.
- **Icon fields and player-visible descriptions** now match their code paths.

#### C. Pokémon Power audit

- **Dark Wave (48):** now applies +10 to every Dark Pokémon on the side while
  Team GR's Mewtwo is in play, not only to Mewtwo itself.
- **Darkness Veil (51):** now reduces damage taken by every Dark Pokémon on the
  side while Dark Clefable is in play.
- **Firegiver (16):** attaches the Fire Energy to the Pokémon that entered
  play, not always to the Active.
- **Rain Dance (17):** attaches Water Energy to a Water Pokémon; it fails
  cleanly if no Water Pokémon is in play.
- **Rebirth (19):** requires attached Energy before healing, matching the
  discard cost.
- **Damage Swap (37) and Curse (41):** now move 10 damage between any two
  eligible Pokémon on the correct side, not only from the Active to the first
  Bench slot.
- **Prehistoric Dream (22):** now grants the +10 bonus to the side's Fossil
  Pokémon attacks for the turn instead of only the attacking battler.
- **Sneak Attack (6):** can hit any foe Pokémon, not only a Bench target.
- Power descriptions were updated for Energy Trans, Heal, Firegiver, Rain
  Dance, Rebirth, Damage Swap, Curse, Dark Wave and Darkness Veil.

#### D. Move audit

- **Selfdestruct:** now deals the printed attack damage to both Active
  Pokémon. It previously did full damage to the defender and only 20 recoil to
  the user.
- **Blind Target (Sandslash):** now records a one-shot blind flag; the blinded
  side flips at its next attack and tails makes that attack do nothing. It
  previously only reduced accuracy by one stage.
- **Coin-driven status/recoil:** already data-driven from each card's move
  description; the Phase 9 pass verified the Phase 6 behavior is retained.
- **Direct-damage/faint order:** Selfdestruct and Final Beam both leave KO
  resolution to the normal/queued TCG faint resolver.

#### E. Verification

- `python tools/validate_all_decks.py`: PASS (463 cards, 871 decks).
- `python tools/audit_tcg_data.py`: PASS (463 cards, 394 moves, 624 trainers).
- `-fsyntax-only`: PASS for every modified TCG/UI file.
- `make firered -j12`: **EXIT 0**.
  - `pokefirered.gba` = 33,554,432 bytes.
  - EWRAM: 244,480 B / 256 KiB (93.26%).
  - IWRAM: 28,440 B / 32 KiB (86.79%).
  - ROM: 25,232,928 B / 32 MiB (75.20%).
  - Only the standard linker RWX warning and two pre-existing unused-function
    warnings in `pokemon_storage_system.c` remain.

Commit: `d4319dd140`.

### 10.13 Phase 9B closure — active-pocket icons and animation audit

Status: **completed**.

#### A. Active FireRed pockets vs free TCG pockets

The active vanilla pockets are `POCKET_POKE_BALLS`, `POCKET_KEY_ITEMS`,
`POCKET_ITEMS_LEG` (`POCKET_ITEMS`), `POCKET_BERRIES` and `POCKET_TM_HM`.
`POCKET_TCG_ITEMS` and `POCKET_TCG_SUPPORTERS` are the free icon slots used by
the TCG layer.

The Phase 9A icon pass had moved several cards onto active Poké Balls, Key Items
or legacy item pockets. Phase 9B replaced every one of those collisions:

| Card | Active icon used in 9A | Final free icon | Final pocket |
|:--|:--|:--|:--|
| Imakuni? | Teachy TV (Key) | Focus Band | TCG Supporter |
| Professor Oak | Poké Ball (Poké Ball) | Cleanse Tag | TCG Supporter |
| Challenge! | Black Belt (Items) | Choice Band | TCG Item |
| Imposter Prof Oak | Silph Scope (Key) | Odd Incense | TCG Supporter |
| Sleep! | Awakening (Items) | Moomoo Milk | TCG Item |
| Computer Error | Card Key (Key) | Red Card | TCG Supporter |
| Item Finder | Dowsing Machine (Key) | Scope Lens | TCG Item |
| Pokédex | Town Map (Key) | Deep Sea Tooth | TCG Item |
| Pokémon Breeder | Rare Candy (Items) | Soothe Bell | TCG Item |
| The Boss's Way | Dark Memory (Items) | King's Rock | TCG Item |
| Master Receiver | Master Ball (Poké Ball) | Deep Sea Scale | TCG Item |
| Maintenance | Repeat Ball (Poké Ball) | Leftovers | TCG Item |
| Nightly Garbage Run | Relic Vase (Items) | Flame Orb | TCG Item |
| The Rocket's Trap | Net Ball (Poké Ball) | Iron Ball | TCG Item |

After this pass, **all 48 Trainer icons live in TCG pockets**, all 48 are
unique, and no Trainer icon collides with an active FireRed Poké Ball, Key Item
or legacy item. `tools/audit_tcg_data.py` now rejects any Trainer icon whose
pocket is not `POCKET_TCG_ITEMS` or `POCKET_TCG_SUPPORTERS`.

> Phase 9C supersedes the icon rule above: normal Items and legacy Items are
> allowed and unified through `AddBagItem()`; only active Poké Balls, Key Items
> and TMs/HMs remain forbidden. See section 10.14.

#### B. Animation audit

> Phase 9C supersedes this section: each Trainer now has an individual
> animation and each Pokémon Power has a thematic animation id. See 10.14.

- **Trainer cards:** all 48 use one of the eight safe general-animation
  families (`ANIM_HEAL`, `ANIM_STAT`, `ANIM_ITEM`, `ANIM_RESTORE`,
  `ANIM_SWITCH`, `ANIM_KNOCK`, `ANIM_PROTECT`, `ANIM_HIT`). The generic
  animation table has no weather/terrain/form entries, so a Trainer animation
  cannot set a weather state. The documented exception remains: icons are
  1:1 unique, animations are grouped by effect category.
- **Pokémon Powers:** passive Powers use `TcgSideHasPowerOnField`/damage and
  retreat hooks only; they do not launch standalone animations. Manual and
  on-play Powers use the same `TcgMessage`/field-refresh path and therefore
  cannot leave a trainer animation BG behind.
- **Moves:** every `moveId` referenced by a card was checked against
  `moves_info.h`. The 394 attacks resolve through TCG card effects, including
  the former weather/room animation IDs (`MOVE_SUNNY_DAY`, `MOVE_RAIN_DANCE`,
  `MOVE_TRICK_ROOM`, `MOVE_WONDER_ROOM`, `MOVE_MAGIC_ROOM`, `MOVE_TELEPORT`,
  `MOVE_FLY`, `MOVE_DIG`, `MOVE_DIVE`), whose vanilla effects are overridden
  by the TCG effect data. No card relies on a vanilla weather/room effect;
  battle animation cleanup still runs through the normal battle animation
  controller.

#### C. Verification

- `python tools/validate_all_decks.py`: PASS.
- `python tools/audit_tcg_data.py`: PASS, including the new active-pocket icon
  guard.
- Full build and final numbers are recorded in `docs/tcg.md` section 8.

Commit: `206dc76bde`.

### 10.14 Phase 9C closure — thematic icons, item unification and individual animations

Status: **completed**. Phase 9B over-corrected by moving every Trainer icon into
the TCG pockets. The final rule is narrower: **only active Poké Balls, Key
Items and TMs/HMs are forbidden**; normal Items are allowed and are unified
with their TCG card.

#### A. Final icon mapping and item unification

Normal items used by a Trainer card are automatically converted by
`AddBagItem()` through the card `equivItemId`. Shops, scripts and map pickups
therefore deliver the card, not a duplicate item.

Newly unified normal items:

| Item | Card |
|:--|:--|
| Black Belt | Challenge! |
| Awakening | Sleep! |
| Rare Candy | Pokémon Breeder |
| Dark Memory | The Boss's Way |
| Relic Vase | Nightly Garbage Run |

Final active-pocket corrections:

| Card | Icon | Pocket |
|:--|:--|:--|
| Imakuni? | Focus Band | TCG Supporter |
| Professor Oak | Cleanse Tag | TCG Supporter |
| Challenge! | Black Belt | Items (unified) |
| Imposter Prof Oak | Odd Incense | TCG Supporter |
| Sleep! | Awakening | Items (unified) |
| Computer Error | Red Card | TCG Supporter |
| Item Finder | Scope Lens | TCG Item |
| Pokémon Trader | Linking Cord | TCG Supporter |
| Pokédex | Deep Sea Tooth | TCG Item |
| Pokémon Breeder | Rare Candy | Items (unified) |
| The Boss's Way | Dark Memory | Items (unified) |
| Master Receiver | Deep Sea Scale | TCG Item |
| Maintenance | Leftovers | TCG Item |
| Nightly Garbage Run | Relic Vase | Items (unified) |
| The Rocket's Trap | Iron Ball | TCG Item |

All other Trainers keep their existing TCG-pocket icons. No Trainer uses a
Poké Ball, Key Item or TM/HM. `tools/audit_tcg_data.py` validates the 48
distinct mappings and rejects the three forbidden pockets.

#### B. Individual animations

- **48 Trainer cards:** each has its own general battle animation id in
  `TcgTrainerRules`. The old 8-family grouping is removed. Animations include
  heal, item, scan, stat, switch, weather/room and form visuals; after every
  trainer animation the controller resets BG scroll, reloads the textbox/
  background, reloads battler graphics/healthboxes and refreshes `TcgBenchUi`.
- **60 Pokémon Powers:** `TcgPowerAnimation()` assigns a distinct general
  animation id per power. Manual player and AI powers play it through a battle
  task before resolving; on-play powers are triggered by the card placement
  path. The same cleanup runs after the animation.
- **394 moves:** every move id is a card-owned `moves_info.h` entry. Weather/
  room-named ids such as `MOVE_SUNNY_DAY`, `MOVE_RAIN_DANCE`,
  `MOVE_TRICK_ROOM`, `MOVE_WONDER_ROOM`, `MOVE_MAGIC_ROOM`,
  `MOVE_TELEPORT`, `MOVE_FLY`, `MOVE_DIG` and `MOVE_DIVE` retain their
  representative animation but their vanilla effect is overridden by the TCG
  effect, so no weather/room state or softlock is executed.

The exhaustive case-by-case audit lives in
`docs/tcg_icons_and_animations.md`.

#### C. Verification

- `python tools/validate_all_decks.py`: PASS.
- `python tools/audit_tcg_data.py`: PASS (48 unique icons, no forbidden pocket).
- `make firered -j12`: **EXIT 0**.
  - `pokefirered.gba` = 33,554,432 bytes.
  - EWRAM: 244,480 B / 256 KiB (93.26%).
  - IWRAM: 28,440 B / 32 KiB (86.79%).
  - ROM: 25,233,600 B / 32 MiB (75.20%).

Commit: `41f69a2979`.

### 10.15 Bench and action-menu hotfix

Status: **completed**.

The custom yellow `TcgBenchUi` panel was removed from the visible bench. The
original wide healthbox pair per side is restored, without changing its height.
All slot geometry now comes from `TcgBenchUi_GetSlotLayout()`: a fixed 30 px
slot stride starting at `boxX - 16`, plus independent `BENCH_ICON_OFFSET_X/Y`
and `BENCH_HP_OFFSET_X/Y` anchors. Moving or resizing an icon can never move the
frame or the HP. Every native-size 32x32 species icon is placed at the exact
same OAM cell (`slotOrigin + icon offset`), with `x2 = 0`, `y2 = 0`, the same
32x32 OAM and the same center-to-corner vector. The icon callback is
`SpriteCallbackDummy`, so no bounce frame can displace a species; there is no
VRAM pixel scanning or per-species offset. Each HP value is a dedicated 32x16
OBJ text sprite anchored to the lower-right of its icon
(`BENCH_HP_OFFSET_X/Y = 24/10`), in front of the icon, with enough canvas margin
to avoid digit clipping. The bench frame uses the doubles healthbox sheet under
its own tag `[1]`, so it never touches the active `[0]` tiles. TCG singles only
has two battlers, so the battle gfx loader never loads the `[1]` sheets;
`EnsureTcgBenchHealthboxSheet()` reloads the matching compressed doubles sheet
explicitly before the pair is created (freeing the tag first). Without it the
sprites pointed at uninitialized VRAM, and a stale `[1]` tag from the singles
gfx loader could point at tiles later reused by healthbars, showing HP-bar
fragments inside the bench frame. A private runtime copy was also tried and
removed because it captured the sheet mid-load. The legacy
`FillSpriteRectColor()` interior fill and the `(L) BAG`/`(R) RUN` labels were
removed from the bench: they were painted over the frame and hid the right
border. Only the original frame graphic remains, with icons and HP as
independent OBJ sprites. The bench pair is also kept hidden during
`TCG_PHASE_INTRO` and `TCG_PHASE_CHOOSE_ACTIVE`: it becomes visible only in
`TCG_PHASE_BATTLE` and only while the active healthbox is visible. The pair is
created lazily in `UpdateTcgBenchHealthboxes()` when that phase starts, after
the doubles healthbox sheets are fully loaded; creating it during the intro
left it with a partially loaded frame (only the right border arc). The right-half sprite ID is stored
in `sTcgBenchRightSpriteIds[]` because `oam.affineParam` is only 5 bits: the
bench pair is created late, so IDs >= 32 were truncated and the right half
stayed invisible (the cut right border). The pair is created in the same order
as master's doubles healthbox (both halves off-screen, linked, then only the
left half positioned). `CloseMainBattleScreen()` calls `ResetTcgBenchIcons()`
when opening HAND/DECK/PC, so the right-half IDs must survive that call; they
are only written when the pair is created, never cleared by the temporary menu
close. `TcgBenchUi` is now the selection helper, action-menu arrow owner
and battle-exit cleanup; the healthbox still follows the existing
show/hide/faint paths.

The main action menu uses the original 12-tile window and prompt base block
with the old 7-tile column layout (`CLEAR_TO 56`) and the original BG tile
cursor arrow. The action-menu font is `FONT_NARROW`, so `END TURN` fits inside
the window. `TcgActionCursorX()` keeps the cursor aligned to the 7-tile columns.
The TCG textbox palette maps the cursor tile's colour 0 to black, so the cursor
is drawn with a private BG palette at bank 6. The original tile uses index 1 as
the white background and index 9 as the dark arrow (7/10 for the shadow); those
exact indices are set in the private palette, restoring the old arrow without
black bars. The same palette is used by every TCG action submenu, including
FIGHT/ENERGY/SUMMARY/DONE and the variants with only SUMMARY/DONE. Pressing
END TURN now follows the same path as using a move: it destroys the action
cursor (`ActionSelectionDestroyCursorAt`), hides the bench selection, immediately shows
`<player name> ended the turn!` in `B_WIN_MSG`, and completes the controller. The earlier manual `TcgMessage_HideActionWindows`
experiments were removed because clearing/re-putting the windows produced black
boxes instead of revealing the message. Opponent field-play and Power result
messages use `TcgMessage_Show()` immediately instead of the queue, and the
field-action task first waits for `TcgMessage_IsBusy()` to clear. Queuing left
`The foe played X` behind the previous Trainer result, while showing it
immediately let the older queue entry overwrite it; the wait fixes both orders. The transparent OBJ arrow experiment was reverted.

The bench selection arrow no longer depends on the removed custom panel:
`TcgBenchUi_UpdateArrow()` creates the arrow sprite on demand and positions it
from the live bench healthbox (`gHealthboxSpriteIds[2 + side]`) plus
`TcgBenchUi_GetSlotLayout()`, so target/field selection shows the selector. The
arrow's background colour index is remapped to transparent and it uses a
private black/grey palette; it is anchored at `iconX - 6`, `iconY + 8`.
Field selection now starts on the player Active. Right walks the player Bench
1→2→3; Left/Up/Down on the player Active jump to the opponent Active. On the
opponent Active, Left walks its Bench 3→2→1, while Up/Down/Right return to the
player Active. Up/Down on any Bench slot do nothing.

Known issue: a small right-edge fragment that looks like the end of the HP bar
can still appear on the bench healthbox; the bench sheet is reloaded explicitly
but the artifact is still under investigation.

Final build after this hotfix:

- `make firered -j12`: **EXIT 0**
- `pokefirered.gba` = 33,554,432 bytes
- EWRAM: 244,544 B / 256 KiB (93.29%)
- IWRAM: 28,584 B / 32 KiB (87.23%)
- ROM: 25,236,768 B / 32 MiB (75.21%)

Commit: `8ceac5c8f5` (base hotfix), `95bc59b5d6` (icon/HP layout),
`e86e5901cf` (sprite cursor and bench alignment), `807ecf1889` (HP label
vertical/right nudge), `9fec21d93c` (slot-layout refactor),
`a769a9e3cb` (fixed OAM cells and 32x16 HP canvas), `8f8d59a2cc` (30 px slot
stride), `286f5618ee` (left-centered origin and raised HP anchor),
`d4f3b1ae57` (slot origin at the frame edge and HP higher inside the frame),
`e42a7bdac5` (slots centered right), `24afd93c66` (icons left and HP in the
top-right corner of each slot), `2a40405aec` (icons further left, HP lower-right
of each icon), `250fd2447b` (HP nudged up and right), `94cd998364` (HP raised
slightly again), `e2984d622b` (slots shifted left to fit three icons),
`33c2327765` (bench right half visibility fixed with stored sprite IDs),
`6a43a6cfa6` (master-order pair creation), `d1dfb907fd` (stale active-frame
tile copy removed), `70a6042679` (private clean bench frame sheet),
`d8cbbed8bf` (right-half IDs preserved across menu closes), `b024cef3b1`
(legacy bench fill and bag/run overlay removed), `20a8536e6f` (bench hidden
during intro and opening Active selection), `1cef58d3f0` (engine doubles sheet
restored after the private copy showed only the right border arc),
`b0144dae10` (bench pair created lazily in `TCG_PHASE_BATTLE` after sheet
load), `101730c373` (doubles `[1]` healthbox sheet loaded explicitly for
singles), `6260d23cf4` (sheet tag freed/reloaded to avoid stale reused tiles),
`a9a4194ef1` (old 7-tile action-menu columns with `FONT_NARROW`),
`a83b33ae5f` (original BG tile cursor restored), `c4dd715f92` (cursor drawn
with a private white-background palette), `2a9aea5073` (exact cursor palette
indices 1/9/7/10 fixed), `f2799f8314` (bench selection arrow positioned from the
live healthbox layout), `6323a5e51e` (selector transparent background,
black/grey palette, up-left position), `abdf3bf392` (grid-like field selection
navigation), `d1cdc52333` (white-background cursor palette in all TCG action
submenus), `3fc16fbce5` (END TURN hides the action prompt/menu windows
immediately), `53b7f38612` (all player/opponent paths hide the tilemaps instead
of re-putting the menu window), `a28a717234` and `a2f9c65b88` (superseded window-hide/empty-box experiments),
`2b3c3dbe2e` (END TURN follows the move-selection cursor-close path),
`31cce1069e` (`<player> ended the turn!` message shown immediately on END
TURN),
`afdced62e0` (opponent field-play/Power messages shown immediately),
`68aebc7c51` (field-action task waits for queued messages before executing).

`8f8d59a2cc` was verified with `-fsyntax-only`; it does not alter the last
full-build memory figures.

---

## 11. Historical audit log: message ownership, action handshake and Trainer flow

> This section is the English translation/summary of the original Spanish audit
> log. The detailed commit history remains in Git; the technical conclusions and
> closures are preserved here.

### 11.1 Cross-cutting finding: two incompatible owners

The original audit found two systems trying to own the same battle UI:

1. `TcgMessage` queued messages and restored the BG0 scroll itself.
2. The vanilla battle controller also printed strings and completed
   `CHOOSEACTION`/`CHOOSEMOVE` commands.

That produced invisible messages, stale buffered actions, END TURN side effects,
Trainer/Power turn-ending bugs and menu corruption. The correction established a
single TCG message owner and kept cosmetic animations out of the controller
command handshake.

### 11.2 Root causes of the ten reported failures

- END TURN and rival messages could be printed while BG0 was scrolled to a menu,
  making them invisible.
- A Trainer animation could complete a pending `CHOOSEACTION`, and the engine
  then consumed a stale action.
- A move animation and the move command shared the same controller state.
- Retreat did not consistently restore the new Active sprite.
- Table animations were launched while the action menu still owned the screen.
- The initial send-out could show the Trainer but not the Poké Ball animation.
- Manual Energy attachment was auto-resolved or lost its message.
- Trainers/Powers could use the vanilla move-selection path and end the turn.
- Summary Ability text survived a card change.
- Some field errors produced `SE_FAILURE` without a message.

### 11.3 Global sweep and phase plan

The sweep covered every `TcgMessage_Show`, `TcgUi_ShowMessage`, direct
`BattlePutTextOnWindow`, `TcgFlow_ReturnToMainMenu`, animation task and field
selection branch. The correction was split into seven phases: messages/scroll,
action/Trainer/Energy handshake, cursors, field/sprite transition, move
resolution, optional bench assets and final parity/validation.

### 11.4 Phase closures

- **Phase 1-2:** centralized message/scroll ownership; decoupled animations from
  the controller command; removed automatic Energy attachment.
- **Phase 3:** private cursor palettes and BG cursor audit.
- **Phase 4:** single field transition for data, Energy, sprite and healthbox.
- **Phase 5:** TCG move resolution by card and slot instead of vanilla move
  assumptions.
- **Phase 6B:** dead-code and legacy-path cleanup.
- **Phase 6C:** reference parity audit against `poketcg` and `poketcg2-en`.
- **Phase 7:** syntax checks, full build and manual mGBA checklist handoff.

---

## 12. Post-Phase 7 audit and six-phase correction

### 12.1 Reported failures and causes

The next round covered setup flow, turn ownership and field UI. Root causes
included a party-menu side effect opening the initial hand twice, setup prompts
that did not identify the card, a first-turn attack check applied to Powers and
Retreat, and bench actions that still used the Active action menu.

### 12.2 Six-phase plan

- A/B: setup hand and trainer visibility.
- C: unified field selector for setup, evolution and Trainer targets.
- C2: explicit opening Active selector and real coin-flip turn order.
- D: bench `FIGHT`/`POWER` behavior, gray states and unavailable-action text.
- E: sprite/palette replacement audit.
- F: final validation and documentation.

### 12.3 C2 setup and Turn 1 matrix

The opening Active is now chosen through the party-screen HAND and then placed
through the unified field selector. The rival's Active is revealed in the
correct order; the player-first setup keeps the rival Trainer on screen until
the deferred send-out. Turn 1 permits Energy, manual Powers and Retreat but
forbids attacks for the player who goes first.

### 12.4 Phase D closure

Bench `FIGHT`, gray Active moves, unavailable-action feedback and the bench move
panel were implemented. The remaining visual sign-off was carried into the E2
checklist.

---

## 13. E2 field/combat audit

### 13.1 Ten E2 points

The audit covered move names, switch/retreat sprites, Power turn ownership,
silent errors, initial send-out animation, the end-turn name, Active arrows,
Summary Ability residue, zero-damage hit feedback, and FIGHT colors/Cost/DMG.

### 13.2 E2 block 1

- Move names resolve by the actual move ID against `info->move1`/`move2`.
- Switch/place visual refresh recreates the OAM sprite and reloads palettes.
- Initial send-out restores the Trainer sprite for the ball throw.
- Active slots no longer use bench arrows.
- Zero-damage moves skip hit animation and effectiveness sound.

### 13.3 E2 block 2

- Powers never emit `B_ACTION_USE_MOVE` or a turn-ending
  `B_ACTION_NOTHING_FAINTED`; control returns through
  `TcgFlow_ReturnToMainMenu()`.
- `TcgTrainerRules_GetFailureText()` provides specific Trainer failure reasons.
- The end-turn message uses persistent EWRAM storage.
- Summary Ability windows are fully cleared with the real fill and tilemap.
- Gray moves use real gray indices, the bench description box is hidden, and
  Cost/DMG are restored for Active and Bench.

### 13.4 Inherited D/E/F closure

D/E/F were closed in implementation and build; their visual checklist was
handed to the user. This established the pattern used by later phases: static
audit, code fix, syntax-only check, then a single authorized build.

---

## 14. Post-`ec32ba30ac` ten-point audit

### 14.1 Findings

- `TcgRecreateBattlerSprite()` destroyed the old sprite before guaranteeing the
  new one; palette ownership could overlap an animation and leave the new
  battler invisible.
- The deferred rival send-out did not reuse the intro Trainer slide/ball throw.
- KO promotion always chose the first living Bench slot.
- END TURN had no useful-action confirmation.
- Energy attachment had no thematic animation.
- TCG weakness is a flat +20 and bypassed the vanilla effectiveness flags.
- 28 coin-flip sites lacked visible results, and Powers printed their activation
  message after the effect.
- `ENERGY` was never grayed out.
- Gray moves were silent.
- Retreat reported “No PKMN on the Bench.” before checking Energy.

### 14.2 F1-F4 closures

- **F1:** create-before-destroy sprite replacement, deferred palette settle,
  safe `EFFECT_TCG_FORCE_SWITCH`, and deferred rival send-out using the intro
  Trainer ball throw.
- **F2:** manual player promotion through a Bench-only selector with no cancel;
  the AI keeps automatic best-candidate promotion.
- **F3:** END TURN Yes/No confirmation, gray `ENERGY`, explicit gray-move
  messages and Energy-first Retreat errors.
- **F4:** themed Energy attachment animations with a safe general animation per
  type and a post-animation settle.

### 14.3 Remaining inherited work

F5 (`P6` + `P7`) and F6 (final closure) remain open. G2 adds the new findings,
the reference-parity audit, the bug-hunt phase and the dead-code cleanup phase.

---

## 15. G2 audit (2026-12-03): 18-point UX, rendering and logic sweep

### 15.1 Method and constraints

This is a static audit of the current `tcg` tree after `9b1be3b66a`. No gameplay
C code was changed and `make firered` was not run. The audit searched all sibling
paths:

- every `TcgMessage_Show`, `TcgUi_ShowMessage`, direct
  `BattlePutTextOnWindow`, `TcgTurn_ShowBanner` and `PrepareStringBattle` call;
- every local nickname, line, prompt and queue buffer;
- every Trainer rule with a target selector (`OWN_ANY`, `OWN_BENCH`, `OPP_ANY`,
  `OPP_BENCH`) and every `CanUse`/`FindTarget`/`IsValidTarget` path;
- every task that waits on `TcgMessage_IsBusy()` and every `TcgTurn_SetBusy()`;
- every Summary page change and every Trainer/Item card view;
- every coin-flip site already listed for F5.

Already closed and therefore not duplicated in G2: F1 (safe switch visuals),
F2 (manual promotion implementation), F3/P8 (gray ENERGY), F3/P9 (gray-move
messages), F3/P10 (Retreat priority) and F4/P5 (Energy attachment animation).
G2-02 repairs an entry-point/continuation defect in the F2 flow; it does not
reimplement the selector.

| Point | Finding | G2 phase |
|:--|:--|:--|
| G2-01 | Opponent Bill softlock / AI continuation | G2.1 |
| G2-02 | KO promotion stuck after confirmation | G2.1 |
| G2-03 | Corrupt text colors / palette ownership | G2.2 |
| G2-04 | Truncated names and local buffers | G2.2 |
| G2-05 | Empty main menu prompt | G2.3 |
| G2-06 | Informative/error messages must be full-screen | G2.3 |
| G2-07 | Placement/evolution prompts and repeat-after-error | G2.3 |
| G2-08 | Literal text, Poké Receiver, Switch and Trainer names | G2.3 |
| G2-09 | Multi-target Trainer cards preblock the selector | G2.4 |
| G2-10 | FIGHT gray on the first player's Turn 1 | G2.4 |
| G2-11 | Energy-generation animation | G2.5 |
| G2-12 | Summary must force page 1 for Trainer cards | G2.5 |
| G2-13 | F5 super-effective + 28 coin-flip sites | G2.6 |
| G2-14 | F6 final build/docs/mGBA closure | G2.8 |
| G2-15 | Reference parity re-audit | G2.7 |
| G2-16 | Dead-code cleanup | G2.7 |
| G2-17 | Dedicated bug-hunt sweep | G2.7 |
| G2-18 | English-only docs/code and privacy sweep | G2.2/G2.8 |

### 15.2 Critical flow findings

#### G2-01 - Opponent Bill softlock

The opponent Trainer task runs:

`Task_OpponentTrainerCard` state 0 (play message) -> state 1 (animation) ->
state 5 (wait) -> state 2 (execute Bill, result message) -> state 3 (wait) ->
`TcgOpponent_ContinueTurn()`.

No infinite loop exists in the Bill draw itself: `DrawCardsToOpponentHand()` is
bounded by the 10-card hand and `DrawCardForOpponent()`, and the card is removed
from the hand before the task starts. The likely failure is in the handshake
after the result:

- `TcgTurn_SetBusy(TRUE)` is set when the AI turn starts; if the continuation
  path schedules nothing and does not reach `TcgOpponent_FinishTurn()`, the turn
  stays busy.
- `TcgMessage_IsBusy()` can remain true if the message task loses ownership or
  the queue watchdog resets it at the wrong time.
- `TcgOpponent_ContinueTurn()` is called directly from the Trainer task and from
  the field-action task; there is no single “finish this AI action” primitive.
- The opening-turn branch skips the animation and then continues through the
  same path; Bill is a Supporter and can expose the busy flag more often.

Sibling cases: Professor Oak, Bill's Teleporter, Challenge, Here Comes Team
Rocket, Gambler, Computer Error, and every Trainer that draws/searches without a
target. The fix must trace and unify the opponent action continuation rather
than patching Bill alone.

#### G2-02 - KO promotion remains stuck after confirming a Bench slot

The intended flow is:

`TcgResolveFaintSlot()` -> `pendingPromotionSide` ->
`Tcg_HandleFaintedMonActions()` -> `TcgPlayer_StartFaintPromotionSelection()` ->
`TcgPromotion_SelectBenchSlot()` -> `pendingFaintAnimMask` ->
`BattleScript_TcgFaintedMon`.

Confirmed hazards:

- The selector can also be opened by the guards in
  `HandleInputChooseAction()` / `PlayerHandleChooseAction()`. If the faint did
  not originate inside `HandleAction_TryFinish()` (direct Trainer/Power damage,
  checkup, or a return to the action menu), confirming the slot sets
  `pendingFaintAnimMask` but the engine is not necessarily polling
  `Tcg_HandleFaintedMonActions()` to consume it.
- `TcgPromotion_SelectBenchSlot()` clears the pending state and sets the mask,
  but does not itself execute/continue the faint script.
- `TcgMessage_Reset()` and `BattleControllerDummy` remove the selector input
  owner; if the mask is not consumed, the field becomes unresponsive.

Sibling paths: attack KO, checkup KO, direct Trainer/Power KO, forced switch and
opening setup. The fix must provide one `TcgPromotion_Commit()` continuation
that is called by both the selector and the faint poll, and the action-menu
guards must wait instead of opening a second owner.

#### G2-03 - Corrupt text colors in field messages

The screenshots show the first letter white and the rest using field/menu
colors in:

- `Choose a Basic PKMN to place in the Arena.` (engine intro string),
- `Choose a Benched PKMN to become Active!` (TCG field prompt),
- `It had no effect!` (Poké Receiver result).

Confirmed hazards:

- `TcgMessage_RestorePalette()` handles `B_WIN_MSG`/`B_WIN_ACTION_PROMPT` by
  loading only 16 colors of `gBattleTextboxPalette` at BG palette 0, while the
  normal battle loader loads 32 colors (textbox + frame).
- Many TCG and engine paths call `BattlePutTextOnWindow()` directly, bypassing
  `TcgMessage_RestorePalette()`.
- Palette writes can happen after the restore and before/during the text
  printer: animations, `LoadBattleTextboxAndBackground()`, window-frame loads,
  cursor palette loads and `TcgBattlerVisual_Settle()`.
- Some strings are printed through `PrepareStringBattle()` (engine owner), not
  through `TcgMessage`, so a TCG-only restore is not enough.

Sweep: all direct `BattlePutTextOnWindow` calls, all `TcgMessage_Show`/
`TcgUi_ShowMessage` callers, Trainer/Power result messages, field prompts,
party-menu messages, turn banners and prize notices. Fix must provide a single
text-print path that restores the full textbox/frame palette and waits for the
palette write before the printer starts.

#### G2-04 - Message truncation (`Charmele!`)

`TCG_MSG_LENGTH` is already 128 bytes and the queue holds 8 entries; the queue is
not the direct cause. The truncation comes from local nickname buffers:

- `battle_controller_player.c`: `ptr[8] = EOS`, `nick[8] = EOS` (multiple),
  `out[8] = EOS`.
- `battle_util.c`: `nickname[8] = EOS`, `retreatNickname[8] = EOS`.
- `tcg.c`: `nickname[8] = EOS` in discard/checkup paths.

Pokémon names allow 10 characters, so “Charmeleon” becomes “Charmele”. Some
local `line[40]`/`line[48]` buffers are also too close to the limit when a
10-character nickname is combined with a card/Power name.

Sweep: every `GetMonData(... MON_DATA_NICKNAME ...)`, every `line[...]` buffer,
every `StringCopy` chain and every `TCG_MSG_*` format. Fix should remove the
8-character caps, use `POKEMON_NAME_LENGTH + 1` buffers and raise the queue
entry to at least 192 bytes with a compile-time guard.

### 15.3 Prompt and message presentation

#### G2-05 - Main menu prompt is empty

`PlayerHandleChooseAction()` builds `What will {PLAYER} do?` in
`B_WIN_ACTION_PROMPT`, but the prompt can be cleared by `TcgUi_End()` when the
last queued message used that window, by direct `BattlePutTextOnWindow("")`
calls, or by returning from a submenu without rebuilding the prompt. The prompt
must have one owner and be redrawn after every message drain and every menu
rebuild, using the real player name.

#### G2-06 - Informative/error messages must be full-screen

Many messages still use `B_WIN_ACTION_PROMPT` while the right `B_WIN_ACTION_MENU`
is visible: energy already attached, Turn 1 no energy, Turn 1 cannot attack,
foe-field errors, and several field/evolution errors. They must use
`B_WIN_MSG`, temporarily hide the right menu and restore the action menu plus
`What will {PLAYER} do?` when the message ends. Field-selection prompts that
genuinely belong to the left prompt window must remain distinguishable.

#### G2-07 - Placement/evolution prompts

Current static prompts are unclear:

- `Select your Active PKMN.` / `Select a Bench slot.` for placing a Basic.
- `Select a target.` for evolution.
- Empty/occupied errors do not repeat the original prompt.

Required dynamic prompts:

- `Where should {Card} go?` for setup Active and Basic placement.
- `Who should evolve into {Card}?` for evolution.
- Empty Bench evolution: `There is no PKMN here to evolve!` then repeat
  `Who should evolve into {Card}?`.
- Wrong target: `{Target} cannot evolve into {Card}!` then repeat the prompt.
- Setup Bench without Active: `You must place an Active PKMN first!` then repeat
  `Where should {Card} go?`.

Sweep every `TCG_FIELD_ACTION_*` prompt and every error path; no field mode may
return silently.

#### G2-08 - Literal text and natural Trainer messages

- No user-facing TCG string may contain the literal `Player`; use
  `gSaveBlock2Ptr->playerName` (or a formatted placeholder) everywhere.
- Poké Receiver should print the coin result, then
  `{PLAYER} got a Basic PKMN!` (or the obtained card name), not
  `Player shuffles the deck.`
- `Switch` with no Bench must say
  `No benched PKMN available to switch!` instead of the generic no-target text.
- Opponent play text should identify the rival:
  `Foe {TRAINER} played {Card}!` using the active trainer name from
  `gTrainerBattleParameter`/`gTrainers`.
- Audit every `TCG_TEXT_*` result string for stale “foe/player”, missing
  punctuation, duplicate text and messages that do not name the affected card.

### 15.4 Target selection and Turn 1 FIGHT

#### G2-09 - Multi-target Trainer cards must open the field selector

`TcgTrainerRules_CanUse()` -> `TcgTrainerRules_CommonCanUse()` ->
`TcgTrainerRules_FindTargetForOwner()` currently applies effect-specific
validation (Potion HP, Super Potion Energy, Full Heal status). If no Pokémon is
currently valid, the card is rejected in HAND before the field selector opens.

Required split:

- preflight only cardinality/existence: the target type has at least one living
  Pokémon on the required side;
- per-target validation stays in `TcgTrainerRules_IsValidTarget()` and runs when
  `A` is pressed on the chosen slot;
- on invalid target, show the specific reason and keep the selector open;
- `B` cancels and returns the card to HAND.

Cards with a fixed target (`Full Heal` on own Active) may preflight the status
condition. All `OWN_ANY`, `OWN_BENCH`, `OPP_ANY` and `OPP_BENCH` cards need the
same behavior. Sweep the party-menu preflight and the battle task preflight.

#### G2-10 - Gray FIGHT on the player's first turn

`InitPokemonActionSubMenu()` only grays ENERGY. It must gray FIGHT when the
player is the first-turn player, attacks are forbidden, and the Active has no
manually usable Power. Pressing `A` on gray FIGHT must play `SE_FAILURE`, show
the Turn 1 message full-screen and restore the submenu/main prompt. The action
case must still allow opening the move list when a manual Power is usable.

Sweep the bench label: the bench menu text currently says `FIGHT` although the
action is `POWER`; the label and gray state must match the actual action.

### 15.5 Generation animation and Summary pages

#### G2-11 - Energy generation animation

`GenerateTurnEnergy()` only updates the type/availability counters.
`Task_TcgTurnStartMessage()` prints `Generated a {Type} Energy!` and bounces the
Active, but no battle animation is queued. Add a generation animation using the
same type map (or a dedicated safe charge animation) through `TcgAnim_Request()`
and the energy settle. Cover the player announcement and any opponent
generation message that is actually shown. Do not overlap it with prize/turn
banner queues; use the existing message-order gate.

#### G2-12 - Summary must force page 1 for Trainer cards

`ChangePage()` already blocks page changes for Item/Supporter cards, but
`ChangeSummaryPokemon()` does not reset `currPageIndex` when the newly selected
card is a Trainer. If the player was on Skills/Moves, the summary renders an
empty secondary page for the Trainer.

Fix at the point where the new card is identified: set
`currPageIndex = PSS_PAGE_INFO`, update page tilemaps/windows/utility prompt,
then render. Audit hand, PC and battle Summary modes.

### 15.6 Inherited F5/F6

#### G2-13 - F5: super-effective and coin flips

F5 remains open:

- TCG weakness is a flat +20 in `ApplyModifiersAfterDmgRoll()`, while
  `CalcTypeEffectivenessMultiplier()` returns `1.0`; `moveResultFlags` never
  receives `MOVE_RESULT_SUPER_EFFECTIVE`. Add a per-target weakness flag and
  print `It's super effective!` once, after the hit/damage, never in AI calc.
- The full coin-flip sweep must cover 15 `tcg_trainer_cards.c` sites, 13
  `tcg.c` power sites and `CancelerConfused()`; print Heads/Tails before
  “It had no effect!” or the effect/result. Powers currently print their
  activation message after executing the effect, so the queue order must be
  changed to `Power -> Coin -> Result`.

#### G2-14 - F6: final closure

F6 remains the final gate: English docs, validators, `-fsyntax-only`,
`git diff --check`, authorized `make firered -j12` with `EXIT 0`, final metrics,
manual mGBA checklist and atomic commit. No intermediate build is allowed.

### 15.7 Cross-cutting phases

#### G2-15 - Reference parity re-audit

Re-check the G2 areas against `poketcg/` and `poketcg2-en/`:

- prompt ownership and full-screen messages;
- multi-target card selection and per-target validation;
- coin-flip timing and text;
- AI turn continuation/busy handshake (Bill);
- nickname/message buffer sizes;
- Trainer name formatting;
- Summary page restrictions;
- Energy generation announcements.

Produce a matrix with expected differences (TCG Pocket vs GB2, FireRed UI) and
unexpected gaps. Use the existing Phase H/9 matrices as the baseline.

#### G2-16 - Dead-code cleanup

After the fixes, remove obsolete helpers, direct print wrappers, unused text
macros, dead target helpers and unused task states. Use compiler warnings and a
symbol/reference sweep. Do not remove code that is still referenced by scripts
or generated data.

#### G2-17 - Dedicated bug-hunt sweep

Perform a state-machine audit of every TCG task:

- every `TcgMessage_IsBusy()` wait has a reachable timeout/fallback;
- every `TcgTurn_SetBusy(TRUE)` has exactly one clear path;
- every controller function handoff has an owner;
- every task destroy/fallback does not leave a pending action flag;
- every sprite/palette animation has a settle path;
- every queue producer/consumer handles a full queue and task exhaustion.

### 15.8 Language and privacy policy

- All new and remaining documentation/code comments must be English.
- The Spanish audit history in this file is translated/condensed here; no
  Spanish prose remains in repository `.md` files.
- `git grep -i "<username>"` found one absolute user path in
  `tools/test_deck_split.py`; it must be removed and replaced with a local
  import (the script already lives in `tools/`).
- `C:\Users\...` and `/mnt/c/Users/...` references must not contain a real
  username. Generic `<user>` placeholders in upstream install docs are allowed.
- Add the privacy/language sweep to the final validation checklist.

### 15.9 G2 phase plan

| Phase | Scope | Verification |
|:--|:--|:--|
| G2.1 | G2-01 Bill continuation + G2-02 promotion continuation | syntax-only, diff check |
| G2.2 | G2-03 text palette + G2-04 buffers/queue | syntax-only, diff check |
| G2.3 | G2-05 main prompt + G2-06 full-screen messages + G2-07 field prompts + G2-08 text sweep | syntax-only, diff check |
| G2.4 | G2-09 multi-target Trainers + G2-10 gray FIGHT/Turn 1 | syntax-only, diff check |
| G2.5 | G2-11 generation animation + G2-12 Summary page reset | syntax-only, diff check |
| G2.6 | G2-13 F5 super-effective + all coin flips | syntax-only, diff check |
| G2.7 | G2-15 reference parity + G2-16 cleanup + G2-17 bug hunt | syntax-only, diff check |
| G2.8 | G2-14 F6 final build/docs/mGBA handoff | validators + authorized build |

### 15.10 Verification gates

- No `make firered` until G2.8.
- Each phase: `-fsyntax-only`, `git diff --check`, relevant audit/validator
  scripts, and a short manual checklist for the changed flow.
- Before G2.8: `python tools/audit_tcg_data.py` and
  `python tools/validate_all_decks.py` must both print PASS.
- G2.8: authorized `make firered -j12` must end with `EXIT 0`; record ROM,
  EWRAM and IWRAM metrics.
- Final privacy check: `git grep -i "<username>"` returns nothing and no
  absolute local username path remains.

### 15.11 G2 phase closures

#### G2.1 - Bill and KO promotion continuation

- Opponent Bill now uses the safe `B_ANIM_HELD_ITEM_EFFECT` table animation
  instead of the target-sensitive Snatch animation.
- The opponent AI has a 24-action turn watchdog; a Trainer/field chain that
  never reaches an engine action now calls `TcgOpponent_FinishTurn()` instead of
  leaving the turn busy.
- `TcgPromotion_ContinueFaint()` is the single consumer of
  `pendingFaintAnimMask`. It executes `BattleScript_TcgFaintedMon` immediately
  when called by the promotion selector after `TcgMessage_Reset()`, and the
  normal faint poll uses the same function. A confirmed Bench slot can no
  longer leave the mask waiting for a poll that never arrives.
- Verification: `-fsyntax-only` PASS on `tcg.c`,
  `battle_controller_player.c`, `battle_controller_opponent.c` and
  `tcg_trainer_rules.c`; `git diff --check` PASS; no full build.

#### G2.2 - Text palette, names and queue capacity

- `TcgMessage_RestorePalette()` now loads both textbox palettes (32 colors) for
  `B_WIN_MSG`/`B_WIN_ACTION_PROMPT`, matching the normal battle loader instead
  of leaving palette 1 to a separate frame load.
- Added `TcgMessage_PrepareWindow()` and call it before the shared battle
  controller prints `B_WIN_MSG` strings, covering engine strings such as the
  opening “Choose a Basic PKMN…” message.
- Raised `TCG_MSG_LENGTH` from 128 to 192 bytes, leaving the 8-entry queue
  bounded while giving long names and result lines room to breathe.
- Removed every `nickname[8] = EOS` / `ptr[8] = EOS` cap. Pokémon names now use
  the full `POKEMON_NAME_LENGTH + 1` buffer (`Charmeleon`, not `Charmele`).
- Verification: `-fsyntax-only` PASS on the changed files; `git diff --check`
  PASS; no full build.

#### G2.3 - Prompt ownership, full-screen notices and natural text

- Added `TcgPlayer_ShowMainPrompt()`, the single owner of
  `What will {PLAYER} do?`. It rebuilds the prompt with the real player name
  after every message drain, submenu return and field-selection cancel.
- Added `TcgPlayer_ShowFullScreenMessage()` with explicit return modes. Energy,
  Turn 1, foe-field, no-Active and field-selection notices now use
  `B_WIN_MSG`, clear the right-hand menu, and restore either the main menu or
  the current Pokémon submenu when the message ends.
- Field selection prompts are now dynamic and full-screen:
  `Where should {Card} go?` for Basic placement/setup and
  `Who should evolve into {Card}?` for evolution.
- Field errors repeat the owning prompt after the notice. Empty Bench
  evolution prints `There is no PKMN here to evolve!`; an incompatible target
  prints `{Target} cannot evolve into {Card}!`; a Bench slot without an Active
  prints `You must place an Active PKMN first!`; occupied Basic slots print
  `That Bench slot is already occupied!`.
- Poké Receiver success now reports `{PLAYER} got a Basic PKMN!` instead of
  `shuffles the deck`. The opponent result reports `Foe got a Basic PKMN!`.
- Switch with no living Bench target now reports
  `No benched PKMN available to switch!` instead of the generic no-target text.
- Opponent play messages now use `Foe {TRAINER} played {Card}!` with the active
  trainer name from `TRAINER_BATTLE_PARAM`; wild battles keep the neutral
  `The foe played {Card}!` fallback.
- Verification: `-fsyntax-only` PASS on `battle_controller_player.c`,
  `battle_controller_opponent.c`, `tcg_trainer_rules.c` and `tcg_message.c`;
  `git diff --check` PASS; no full build.

#### G2.4 - Selector preflight and Turn 1 FIGHT

- Split Trainer validation into two layers. `TcgTrainerRules_CommonCanUse()`
  now only requires a living target for `OWN_ANY`, `OWN_BENCH`, `OPP_ANY` and
  `OPP_BENCH`; fixed-target cards (`OWN_ACTIVE`/`OPP_ACTIVE`) still validate
  their sole target immediately.
- Added `TcgTrainerRules_FindFirstSelectableTarget()` and
  `TcgTrainerRules_GetTargetFailureText()`. Selector cards now open on the
  first living slot even when the effect condition fails for every Pokémon.
  Pressing A on a specific target shows the exact reason (no damage, no
  Energy, no condition, invalid evolution) and repeats the selector prompt;
  B returns the card to the hand.
- `FIGHT` is gray on the first player's Turn 1 when the Active has no manually
  usable Power. A usable Power keeps `FIGHT` enabled so the move list can be
  opened, and attacks remain individually gray/unavailable.
- Bench submenu action is labelled `POWER` (not `FIGHT`) and is gray when the
  Bench Pokémon has no usable manual Power. Pressing A on it shows
  `This PKMN has no usable Power!` full-screen and restores the main menu.
- Verification: `-fsyntax-only` PASS on `battle_controller_player.c`,
  `tcg_trainer_rules.c` and `party_menu.c`; `git diff --check` PASS; no full
  build.

#### G2.5 - Energy generation animation and Summary page 1

- Added `TcgEnergy_PlayGenerateAnimation()` and a shared
  `TcgEnergy_StartThemedAnimation()` settle path. Generation uses a neutral
  charge sparkle (`B_ANIM_STATS_CHANGE`) so it remains visually distinct from
  the type-themed attachment that follows. `Task_TcgTurnStartMessage()` plays
  it together with the `Generated a {Type} Energy!` announcement.
- `AdvanceMonIndex()` no longer skips Item/Supporter cards when the player is
  on a secondary Pokémon page. Reaching one now switches to it normally.
- Added `ForceSummaryInfoPage()`. When a newly selected card is an Item or
  Supporter, it resets the sliding BG layers to the transparent first half,
  restores the Info windows and pagination, and forces
  `currPageIndex = PSS_PAGE_INFO` before the card is rendered. `ChangePage()`
  already blocks further page movement for Trainer cards.
- Verification: `-fsyntax-only` PASS on `tcg_visual.c`,
  `battle_controller_player.c` and `pokemon_summary_screen.c`;
  `git diff --check` PASS; no full build.

#### G2.6 - F5: TCG weakness message and coin-flip sweep

- `ApplyModifiersAfterDmgRoll()` now sets
  `MOVE_RESULT_SUPER_EFFECTIVE` when the attacker's Energy type matches the
  defender's TCG Weakness and the flat `+20` is applied. The normal move-result
  script prints `It's super effective!` once after damage; the flag is never
  set during AI calculation.
- Added `TcgCoinFlip()`, a single Heads/Tails generator that queues
  `Coin flip: HEADS!` / `Coin flip: TAILS!` before the caller resolves the
  effect. It is used by all 15 Trainer-card coin sites and all 13
  Pokémon-Power/checkup coin sites, including Dark Gyarados, Gengar, Pollen
  Stench, Heal, Poison Mist, Prehistoric Dream, Fossil Guidance, Quickfreeze,
  Magnet, Fossilize, Long-Distance Hypnosis, Helping Hand and the Asleep wake
  check.
- Also covered `CancelerConfused()`, Dark Dugtrio's Sinkhole and Haunter's
  Transparency, so a failed confusion/retreat/defense flip is never silent.
- Pokémon Power activation is queued before `ExecutePokemonPower()`, giving the
  required `Power -> Coin -> Result` order for both player and opponent.
- Verification: `-fsyntax-only` PASS on `tcg.c`, `tcg_trainer_cards.c`,
  `battle_util.c`, `battle_move_resolution.c`,
  `battle_controller_player.c` and `battle_controller_opponent.c`;
  `git diff --check` PASS; no full build.

#### G2.7 - Visual routing, reference parity, cleanup and bug hunt

**Switch transition.** `TcgField_CompleteSwitch()` now calls
`TcgBattlerVisual_SwitchTransition()`. The old OAM sprite stays visible while a
safe `B_ANIM_SMOKEBALL_ESCAPE` cover plays; once the animation is idle (or the
180-frame watchdog expires), the sprite is hidden, rebuilt from the already
swapped party data, and settled. This covers `Gust of Wind`, `Switch`, rival
Retreat, `Step In`, `Vine Pull`, `Cowardice`, Scoop Up of the Active and any
other `TcgForceSwitchSide()`/`TcgReturnSlotToHand()` Active change. The
transition never leaves the incoming sprite blank or with a stale palette.

**Animation routing.** Added `TcgAnim_RequestPair(attacker, target, animId)`
and `TcgStartTableAnimationPair()`. Trainer animations now use the real user
and target side instead of hard-coded battler 0:
- player Trainer cards animate from `B_BATTLER_0`;
- rival Trainer cards animate from `B_BATTLER_1`;
- opponent Potion/Super Potion/Full Heal uses the same target selected by the
  heal helper, so a rival Potion on the rival Active no longer plays over the
  player Active;
- target side is derived from the rule target type (`OWN_*` vs `OPP_*`).

**Bench feedback.** `TcgEnergy_PlayAttachAnimation()` returns after bouncing
the side's bench healthbox when `slot > 0`; Trainer and Power animations are
skipped for Bench targets and use only the bench-slot bounce. Active-target
effects still use the full themed animation. This removes the false
“effect landed on the Active” impression.

**Reference parity re-audit.** The G2 areas were compared against
`poketcg2-en/src/engine/duel/effect_functions*.asm`,
`effect_commands.asm`, the duel action/card constants and the AI constants,
plus the existing phase 10.11 matrix. No unexpected functional gap was found
in the G2 areas.

| Area | Reference | Project after G2 | Expected difference |
|:--|:--|:--|:--|
| Potion/Super Potion target choice | Checks whether any play-area Pokémon has damage/Energy before opening the play-area selector; re-prompts silently on an invalid pick | Opens the field selector whenever a living target exists; invalid picks show a specific reason and repeat the prompt | Yes: user-requested clarity and FireRed field UI |
| Coin toss timing | Coin animation/text precedes the effect or no-effect result | `TcgCoinFlip()` queues Heads/Tails before the effect; activation precedes coin and result | No functional gap |
| Confusion attack check | 50% flip, tails fails the attack without recoil | Same, now with a visible coin result | No functional gap |
| Trainer/effect target selection | Play-area or card-list screen owned by the duel engine | FireRed field selector / hand list owned by the TCG controller | Yes: platform UI |
| Bench effects | Dedicated bench/coin animations | Bench healthbox bounce only; no Active animation | Yes: explicit G2.7 visual rule |
| Rival card identity | GB2 class/trainer text conventions | `Foe {TRAINER} played {Card}!` with the FireRed trainer name | Yes: platform text |
| Trainer AI turn | Single-threaded duel state machine | Tasks plus busy lock, 24-action watchdog and message owner | Yes: engine architecture |
| Energy Zone | Energy cards in the deck | Generated Energy per TCG Pocket rules, with generation announcement | Yes: TCG Pocket rule |
| Summary pages | No equivalent screen | Item/Supporter cards are forced to page 1 | Yes: FireRed UI |
| Switch/Gust/retreat presentation | Reference sprite transition | Smoke cover, data swap while covered, rebuilt sprite and settle | Yes: platform animation |

**Dead-code cleanup.**
- Removed the now-unused `TcgStartTableAnimation()` wrappers; all callers use
  the pair-aware variant.
- Removed the unreachable `OPP_FIELD_POWER` result branch (Power announcements
  are now built before execution).
- Removed obsolete prompt macros `TCG_TEXT_SELECT_BENCH_SLOT`,
  `TCG_TEXT_SELECT_EVOLVE_TARGET`, `TCG_TEXT_SELECT_ACTIVE_SLOT`,
  `TCG_TEXT_EVOLVE_NEEDS_PRE` and `TCG_TEXT_HAND_FOOTER`.
- Centralized the duplicated animation-target logic in
  `TcgTrainerRules_GetAnimationTargetBattler()`.
- Exposed `TcgTrainerRules_CanUseBreeder()` so the selector opens for Pokémon
  Breeder while the opponent AI still skips it when no evolution is possible.
- `-Wunused-function`/`-Wunused-variable` syntax pass reported no TCG dead
  symbols.

**Bug-hunt sweep.**
- Every `TcgTurn_SetBusy(TRUE)` path has a clear path or a watchdog: opponent
  start, opponent field action, opponent Trainer task, player Trainer task,
  field-selection cancel and task-creation failure.
- Every `TcgMessage_IsBusy()` wait is backed by the message owner watchdog and
  `TcgMessage_Reset()`.
- The new switch task has a 180-frame timeout; the Energy settle has 600
  frames; the opponent turn has 24 actions.
- Promotion has one mask consumer; a confirmed Bench slot executes the faint
  script immediately instead of waiting for a poll that may not run.
- Coin flips are now generated through one helper, so no Trainer/Power/checkup
  flip can silently resolve.
- Summary navigation no longer skips Trainer cards; the new page-1 reset also
  covers eggs selected from a secondary page.
- Verification: `-fsyntax-only` PASS on all TCG files touched by G2.7;
  `git diff --check` PASS; no full build.

#### G2.8 - F6 final closure

- `docs/tcg.md` and this file now contain the final English G2 closure,
  message routing, stability invariants and the expanded mGBA checklist.
- Validators passed on the final tree:
  - `python tools/audit_tcg_data.py`: **PASS** - 463 cards, 394 moves, 624
    Trainers/decks, map bijection true.
  - `python tools/validate_all_decks.py`: **PASS** - 871 decks, 624 Trainer
    mappings, 0 evolution/size/basic/copy-limit/mapping errors.
- The single authorized build was run only at this gate:
  `make firered -j12` -> **EXIT 0**, `pokefirered.gba` = 33,554,432 bytes.
  EWRAM 93.65% (245,504 B / 256 KiB), IWRAM 87.23% (28,584 B / 32 KiB),
  ROM 75.26% (25,252,960 B / 32 MiB). Only the standard linker
  RWX-segment warning remains.
- Final language/privacy sweep: no Spanish prose remains in repository `.md`
  files, no real username or absolute local user path remains in project text
  files, and generic `<user>` install-doc placeholders are unchanged.
- Manual verification is delegated to the mGBA smoke checklist in
  `docs/tcg.md` section 10 (items 13-20 cover the G2 changes).

---

## 16. H2 runtime audit (2026-12-04): G2 line review and regression fixes

### 16.1 Why G2 appeared ineffective

The tree delivered for the first mGBA pass (`d7b1095d30`) was not the ROM that
had been built successfully. The non-elevated `make firered -j12` invocation
failed inside MSYS2:

`preproc.exe: fatal error - NtCreateDirectoryObject(...): 0xC0000022`

The build log/ROM still belonged to F4 (21:20), so the G2 sources were never in
the tested `.gba`. H2 rebuilds from an elevated shell and verifies the ROM
timestamp. This is a build-process root cause, not a code fix, and is recorded
here so it is not mistaken for a G2 regression.

The line review also found real source defects that would have survived a
correct build. They are listed below with the exact call-chain failure.

### 16.2 G2 commit line review

| G2 area | Runtime finding | H2 correction |
|:--|:--|:--|
| G2.1 Bill / opponent continuation | `Task_TcgOpponentTurn`, `Task_OpponentTrainerCard` and `Task_TcgOpponentFieldAction` could wait forever on `TcgMessage_IsBusy()`; the field-action task waited at its top before any state transition | Per-task 300-frame message timeouts with `TcgMessage_Reset()`, plus a 900-frame `TcgTurn_IsBusy` escape in `OpponentHandleChooseAction` |
| G2.1 KO promotion | After A, the selector set `gBattlerControllerFuncs = BattleControllerDummy` and then executed `BattleScript_TcgFaintedMon`. The script's `getswitchedmondata`/`switchinanim` commands were addressed to a dummy controller and never completed | `TcgPromotion_ContinueFaint()` now re-installs the player buffer runner before executing the faint script; the selector also installs it explicitly |
| G2.2 palette | Loading 32 colors over BG palettes 0/1 replaced the user's menu frame palette (palette 1), producing black borders around menus/Yes-No. The opening `"Choose a Basic {PKMN}"` was expanded by `PrepareStringBattle`, but the real glyph-color corruption came from the shared font lookup table | Load 16 text colors + the real frame palette at palette 1; action menu/Yes-No also load palette 5. H3 restored the `{PKMN}` token and fixed the shared lookup table |
| G2.3 main prompt | The prompt was printed during a DMA/TcgUi transition and only once; later `HandleChooseActionAfterDma3` did not redraw it | `TcgPlayer_ShowMainPrompt()` sets `BG0_Y = DISPLAY_HEIGHT`, restores the prompt palette and is called again after DMA |
| G2.3 field prompts | `Where should {Card} go?` was sent through `TcgUi_ShowMessage()` to `B_WIN_MSG`, which auto-closes after its delay | Field prompts are static prints in `B_WIN_ACTION_PROMPT`; errors use `B_WIN_MSG` and TcgUi restores the prompt row |
| G2.3 end turn | The end-turn message was queued but the engine action was emitted immediately, so the next battle print could overwrite the name line | `TcgPlayer_EndTurnWait()` holds the engine action until the message queue drains |
| G2.5 energy generation | `TcgEnergy_PlayGenerateAnimation()` used `B_ANIM_STATS_CHANGE` with argument 0; `AnimTask_StatsChange` treats that as invalid and destroys itself, so nothing was visible | Generation now uses `B_ANIM_TOTEM_FLARE`, a self-contained general animation |
| G2.5/G2.7 Trainer/Power stat animations | `TcgStartTableAnimationPair()` also passed argument 0 to `B_ANIM_STATS_CHANGE`; those effects were silent | Generic StatsChange calls default to a valid attack-up argument; actual stat changes request the exact `STAT_ANIM_*` argument |
| G2.6 coin flips | `TcgCoinFlip()` itself was correct, but the surrounding message queue could still be affected by the missing timeouts | Coin messages remain queued through `TcgCoinFlip()`; opponent waits now time out deterministically |
| G2.7 animation routing | Trainer/energy animations used target-sensitive or invalid general animations (`B_ANIM_SNATCH_MOVE` for Darkness, StatsChange with 0); rival attachment could leave a stuck animation | Darkness uses the safe smoke puff; rival Energy attachment uses a short StatsChange sparkle with a valid argument; the animation queue clears a lost owner after its watchdog |

### 16.3 H2 corrections in detail

**Opponent turn determinism.** `Task_TcgOpponentTurn`,
`Task_OpponentTrainerCard` and `Task_TcgOpponentFieldAction` now have explicit
message-wait counters. If the message owner is lost, the task clears the queue
and continues to the next action instead of returning forever. The AI action
watchdog remains 24 actions, and `OpponentHandleChooseAction` has an additional
900-frame busy escape that clears the message/animation owners, releases
`TcgTurn`, and completes the controller.

**Promotion.** The manual promotion selector now installs
`PlayerBufferRunCommand` before `TcgPromotion_ContinueFaint()`. The latter also
re-installs it for player-side promotions. The faint script can therefore answer
`getswitchedmondata` and `switchinanim`, rebuild the sprite and finish the
switch.

**Prompt ownership.** `TcgPlayer_ShowMainPrompt()` is the only writer of
`What will {PLAYER} do?`; it sets the menu-row scroll and is called after the
menu is built and after the DMA transition. Field selection prompts are static
`B_WIN_ACTION_PROMPT` text. Error notices use `B_WIN_MSG`; no TcgUi timer can
remove the field prompt.

**End-turn message.** `TcgPlayer_EndTurn()` now displays the message and hands
control to `TcgPlayer_EndTurnWait()`; the engine action is emitted only after
the queue has fully drained. No opponent/system print can interrupt the
`"Red ended the turn!"` line.

**Opening prompt.** `BATTLE_INTRO_STATE_PRINT_PLAYER_SEND_OUT_TEXT` waits for
palette fade and animation idle before preparing `STRINGID_TCG_CHOOSE_INITIAL`,
then reloads the textbox/background. The intro string keeps the `{PKMN}` token
so the normal token rendering is used. The one-frame black box before the
prompt came from `BattlePutTextOnWindow(gText_EmptyString3, B_WIN_MSG)` filling
the window before the textbox palette was ready; TCG now clears the window
tilemap instead. Glyph color corruption was separately fixed in the shared font
lookup table.

**Trainer flash.** The play message is a direct persistent print instead of a
TcgUi queue entry. Trainer background restore is now conditional on
`TcgAnim_ChangesBackground()`. Poké Receiver was moved from `MAGIC_ROOM` to the
safe `HELD_ITEM_EFFECT`, so the play message remains visible until the coin
message replaces it without a dark background flash.

**Yes/No palette.** `TcgMessage_PrepareWindow(B_WIN_YESNO)` loads the text,
user frame (palette 1) and window text palette (5); `TcgCursor_LoadPalette()`
is called before drawing the Yes/No cursor. The border and fill no longer use
black/uninitialised palettes.

**Generation and stats.** `TcgAnim_RequestPairWithArg()` carries the animation
argument. Generation uses Totem Flare. Stat changes from attacks, Trainers and
Powers route the exact FireRed `B_ANIM_STATS_CHANGE` argument
(`STAT_ANIM_PLUS/MINUS`, stat id and multiple-stat color) to the affected
battler through the TCG animation owner instead of a controller command that a
`BattleControllerDummy` would drop.

**Black menu borders.** The 32-color palette load was reverted to the correct
split: 16 text colors at palette 0 and the user frame palette at palette 1;
palette 5 is loaded for the action menu and Yes/No text. This also preserves
the TCG cursor palette at 6.

### 16.4 H2 verification

- `-fsyntax-only` PASS for all touched TCG/battle files.
- `git diff --check` PASS.
- Validators remain PASS (`audit_tcg_data.py`, `validate_all_decks.py`).
- Final elevated `make firered -j12` and memory figures are recorded in the
  G2.8/H2 closure below.

### 16.5 H2 build closure

- Elevated `make firered -j12`: **EXIT 0**.
- `pokefirered.gba` = 33,554,432 bytes; ROM timestamp verified after the build.
- EWRAM 93.65% (245,504 B / 256 KiB), IWRAM 87.23% (28,584 B / 32 KiB),
  ROM 75.26% (25,252,160 B / 32 MiB).
- Only the standard linker RWX warning remains.
- The test ROM must be the repository-root `pokefirered.gba` built after this
  H2 commit; the stale F4 ROM from 21:20 must not be used.

---

## 17. H3 visual audit (2026-12-04): shared font colors and empty menu boxes

### 17.1 Root cause: the font lookup table is global

`GenerateFontHalfRowLookupTable()` keeps one global `sFontHalfRowLookupTable`
and only regenerates it when `AddTextPrinter()` starts or a text color control
code is read. `RenderFont()` did not re-select the table for the printer it
was advancing. TCG screens routinely keep two printers alive at once:

- `B_WIN_MSG` (message colors 1/15/6), plus
- `B_WIN_ACTION_PROMPT` or `B_WIN_ACTION_MENU` (menu colors 13/14/15), or
- `B_WIN_YESNO` during the END TURN confirmation.

The last printer to start changed the global lookup table, so later glyphs of
the message were rendered using the other window's color indices. This is why
`"Foe TERRY played Bill!"`, `"Actions still available. End the turn?"` and the
opening Basic prompt showed blue/red/brown letters even though the window
template asked for white/dark text.

**Fix:** `RenderFont()` now calls
`GenerateFontHalfRowLookupTable(textPrinter->printerTemplate.color)` for the
printer it is about to render. The cache still avoids redundant rebuilds, and
two live printers can no longer bleed colors into each other.

### 17.2 Palette: the original TCG textbox is preserved

`B_WIN_MSG` uses palette 0 with foreground 1, background 15 and shadow 6. The
first H3 attempt replaced the project's original `gBattleTextboxPalette`
(white text on the teal battle textbox) with a hand-built dark-on-white palette.
That changed **both** the textbox background and the letter color and was
rejected during the mGBA check.

The actual corruption was the shared font color lookup table, not the textbox
palette. H3 now keeps `gBattleTextboxPalette` for `B_WIN_MSG` and
`B_WIN_ACTION_PROMPT`; palette 1 remains the user's window frame, and palette 5
remains the action-menu / Yes-No text palette. With `RenderFont()` selecting the
lookup table per printer, the original white-on-teal text is consistent across
messages, prompts and Yes/No boxes.

### 17.3 Root cause: the right menu was still visible beside field prompts

Field prompts are not side-button menus. The previous implementation kept the
message on the left `B_WIN_ACTION_PROMPT` row while the right
`B_WIN_ACTION_MENU` window remained drawn, producing the empty white/black box
in Captures 3 and the follow-up test.

**Fix:** field prompts (`Where should ...`, `Who should evolve ...`,
`Choose a Benched PKMN ...`, Trainer target prompts and the PLAY target prompt)
now use the normal **full-width `B_WIN_MSG`** on the message row
(`BG0_Y = 0`). The prompt is printed statically and remains until the player
confirms or cancels. Both side-window tilemaps are cleared while this mode is
active. On return to the main menu, `PutWindowTilemap()` restores the prompt
and the four options.

Full-screen notices and the END TURN confirmation use the same clean-up before
owning the message row. Errors in field selection show in `B_WIN_MSG` and the
static field prompt is automatically reprinted after the error queue drains.

When the player confirms a Pokémon from the full-width field selector,
`InitPokemonActionSubMenu()` now restores `BG0_Y = DISPLAY_HEIGHT`, clears the
old `B_WIN_MSG` text and redraws the left `Do what with this PKMN?` prompt plus
the `FIGHT / ENERGY / SUMMARY / DONE` menu. Without that scroll restore the
sub-menu was drawn on the off-screen menu row after the field prompt change.

### 17.4 Additional consistency fix

`EFFECT_TCG_SELF_DAMAGE_COIN` printed its Heads/Tails directly to
`B_WIN_ACTION_PROMPT`, bypassing `TcgMessage` and therefore the message palette.
It now uses `TcgUi_ShowMessage(B_WIN_MSG, ...)`, keeping the single message
owner and palette restore path.

### 17.5 H3 verification

- `-fsyntax-only` PASS on `text.c`, `tcg_message.c`,
  `battle_controller_player.c`, `battle_controller_opponent.c` and
  `battle_util.c`.
- `git diff --check` PASS.
- Final elevated `make firered -j12` and figures are recorded after the H3
  build below.
- Manual mGBA check: verify `Foe TERRY played Bill!`, the opening Basic prompt,
  `Actions still available. End the turn?`, and `Foe TERRY played ...` after a
  trainer animation now use the original consistent white-on-teal message style;
  verify `Where should Oddish go?` uses the full-width bottom textbox with no
  side window.

**H3 build:**

- Elevated `make firered -j12`: **EXIT 0**, ROM timestamp verified.
- `pokefirered.gba` = 33,554,432 bytes.
- EWRAM 93.65% (245,504 B / 256 KiB), IWRAM 87.23% (28,584 B / 32 KiB),
  ROM 75.26% (25,252,960 B / 32 MiB).
- Only the standard linker RWX warning remains.

### 17.6 Intro Basic prompt: no empty black box and `{PKMN}` token

The one-frame dark box before `Choose a Basic PKMN to place in the Arena.` came
from `BattlePutTextOnWindow(gText_EmptyString3, B_WIN_MSG)` in the first-turn
state. It filled and displayed the message window before the textbox palette was
restored. For TCG battles the code now instead does:

`ClearWindowTilemap(B_WIN_MSG)` + `CopyWindowToVram(B_WIN_MSG, COPYWIN_MAP)`

so there is no empty window flash. The `{PKMN}` token is restored in
`TCG_TEXT_INTRO_CHOOSE_BASIC`; glyph colors are safe now that `RenderFont()`
selects the correct lookup table per printer.

**H3.4 build:** elevated `make firered -j12` **EXIT 0**, `pokefirered.gba` =
33,554,432 bytes, EWRAM 93.65% (245,496 B), IWRAM 87.23% (28,584 B), ROM 75.26%
(25,252,576 B).

### 17.7 Rival Energy attachment: safe type-themed animation

The recurring stall after `"The foe attached Energy."` was triggered by the
rival attachment path. `B_ANIM_STATS_CHANGE` uses the battle animation system's
BG1/OBJ-window setup; when started from the AI field task it can leave the
animation/task chain owning the turn until the engine stops advancing. The exact
frame where it stalled was after the attachment message, before the next AI
action or the pass.

**Fix:**
- Rival Energy attachment keeps a visible **type-themed** animation, but uses
  `TcgEnergy_GetSafeAnimation()`: Ingrain Heal (Grass), Beak Blast Setup (Fire),
  Aqua Ring Heal (Water), Totem Flare (Lightning), Held Item Effect (Psychic),
  Focus Punch Setup (Fighting), Smokescreen (Darkness), Protected (Metal),
  Simple Heal (Colorless) and Salt Cure (Dragon).
- `B_ANIM_STATS_CHANGE` is excluded from the rival path. The energy settle task
  clears a lost animation owner after 180 frames.
- The rival attachment message is printed directly through `TcgMessage_Show()`
  and the field-action task waits a **fixed 60 frames** before calling
  `TcgMessage_Reset()` and continuing the AI turn. It no longer depends on a
  message/printer owner that may be lost after the attachment.
- A 900-frame `Task_TcgOpponentTurnWatchdog` now monitors `TcgTurn_IsBusy()`; if
  any message/task/animation chain loses its owner, it clears the TCG owners and
  emits a deterministic pass action (or finishes the opening turn).

This covers the Fire and Water cases and every other rival Energy type.

**H3.5/H3.6 build:** elevated `make firered -j12` **EXIT 0**, EWRAM 93.65%
(245,504 B), IWRAM 87.23% (28,584 B), ROM 75.26% (25,252,960 B).

### 17.8 Opening Basic prompt: one-frame palette preload

The remaining empty black box before `Choose a Basic {PKMN} to place in the
Arena.` was the **first fill/copy frame** of `BattlePutTextOnWindow`: it filled
the message tilemap before `LoadPalette` had been transferred to VRAM, so palette
index 15 was still black. Loading the palette in the same frame is too late for
that first copy.

For TCG, `BATTLE_INTRO_STATE_PRINT_PLAYER_SEND_OUT_TEXT` now:

1. waits for palette fade/animation idle;
2. calls `LoadBattleTextboxAndBackground()`, `FillAroundBattleWindows()` and
   `TcgMessage_PrepareWindow(B_WIN_MSG)`;
3. waits one frame;
4. prints `STRINGID_TCG_CHOOSE_INITIAL`.

The preload flag is reset when the intro state is entered. The preload is kept
as a safety measure, but it was not sufficient: the black box was the cleared
window tilemap exposing BG0's black backdrop, not a missing palette. See 17.9.

**H3.8 build:** elevated `make firered -j12` **EXIT 0**, EWRAM 93.65%
(245,504 B), IWRAM 87.23% (28,584 B), ROM 75.26% (25,252,960 B).

### 17.9 TCG windows keep their fill color; rival Energy wait unblocked

Two runtime defects remained after H3.8: the bottom message window could flash
black for a frame, and the rival's Energy attachment could leave
`The foe attached Energy.` on screen while the turn stayed busy.

**Black frame.** `ClearWindowTilemap(B_WIN_MSG)` removes the window's BG0
tilemap entries. That exposes the BG0 backdrop (black), no matter which palette
is loaded. The battle engine cleared the message window at some turn boundaries,
and the side action windows were cleared before full-width notices, so the same
black hole appeared in a few places. The fix is to preserve the battle fill:

- `TcgUi_ClearWindowWithBattleFill()` now fills with
  `BattleGetWindowFillValue()`, calls `PutWindowTilemap()` and uploads with
  `COPYWIN_FULL`. A previously cleared window therefore returns as an empty
  textbox-colored box, never as black.
- `TcgMessage_PrepareWindow()` performs the same fill+place before every print,
  covering any stale clear in the same frame.
- `TryDoEventsBeforeFirstTurn()` and `EndTurnEvents()` use the fill instead of
  `ClearWindowTilemap()` for TCG.
- The full-width notice and field-prompt paths fill `B_WIN_ACTION_PROMPT` and
  `B_WIN_ACTION_MENU` instead of clearing them to the backdrop.

**Rival Energy.** `Task_TcgOpponentFieldAction()` used `data[6]` for the fixed
60-frame attachment reading time. The top-of-task message wait also reset
`data[6]` to zero every frame, so `++data[6]` could never reach 60. The task
stayed in case 1 forever and never emitted the next engine action. The attach
timer now uses its own `data[8]` slot; after 60 frames it resets the message
owner, fills `B_WIN_MSG` with the textbox color and continues to case 2. The
opponent turn watchdog and the busy-frame fallback also fill the message window
so a frozen line cannot survive a recovery.

**H3.9 build:** elevated `make firered -j12` **EXIT 0**, EWRAM 93.65%
(245,504 B), IWRAM 87.23% (28,584 B), ROM 75.26% (25,253,344 B).

---

## 18. H3.10 final closure (2026-12-04): three runtime root causes

This section records the final audit and closure of the three runtime defects
that remained after H3.9, plus the cleanup of the failed experiments
accumulated between `60f5b0848d` (G2.1) and `fbb8822b0d` (H3.9). No code from
the audit itself was changed without the final build below.

### 18.1 Rival action handshake after `The foe attached ... Energy`

H3.9 made the attachment line disappear after 60 frames, but mGBA still showed
a permanent freeze immediately afterwards. The remaining fault was not the
message owner. It was the engine action handshake:

- `TcgOpponent_FinishTurn()` evaluated `TcgOpponent_CanAttack()` and then
  returned `B_ACTION_USE_MOVE` to the engine.
- A later `CONTROLLER_CHOSEMOVE` command enters `OpponentHandleChooseMove()`.
  That function could call `OpponentSkipTcgTurn()` when the turn-side guard or
  the affordability check failed. `OpponentSkipTcgTurn()` answers with
  `B_ACTION_NOTHING_FAINTED`, which is a **CHOOSEACTION** response, not a move
  position. The engine was already committed to `B_ACTION_USE_MOVE` and parsed
  the response as a move slot, desynchronizing the action state.
- The next AI action could also start while the attachment's themed animation
  still owned `gAnimScriptActive` / `gAnimVisualTaskCount`.

**Fix:**

- `TcgOpponent_FinishTurn()` now caches the validated move slot in
  `sTcgOpponentChosenMoveSlot` before emitting `B_ACTION_USE_MOVE`.
- `OpponentHandleChooseMove()` never returns `B_ACTION_NOTHING_FAINTED`. It
  uses the cached slot, then the best affordable slot, then the first non-empty
  move position, and finally slot 0. The engine always receives a valid move
  position.
- `Task_TcgOpponentFieldAction()` case 2 waits for
  `TcgTableAnimationActive(0)` (up to 180 frames, then `TcgAnim_Reset()`)
  before calling `TcgOpponent_ContinueTurn()`. The attack can no longer overlap
  the attachment animation.
- `sTcgOpponentChosenMoveSlot` is reset at the start of the opening turn and at
  the start of every normal opponent turn.

### 18.2 Black message box before the opening Basic prompt

The message box interior is BG0 map tile `0x0A`, which is already teal in
`textbox.png`. The black rectangle therefore came from a **cleared window
tilemap**: `ClearWindowTilemap()` maps the area to tile 0, and BG0 color 0 is
the transparent/black backdrop. Filling the window in H3.9 helped only while
the window stayed placed and the palette was correct; any later clear or a
delayed window placement exposed black again.

**Fix (unified window/message model):**

- `include/tcg_message.h` defines `TCG_BLANK_TILE` (`0x3F`).
- `LoadBattleTextboxAndBackground()` writes a solid palette-0 index-15 (teal)
  tile at `TCG_BLANK_TILE` after loading the textbox tileset.
- `TcgMessage_HideWindow()` maps a window's tilemap area to `TCG_BLANK_TILE`
  with palette slot 0. Hiding a side window now shows the teal textbox band,
  never black tile 0 and never the white `B_WIN_ACTION_MENU` fill.
- `TcgMessage_Print()` is the single print pipeline:
  `TcgMessage_RestorePalette()` → `TcgMessage_PrepareWindow()` (fill + place) →
  `BattlePutTextOnWindow()`. `TcgMessage_Show()`, `TcgMessage_Queue()` and
  `BtlController_HandlePrintString()` all use it.
- `TcgMessage_PrepareWindow()` restores the palette before the fill/place copy;
  `TcgUi_ClearWindowWithBattleFill()` loads palettes before the fill and upload.
- `TcgUi_ClearWindow()` hides `B_WIN_ACTION_MENU` / `B_WIN_YESNO` instead of
  filling them white.
- The old empty prints (`BattlePutTextOnWindow("", ...)`) were replaced by
  `TcgMessage_HideWindow()` in the player Trainer, opponent Trainer and
  turn-start paths.
- The field prompt, full-screen notice and END TURN confirmation hide the side
  windows with `TcgMessage_HideWindow()`.
- The B-cancel path in `Task_HandlePokemonActionSubMenu()` now returns to the
  full-width `B_WIN_MSG` field prompt instead of restoring the old
  `B_WIN_ACTION_PROMPT` + `B_WIN_ACTION_MENU` layout.
- `sTcgIntroPromptPrepared` and the H3.8 one-frame preload were removed.
  `BATTLE_INTRO_STATE_PRINT_PLAYER_SEND_OUT_TEXT` now loads the textbox,
  fills around the windows and prepares `B_WIN_MSG` in the same frame; the
  controller prints on the following frame, after the palette/tilemap DMA.
- Field-selection errors now consistently use
  `TcgFieldSelection_ShowErrorAndPrompt()`, so `sTcgFieldPromptNeedsRefresh`
  reprints the prompt after the message drains.

### 18.3 Blue assert and old sprite after Switch / Retreat

The blue screen text is generated by `battle_anim.c:1083`:
`move %d still has Task_UpdateMonBg active at the end`.

`clearmonbg` creates a deferred `Task_ClearMonBg`; the animation script can end
before that task ticks. `Task_UpdateMonBg` then survives the animation and the
assert fires. `TcgAnim_Reset()` also forced `gAnimScriptActive = FALSE` without
cleaning the monbg tracker. `IsBattleAnimScriptIdle()` ignored
`sMonAnimTaskIdArray`, so `Task_TcgSwitchTransition()` could rebuild the sprite
while the old monbg task was still moving BG1/BG2 and hiding the attacker. That
is the stale-sprite path.

**Fix:**

- Added `BattleAnim_ClearMonBgTasks()` in `src/battle_anim.c` and
  `include/battle_anim.h`. When an active `Task_UpdateMonBg` exists, it destroys
  the pending `Task_ClearMonBg`, destroys the update tasks, restores the battler
  sprite visibility and resets the affected BG scroll.
- `Cmd_end()` calls `BattleAnim_ClearMonBgTasks()` before the assert, so a
  deferred `clearmonbg` can no longer crash the animation end.
- `IsBattleAnimScriptIdle()` now also requires
  `sMonAnimTaskIdArray[0] == TASK_NONE` and `[1] == TASK_NONE`.
- `TcgAnim_Reset()` and the Energy-settle timeout call the same cleanup before
  clearing `gAnimScriptActive`.
- `Task_ClearMonBg()` guards the second array slot before `DestroyTask()`.
- `Task_TcgSwitchTransition()` therefore waits for both the animation script
  and the monbg trackers before `TcgBattlerVisual_Refresh()` rebuilds the
  incoming sprite.

### 18.4 Balance `60f5b0848d` → `fbb8822b0d` and cleanup

**Resolved and kept:**

- Full nickname buffers (`POKEMON_NAME_LENGTH + 1`) and 192-byte TCG message
  queue entries (`ae538578a3`).
- Target preflight split and gray FIGHT/POWER (`7f509e988c`).
- `TcgCoinFlip()` ordering and TCG weakness result (`6b89c0eced`).
- Energy generation with `B_ANIM_TOTEM_FLARE` and Summary page 1
  (`3a43b677ce`, corrected by `78b4cf5dd5`).
- Switch transition task (`7402933bf2`), now with correct monbg teardown.
- KO promotion controller ownership (`60f5b0848d`, corrected by
  `78b4cf5dd5`).
- Main prompt and end-turn wait (`522ac7eaab`, `78b4cf5dd5`, `af98bd0b09`).
- `{PKMN}` intro token (`907fb0c922`).
- Per-printer font lookup table in `RenderFont()` (`218481aec4`).

**Experiments reverted or replaced:**

- 32-color textbox palette load (`ae538578a3`) → 16 text colors + user frame
  palette (`78b4cf5dd5`, `4c82aea078`).
- Dark-on-white `sTcgMessagePalette` (`218481aec4`) → original
  `gBattleTextboxPalette` (`4c82aea078`).
- `ClearWindowTilemap(B_WIN_MSG)` intro workaround (`907fb0c922`) → teal
  fill/blank-tile model (this closure).
- `ClearWindowTilemap(B_WIN_ACTION_PROMPT/MENU)` side-window workaround
  (`218481aec4`) → full-width `B_WIN_MSG` (`572489fe27`) and
  `TcgMessage_HideWindow()` (this closure).
- No rival attachment animation (`69f0d22723`) → one safe type-themed Energy
  map (`0c9cc7e21e`, unified in this closure).
- 60-frame attachment wait on `data[6]` (`dc2789bfb7`) → dedicated `data[8]`
  (`fbb8822b0d`) and animation wait (this closure).
- Field prompts in `B_WIN_ACTION_PROMPT` (`522ac7eaab`, `78b4cf5dd5`) →
  full-width `B_WIN_MSG` (`572489fe27`).
- Empty `BattlePutTextOnWindow("", ...)` as a hide primitive → teal blank tile
  via `TcgMessage_HideWindow()` (this closure).

**Residual code removed in this closure:**

- `sTcgIntroPromptPrepared` and the H3.8 preload branch.
- `TcgEnergy_GetSafeAnimation()` and `TcgEnergy_GetAnimationArgument()`;
  `TcgEnergy_GetAnimation()` is now the single safe type map.
- TCG-side empty window prints in the player/opponent Trainer and turn-start
  paths.
- The B-cancel two-window field-selection layout.
- The H3.9 `ClearWindowTilemap`/white-fill ambiguity for side windows.

The 300/600/900/180-frame counters remain only as recovery paths around
message and animation ownership. They are no longer the primary fix for any of
the three defects above.

### 18.5 H3.10 build

- `-fsyntax-only` PASS for all touched files; `git diff --check` PASS.
- Elevated `make firered -j12`: **EXIT 0**.
- `pokefirered.gba` timestamp verified after the build.
- EWRAM 93.65% (245,500 B / 256 KiB), IWRAM 87.23% (28,584 B / 32 KiB),
  ROM 75.26% (25,253,728 B / 32 MiB). Only the standard linker RWX-segment
  warning remains.

---

## 19. H3.11 pre-fix audit (2026-12-04): why H3.10 did not close the symptoms

H3.10 (`be688fd57d`) removed the blue `Task_UpdateMonBg` assert, but mGBA
confirmed that the three primary symptoms were unchanged:

1. the rival still freezes forever after `The foe attached ... Energy`;
2. the black box still appears before
   `Choose a Basic PKMN to place in the arena.`;
3. the old battler sprite still remains after Retreat / a switch.

The H3.10 hypotheses were therefore incomplete. This section records the
source audit and the clean plan **before** any further code change. No ROM was
built from this audit.

### 19.1 H3.10 post-mortem

| H3.10 change | Intended effect | Runtime result | Decision |
|:--|:--|:--|:--|
| `sTcgOpponentChosenMoveSlot` cache and `OpponentHandleChooseMove()` fallback | Prevent a `B_ACTION_NOTHING_FAINTED` answer after a committed `B_ACTION_USE_MOVE` | Freeze unchanged | Remove as a primary fix; keep only if a later linear action owner needs a cached move |
| `TCG_BLANK_TILE` + `TcgMessage_HideWindow()` | Stop black/white empty windows | Black intro box unchanged | Remove from the intro path; not the cause |
| `BattleAnim_ClearMonBgTasks()` | Stop the `Task_UpdateMonBg` assert | Blue screen gone | Keep: this is a verified crash fix |
| `TcgMessage_Print()` palette/fill/place pipeline | Unify printing | Useful base, but the intro still uses the wrong row/sequence | Keep as a base; fix the intro call site |
| `TcgEnergy_GetAnimation()` unification | Remove duplicate Energy maps | No regression reported | Keep |
| `Task_TcgSwitchTransition()` / `TcgBattlerVisual_SwitchTransition()` reliance | Refresh the sprite after a switch | Old sprite unchanged on Retreat | Remove from the Retreat path; use the proven in-place refresh path |

The important conclusion is that H3.10 fixed the **monbg teardown** and added a
useful print helper, but it did not touch the actual owners of the three
remaining failures.

### 19.2 Root cause A: the rival turn is a re-entrant continuation graph

`TcgOpponent_ContinueTurn()` is entered from three different task families:

- `Task_TcgOpponentTurn()` case 1;
- `Task_TcgOpponentFieldAction()` case 2;
- `Task_OpponentTrainerCard()` case 3.

The function both selects and executes actions. Each field or Trainer task
returns to it, which can schedule another action and return again. There is no
single step index and no single owner of the engine handshake. After Energy,
the next action can be a Trainer (including Switch), a retreat, or an attack.
Each path has its own message/animation wait while `gBattlerControllerFuncs`,
`gBattleControllerExecFlags`, `gBattleCommunication`, and `TcgTurn` can be
updated independently.

Two concrete consequences:

- `TcgOpponent_FinishTurn()` clears `TcgTurn_SetBusy(FALSE)` before the engine
  has completed the `B_ACTION_USE_MOVE` -> `CONTROLLER_CHOSEMOVE` handshake.
  `Task_TcgOpponentTurnWatchdog()` destroys itself as soon as
  `TcgTurn_IsBusy()` is false, so a post-action wait has no watchdog.
- In the rival-first opening turn, `TcgOpponent_FinishOpeningTurn()` sets
  `gTcgBattleState.phase = TCG_PHASE_INTRO` and returns to `DoBattleIntro()`
  without joining the current message, animation, and controller owners.
  `DoBattleIntro()` then waits on `gAnimScriptActive` and
  `gBattleControllerExecFlags` with no timeout. If any owner survives the
  handoff, the Basic prompt is never printed and the turn appears frozen.

**Clean solution:** replace this graph with a linear AI step machine:

`STEP_DRAW -> STEP_EVOLVE -> STEP_BENCH -> STEP_POWER -> STEP_TRAINER ->
STEP_ENERGY -> STEP_RETREAT -> STEP_ATTACK_OR_END`

Each step either advances the index or schedules exactly one action and
returns. `TcgOpponent_ContinueTurn()` must not be called recursively from field
or Trainer tasks; they report completion back to the same step machine. The
machine submits one engine action through a single function and keeps one
watchdog for the pending engine action. The opening-turn finish must call one
`TcgOpponent_JoinAndFinish()` that clears the message queue, joins the
animation/monbg tasks, restores both controller functions, and only then sets
`TCG_PHASE_INTRO`.

The exact step where the current build waits should be confirmed with a trace
of `step`, `gBattleMainFunc`, `gBattleCommunication[0]`, `[1]`, `[4]`,
`gCurrentActionFuncId`, `gBattleControllerExecFlags`, `TcgTurn_IsBusy()`,
`TcgMessage_IsBusy()`, and `gAnimScriptActive` immediately after the Energy
message. The trace is part of the implementation phase, not this audit.

### 19.3 Root cause B: the intro prepares the textbox before the vanilla print row is established

`BATTLE_INTRO_STATE_PRINT_PLAYER_SEND_OUT_TEXT()` currently runs this TCG block
before `PrepareStringBattle()`:

- `LoadBattleTextboxAndBackground()`;
- `FillAroundBattleWindows()`;
- `TcgMessage_PrepareWindow(B_WIN_MSG)`.

It does **not** set `gBattle_BG0_X = 0` / `gBattle_BG0_Y = 0`. The actual print
handler, `BtlController_HandlePrintString()`, sets both to zero only when the
controller processes the print command on the following frame.

The battle UI uses two BG0 rows:

- message row: `B_WIN_MSG`, `tilemapTop = 15` (screen y = 120);
- side row: `B_WIN_ACTION_PROMPT` / `B_WIN_ACTION_MENU`,
  `tilemapTop = 35` (screen y = 280, visible when `gBattle_BG0_Y = 160`).

If the previous TCG state left `gBattle_BG0_Y = 160`, the preload/Prepare calls
operate on the message row while the visible bottom row is the side row. That
side row can contain cleared tile 0 (black backdrop) or stale side windows.
`TCG_BLANK_TILE` and `TcgMessage_PrepareWindow()` cannot fix a scroll offset:
they paint the row that is not currently visible. When the controller later
processes the print and sets `gBattle_BG0_Y = 0`, the real prompt appears and
the black row disappears.

Vanilla `BATTLE_INTRO_STATE_INTRO_TEXT` does not preload or prepare anything; it
calls `PrepareStringBattle()` and lets the shared controller establish
`gBattle_BG0_Y = 0`, the textbox palette and the window. The TCG intro should
use the same mechanism.

**Clean solution:** remove the TCG preload/Prepare block from
`BATTLE_INTRO_STATE_PRINT_PLAYER_SEND_OUT_TEXT`; force `gBattle_BG0_X/Y = 0` at
the intro entry, load the textbox frame once if it is not already loaded, then
call `PrepareStringBattle()` exactly like vanilla. Do not show, fill or hide any
side-row window while the intro prompt is being prepared.

### 19.4 Root cause C: Retreat uses the party menu and swaps party/Energy twice

Player Retreat is selected from the move menu at
`battle_controller_player.c` (`MOVE_RETREAT`, around lines 2831-2888). It emits
`B_ACTION_SWITCH`, so the engine asks the player controller for a party choice
and opens the party menu.

That path performs two independent swaps:

1. `party_menu.c: TrySwitchInPokemon()` selects the bench Pokémon, sets
   `gSelectedMonPartyId`, then swaps `party[newPartySlot]` with `party[partySlot]`
   and calls `SwapSlotEnergies()` (around lines 8025-8097).
2. The battle script then runs `Cmd_getswitchedmondata()` in
   `battle_script_commands.c` (around lines 3208-3246), which swaps
   `party[0]` with `party[targetSlot]` again and calls `SwapSlotEnergies()`
   again.

`BtlController_HandleSwitchInAnim()` then sets `gBattlerPartyIndexes` to the
script's index (0) and calls `BattleLoadMonSpriteGfx(GetBattlerMon(battler))`.
After the second swap, `party[0]` is the old Active again, so the old sprite is
reloaded. `SwitchPartyOrder()` is a deliberate no-op in TCG
(`battle_main.c`), so the vanilla battle-party order cannot compensate.

The same double swap explains the Energy inheritance: the first
`SwapSlotEnergies()` moves the Active Energy to the Bench slot, and the second
one swaps it back, leaving the new Active with the old Active's Energy slot.
The card Pokémon and its Energy must move together exactly once.

The Switch Trainer card uses a different path:
`tcg_trainer_cards.c: CARD_SWITCH` calls `TcgForceSwitchSide()` directly, which
performs one party swap and one `SwapSlotEnergies()`. That is why Switch can
appear correct while Retreat is wrong; the user's uncertainty between Switch
and Retreat is explained by the two different paths.

**Clean solution:** Retreat must not open the party menu. It must open the TCG
field selector on the battle field, select a Bench slot, and then call
`TcgForceSwitchSide(side, slot)` once. `TcgForceSwitchSide()` becomes the only
canonical swap for TCG Retreat, Switch, forced switch and Powers. The party
menu must not swap party slots or Energy for a TCG battle switch. The visual
refresh must use the evolution-style in-place reload
(`TcgBattlerVisual_Refresh` with the existing battler sprite), which is proven
to work, instead of recreating the sprite through the smoke/switch transition.

### 19.5 H3.10 code to remove before the next implementation

- `sTcgOpponentChosenMoveSlot` and the `OpponentHandleChooseMove()` fallback
  chain: remove as the primary fix; the linear action owner will supply the
  move.
- `TCG_BLANK_TILE`, the blank-tile load in `LoadBattleTextboxAndBackground()`,
  and `TcgMessage_HideWindow()`: remove from the intro/black-box path. A
  row-aware clear/hide helper can be reintroduced later only if a real
  visibility requirement remains.
- `Task_TcgSwitchTransition()` / `TcgBattlerVisual_SwitchTransition()` use for
  player Retreat: remove. Retreat will use the field selector and the
  evolution-style in-place refresh. The smoke transition may remain only for
  non-Retreat forced switches if it is proven correct.
- `TcgRecreateBattlerSprite()` as the switch default: replace with the
  in-place reload used by evolution unless a sprite recreation is explicitly
  required.
- `TcgUi_ClearWindow()`'s special `B_WIN_ACTION_MENU`/`B_WIN_YESNO` hide branch:
  remove together with the blank tile.
- Keep `BattleAnim_ClearMonBgTasks()` and the monbg idle check: they fixed the
  blue assert.
- Keep `TcgMessage_Print()` as the print primitive, but call it from the
  vanilla intro/controller sequence with `gBattle_BG0_Y = 0`.

### 19.6 Clean implementation plan

**Phase 1 - Remove the failed H3.10 symptom code.**
Revert the blank-tile/hide layer, the cached move-slot fallback, and the
Retreat dependency on the switch transition. Keep the monbg teardown and the
unified print primitive.

**Phase 2 - Fix the intro textbox opening.**
Make `BATTLE_INTRO_STATE_PRINT_PLAYER_SEND_OUT_TEXT` follow the vanilla
`BATTLE_INTRO_STATE_INTRO_TEXT` flow: force `gBattle_BG0_X/Y = 0`, ensure the
textbox frame is loaded once, then `PrepareStringBattle()`. Remove all
per-frame `LoadBattleTextboxAndBackground` / `FillAroundBattleWindows` /
`PrepareWindow` calls from the intro.

**Phase 3 - Make Retreat a field action.**
Replace the `MOVE_RETREAT -> B_ACTION_SWITCH -> party menu` path with a TCG
field selector. On confirmation, call `TcgForceSwitchSide()` once. Do not open
the party menu. Ensure the selected Bench Pokémon and its Energy move together
in one swap. Make Switch, forced switch, Vine Pull, Cowboy/Cowardice and
Retreat share this single canonical path. Use `TcgBattlerVisual_Refresh` with
the existing sprite (the evolution path) for the visual swap.

**Phase 4 - Replace the AI continuation graph with a linear step machine.**
Implement the explicit step sequence from 19.2. Each step advances or schedules
one action; no recursive `TcgOpponent_ContinueTurn()`. Add one
`TcgOpponent_JoinAndFinish()` for the opening-turn/intro handoff and one
watchdog for the pending engine action. Submit exactly one engine action per
turn.

**Phase 5 - Verification.**
`-fsyntax-only` and `git diff --check` after each phase; elevated
`make firered -j12` only at the end; verify the ROM timestamp. mGBA acceptance:

1. Rival attaches Fire/Water Energy and then attacks, plays a Trainer, retreats,
   or passes; the turn must always return.
2. The Basic prompt appears with no black row and no party menu.
3. Retreat opens the battlefield Bench selector; the incoming sprite replaces
   the old sprite; the incoming Pokémon keeps only its own Energy.
4. Switch card, forced switch and evolution keep their correct sprites and
   Energy ownership.

### 19.7 Phase 1 + Phase 2 closure (2026-12-04)

Phase 1 removed the H3.10 symptom code that did not address the real owners:

- `sTcgOpponentChosenMoveSlot` and its cached-move fallback were removed.
  `OpponentHandleChooseMove()` still returns a valid move position, but the
  cache is no longer presented as the fix for the turn freeze.
- `TCG_BLANK_TILE`, the blank-tile upload in
  `LoadBattleTextboxAndBackground()`, `TcgMessage_HideWindow()`, all of its
  call sites, and the special `TcgUi_ClearWindow()` branch were removed.
- `Task_TcgSwitchTransition()`, `TcgBattlerVisual_SwitchTransition()`,
  `TcgRecreateBattlerSprite()`, and their state/task IDs were removed.
  `TcgField_CompleteSwitch()` now calls `TcgBattlerVisual_Refresh()` directly;
  `TcgBattlerVisual_Refresh()` uses the in-place graphics reload that already
  works for evolution for switch/place as well.
- `BattleAnim_ClearMonBgTasks()`, the monbg part of
  `IsBattleAnimScriptIdle()`, and `TcgMessage_Print()` were kept.

Phase 2 removed the TCG preload from
`BATTLE_INTRO_STATE_PRINT_PLAYER_SEND_OUT_TEXT()`. The state now follows the
vanilla intro shape:

1. wait for palette fade/animation idle;
2. force `gBattle_BG0_X = 0` and `gBattle_BG0_Y = 0`;
3. call `PrepareStringBattle(STRINGID_TCG_CHOOSE_INITIAL, battler)`.

`BtlController_HandlePrintString()` now owns the message-row scroll and
`TcgMessage_Print()` prepares B_WIN_MSG on the frame it prints. No
`LoadBattleTextboxAndBackground()`, `FillAroundBattleWindows()` or window hide
is performed on the intro row while a different BG0 row is visible.

Verification for this phase: `-fsyntax-only` PASS for all touched files,
`git diff --check` PASS, no full `make firered` per the phase instruction.
The final build remains deferred until Phase 3 and Phase 4 are complete.

### 19.8 Phase 3 closure: Retreat is a TCG field action (2026-12-04)

Retreat no longer emits `B_ACTION_SWITCH` and never opens the vanilla party
menu. The move-menu Retreat entry now calls
`TcgPlayer_StartRetreatSelection()`, which opens the TCG field selector limited
to living Bench slots `1..3` with the prompt
`Choose a Benched PKMN to switch with!`.

- `B` cancels the selector and returns to the main menu without spending
  Energy, changing the active Pokémon, or marking `retreatedThisTurn`.
- `A` revalidates the target, the retreat cost, the once-per-turn rule and the
  Active Special Conditions, discards the retreat cost once from slot 0, and
  calls `TcgForceSwitchSide(B_SIDE_PLAYER, slot)` exactly once.
- `TcgForceSwitchSide()` swaps `party[0]` with the Bench slot and calls
  `SwapSlotEnergies()` once, so the incoming Pokémon brings its own Energy,
  evolution stack and per-slot markers. It cures both sides' Special Conditions
  and refreshes the existing battler sprite in place through
  `TcgBattlerVisual_Refresh(TCG_VISUAL_SWITCH)`.
- On success, `TcgPlayer_StartRetreatSelection()`-driven confirmation sets
  `retreatedThisTurn` and calls `TcgFlow_ReturnToMainMenu()`. Retreat does not
  end the turn.
- `TrySwitchInPokemon()` no longer swaps party or Energy in
  `BATTLE_TYPE_TCG`.
- `Cmd_getswitchedmondata()` no longer performs the party/Energy swap in
  `BATTLE_TYPE_TCG`; it only advances the battler to party index 0 and requests
  the data. Promotion still works because `TcgPromoteBenchToActive()` has
  already placed the promoted card in party[0].
- `TCG_FIELD_ACTION_RETREAT` was added to the field-selection action set;
  navigation is restricted to living Bench slots and errors reprint the
  selector prompt.

Verification: `-fsyntax-only` PASS for
`battle_controller_player.c`, `party_menu.c` and
`battle_script_commands.c`; `git diff --check` PASS. No full `make firered`
was run in this phase; the final build remains deferred until Phase 4.

### 19.9 Phase 4 closure: linear rival turn driver (2026-12-04)

The re-entrant `TcgOpponent_ContinueTurn()` graph was removed. The rival turn
is now one `Task_TcgOpponentTurn()` driver with an explicit step index:

`STEP_DRAW -> STEP_EVOLVE -> STEP_BENCH -> STEP_POWER -> STEP_TRAINERS_PRE ->
STEP_ENERGY -> STEP_RETREAT -> STEP_TRAINERS_POST -> STEP_ATTACK_OR_END`

Each evaluation advances exactly one step. A step that finds an action starts
exactly one field/trainer task and enters a wait state. The wait state advances
only after `sTcgOpponentActionFinished`, `!TcgMessage_IsBusy()` and
`!TcgTableAnimationActive(0)`. The 600-frame step timeout is a recovery path:
it clears the message/animation owners and advances the step, so the driver
cannot remain in a repeated state.

- `Task_TcgOpponentFieldAction()` no longer calls `ContinueTurn()` or
  `FinishTurn()`; it sets `sTcgOpponentActionFinished` and destroys itself.
- `Task_OpponentTrainerCard()` does the same; Computer Error sets
  `sTcgOpponentForcePass` so the driver submits a pass instead of an attack.
- `TcgOpponent_SubmitAction()` is the single engine handshake: it handles the
  opening turn via `TcgOpponent_FinishOpeningTurn()`, the forced pass, the
  attack (`B_ACTION_USE_MOVE`) and the normal pass. It is called exactly once
  at `STEP_ATTACK_OR_END` or when `gBattleOutcome` is set.
- `TcgOpponent_ScheduleFieldAction()` is only reached from the linear step
  machine. There is no recursive continuation and no 24-action loop.
- `TCG_OPPONENT_MAX_ACTIONS` and `sTcgOpponentActionCount` were removed.
- The 900-frame watchdog sets `sTcgOpponentStopTurn` so the driver exits after
  the watchdog has already emitted a deterministic action.

The opening-turn handoff now has one exit: `TcgOpponent_FinishOpeningTurn()`
after the final step, followed by the vanilla intro print row from 19.7.
There is no path that continues the AI action graph after Energy, a Trainer,
a retreat or an attack.

### 19.10 Phase 5 final build (2026-12-04)

- `-fsyntax-only` PASS for all touched files; `git diff --check` PASS.
- Elevated `make firered -j12`: **EXIT 0**.
- `pokefirered.gba` timestamp verified after the build.
- EWRAM 93.65% (245,496 B / 256 KiB), IWRAM 87.23% (28,584 B / 32 KiB),
  ROM 75.26% (25,253,728 B / 32 MiB). The only warning is the standard linker
  RWX-segment warning.
- The monbg teardown fix from H3.10 remains in place; the three primary
  symptoms are addressed by the intro row fix, the single-swap Retreat field
  action and the linear AI driver above. mGBA remains the final runtime gate.

---

## 20. H3.13 forensic closure (2026-12-04): the paths that actually run

H3.12 (`993a63f4d0`) was reverted by `9efa87569b`. mGBA confirmed that it did
not fix the three symptoms and introduced black fire/trainer sprites. Sections
18 and 19 remain historical: their conclusions did not survive the runtime
test. This section records the code paths that actually execute and the H3.13
corrections. No claim below depends on a function whose behavior was assumed;
each step names the source file and function that performs it.

### 20.1 Switch/Retreat/Gust: old sprite and black fire/trainer

The party swap is correct. `TcgForceSwitchSide()` swaps `party[0]` with the
chosen Bench slot, calls `SwapSlotEnergies()` once, then
`TcgField_SyncAllFromParty()` and `TcgField_CompleteSwitch()`.

The active Pokémon is always `party[0]`. `GetBattlerMon()` is:

```c
u32 index = gBattlerPartyIndexes[battler];
return &GetBattlerParty()[index];
```

In a TCG singles battle `TcgBattle_NormalizeFormat()` sets battler 0 to
`B_POSITION_PLAYER_LEFT` and battler 1 to `B_POSITION_OPPONENT_LEFT`. Therefore
`GetBattlerPosition(0) == 0` and `GetBattlerPosition(1) == 1`: the
`gMonSpritesGfxPtr->spritesGfx[position]` index and the battler index are the
same. The `position` vs `battler` theory was not the defect.

The real defect has two parts.

First, `BattleLoadMonSpriteGfx()` in `src/battle_gfx_sfx_util.c` only:

1. decompresses the new picture into
   `gMonSpritesGfxPtr->spritesGfx[position]` (EWRAM);
2. loads the OBJ palette at `OBJ_PLTT_ID(battler)` and the bench palette at
   `BG_PLTT_ID(8) + BG_PLTT_ID(battler)`.

It never writes the existing OAM sprite's VRAM tiles. The working evolution
path does that explicitly in `HandleSpeciesGfxDataChange()`:

```c
DmaCopy32(3, gMonSpritesGfxPtr->spritesGfx[position],
          OBJ_VRAM0 + gSprites[gBattlerSpriteIds[battlerAtk]].oam.tileNum * 32,
          MON_PIC_SIZE);
LoadPalette(paletteData, OBJ_PLTT_ID(battlerAtk), PLTT_SIZE_4BPP);
StartSpriteAnim(&gSprites[gBattlerSpriteIds[battlerAtk]], 0);
```

H3.12 added a manual copy and palette/visibility writes, but omitted
`StartSpriteAnim(..., 0)`. A sprite that was displaying frame 1 kept the
frame-one tile image; the manual frame-zero copy was invisible or was replaced
by the next animation frame. This is the same failure mode as "old sprite with
the new palette".

Second, H3.12 trusted `gBattlerSpriteIds[battler]` after checking only
`inUse`. `FreeMonSprite()` in `src/battle_controllers.c` destroys the battler
sprite but does not clear `gBattlerSpriteIds`; the slot can be reused by a
trainer, a fire animation or a healthbox. A 2048-byte copy into that slot
overwrites the 64-tile block of a different sprite, which is exactly the black
fire/trainer corruption. H3.12 also rewrote `oam.paletteNum` and the shadow
callback by hand; palette slots belong to sprite creation, not to a switch
helper.

H3.13 replaces that helper with `TcgBattlerVisual_SwitchChange()`:

- it enforces `gBattlerPartyIndexes[battler] = 0` and
  `gBattleStruct->monToSwitchIntoId[battler] = 0` in
  `TcgField_CompleteSwitch()`, so `GetBattlerMon()` always reads the incoming
  party[0] Pokémon;
- it validates the real sprite: `data[0] == battler`,
  `images == gMonSpritesGfxPtr->frameImages[GetBattlerPosition(battler)]` and
  `oam.paletteNum == battler`;
- if valid, it calls `BattleLoadMonSpriteGfx()` and then
  `HandleSpeciesGfxDataChange(battler, battler,
  SPECIES_GFX_CHANGE_FORM_CHANGE_INSTANT)`, the exact evolution routine,
  including `StartSpriteAnim(0)`;
- if not valid, it never DMAs into the slot; it frees only a sprite that still
  matches the battler image and rebuilds a clean sprite with
  `CreateBattlerSprite()`;
- it never writes `oam.paletteNum` or another sprite's palette bank.

The smoke is a separate cosmetic task (`TcgBattlerVisual_PlaySwitchTransition`)
started after the commit. It cannot leave the old sprite behind if it is
interrupted, because the species change already happened. Manual `paletteNum`
writes were also removed from `TcgOpponent_RefreshField()` and
`TcgPlayer_RefreshFieldGraphics()`.

### 20.2 The black row before the Basic prompt

Both the vanilla intro text and the TCG Basic prompt call
`PrepareStringBattle()`. The print reaches
`BtlController_HandlePrintString()` in `src/battle_controllers.c`, which sets:

```c
gBattle_BG0_X = 0;
gBattle_BG0_Y = 0;
...
TcgMessage_Print(B_WIN_MSG, gDisplayedStringBattle);
```

`TcgMessage_Print()` calls `TcgMessage_PrepareWindow()` →
`TcgUi_ClearWindowWithBattleFill()`:

```c
FillWindowPixelBuffer(windowId, BattleGetWindowFillValue(windowId));
PutWindowTilemap(windowId);
CopyWindowToVram(windowId, COPYWIN_FULL);
```

`CopyWindowToVram()` calls `LoadBgTiles()` and
`CopyBgTilemapBufferToVram()`. Both go through `LoadBgVram()` →
`RequestDma3Copy()`: the tile and tilemap writes are deferred to VBlank. The
BG0 scroll change is immediate. On the print frame the message row can
therefore display the previous/zeroed `B_WIN_MSG` tile data: the one-frame
black box.

The earlier attempts did not close this ordering hole:

- H3.10 preloaded the window but did not wait for
  `IsDma3ManagerBusyWithBgCopy()`;
- H3.11 removed the preload and moved BG0 early, exposing the row even sooner;
- H3.12 preloaded at init/reshow, but the rival-first path later calls
  `LoadBattleTextboxAndBackground()` in `TcgOpponent_FinishOpeningTurn()`,
  which queues a new BG0 tilemap copy after that preload and invalidates it.

H3.13 adds `TcgIntro_PreparePromptWindow()` to the TCG branch of
`BATTLE_INTRO_STATE_PRINT_PLAYER_SEND_OUT_TEXT`:

1. state 0 queues `TcgMessage_PrepareWindow(B_WIN_MSG)` without moving BG0;
2. state 1 waits while `IsDma3ManagerBusyWithBgCopy()` is true (120-frame
   failsafe);
3. state 2 calls `PrepareStringBattle()`.

The print handler then scrolls to a window whose VRAM tile and tilemap copies
have already landed. The early `gBattle_BG0_X/Y = 0` and the
`FillAroundBattleWindows()`/`TcgMessage_PrepareWindow()` reset in
`TcgOpponent_FinishOpeningTurn()` were removed; the intro state owns the
prefill.

### 20.3 The rival freeze after "The foe attached Energy."

`STEP_ENERGY` starts `Task_TcgOpponentFieldAction()`:

- case 0 attaches the Energy, calls `TcgEnergy_PlayAttachAnimation()` and
  prints `The foe attached\nEnergy.`;
- case 1 gives the line 60 frames and resets the message owner;
- case 2 waits for `TcgTableAnimationActive(0)` and then sets
  `sTcgOpponentActionFinished = TRUE`.

The wait was checking the wrong owner. `TcgTableAnimationActive(0)` only read
`gBattleSpritesDataPtr->healthBoxesData[0].animFromTableActive`. The Energy
animation is launched through `TryHandleLaunchBattleTableAnimation()` with
`activeBattler = 1`, so the owner bit is `healthBoxesData[1]`. The step could
report idle while the rival's animation was still active or queued.

Two more defects kept the handshake open:

- `TcgAnim_Reset()` set `gAnimScriptActive = FALSE` but did not clear
  `animFromTableActive`. If `Task_ClearBitWhenBattleTableAnimDone` was lost,
  the bit stayed set forever and every later step waited on it.
- The 900-frame watchdog was destroyed as soon as `TcgTurn_IsBusy()` became
  false. `TcgOpponent_SubmitAction()` clears busy before the engine consumes
  the action, so the watchdog did not cover the ChooseMove/attack handoff.
  The opening return also did not clear `gBattleControllerExecFlags` or the
  animation/controller owners before returning to `DoBattleIntro()`.

H3.13 makes the handshake deterministic:

- `TcgTableAnimationActive()` checks every battler's `animFromTableActive` bit;
- `TcgAnim_Reset()` clears that bit for both battlers;
- new `TcgAnim_IsBusy()` also covers a queued animation that has not launched;
- the turn watchdog is armed for the whole turn and ignores `TcgTurn_IsBusy()`;
- `sTcgOpponentActionSubmitted` prevents a second action for the same turn;
- if no action was emitted when the watchdog expires, it destroys the step and
  field/trainer tasks and emits a deterministic pass with
  `BtlController_EmitTwoReturnValues(..., B_ACTION_NOTHING_FAINTED, ...)`;
- if an action was already submitted, it releases the stale controller owner
  instead of emitting a second action;
- `TcgOpponent_JoinAndFinish()` clears `gBattleControllerExecFlags`, messages,
  animations, `introAnimActive`, `ballAnimActive`, `animFromTableActive` and
  `specialAnimActive`, restores both controllers and calls `TcgTurn_End()`
  before the opening turn returns to `TCG_PHASE_INTRO`.

`TcgTurn_End()` calls `TcgOpponent_EngineActionConsumed()`, which disarms the
watchdog only when the turn has actually closed, not when the action is
submitted.

### 20.4 Failed-patch cleanup

Removed or replaced:

- H3.12 commit `993a63f4d0` was reverted; the manual
  `TcgBattlerVisual_CommitObjTiles()` and its direct `DmaCopy32` are gone;
- the early `gBattle_BG0_X/Y = 0` in the intro state;
- the H3.10/H3.11 window preload/reset in
  `TcgOpponent_FinishOpeningTurn()` (`FillAroundBattleWindows()` and
  `TcgMessage_PrepareWindow()`);
- the duplicate `sTcgOpponentBusyFrames` timeout in
  `OpponentHandleChooseAction()`;
- manual `oam.paletteNum` writes in `TcgOpponent_RefreshField()` and
  `TcgPlayer_RefreshFieldGraphics()`;
- the stale `TCG_VISUAL_SWITCH`/`TCG_VISUAL_PLACE` modes.

Kept because they are clean architecture, not symptom patches:

- the linear rival step machine (`STEP_DRAW` through `STEP_ATTACK_OR_END`);
- Retreat as a single-swap `TCG_FIELD_ACTION_RETREAT` field action;
- `BattleAnim_ClearMonBgTasks()` and the `Task_UpdateMonBg` teardown;
- the unified `TcgMessage_Print()` palette → fill/place → print pipeline.

### 20.5 H3.13 build (2026-12-04)

- `-fsyntax-only` PASS for every touched file; `git diff --check` PASS.
- `make firered -j12`: **EXIT 0** (MinGW64 rebuilt `scaninc`, `preproc` and
  `gbafix`, so no UAC/elevation is required).
- `pokefirered.gba` timestamp verified after the final link:
  **2026-12-04 15:18:16**.
- EWRAM 93.65% (245,504 B / 256 KiB), IWRAM 87.23% (28,584 B / 32 KiB),
  ROM 75.27% (25,255,488 B / 32 MiB). Only the standard linker RWX-segment
  warning remains.

---

## 21. H3.14 runtime-evidence closure (2026-12-04)

mGBA on H3.13 (`61697c1c25`) produced the missing observations:

- Switch/Retreat/Gust now changed the species, but the smoke ran **after** the
  change and ended with the incoming sprite invisible.
- The rival could freeze after `drew cards`, `played a card` or
  `attached Energy`; a Grass-Energy freeze left the BG tinted green from
  `B_ANIM_INGRAIN_HEAL`.
- The Basic-prompt black row survived the H3.13 prompt preload.

### 21.1 Switch order: the smoke script owns the final visibility

`B_ANIM_SMOKEBALL_ESCAPE` (`gBattleAnimGeneral_SmokeballEscape` in
`data/battle_anim_scripts.s`) ends with:

```asm
clearmonbg ANIM_ATTACKER
invisible ANIM_ATTACKER
blendoff
end
```

H3.13 called `TcgBattlerVisual_SwitchChange()` first and started the smoke
afterwards. The smoke therefore hid the already-new sprite and nothing made it
visible again. The black fire/trainer corruption was gone, but the final state
was `invisible = TRUE`.

H3.14 reverses ownership of the transition:

1. `TcgField_CompleteSwitch()` syncs `gBattleMons` immediately through
   `SyncBattlerStructFromPartyMon()` so the next game action already sees the
   incoming Pokémon, then starts `TcgBattlerVisual_PlaySwitchTransition()`.
2. The smoke task requests `B_ANIM_SMOKEBALL_ESCAPE` on the battler. The old
   sprite is covered/faded by the script.
3. The task waits until both `TcgAnim_IsBusy()` is false and
   `IsBattleAnimScriptIdle()` is true (180-frame failsafe).
4. Only then it calls `TcgBattlerVisual_SwitchChange()`, which commits the
   evolution-style tiles/palette/`StartSpriteAnim(0)`, and immediately calls
   `TcgBattlerVisual_ForceVisible()`.
5. `TcgAnim_Reset()` commits any pending side and forces it visible if the
   transition is interrupted; task-table exhaustion does the same synchronously.

The data swap and the visual commit are intentionally split: the battle state
is new during the smoke, while the OAM still shows the outgoing sprite under
the cover.

### 21.2 Rival messages, Ingrain and the green frozen background

Two independent hazards were present.

**Ingrain target/BG.** `gBattleAnimGeneral_IngrainHeal` starts with
`monbg ANIM_DEF_PARTNER` and a full-BG green blend. TCG is a singles battle
with no partner battler, and an interrupted script can leave the BG blend and
the monbg task behind. The H3.13 Energy map used it for Grass, and the TCG
Power/Full Heal maps also used it. H3.14 removes every TCG use:

- Grass Energy now uses `B_ANIM_SIMPLE_HEAL`;
- Darkness Energy uses `B_ANIM_HELD_ITEM_EFFECT` because the previous
  `B_ANIM_SMOKEBALL_ESCAPE` ends with `invisible ANIM_ATTACKER` and is only
  appropriate for the switch cover;
- the two TCG Power animation entries and Full Heal use `B_ANIM_SIMPLE_HEAL`.

`TcgAnim_Reset()` also mirrors `blendoff` (`BLDCNT`/`BLDALPHA` = 0) and clears
every `animFromTableActive` bit, so an aborted BG-tinting animation cannot
leave the screen green.

**Message queue.** `TcgMessage_Show()` used to print `B_WIN_MSG` immediately.
If the text printer stopped on a page prompt (or was orphaned), the fallback
kept `TcgMessage_IsBusy()` TRUE and every rival step waited there. H3.14:

- `TcgMessage_Copy()` removes every `CHAR_PROMPT_CLEAR`/`CHAR_PROMPT_SCROLL`,
  not only a trailing one;
- `TcgMessage_Show()` routes transient `B_WIN_MSG` lines through
  `TcgMessage_Queue()`, which owns progress, sanitization and cleanup;
  persistent `B_WIN_ACTION_PROMPT`/`B_WIN_ACTION_MENU` windows stay immediate;
- `Task_TcgMessage` case 1 force-deactivates a printer that stays active for
  more than `TCG_MSG_MAX_WAIT` frames and advances to the delay state;
- the fallback path uses a sanitized static buffer and still has its deadline.

The queue now always advances after a rival `drew`, `played` or `attached`
line, even if the printer loses its controller.

### 21.3 The black Basic-prompt row

The row was not a print-handler scroll problem. `InitWindows()` in
`src/battle_bg.c` allocates `B_WIN_MSG` with zeroed tile data and does not place
its tilemap. During the early `DoBattleIntro()` frames the BG0 textbox interior
therefore shows the empty/black window, before the prompt state is ever
reached. Preloading only in the prompt state was too late.

H3.14 adds `TcgFillMessageWindow()`:

```c
FillWindowPixelBuffer(B_WIN_MSG, PIXEL_FILL(0xF));
PutWindowTilemap(B_WIN_MSG);
CopyWindowToVram(B_WIN_MSG, COPYWIN_FULL);
```

It runs for TCG battles immediately after `InitWindows()` in
`BattleInitBgsAndWindows()` and again at the end of every
`LoadBattleTextboxAndBackground()`, after the textbox character/tilemap data
has been rewritten. `TcgIntro_PreparePromptWindow()` and its state were
removed; there is no longer a late-only preload.

### 21.4 Cleanup

Removed:

- `TcgIntro_PreparePromptWindow()` and its EWRAM state;
- the H3.13 immediate `SwitchChange()` call from `TcgField_CompleteSwitch()`
  (the commit now happens after the smoke);
- every TCG use of `B_ANIM_INGRAIN_HEAL`;
- the immediate `TcgMessage_Show()` path for transient `B_WIN_MSG` lines.

Kept:

- the linear rival step machine and the turn watchdog;
- Retreat as a single-swap TCG field action;
- `BattleAnim_ClearMonBgTasks()` and the monbg teardown;
- the unified `TcgMessage_Print()` palette → fill/place → print pipeline;
- the H3.13 sprite validation/evolution commit routine.

### 21.5 H3.14 build (2026-12-04)

- `-fsyntax-only` PASS for every touched file; `git diff --check` PASS.
- `make firered -j12`: **EXIT 0**.
- `pokefirered.gba` timestamp verified after the final link:
  **2026-12-04 15:30:32**.
- EWRAM 93.72% (245,692 B / 256 KiB), IWRAM 87.23% (28,584 B / 32 KiB),
  ROM 75.27% (25,256,192 B / 32 MiB). Only the standard linker RWX-segment
  warning remains.

---

## 22. H3.15: animation restoration and MGBA_LOG_ERROR instrumentation

H3.14 fixed the Switch/Retreat/Gust order and that behavior is kept. It did
not fix the rival freeze or the Basic-prompt black row, so H3.15 stops
guessing: the failed symptom patches are removed, the Phase 9C animations are
restored, and the ROM now logs the exact state of both paths at `ERROR` level.

### 22.1 Failed patches removed

- `TcgFillMessageWindow()` and its two call sites were removed; the window is
  left exactly as `InitWindows()`/`LoadBattleTextboxAndBackground()` create it
  so the instrumentation can show what the intro actually exposes.
- The H3.13 `TcgIntro_PreparePromptWindow()` state was already removed in
  H3.14 and stays removed.
- H3.14 message-queue changes were reverted: `TcgMessage_Copy()` only strips a
  trailing page wait, `TcgMessage_Show()` prints immediately, and
  `Task_TcgMessage` has no extra printer timeout.
- The H3.14 `BLDCNT`/`BLDALPHA` reset, the H3.13 all-battler
  `TcgTableAnimationActive()` loop, the `TcgAnim_IsBusy()` checks in the
  rival/player step waits, and the `animFromTableActive` mass clear were
  removed.
- `TcgAnim_IsBusy()` itself remains for the smoke cover and the Energy settle
  owner, where it protects the restored Darkness animation from being settled
  before it runs.

### 22.2 Phase 9C animations restored

The animation tables were compared against `docs/tcg_icons_and_animations.md`
and the pre-H3.13 tree (`9efa87569b`). Only H3.14 had changed them; every
change is now reverted:

- Grass Energy: `B_ANIM_INGRAIN_HEAL`;
- Darkness Energy: `B_ANIM_SMOKEBALL_ESCAPE`;
- Power 37 (Damage Swap): `B_ANIM_INGRAIN_HEAL`;
- Power 52 (Helping Hand): `B_ANIM_INGRAIN_HEAL`;
- Full Heal: `B_ANIM_INGRAIN_HEAL`;
- every other Energy, generation, Trainer/Supporter and Pokémon Power
  animation is unchanged from Phase 9C;
- move animations were not modified by H2/H3.5/H3.6/H3.14.

### 22.3 Error-level log instrumentation (historical; removed in H3.18)

> This section documents the temporary H3.15-H3.17 instrumentation only. The
> tags and helpers below were removed in H3.18; the clean build does not emit
> any TCG diagnostic lines.

`include/config/general.h` selects `LOG_HANDLER_MGBA_PRINT`, and `AgbMain()`
calls `MgbaOpen()`. `DebugPrintfLevel(MGBA_LOG_ERROR, ...)` therefore writes
unfiltered ERROR lines to the mGBA log viewer. The instrumentation is placed
at the suspected ownership boundaries, not inside tight per-pixel loops.

**Intro / black row (`TCGINTRO`, `TCGBG`, `TCGCTRL`, `TCGMSG`)**

- `DoBattleIntro()` logs every `battleIntro` state change and every 60 frames
  while the state is unchanged:
  `state`, `gBattle_BG0_X/Y`, `DISPCNT`, `WIN0H/V`, `WININ/OUT`, `BLDCNT`,
  the BG0 tilemap entry at `B_WIN_MSG`, `gBattleControllerExecFlags` and
  `gBattleMainFunc`.
- `BattleInitBgsAndWindows()` logs the window type, BG0 scroll, the
  `B_WIN_MSG` tilemap entry, its first tile-data word, `BG0CNT`, `DISPCNT`,
  `WININ/OUT` and `BLDCNT`.
- `LoadBattleTextboxAndBackground()` logs the same snapshot before and after
  the textbox reload.
- `BtlController_HandlePrintString()` logs the incoming string id, BG0,
  window registers and exec flags before scrolling, and the same values after
  `TcgMessage_Print()`.
- `TcgMessage_PrepareWindow()`/`TcgMessage_Print()` log the window fill, the
  BG0 map entry, the first tile-data word, BG0 scroll and printer state.

**Rival turn (`TCGOPP`, `TCGMSG`, `TCGVIS`)**

- `TcgOpponent_LogState()` prints the linear step/state, `actionFinished`,
  `actionSubmitted`, force-pass/stop flags, `TcgAnim_IsBusy()`,
  `gAnimScriptActive`, `TcgTableAnimationActive()`,
  `gBattleControllerExecFlags`, both `gBattlerControllerFuncs` addresses and
  `gBattleMainFunc`; it then calls `TcgMessage_LogState()` for the message
  queue (`count`, `current`, `suspended`, task id, printer, fallback).
- The turn task, field-action task, Trainer task, `SubmitAction()`,
  `OpponentHandleChooseAction()`, `OpponentHandleChooseMove()`,
  `JoinAndFinish()` and the turn watchdog log state changes and every 60
  frames while waiting.
- The TCG animation queue logs every request, launch and wait; the switch
  smoke and Energy settle log their start/end.

Log tags:

- `TCGINTRO tag=1` state change; `tag=2` 60-frame wait; `tag=3` Basic prompt
  just before `PrepareStringBattle()`.
- `TCGBG tag=1` window init; `tag=2/3` textbox reload start/end.
- `TCGCTRL print-begin/string/end`; `TCGMSG prep/print/show/queue/pop/printed/reset/state`.
- `TCGOPP tag=10..22` ChooseAction/turn driver; `30..33` field/Trainer waits;
  `40/41` watchdog; `50` ChooseMove; `16` JoinAndFinish.
- `TCGVIS anim-*`, `energy-*`, `switch-*`.

### 22.4 H3.15 instrumented build (2026-12-04)

- `-fsyntax-only` PASS for every touched file; `git diff --check` PASS.
- `make firered -j12`: **EXIT 0**.
- `pokefirered.gba` timestamp verified after the final link:
  **2026-12-04 16:50:09**.
- EWRAM 93.65% (245,504 B / 256 KiB), IWRAM 87.23% (28,584 B / 32 KiB),
  ROM 75.28% (25,260,096 B / 32 MiB). Only the standard linker RWX-segment
  warning remains.
- The ROM contains the ASCII tags `TCGINTRO`, `TCGOPP`, `TCGMSG` and `TCGVIS`.

### 22.5 mGBA capture procedure (historical; instrumentation removed)

> The clean H3.18 ROM no longer prints `TCGINTRO`/`TCGBG`/`TCGCTRL`/`TCGMSG`/
> `TCGOPP`/`TCGVIS` lines. The procedure below is kept only to explain how the
> H3.15-H3.17 captures were obtained.

1. Open `pokefirered.gba` in mGBA.
2. Open `Tools → View Logs` (or the Logs pane in the Qt frontend).
3. Set the log level filter to include **ERROR** (or “All”).
4. Reproduce the black row before `Choose a Basic PKMN to place in the
   arena.`; copy the last `TCGINTRO`/`TCGBG`/`TCGCTRL`/`TCGMSG` lines.
5. Reproduce the rival freeze after `drew`, `played` or `attached Energy`;
   copy the final `TCGOPP`, `TCGMSG` and `TCGVIS` lines. The last state line
   before the log stops identifies the blocking owner; the 60-frame heartbeat
   confirms whether the main task loop is still running.
6. Send the copied log; no state guessing is needed.

---

## 23. H3.16: first H3.15 log analysis and two evidence-based fixes

The first H3.15 mGBA capture proved the rival-first black row and exposed the
post-watchdog half of the rival freeze.

### 23.1 Black row: the rival-first textbox reload is the trigger

The log around `Choose a Basic PKMN to place in the arena.` contains, in this
exact order:

```text
TCGOPP tag=16 ...                 (JoinAndFinish, opening turn closed)
TCGMSG reset ...
TCGVIS anim-reset ...
TCGBG tag=2 ... map=0090 tile0=ffffffff ...
TCGBG tag=3 ... map=000a tile0=ffffffff ...
TCGINTRO tag=3 state=19 ...       (Basic prompt)
TCGCTRL print-begin b=0 ...
TCGMSG print win=0 ... map=000a
TCGMSG prep win=0 fill=255 map=000a tile0=ffffffff
```

`TCGBG tag=2/3` is emitted by `LoadBattleTextboxAndBackground()`, which was
called from `TcgOpponent_FinishOpeningTurn()` only in the rival-first path. It
rewrites BG0's character data and tilemap, including the `B_WIN_MSG` VRAM
tiles, after the opening turn. The prompt's `TcgMessage_PrepareWindow()` then
queues a fresh `CopyWindowToVram()`, but that DMA lands after the frame where
the message is already exposed. Player-first never calls this reload, which is
why the black row only appeared when the rival went first.

H3.16 removes the blanket `LoadBattleTextboxAndBackground()` call from
`TcgOpponent_FinishOpeningTurn()`. Per-animation restores still happen in
`Task_OpponentTrainerCard` case 5 only when `TcgAnim_ChangesBackground()` says
the Trainer animation actually changed the background. `TcgMessage_Reset()`
and the prompt print own the message window without rewriting BG0.

The H3.15 logs (`TCGBG tag=2/3`) will disappear from the rival-first prompt
sequence in the next capture; if they remain, the reload was reintroduced.

### 23.2 Rival freeze: the watchdog pass was not enough

The second H3.15 log shows the exact stall:

```text
TCGOPP tag=22 task=2 state=2 step=4 ... c0=805d121 c1=8066701
TCGMSG tag=22 count=0 cur=1 susp=1 task=3 printer=1
...
TCGMSG printed win=0
...
TCGOPP tag=41 ...                 (900-frame watchdog fired)
TCGMSG reset count=0 cur=1 task=3 susp=1
TCGVIS anim-reset task=255 count=0 script=0 mask=0
TCGOPP submit pass b=1
```

The watchdog fired, destroyed the Trainer/turn tasks, reset the message and
animation owners and submitted a deterministic pass. The duel still froze
because the aborted Trainer path could leave the player controller on
`BattleControllerDummy` (set before a Trainer table animation) and could leave
a stale controller exec bit. The pass therefore reached the engine but the
player side had no runnable controller for the following turn.

H3.16 recovery changes:

- `OpponentSkipTcgTurn()` always calls `TcgPlayer_ResumeController()` before
  emitting the pass.
- The watchdog recovery restores the player controller and clears the player's
  local exec bit after stopping the turn/field/Trainer tasks.
- `TcgMessage_Queue()` now clamps a corrupted `autoDelay` to
  `TCG_MSG_MAX_WAIT` instead of allowing a negative/huge task delay.
- `Task_TcgMessage()` logs a 60-frame `task-tick` with `state`, `d1/d2/d4`,
  `prev/next` and `isActive`; `Task_OpponentTrainerCard()` logs its own
  `taskId`, case, card, `d6`, message and animation state. The next capture
  will show whether the message task is running, skipped, or waiting in
  case 2 when the Trainer handshake stalls.

### 23.3 H3.16 build (2026-12-04)

- `-fsyntax-only` PASS for every touched file; `git diff --check` PASS.
- `make firered -j12`: **EXIT 0**.
- `pokefirered.gba` timestamp verified after the final link:
  **2026-12-04 17:05:53**.
- EWRAM 93.65% (245,504 B / 256 KiB), IWRAM 87.23% (28,584 B / 32 KiB),
  ROM 75.28% (25,260,800 B / 32 MiB). Only the standard linker RWX-segment
  warning remains.
- The Phase 9C animation tables remain restored; the H3.15 error tags remain
  in the ROM.

---

## 24. H3.17: the 900-frame watchdog was the freeze

The H3.16 log captured a Trainer step that was not stuck:

```text
TCGOPP trainer-state id=0 state=3 card=385 ... d6=60
TCGMSG task-tick id=4 state=2 d1=42 d2=90 d4=42 prev=0 next=255 active=1
TCGMSG tag=3 ... printer=0
TCGOPP tag=41 ...        (900-frame global watchdog)
TCGMSG reset ...
TCGVIS anim-reset ...
TCGOPP submit pass b=1
```

The message task was in case 2 at frame 42 of its 90-frame reading delay.
`TCGMSG printed win=0` had already happened; the Trainer was waiting for the
normal auto-delay to finish. The **global turn watchdog** counted 900 frames
from the start of the whole turn, including the earlier messages and animation,
and fired in the middle of this valid wait. It destroyed the Trainer/turn
tasks, reset the message/animation owners and emitted a pass even though the
engine was no longer waiting at the ChooseAction boundary. The resulting
desynchronization is what looked like an infinite freeze.

H3.17 removes the global watchdog and its start calls. Liveness now comes from
the existing per-step and per-task bounds:

- `Task_OpponentTrainerCard` gives each message wait 300 frames and each table
  animation wait 180 frames, then resets the offending owner and continues.
- `Task_TcgOpponentFieldAction` gives each message/animation wait its own
  bounded timeout and continues.
- `Task_TcgOpponentTurn` gives each step `TCG_OPPONENT_STEP_WAIT_FRAMES` (600
  frames); on expiry it destroys the field/Trainer task and advances the linear
  step, so it always reaches `TcgOpponent_SubmitAction()`.
- `OpponentSkipTcgTurn()` still restores the player controller before a
  deterministic pass, covering the aborted-owner case found in H3.16.

The `TCGOPP tag=40/41` heartbeat is no longer produced. If a future capture
freezes, the last `TCGMSG task-tick` / `TCGOPP field-wait` / `trainer-wait`
line now identifies the exact bounded wait instead of being overwritten by a
global abort.

### 24.1 H3.17 build (2026-12-04)

- `-fsyntax-only` PASS; `git diff --check` PASS.
- `make firered -j12`: **EXIT 0**.
- `pokefirered.gba` timestamp verified after the final link:
  **2026-12-04 17:13:44**.
- EWRAM 93.65% (245,504 B / 256 KiB), IWRAM 87.23% (28,584 B / 32 KiB),
  ROM 75.28% (25,260,096 B / 32 MiB). Only the standard linker RWX-segment
  warning remains.

---

## 25. H3.18: rival Active reveal no longer clears the CHOOSEACTION handshake

The next capture narrowed the remaining freeze to a single premature
`BtlController_Complete()`:

```text
TCGOPP field-state=1 action=0 card=79 slot=1 msg=1 ...
TCGCTRL complete b=1 exec=2 lr=8069e1b
TCGOPP tag=22 ... exec=0 ...
...
TCGOPP submit attack b=1
TCGCTRL complete b=1 exec=0 lr=80587e5
```

`lr=8069e1b` resolves to `BtlController_Intro_DelayAndEnd+0x23`. The engine had
already issued the opponent's `CHOOSEACTION` command (`exec` bit 1 set), but
the first opponent turn can begin before the rival Active has been revealed.
`TcgOpponent_BeginActiveReveal()` reuses the normal intro send-out, whose final
`Intro_WaitForShinyAnimAndHealthbox()` delay calls `BtlController_Complete()`.
That cleared the still-pending `CHOOSEACTION` bit while the TCG linear task was
still deciding its action. The engine stopped waiting for the rival; the later
`submit attack` found `exec=0` and the turn deadlocked after
`The foe attached Energy.`

H3.18 changes:

- `TcgOpponent_BeginActiveReveal()` marks the reveal with
  `sTcgOpponentRevealActive` before starting the intro send-out.
- `Intro_WaitForShinyAnimAndHealthbox()` routes that reveal to
  `TcgOpponent_RevealDelayAndEnd()` instead of
  `BtlController_Intro_DelayAndEnd()`. The reveal delay still restores
  `gBattlerControllerFuncs[battler]` to `BattleControllerDummy`, but it does
  **not** call `BtlController_Complete()`. The TCG task owns the
  `CHOOSEACTION` response and completes it only from
  `TcgOpponent_SubmitAction()`/`OpponentSkipTcgTurn()`.
- The flag is cleared when the delay is installed, at `TcgOpponent_SubmitAction()`
  and at the `TcgOpponent_JoinAndFinish()` boundary, so it cannot leak into a
  later normal intro.
- Generated Energy now uses `TcgEnergy_GetAnimation(energyType)` (the same
  type-themed table as attachment) instead of a fixed Totem Flare.
  `Task_TcgTurnStartMessage()` waits for `TcgAnim_IsBusy()` /
  `IsBattleAnimScriptIdle()` before opening the next message or menu, so the
  animation is visible before the turn banner can cover it.
- The animation is now driven by the generated-Energy message itself rather
  than by `gBattleTurnCounter != 0`. In a rival-first opening the player's
  first turn already generates Energy while the engine counter is still 0, so
  the old guard printed the message but skipped the animation. The first
  generated Energy therefore animates as well.
- All H3.15-H3.17 diagnostic instrumentation was removed:
  `TcgMessage_LogState()`, `TcgOpponent_LogState()`, `TcgDebugLogIntro()`,
  `TcgDebugLogMsgWindow()`, the `TCGINTRO`/`TCGBG`/`TCGCTRL`/`TCGMSG`/`TCGOPP`/
  `TCGVIS` error lines, the 60-frame task heartbeats and the logging-only task
  data and counters. `BtlController_Complete()` is back to its original
  one-line implementation.

### 25.1 H3.18 clean build (2026-12-04)

- `-fsyntax-only` PASS for every touched file; `git diff --check` PASS.
- `py -3 tools/audit_tcg_data.py`: **PASS**.
- `py -3 tools/validate_all_decks.py`: **PASS** (871 decks).
- `make firered -j12`: **EXIT 0**.
- `pokefirered.gba` timestamp verified after the final link:
  **2026-12-04 17:54:29**.
- EWRAM 93.65% (245,500 B / 256 KiB), IWRAM 87.23% (28,584 B / 32 KiB),
  ROM 75.27% (25,255,328 B / 32 MiB). Only the standard linker RWX-segment
  warning remains.

---

## 26. H3.18b: definitive closure and final cleanup audit

The H3.18/H3.18a ROM was accepted in mGBA on 2026-12-04. The manual pass
confirmed:

- the generated-Energy animation now plays on the player's first turn after a
  rival-first opening;
- the rival completes draw, play, Energy attachment, Trainer and attack turns
  without the `The foe attached Energy.` softlock;
- the rival-first intro has no black textbox row;
- Switch, Retreat and Gust of Wind keep the smoke-first transition and the
  incoming sprite/palette remain clean;
- the Phase 9C themed animations remain intact.

### 26.1 Dead-code and residual-code audit (G2.1 -> H3.18)

The audit covered the complete history from `60f5b0848d` to the current tree.
Only code with no remaining reference or with a provably unreachable branch was
removed. The working intro, message queue, linear rival turn, switch smoke,
Retreat/Gust flow and animation tables were not modified.

Removed as proven dead or redundant:

- `TcgTurn_CanSideAct()`: declared and defined, but never called. The turn
  machine uses `TcgTurn_IsActiveSide()` plus `TcgTurn_IsBusy()`.
- `sTcgOpponentStopTurn` and its two `Task_TcgOpponentTurn` branches: the flag
  was only ever assigned `FALSE`; its only setter was the H3.17 watchdog that
  was removed. The two branches were therefore unreachable.
- The duplicate `Task_TcgOpponentTurn()` forward declaration and the duplicate
  `PlayerHandleChooseAction()` forward declaration.
- `TcgMessage_RestorePalette()`: its four window cases duplicated the palette
  loads already performed by `TcgUi_ClearWindowWithBattleFill()`. The message
  path now has one palette/fill owner.
- The pass-through wrappers `TcgMessage_PrintNow()` and `TcgUi_ClearWindow()`;
  their callers now use `TcgMessage_Print()` and
  `TcgUi_ClearWindowWithBattleFill()` directly.
- The unconditional `LoadBattleTextboxAndBackground()` +
  `FillAroundBattleWindows()` after player and opponent Power animations.
  Those reloads now run only when `TcgAnim_ChangesBackground()` identifies a
  weather/room/form animation that actually replaced the background, matching
  the already-proven Trainer-card path. Heal/stat sparkles no longer force a
  redundant textbox rebuild.

The audit also checked:

- all static variables and helper functions in the TCG/controller files;
- every TCG header prototype against its definition and call sites;
- every TCG state field for at least one live reader;
- local macros and task data for logging-only leftovers;
- duplicate prototypes and one-line wrappers.

No unused TCG state field, macro, static variable or static function remains.
The `-Wall -Werror` build reports only the standard linker RWX-segment warning.

### 26.2 Final clean build (2026-12-04)

- `-fsyntax-only` PASS for every touched file; `git diff --check` PASS.
- `py -3 tools/audit_tcg_data.py`: **PASS**.
- `py -3 tools/validate_all_decks.py`: **PASS** (871 decks).
- `make firered -j12`: **EXIT 0**.
- `pokefirered.gba` timestamp verified after the final link:
  **2026-12-04 19:19:59**.
- EWRAM 93.65% (245,500 B / 256 KiB), IWRAM 87.23% (28,584 B / 32 KiB),
  ROM 75.27% (25,255,296 B / 32 MiB). Only the standard linker RWX-segment
  warning remains.
- No `TCGINTRO`, `TCGBG`, `TCGCTRL`, `TCGMSG`, `TCGOPP` or `TCGVIS` string is
  present in the ROM.

---

## 27. H3.19: TCG move-pipeline root fix (status/damage and coin order)

Two reports shared one root cause: card attacks were still selecting vanilla
battle scripts from their shared move IDs, and TCG status riders were applied a
second time by those scripts.

### 27.1 String Shot / Bind / Stun Spore softlock

`GetMoveBattleScript()` selected the script from
`gBattleMoveEffects[GetMoveEffect(move)]`. Several TCG effect aliases point at
vanilla effects whose scripts are not `BattleScript_EffectHit`:

- `EFFECT_TCG_INFLICT_SLEEP` -> `EFFECT_DARK_VOID` ->
  `BattleScript_EffectNonVolatileStatus`
- `EFFECT_TCG_INFLICT_PARALYSIS` -> `EFFECT_TAR_SHOT` ->
  `BattleScript_EffectStatChange`
- `EFFECT_TCG_INFLICT_POISON` -> `EFFECT_CORROSIVE_GAS` ->
  `BattleScript_EffectCorrosiveGas`
- `EFFECT_TCG_INFLICT_CONFUSION` -> `EFFECT_CONFUSE` ->
  `BattleScript_EffectConfuse`

String Shot, Bind and Stun Spore are TCG card attacks: they deal card damage
and then resolve a TCG Special Condition. The TCG damage was calculated and
animated, but the engine then entered the vanilla stat-change/status/trap
script. That script expected the vanilla move state, attempted to re-apply the
condition and left the turn waiting on a transition the TCG pipeline never
created.

The fix is script selection, not animation replacement:

- `TcgMove_IsCardMove()` identifies whether the active move belongs to the
  battler's card data.
- `TcgMove_GetBattleScript()` returns `BattleScript_EffectHit` for every TCG
  card move. Card damage and effects are owned by the TCG effect switch; a
  shared vanilla move ID can no longer select a vanilla status, stat-change,
  trap or secondary-effect script.
- `Cmd_setadditionaleffects()` skips vanilla additional effects for card moves.
  This blocks a second paralysis/sleep/poison/confusion/burn application from
  the shared `moves_info.h` entry.
- `GetMoveAnimationScript()` and every animation table are untouched. String
  Shot, Bind, Stun Spore and all other moves keep their existing animations.

All call sites that previously used `GetMoveBattleScript()` now use
`TcgMove_GetBattleScript()` with the actual attacker, including called moves,
Magic Bounce/Coat and the multi-target move-end paths.

### 27.2 Sing: coin order and duplicate sleep

The previous pipeline applied TCG status riders inside
`ApplyModifiersAfterDmgRoll()`, during damage calculation and before the move
animation. The vanilla `EFFECT_DARK_VOID` script then ran `trynonvolatilestatus`
and `setnonvolatilestatus` as well. That produced the observed sequence:

1. TCG sleep message
2. vanilla "already asleep" message
3. the queued coin-flip message

H3.19 separates the two phases:

- Damage-only effects still run in `ApplyModifiersAfterDmgRoll()`.
- Poison, Sleep, Paralysis, Confusion and Burn now run from the new
  `CANCELER_TCG_POST_ANIMATION` canceler, after `CANCELER_MOVE_ANIMATION` and
  before the hit/HP update.
- `TcgMove_ApplyPostAnimationEffect()` resolves the card's coin requirement
  through `TcgCoinFlip()` first, then applies the condition exactly once. If the
  target already has the condition, no second message is printed.
- `TcgCoinFlip()` is the single Heads/Tails source and queues the message on
  `B_WIN_MSG`. The same helper is used for status riders, recoil, damage-bonus
  coins and the blind-target check, so the coin is always queued before the
  result it modifies.

The order is now:

```text
{Lapras} used Sing!
(move animation)
Coin flip: HEADS!
{Pidgey} fell asleep!
```

If tails, the coin message is queued and no condition is applied.

### 27.3 394-move audit

The card database was scanned across both move slots. Every card move effect is
either `EFFECT_HIT` or one of the `EFFECT_TCG_*` effects; no card move depends on
a vanilla status/stat-change/trap script. Therefore the generic
`BattleScript_EffectHit` override covers all 394 moves and all 463 cards,
including Poison/Sleep/Paralysis/Confusion/Burn riders, coin damage bonuses,
self-damage coins, multi-coin attacks and the existing Trainer/Power checks.
The animation pipeline was not changed.

### 27.4 H3.19 build (2026-12-04)

- `-fsyntax-only` PASS for every touched file; `git diff --check` PASS.
- `py -3 tools/audit_tcg_data.py`: **PASS**.
- `py -3 tools/validate_all_decks.py`: **PASS** (871 decks).
- `make firered -j12`: **EXIT 0**.
- `pokefirered.gba` timestamp verified after the final link:
  **2026-12-04 19:44:25**.
- EWRAM 93.65% (245,504 B / 256 KiB), IWRAM 87.23% (28,584 B / 32 KiB),
  ROM 75.26% (25,254,368 B / 32 MiB). Only the standard linker RWX-segment
  warning remains.

---

## 28. H3.20: five Special Conditions audited end to end

H3.19 fixed the script/coin pipeline, but Stun Spore could still print the
paralysis message without a PAR icon or a blocked rival attack. The audit found
that TCG status writes were split across direct `gBattleMons` assignments,
direct party writes and direct healthbox updates. Some paths missed one of the
three stores, and the Burn checkup coin was both silent and inverted.

### 28.1 One status owner

Added to `tcg.c` / `tcg.h`:

- `TcgStatus_Set()` writes `gBattleMons[battler].status1`, syncs
  `gParties[trainer][slot]` through `SetMonData(MON_DATA_STATUS)` and refreshes
  the healthbox status icon.
- `TcgStatus_Clear()` / `TcgStatus_ClearAll()` clear the battle/party status,
  clear confusion when requested, and refresh the icon.
- `TcgStatus_SyncFromParty()` restores the battle status from the party before
  a turn and at checkup, so a menu/field rebuild cannot silently drop a
  condition.
- `TcgStatus_SetConfusion()` is the single confusion rider.
- `TcgStatus_Reset()` clears the diagnostic paralysis-turn marker at battle
  start.

All application paths now use these helpers:

- card moves: Poison/Sleep/Paralysis/Confusion/Burn through
  `TcgMove_ApplyPostAnimationEffect()`;
- Trainer cards: Sleep!, Imakuni?, Full Heal and bench healing;
- Pokémon Powers: Pollen Stench, Poison Mist, Quickfreeze, Long-Distance
  Hypnosis, Solar Power, Helping Hand;
- Poison Fluid (Koffing/Weezing);
- switch, retreat, forced switch, evolution and devolution.

The healthbox icon reads the party status, so the party sync and the direct
`HEALTHBOX_STATUS_ICON` refresh are both required. The previous move path wrote
only the battle/party copy or missed the icon update, which is why the message
could appear without PAR.

### 28.2 Checkup rules

- **Sleep:** one `TcgCoinFlip()` at the end of each turn. Heads clears Sleep and
  refreshes the icon; tails keeps it.
- **Burn:** the burn damage handler deals 20 HP first. A new
  `ENDTURN_TCG_BURN_CURE` handler runs after the damage script, flips one coin,
  and clears Burn only on heads. This fixes the old silent/inverted
  `Random() & 1` cure.
- **Paralysis:** blocks attacks and retreat for the owner's next turn, then
  `RunPokemonCheckup()` clears it at the end of that owner turn. A per-battler
  marker prevents an immediate same-turn cure and still gives a full owner turn
  when the condition was applied during the owner's own turn. The icon is
  refreshed on clear.
- **Confusion:** `CancelerConfused()` flips on each attack; tails fails the
  attack without recoil and ends the action. It does not cure on checkup. It is
  cleared on switch, retreat, forced switch, evolution and devolution.
- **Poison:** flat 10 HP at checkup, no coin and no automatic cure. It is
  cleared only by switching, retreating or evolving.

The opponent AI retreat selector now refuses to retreat while the Active is
Asleep or Paralyzed, matching the player-side retreat check. Confusion alone
does not block retreat.

### 28.3 H3.20 build (2026-12-04)

- `-fsyntax-only` PASS for every touched file; `git diff --check` PASS.
- `py -3 tools/audit_tcg_data.py`: **PASS**.
- `py -3 tools/validate_all_decks.py`: **PASS** (871 decks).
- `make firered -j12`: **EXIT 0**.
- `pokefirered.gba` timestamp verified after the final link:
  **2026-12-04 20:18:06**.
- EWRAM 93.65% (245,508 B / 256 KiB), IWRAM 87.23% (28,584 B / 32 KiB),
  ROM 75.27% (25,255,392 B / 32 MiB). Only the standard linker RWX-segment
  warning remains.
- No move animation was changed; the fix is limited to status storage,
  healthbox refresh and checkup scripts.

---

## 29. H3.21: zone/state transitions and core rules

H3.21 audited every rule that depends on where a Pokémon is and how it got
there: moving to the Bench, forced switching, promotion after a KO, evolution
and devolution. The same matrix was checked for the player and the AI. The
reference behavior comes from `poketcg/src/home/duel.asm`,
`poketcg/src/home/substatus.asm`, `poketcg/src/engine/duel/core.asm` and the
second-generation equivalents in `poketcg2-en/src/`.

### 29.1 Bench versus evolution matrix

| Property | Move to Bench (retreat, Switch, Gust, Whirlwind, promotion) | Evolution (hand, Breeder, devolution opposite) |
|:--|:--|:--|
| **Accumulated damage** | Preserved by swapping the whole `struct Pokemon`. | Preserved: `damage = oldMaxHp - oldHp`, then `newHp = newMaxHp - damage` (clamped to 0). |
| **Special Conditions** | Cleared on the outgoing and incoming Pokémon; icons refreshed. | Cleared through `MON_DATA_STATUS` + healthbox refresh. |
| **Attack/card residuals** | Now cleared by `TcgClearBattlerEffects()`: Disable Move/timer, Sandslash blind, Defender and PlusPower. | Same helper runs after the evolution/devolution visual refresh. |
| **Energy** | All Energy moves with the card. Only a manual retreat pays its retreat cost; Switch/forced switches pay nothing. | Every attached Energy stays in the slot; evolution never touches the Energy arrays. |
| **Execution restrictions** | Manual retreat is refused while Asleep/Paralyzed or while the opposing Active has Guard. Switch/forced switch effects bypass those restrictions. | No evolution on either player's first turn, on the placement turn, or twice on the same Pokémon in one turn. Aerodactyl's Prehistoric Power blocks both sides. |

The matrix was already correct for damage, Special Conditions, Energy
preservation and the turn restrictions. The leaks were in the residual effects
and in per-card bookkeeping; they are listed below.

### 29.2 Decomp rules already covered

These behaviors were verified as already implemented:

- `SwapArenaWithBenchPokemon` clears status/substatuses before swapping and
  keeps the whole card, damage and attached Energy together.
- `EvolvePokemonCard` keeps accumulated damage, resets the old card flags and
  clears the arena status after a successful evolution.
- `PutHandPokemonCardInPlayArea` refuses a fourth field Pokémon; the project's
  active + three Bench slots match the TCG Pocket limit.
- `ReplaceKnockedOutPokemon` reports a loss when the Bench is empty; the
  project's `TcgResolveFaintSlot()` already had the Bench Out path.
- `CountKnockedOutPokemon` skips Trainer-type Clefairy Doll and Mysterious
  Fossil when counting prizes.
- Status conditions are not inherited by a replacement Active, and the
  automatic evolution restrictions are side-indexed for the AI as well.
- The 20-card deck builder already enforces two copies per card ID and per
  species, and every draw/search path is bounded by the 10-card hand.
- Empty-deck draws do nothing (no deck-out loss), which is the TCG Pocket rule.
- Attack recoil, Poison/Burn checkup damage and Final Beam all converge on the
  same idempotent faint resolver, so a double KO cannot award a slot twice.

### 29.3 Structural leaks corrected

**Residual effects survived switching, promotion and evolution.** Switch and
promotion only called `TcgStatus_ClearAll()`. Disable Move, the Sandslash blind
flag, Defender and PlusPower lived in separate stores and stayed on the battler.
`TcgClearBattlerEffects()` now clears all of them together and resets the
per-battler paralysis bookkeeping. It is used by:

- `TcgField_CompleteSwitch()` (manual retreat, Switch, Gust, Whirlwind, Vine
  Pull, Step In and every direct Active change);
- `TcgPromoteBenchToActive()` (KO promotion for player and AI);
- `TcgBattlerVisual_Refresh()` for evolution and devolution;
- `TcgReturnSlotToHand()` through the same switch-completion path.

**Disable Move expired at the wrong point.** It is now cleared at the end of the
affected side's turn in `RunPokemonCheckup()`, after that side had its full next
turn, and immediately on switch/evolution. This matches the card text and the
decomp's temporary-duelvar cleanup, without the old double-decrement window.

**Per-Pokémon Power usage did not follow the card.** `SwapSlotEnergies()` now
swaps `powerUsedThisTurn` with the other per-slot markers. A new placement
clears the slot's evolved/power markers, evolution and devolution reset the
Power flag, and returning the Active to hand transfers the incoming Bench
card's flag instead of inheriting the outgoing one. The same pass fixed Scoop Up
of the Active, which manually moved Energy, stacks and turn markers but not the
Power flag.

**Revive, Pokémon Flute and Summon Minions bypassed placement bookkeeping.**
They created a Pokémon but did not mark it as placed this turn, did not clear a
stale Energy slot, did not synchronise `struct TcgFieldSlot`, and did not
refresh Bench healthboxes. A revived/fluted Basic could therefore evolve on the
same turn, and the field/UI could keep the previous card. All three now clear
the slot, set the card stack, call `MarkMonPlaced()`, sync the field slot and
refresh the Bench UI. The same fix was applied to both sides.

**Pokémon Breeder could evolve special trainer cards.** Mysterious Fossil and
Clefairy Doll are stored internally with a placeholder species because their
card data has `SPECIES_NONE`. Breeder read `MON_DATA_SPECIES` directly, so a
Mysterious Fossil could be treated as a Bulbasaur line and evolved into an
unrelated Stage 2. Breeder now validates the actual card data
(`CARD_TYPE_POKEMON_BASIC` and a real `species`) before searching for the Stage
1/Stage 2 line. The AI and player paths both use this check.

**Mysterious Fossil awarded a prize.** `TcgDiscardFaintedSlot()` skipped prizes
for Clefairy Doll only. Both special trainer cards now award 0 prize points, as
in `CountKnockedOutPokemon`.

**Bench Out could be downgraded to a draw by prize completion.** The old code
set LOST/WON immediately when a side had no Bench, then ORed the prize result.
A simultaneous KO could therefore produce `LOST | WON` (draw) even though one
side had no Pokémon left. The faint pass now resolves every slot first, then
applies this priority:

1. both sides have no living Pokémon -> draw;
2. only one side has no living Pokémon -> that side loses;
3. otherwise, compare both prize totals (both complete -> draw).

A local draw also printed the trainer-victory text because the stock script only
special-cased the Battle Dome. `BattleScript_TcgBattleDrew` now prints
`The battle ended in a draw!` for non-Dome local draws, so a double KO or
simultaneous prize completion is not reported as a loss.

**The AI ignored Snorlax Guard.** The player's manual retreat checked Guard, but
the AI retreat selector and executor did not. A shared
`CanSideRetreatThisTurn(side)` now owns the once-per-turn flag, the Guard check,
and the living-Bench check for both sides. Sleep/Paralysis and Energy are still
checked separately because they are not "retreat has already happened" state.

**Retreat exit triggers were asymmetric.** Sinkhole lived only in the vanilla
switch command and Vine Pull only in the AI retreat path, so a player retreat
could skip both and an AI retreat could skip Sinkhole. A shared
`TcgHandleManualRetreatTriggers(side, retreatedSlot)` now runs after every
manual retreat for both sides. It applies Sinkhole's tails damage to the
retreated Bench card (Power damage, so Go Underground does not block it), then
resolves Vine Pull from the retreated card's new Bench slot. Both triggers are
suppressed by Goop Gas/Toxic Gas where the Power would be nullified.

**Goop Gas and Toxic Gas only blocked manual Powers.** The passive Power helpers
(`TcgSideActiveHasPower()`, `TcgSideHasPowerOnField()`) and the on-play trigger
path did not consult the global Goop Gas flag or Muk's Toxic Gas. Passives such
as Guard, Prehistoric Power, Hay Fever, Sticky Goo, Retreat Aid, Dark Wave and
Darkness Veil could therefore keep working. Both helpers and
`TcgTriggerOnPlayPower()` now return false while either nullifier is active.
Toxic Gas also stops while Muk is Asleep, Confused or Paralyzed, matching the
card text. A fainted Active no longer keeps a passive Power running while its
replacement is pending.

**Card destinations could lose the moved card.** Scoop Up/Super Scoop Up,
Devolution Spray and Mr. Fuji removed the field/deck card before confirming
that the hand or deck had room. With a full hand/deck the Pokémon (or the
evolution card) could vanish. The preflight now refuses these cards when the
destination is full, and the execution paths re-check before removing anything.
The player and AI paths are both covered.

**Evolution KO could rebuild the Active from an empty slot.** When an evolution
pushed damage above the new maximum, `TcgField_Evolve()` resolved the faint and
then refreshed the Active sprite from a possibly cleared `party[0]`. The refresh
is now skipped for an empty slot; the promotion/faint flow owns the replacement
visual.

### 29.4 H3.21 build (2026-12-04)

- `-fsyntax-only` PASS for every touched file; `git diff --check` PASS.
- `py -3 tools/audit_tcg_data.py`: **PASS**.
- `py -3 tools/validate_all_decks.py`: **PASS** (871 decks).
- `make firered -j12`: **EXIT 0**.
- `pokefirered.gba` timestamp verified after the final link:
  **2026-12-04 22:48:45**.
- EWRAM 93.65% (245,508 B / 256 KiB), IWRAM 87.23% (28,584 B / 32 KiB),
  ROM 75.27% (25,257,152 B / 32 MiB). Only the standard linker RWX-segment
  warning remains.
- ROM SHA-256: `DEF5076DD1D29D2B859FFFC2A8DEAA6DD5BE903130E165F6F0BC0CF48CAD0B46`.
- No move animation, animation table or animation script was changed.

---

## 30. H3.22: UI recovery, wild battles, PC boxes and Trainer mapping

H3.22 addresses the issues found during the first post-H3.21 mGBA pass. The
changes are limited to UI recovery, wild-battle flow, storage navigation,
Pokémon Center healing and the Trainer-card item mapping; the duel rules fixed
in H3.21 remain unchanged.

### 30.1 Healthbox recovery after Trainer Items

Opening the Bag, PC or hand tears the battle screen down with
`CloseMainBattleScreen()`. The return path rebuilt the battler sprites and
healthbox attributes but never called `SetHealthboxSpriteVisible()`. The
Active healthbox therefore stayed hidden after Potion or any other Trainer
Item, and `UpdateTcgBenchHealthboxes()` also kept the Bench hidden because its
visibility is gated on the Active box.

Both field-refresh paths now restore visibility explicitly:

- `TcgPlayer_RefreshFieldGraphics()` calls
  `SetHealthboxSpriteVisible()` for every living battler whose side is already
  revealed. The opponent is skipped while the player-first trainer intro has
  not sent it out, so the H3.18 reveal timing is preserved.
- `TcgOpponent_RefreshField()` performs the same restore after AI Trainer/Power
  effects.
- `TcgFlow_ReturnToMainMenu()` repeats the restore on every menu, target and
  cancel path before rebuilding the action menu.
- `UpdateTcgBenchHealthboxes()` then sees a visible Active box and restores the
  Bench frame, icons and HP labels.

The fix covers every Item/Trainer/Power path that uses the shared refresh
functions, not only Potion.

### 30.2 Prize targets rechecked

The prize targets are:

- **Trainer:** player `N` (the number of Pokémon on that trainer's vanilla
  team); opponent `max(3, N)`. A 2-Pokémon trainer therefore needs 3 prize
  points, while a 6-Pokémon trainer needs 6.
- **Wild:** player 1 (KO the wild Pokémon); opponent 3.
- **Bench Out:** a side with no living Pokémon loses immediately; a
  simultaneous double Bench Out is a draw, and Bench Out still takes priority
  over prize completion in the same faint pass.

The wild path remains 1/3. `InitTcgBattleState()` sets the trainer opponent
target to `max(3, N)`, matching the compliance audit and the intended
asymmetric rule.

### 30.3 Wild controls and rival-bench shortcuts

The custom wild `L` (Bag) and `R` (Run) shortcuts in
`HandleInputChooseAction()` were removed, restoring the vanilla button
behavior.

Wild battles now render two selectable shortcut icons in the **rival bench**
area, which is otherwise empty because a wild Pokémon has no bench:

- slot 1: Berry Pouch (`ITEM_BERRY_POUCH`), opens the Bag on
  `POCKET_POKE_BALLS`;
- slot 2: Escape Rope (`ITEM_ESCAPE_ROPE`), emits `B_ACTION_RUN`.

The two virtual slots are shifted right by 15 pixels in
`TcgBenchUi_GetSlotLayout()` so they are centred within the three-slot rival
bench frame. Navigation follows the existing bench rules: select the rival
Active, press Left to enter the shortcut row (Escape Rope), then Left again for
Berry Pouch; Left is clamped at Berry Pouch and does nothing, while Right walks
back to the rival Active. A uses the selected shortcut. The two item-icon
sprites are nudged +6 px right and +8 px down inside the frame; the selection
arrows keep the original slot anchors. `TcgPlayer_UseWildShortcut()` performs the same bag/run handoff as the
old shortcuts but from the field selector, without opening the menu again.
`UpdateTcgBenchHealthboxes()` owns creation, positioning and teardown of the
two item-icon sprites.

### 30.4 Wild encounter confirmation

A new intro state runs only for TCG wild battles, after
`You encountered a wild <POKÉMON>!`:

- `BATTLE_INTRO_STATE_TCG_WILD_CONFIRM` builds
  `Do you want to battle wild <name>?` and shows the normal Yes/No box.
- `BATTLE_INTRO_STATE_WAIT_FOR_TCG_WILD_CONFIRM` handles D-Pad/A/B.
- **Yes** continues with the normal TCG draw/placement intro.
- **No** sets `B_OUTCOME_RAN` and hands control to the normal
  `HandleEndTurn_RanFromBattle()` path, which prints `You got away safely!`
  and exits the battle. No card, hand, deck or turn state is spent.

### 30.5 Independent PC box indices

`TcgBattleState` now stores `pcDefaultBox` and `pcCustomBox`. Entering the
Default Decks view restores the Default box, entering Custom Decks restores the
Custom box, and `CB2_ExitPokeStorage()` writes the current storage box back to
the matching field. Changing boxes in one section no longer moves the other
section's cursor.

### 30.6 Nurse Joy and the six Poké Balls

The TCG mode has no conventional RPG party in the player slots, so
`CalculatePlayerPartyCount()` can return zero. `FldEff_PokecenterHeal()` passed
that zero to the Poké Ball placement animation, which overran the six-entry
coordinate table and failed. A zero count is now treated as six balls for the
machine animation, and the Hall of Fame machine uses the same guard. The
actual party/deck data is not modified by the animation.

### 30.7 Trainer-card item mapping

The field items `Repel`, `Super Repel`, `Max Repel` and `Escape Rope` are
restored to their vanilla names, descriptions, pockets, icons and field-use
functions. The four Trainer cards that occupied their IDs were remapped to
unique, non-field, non-key items:

| Trainer card | Old item | New item |
|:--|:--|:--|
| Switch | `ITEM_ESCAPE_ROPE` | `ITEM_EJECT_BUTTON` |
| Gust of Wind | `ITEM_EJECT_BUTTON` | `ITEM_FLOAT_STONE` |
| Energy Removal | `ITEM_REPEL` | `ITEM_ENERGY_ROOT` |
| Super Energy Removal | `ITEM_SUPER_REPEL` | `ITEM_ENERGY_POWDER` |

Energy Root and Energy Powder are not field-use items. They are ordinary
healing items sold in the Lavaridge herb shop and exchanged for Berry Powder in
Cerulean City and Slateport City. Those IDs are reused deliberately: the bag's
existing item-to-card conversion turns those counters into card vendors, while
the Repel family and Escape Rope remain fully vanilla.

Normal items remain valid card mappings even when a shop, NPC or item ball also
uses them; more than half of the 48 cards already map to items sold or given in
the overworld (Potion, Super Potion, Revive, Full Heal, Full Restore, Rare
Candy, Awakening, X Attack, X Defense, Ether and others). The only category
excluded from card mappings is items with a real field-use function: Repel,
Super Repel, Max Repel and Escape Rope, which were restored to vanilla.

The previous Professor Oak/Pokémon Trader name swap was fixed by swapping
their item assignments. Challenge!, Sleep!, Pokémon Breeder, The Boss's Way and
Nightly Garbage Run now have item entries whose names and descriptions match
their cards. Every one of the 48 Trainer cards keeps a unique item ID and a
unique icon; none uses a Poké Ball, FRLG key-item pocket or an overworld field
item. All TCG item entries are `ITEM_USE_BAG_MENU` with
`ItemUseOutOfBattle_CannotUse`, so they cannot accidentally run a vanilla field
effect.

The complete mapping is:

| Card ID | Card | Item ID | Icon |
|:--|:--|:--|:--|
| 382 | Super Potion | `ITEM_SUPER_POTION` | `gItemIcon_LargePotion` |
| 383 | Imakuni? | `ITEM_FOCUS_BAND` | `gItemIcon_FocusBand` |
| 384 | Energy Removal | `ITEM_ENERGY_ROOT` | `gItemIcon_EnergyRoot` |
| 385 | Professor Oak | `ITEM_LINKING_CORD` | `gItemIcon_LinkingCord` |
| 386 | Fossil Excavation | `ITEM_CLAW_FOSSIL` | `gItemIcon_ClawFossil` |
| 387 | Potion | `ITEM_POTION` | `gItemIcon_Potion` |
| 388 | Gambler | `ITEM_LUCKY_EGG` | `gItemIcon_LuckyEgg` |
| 389 | Revive | `ITEM_REVIVE` | `gItemIcon_Revive` |
| 390 | Max Revive | `ITEM_MAX_REVIVE` | `gItemIcon_MaxRevive` |
| 391 | Super Scoop Up | `ITEM_AIR_BALLOON` | `gItemIcon_AirBalloon` |
| 392 | Devolution Spray | `ITEM_EVERSTONE` | `gItemIcon_Everstone` |
| 393 | Item Finder | `ITEM_SCOPE_LENS` | `gItemIcon_ScopeLens` |
| 394 | Challenge! | `ITEM_BLACK_BELT` | `gItemIcon_BlackBelt` |
| 395 | Super Energy Rem. | `ITEM_ENERGY_POWDER` | `gItemIcon_Powder` |
| 396 | Moon Stone | `ITEM_MOON_STONE` | `gItemIcon_MoonStone` |
| 397 | Defender | `ITEM_X_DEFENSE` | `gItemIcon_Protector` |
| 398 | Gust of Wind | `ITEM_FLOAT_STONE` | `gItemIcon_FloatStone` |
| 400 | Full Heal | `ITEM_FULL_HEAL` | `gItemIcon_FullHeal` |
| 401 | Imposter Revenge | `ITEM_SMOKE_BALL` | `gItemIcon_SmokeBall` |
| 402 | Imposter Prof Oak | `ITEM_ODD_INCENSE` | `gItemIcon_OddIncense` |
| 403 | Sleep! | `ITEM_AWAKENING` | `gItemIcon_StatusHeal` |
| 404 | Computer Error | `ITEM_RED_CARD` | `gItemIcon_RedCard` |
| 405 | Computer Search | `ITEM_UPGRADE` | `gItemIcon_Upgrade` |
| 406 | Digger | `ITEM_SOFT_SAND` | `gItemIcon_Sand` |
| 408 | Mr. Fuji | `ITEM_SACRED_ASH` | `gItemIcon_DittoPowder` |
| 409 | PlusPower | `ITEM_X_ATTACK` | `gItemIcon_BattleStatItem` |
| 410 | Switch | `ITEM_EJECT_BUTTON` | `gItemIcon_EjectButton` |
| 411 | Scoop Up | `ITEM_EJECT_PACK` | `gItemIcon_EjectPack` |
| 412 | Pokémon Trader | `ITEM_CLEANSE_TAG` | `gItemIcon_CleanseTag` |
| 413 | Pokémon Retransfer | `ITEM_METAL_COAT` | `gItemIcon_MetalCoat` |
| 414 | Pokédex | `ITEM_DEEP_SEA_TOOTH` | `gItemIcon_DeepSeaTooth` |
| 415 | Pokémon Center | `ITEM_FULL_RESTORE` | `gItemIcon_MoomooMilk` |
| 416 | Pokémon Breeder | `ITEM_RARE_CANDY` | `gItemIcon_RareCandy` |
| 417 | Pokémon Flute | `ITEM_BLUE_FLUTE` | `gItemIcon_Flute` |
| 418 | The Boss's Way | `ITEM_DARK_MEMORY` | `gItemIcon_DarkMemory` |
| 419 | Goop Gas Attack | `ITEM_TOXIC_ORB` | `gItemIcon_ToxicOrb` |
| 420 | Bill | `ITEM_EXP_SHARE` | `gItemIcon_ExpShare` |
| 421 | Bill's Teleporter | `ITEM_AMULET_COIN` | `gItemIcon_AmuletCoin` |
| 422 | Bill's PC | `ITEM_DUBIOUS_DISC` | `gItemIcon_DubiousDisc` |
| 423 | Master Receiver | `ITEM_DEEP_SEA_SCALE` | `gItemIcon_DeepSeaScale` |
| 424 | Lass | `ITEM_DESTINY_KNOT` | `gItemIcon_DestinyKnot` |
| 425 | Maintenance | `ITEM_LEFTOVERS` | `gItemIcon_Leftovers` |
| 426 | Poké Receiver | `ITEM_LIGHT_BALL` | `gItemIcon_LightBall` |
| 427 | Nightly Garbage Run | `ITEM_RELIC_VASE` | `gItemIcon_RelicVase` |
| 428 | Recycle | `ITEM_ETHER` | `gItemIcon_Ether` |
| 429 | Rocket Sneak Atk | `ITEM_BLACK_GLASSES` | `gItemIcon_BlackGlasses` |
| 430 | Team Rocket! | `ITEM_RAZOR_CLAW` | `gItemIcon_RazorClaw` |
| 431 | The Rocket's Trap | `ITEM_IRON_BALL` | `gItemIcon_IronBall` |

### 30.8 Shop card numbers

`BuyMenuSetListEntry()` now appends the printed card code to every Trainer
card sold through its mapped item: for example, `Potion NoB53`. The code is
`No` + set letter + two-digit set number. The existing list-menu font-fit
logic (`textNarrowWidth`) shrinks the narrow font when necessary, so the name
does not overlap the right-aligned price. The item-name buffer was enlarged for
the suffix; vanilla items and non-card shop goods are unchanged.

### 30.9 H3.22 build (2026-12-05)

- The full `make firered -j12` build compiled every touched translation unit;
  `git diff --check` PASS.
- `py -3 tools/audit_tcg_data.py`: **PASS**.
- `py -3 tools/validate_all_decks.py`: **PASS** (871 decks).
- `make firered -j12`: **EXIT 0**.
- `pokefirered.gba` timestamp verified after the final link:
  **2026-12-05 00:39:30**.
- EWRAM 93.68% (245,580 B / 256 KiB), IWRAM 87.23% (28,584 B / 32 KiB),
  ROM 75.28% (25,259,168 B / 32 MiB). Only the standard linker RWX-segment
  warning remains.
- ROM SHA-256: `CF97DC9C4722584CB9B5E74A2A40031D55C89785E12191CECB7CB3E20293FB80`.
- No move animation, animation table or animation script was changed.

---

## 31. H3.23: bench action menu and Move Info descriptions

H3.23 fixes two battle UI/flow regressions found in the post-H3.22 mGBA pass.
Duel rules, the H3.22b `max(3, N)` prize rule, deck data, Trainer-card
mappings and move animations are unchanged.

### 31.1 Bench action menu

Bench Pokémon previously used a separate `POWER` menu and a pre-check that
refused to open the move selector whenever the Power was not currently usable.
The Bench action menu now uses the same four options as the Active:

- `FIGHT`, `ENERGY`, `SUMMARY`, `DONE`.
- `FIGHT` always opens the same four-slot selector used by the Active. The
  selector shares the move-name, cost/type, cursor and Move Info presentation.
- Inside the selector only the Power slot can be enabled. A usable Power is
  white; every attack, Retreat and a Power that fails its conditions, energy,
  turn, status or Toxic Gas checks uses the same gray disabled style as an
  Active attack without enough Energy.
- Pressing A on a disabled attack shows
  `This move can't be used from the Bench!` and keeps the selector open.
  A disabled Power keeps its specific block message (already used, status,
  Toxic Gas, passive, and so on) and also keeps the selector open.
- A successful Power owns its normal resolution. Immediate Powers return to
  the action menu; animated Powers keep the animation controller and return
  through the existing task path. The temporary bench selector state is
  cleared in both cases.

### 31.2 Move Info description mapping

`MoveSelectionDisplayMoveDescription()` used cursor-index tests instead of the
card's actual move layout. For a card without a Power, slot 1 matched
`slot == 1 && pokemonPowerId == 0` and displayed move 1's description and
damage, so the second attack repeated the first. For a card with a Power,
slot 1 fell into the move-2 branch even though it is move 1, which often
produced the generic move description instead of the card text.

The description now resolves the same `TcgCardInfo` used by the move-name list
and maps the cursor to the card layout:

- Power in slot 0, move 1 in slot 1, move 2 in slot 2 and Retreat in slot 3
  when the card has a Power.
- Move 1 in slot 0, move 2 in slot 1 and Retreat in slot 3 when it does not.
- A move-ID fallback covers projected move lists, such as Puppet Master, that
  do not follow that layout.
- The bench selector uses the same function, so its Move Info panel also
  resolves every bench slot correctly.

This covers cards with one or two attacks, a Power plus one or two attacks,
and Retreat. The data audit confirms that no card gives its two attack slots
the same move ID.

### 31.3 H3.23 build (2026-12-05)

- Full `make firered -j12` build PASS; `git diff --check` PASS.
- `py -3 tools/audit_tcg_data.py`: **PASS**.
- `py -3 tools/validate_all_decks.py`: **PASS** (871 decks).
- `pokefirered.gba` timestamp verified after the final link:
  **2026-12-05 00:59:20**.
- EWRAM 93.68% (245,580 B / 256 KiB), IWRAM 87.23% (28,584 B / 32 KiB),
  ROM 75.28% (25,259,200 B / 32 MiB). Only the standard linker RWX-segment
  warning remains.
- ROM SHA-256: `FD10F1DD744BDFC09F8C86DB9296985A70383B6713226C6933B5B69704773C32`.
- No move animation, animation table or animation script was changed.

---

## 32. H3.24: visible feedback for every move, Power, Trainer and passive effect

H3.24 closes the remaining silent-effect paths. The rule is now: if an effect
changes the duel state, the message queue receives at least one line that
explains what changed. Messages are queued, never printed over each other, and
attack results are held until after the move animation and HP update.

### 32.1 Move-effect audit

The audit parsed every Pokémon card's `move1Effect`/`move2Effect` and followed
each category to its handler in `battle_util.c`, `tcg.c` and the Trainer card
executor. The table lists move slots, not unique card IDs; some cards share a
move with another card.

| Category | Slots | Before H3.24 | After H3.24 |
|:--|--:|:--|:--|
| Plain damage (`EFFECT_HIT`) | 165 | Attack and HP bar only | No extra line required; damage is the effect |
| Special Conditions | 143 | Coin flip + status line when applied | Same, plus `no effect` line on tails/immunity/already statused |
| Shield / protection | 93 | Silent | `<Pokémon> is protected from attacks!` |
| Coin damage bonus | 62 | Coin only | Coin result + `attack was boosted by 20!` or `No bonus damage.` |
| Bench sniper | 58 | Silent | Target and `took 10 damage!`, protection, or `no effect` |
| Multi-coin hit | 48 | Direct heads line | Queued coin results + heads count, after the HP update |
| Energy scaling damage | 23 | Silent | `attack was boosted by N!` |
| Heal user | 22 | Silent | `recovered N HP!` or `no effect` |
| Discard user Energy | 22 | Silent | `discarded N Energy!` or `no effect` |
| Draw card (`Sprout`, etc.) | 20 | Silent | `RED/RIVAL/Wild <Pokémon> drew 1 card!` |
| Self-damage coin | 15 | Coin only | Coin result + `took 20 recoil damage!` or `No recoil damage.` |
| Rage damage boost | 9 | Silent | `attack was boosted by N!` |
| Discard target Energy | 8 | Silent | Target and `discarded N Energy!` |
| Selfdestruct | 6 | Silent | `<Pokémon> took N damage!` |
| Disable move | 2 | Silent | `<Pokémon>'s attack was disabled!` |
| Blind | 1 | Silent | `was blinded!`, coin result and attack result |
| Forced switch / drag out | all users | Silent data swap | `<Pokémon> was dragged out!` or `no effect` |

The `Sprout` case is the reported example: the card is `Oddish NoF06`, its
second move is `EFFECT_TCG_DRAW_CARD`, and the draw changed the hand without
printing anything. It now prints the correct owner name for the player, the
rival Trainer and a wild Pokémon.

### 32.2 Message ordering and buffering

Damage calculation can run before the move animation. Printing there made
effects appear before the attack or let a second effect overwrite the first
line. H3.24 adds a deferred effect queue:

- `TcgEffect_QueueMessage()` copies up to eight lines into dedicated storage;
  `TcgEffect_FlushMessages()` releases them through the normal `TcgUi`
  message queue.
- `TcgCoinFlipDeferred()` records HEADS/TAILS in the same queue instead of
  printing immediately.
- The messages are flushed by the new
  `CANCELER_TCG_EFFECT_MESSAGES` canceler, which runs after
  `CANCELER_MOVE_DAMAGE_UPDATE`. The visible order is therefore:
  attack animation -> damage/HP update -> coin flip -> effect result.
- The queue copies every line, so a draw followed by a heal (or a discard
  followed by a status) cannot overwrite the earlier line.

### 32.3 Pokémon Powers and passive triggers

- Manual Powers already announced their name; `ExecutePokemonPower()` now
  adds a category-specific result line after the effect (Energy moved, HP
  healed, damage dealt, card recovered, switch, and so on) and reports a
  failed Power with `The Power had no effect!`.
- On-play Powers now announce the owner and Power before resolving.
  Healing Wind and Power of Darkness also print their concrete result.
- Passive damage modifiers now report their contribution: Weakness, PlusPower,
  Defender, Dark Wave, Frenzy, Prehistoric Dream, Transparency, Poison Fluid,
  Kabuto Armor, Darkness Veil, Invisible Wall, Neutralizing Shield and
  Strikes Back.
- Go Underground and Aurora Veil report when they prevent Bench damage.

### 32.4 Trainer cards

Trainer cards already printed `<owner> used <card>!` followed by a result
line. H3.24 makes the search/recovery results concrete for Master Receiver,
Bill's PC, Moon Stone, The Boss's Way, Computer Search, Fossil Excavation,
Nightly Garbage Run, Pokémon Trader and Maintenance, in both the player and
AI paths. Draw, heal, status, Energy, switch and discard cards keep their
existing concrete result lines.

### 32.5 H3.24 build (2026-12-05)

- Full `make firered -j12` build PASS; `git diff --check` PASS.
- `py -3 tools/audit_tcg_data.py`: **PASS**.
- `py -3 tools/validate_all_decks.py`: **PASS** (871 decks).
- `pokefirered.gba` timestamp verified after the final link:
  **2026-12-05 01:23:19**.
- EWRAM 93.97% (246,348 B / 256 KiB), IWRAM 87.23% (28,584 B / 32 KiB),
  ROM 75.30% (25,265,600 B / 32 MiB). Only the standard linker RWX-segment
  warning remains.
- ROM SHA-256: `8C2C3643D8C386069C2C63D0D2C2F286F0A645E5F5D3C4357CC4E98E78A8B861`.
- No move animation, animation table or animation script was changed.

---

## 33. H3.25: wild encounter confirmation is wild-only

H3.25 fixes the `Yes / No` prompt appearing before Trainer battles.

### 33.1 Root cause

The two wild-confirmation intro states were inserted in
`enum BattleIntroStates` between `BATTLE_INTRO_STATE_WAIT_FOR_INTRO_TEXT` and
`BATTLE_INTRO_STATE_TCG_DREW_CARDS_TEXT`. The shared intro handler used:

```
if (TCG && !TRAINER)
    intro = TCG_WILD_CONFIRM;
else
    intro++;
```

For a Trainer battle the increment now landed on `TCG_WILD_CONFIRM`, because
the new states had shifted the next enum value. The prompt therefore appeared
for route Trainers, the Rival, Gym Leaders, the Elite Four, the Champion,
rematches, Vs. Seeker battles and scripted Trainer battles.

### 33.2 Fix

`BATTLE_INTRO_STATE_WAIT_FOR_INTRO_TEXT` now branches explicitly for TCG:

- TCG wild: `BATTLE_INTRO_STATE_TCG_WILD_CONFIRM`.
- TCG Trainer: `BATTLE_INTRO_STATE_TCG_DREW_CARDS_TEXT` directly, skipping both
  wild-confirmation states.
- Non-TCG: the legacy increment is kept.

The wild-confirm and wait states also carry a defensive
`Tcg_IsWildBattle()` guard. If either state is reached by a Trainer or a
non-wild battle, it jumps to `BATTLE_INTRO_STATE_TCG_DREW_CARDS_TEXT` without
drawing the `Yes / No` box.

### 33.3 Sibling entry-point audit

The other wild-only hooks already use `Tcg_IsWildBattle()` or the Trainer flag:

- Wild shortcut icons and field navigation.
- Wild prize targets and wild setup cleanup.
- TCG draw/first-turn intro text.
- Bench/shortcut cleanup.

No other shared branch treats a Trainer battle as wild.

### 33.4 H3.25 build (2026-12-05)

- Full `make firered -j12` build PASS; `git diff --check` PASS.
- `py -3 tools/audit_tcg_data.py`: **PASS**.
- `py -3 tools/validate_all_decks.py`: **PASS** (871 decks).
- `pokefirered.gba` timestamp verified after the final link:
  **2026-12-05 01:33:30**.
- EWRAM 93.97% (246,348 B / 256 KiB), IWRAM 87.23% (28,584 B / 32 KiB),
  ROM 75.30% (25,265,632 B / 32 MiB). Only the standard linker RWX-segment
  warning remains.
- ROM SHA-256: `2F6FB51648437CC8E5CD1A118F26C613A09F3B44BCF55F56F7CEBC03E54FD028`.

---

## 34. H3.26: `include/config/` synchronization with EonEmerald

H3.26 aligns the local configuration with the sibling `EonEmerald` project.
Only existing local macros are synchronized; Eon-only macros are not added when
the local engine has no support for them.

### 34.1 Synchronization summary

| File | Key changes |
|:--|:--|
| `battle.h` | Battle data/flags moved to `GEN_LATEST` (physical/special split, move data/types/flags, ability data, level-up text, whiteout money, Protect/Encore/Snatch/Focus/status timing, Metronome, Nature Power). `B_SHOW_EFFECTIVENESS` = seen, `B_THUNDERSTORM_TERRAIN` = FALSE, `B_CATCHING_CHARM_BOOST` = 20, in-battle move rearrangement enabled. |
| `contest.h` | Contest categories/effects moved to `GEN_LATEST`. |
| `fishing.h` | Fishing environment `GEN_LATEST`; follower fishing boost enabled. |
| `general.h` | `GEN_LATEST` = `GEN_9`; expansion intro disabled; keyboard auto-lowercase latest. |
| `item.h` | Exp. Share flag `0x494`; Sitrus heal `GEN_4`; type-boost power `GEN_4`; evolution held items usable from the Bag; Gem/Griseous/Rotom behavior latest. |
| `overworld.h` | Poison/whiteout/PC/time/leading-Ability behavior latest; followers enabled; scripted follower movement disabled; Berry colors/drain `GEN_6_ORAS`; slower stairs and repeat-map popup hidden. |
| `pokedex_plus_hgss.h` | HGSS-style Pokédex enabled. |
| `pokemon.h` | Evolution level-1 learning, Shuckle Berry Juice, Arceus icons and egg cycles latest; Tera type `GEN_8`; HM forgetting enabled. |
| `pokerus.h` | Pokérus mechanics latest; egg infection enabled. |
| `species_enabled.h` | Gen 4-9 species disabled; regional/fusion forms disabled; Gen 2/3 cross-generation evolutions enabled; new evolutions kept out of the regional dex. |
| `summary_screen.h` | Exact IV/EV values enabled. |

The following files already matched and were left unchanged: `ai.h`,
`caps.h`, `debug.h`, `dexnav.h`, `follower_npc.h`, `map_preview_screen.h`,
`name_box.h`, `quickstart.h`, `test.h`, `text.h` and `wild_encounter.h`.
`time_capsule.h` has no EonEmerald counterpart and is kept unchanged.

Eon-only macros were not added because the local engine does not reference
them: Eon battle toggles (`B_ABSORBING_ABILITY_STRING`, `B_BERRIES_INSTANT`,
`B_BURN_HIT_THAW`, the double-wild toggles, dynamic trainer levels, HP Berries,
wild natural enemies), `HQ_RANDOM`, `SUMMARY_SCREEN_NATURE_COLORS`,
`I_EON_ITEM_EFFECTS`, the Eon Wish Charm/running-indoors flags, and the newer
breeding macro aliases. The local breeding macros already match their values.

### 34.2 TCG invariants and exceptions

Two configuration families are intentionally not equal to EonEmerald:

- `P_GBA_STYLE_SPECIES_GFX`, `P_GBA_STYLE_SPECIES_ICONS` and
  `P_GBA_STYLE_SPECIES_FOOTPRINTS` remain `TRUE`. The TCG port uses GBA-style
  species graphics and icons; switching to modern-style assets is not wanted.
- The `FREE_*` SaveBlock controls in `save.h` remain `TRUE`. EonEmerald sets
  them to `FALSE`, but the TCG port stores custom deck, collection and battle
  data in SaveBlock1; with all controls false the compile-time
  `SaveBlock1FreeSpace` assertion fails. Keeping the vanilla free space is a
  TCG capacity invariant.

### 34.3 Gen 3 compatibility audit

The TCG card set uses 187 unique species, all Gen 1-2 (highest card species is
Lugia, national ID 249), so disabling `P_GEN_4_POKEMON` through
`P_GEN_9_POKEMON` does not remove any card species.

All 394 move IDs used by the card database, including later-generation moves
used only as animation/effect aliases, remain defined by the engine. The 48
Trainer item mappings also remain defined. No post-Gen 3 `ITEM_*` or `MOVE_*`
needed to be substituted or removed for this synchronization. Trainer card
icons remain 1:1 and do not collide with Poké Balls, FireRed key items,
Repel/Super Repel/Max Repel or Escape Rope. No move animation or animation
script was changed.

### 34.4 H3.26 build (2026-12-05)

- Full `make firered -j12` build PASS; `git diff --check` PASS.
- `py -3 tools/audit_tcg_data.py`: **PASS**.
- `py -3 tools/validate_all_decks.py`: **PASS** (871 decks).
- `pokefirered.gba` timestamp verified after the final link:
  **2026-12-05 01:57:34**.
- EWRAM 93.91% (246,188 B / 256 KiB), IWRAM 87.23% (28,584 B / 32 KiB),
  ROM 46.20% (15,501,592 B / 32 MiB). Only the standard linker RWX-segment
  warning remains.
- ROM SHA-256: `6DE2D750341B0DB937AB964C8BD865D0084CC0001D23DA5435F185076A0E8032`.

---

## 35. H3.27: updated species icons/footprints and persistent starter follower

H3.27 separates the species sprite style from the icon and footprint style, and
gives TCG mode a persistent overworld follower even though the RPG party stays
empty.

### 35.1 Species icon and footprint style

| Macro | Value | Effect |
|:--|:--|:--|
| `P_GBA_STYLE_SPECIES_GFX` | `TRUE` | Battle and overworld Pok�mon sprites keep the GBA-style graphics. |
| `P_GBA_STYLE_SPECIES_ICONS` | `FALSE` | Icons use the updated 32x32 art (`icon.png`) instead of `icon_gba.png`. |
| `P_GBA_STYLE_SPECIES_FOOTPRINTS` | `FALSE` | Pok�dex footprints use the updated art (`footprint.png`). |

The icon table is generated in `src/data/graphics/pokemon.h`; with the macro
`FALSE`, every `gMonIcon_*` entry selects the updated asset. The TCG UI does
not read the table directly:

- `TcgBenchUi` creates its 32x32 bench icons through `TcgCardIcon_CreateSprite()`,
  which calls `CreateMonIcon()` for Pok�mon cards.
- The party menu (`HAND`) uses `CreateMonIconIsEgg()` and the same
  `TcgCardIcon_CreateSprite()` path for cards.
- The Pok�dex and Summary screens use `CreateMonIcon()` and `DrawFootprint()`,
  which read the same species graphics tables.

Because all TCG cards use Gen 1-2 species, every updated icon and footprint
asset is present, so no card falls back to a missing graphic.

### 35.2 Persistent TCG follower

`gPlayerParty` is intentionally emptied by `GiveStarterDeck()`, so the standard
follower code (`GetFirstLiveMon()`) returns `NULL`. H3.27 adds a dedicated
persistent value instead of repopulating the party:

- `struct SaveBlock1` gets `u16 tcgFollowerSpecies` at the end of the existing
  TCG Pocket block, after `customDecks`. It adds two bytes and keeps the
  compile-time `SaveBlock1FreeSpace` assertion satisfied; no `FREE_*` control
  was changed.
- `InitTcgSaveData()` initializes it to `SPECIES_NONE`.
- `GiveStarterDeck()` resolves the species from `starterNum`
  (`0` = Bulbasaur, `1` = Squirtle, `2` = Charmander), stores it with
  `SetTcgFollowerSpecies()`, and keeps the matching default deck assignment.
- `Script_GiveStarterDeck()` still reads `VAR_STARTER_MON`, so the species is
  resolved dynamically from the starter the player actually chose.
- `GetTcgFollowerSpecies()` accepts only `SPECIES_NONE < species < NUM_SPECIES`
  and rejects `0xFFFF` padding. `GiveStarterDeck()` is the only writer during
  normal play; it persists the chosen starter immediately.
- `GetFollowerInfo()` keeps the normal behavior when a live party monster
  exists. When the party is empty it returns the saved TCG species with
  `shiny = FALSE` and `female = FALSE`.

### 35.3 Event and NPC lifecycle

The existing follower lifecycle is reused; only the species source changed:

- The starter script calls `UpdateFollowingPokemon()` immediately after the
  deck is granted, so the follower exists as soon as the player receives the
  starter.
- Map loads and returns to the field call `UpdateFollowingPokemon()`, so the
  follower survives save/load, map changes, doors and building transitions.
- Fly removes the follower before the animation through
  `RemoveFollowingPokemon()`; the return-to-field path spawns it again.
- The Nurse Joy heal path (`Common_EventScript_OutOfCenterPartyHeal`) calls
  `UpdateFollowingPokemon()` after healing, so the follower reappears without a
  map reload.
- TCG battles manipulate the party only for the battle; after the battle the
  party is restored to empty, and the saved species keeps the follower valid.
- `GetFollowerObject()` plus an idempotent `RemoveFollowingPokemon()` prevent
  duplicate follower sprites. The follower is hidden during scripted movement,
  oversized indoor maps, `FLAG_TEMP_HIDE_FOLLOWER`,
  `B_FLAG_FOLLOWERS_DISABLED` and follower-NPC scenes. Temporary hide flags are
  cleared on the next map load, restoring the sprite.

### 35.4 H3.27 build (2026-12-05)

- `py -3 tools/audit_tcg_data.py`: **PASS**.
- `py -3 tools/validate_all_decks.py`: **PASS** (871 decks).
- `git diff --check`: **PASS**.
- Full `make firered -j12` build: **EXIT 0**.
- `pokefirered.gba` timestamp: **2026-12-05 02:13:44**.
- EWRAM 93.91% (246,192 B / 256 KiB), IWRAM 87.23% (28,584 B / 32 KiB),
  ROM 46.20% (15,501,816 B / 32 MiB). Only the standard linker RWX-segment
  warning remains.
- ROM SHA-256: `4FB517872F815F7A675B9471C29995438EC8D06FCCBD73C2285D53DC4205D5E9`.

---

## 36. H3.28: TCG follower interaction fallback

H3.28 fixes the follower interaction when TCG mode has no RPG party.

### 36.1 Root cause

`EventScript_Follower` buffers `STR_VAR_1` with `bufferlivemonnickname` and
plays `playfirstmoncry`. Both commands were backed directly by
`GetFirstLiveMon()`. In TCG mode `gPlayerParty` is empty, so the returned
pointer was `NULL` and `GetMonData(NULL, MON_DATA_NICKNAME)` produced the
`"Bad Egg"` name. `GetFollowerAction()` also had a `mon == NULL` failsafe that
always selected `EventScript_FollowerLovesYou`, so every interaction showed
the adoration line instead of a normal follower reaction.

### 36.2 Fixes

- `BufferFirstLiveMonNickname()` now checks `GetFirstLiveMon()`. If it is
  `NULL`, it copies `GetSpeciesName(GetTcgFollowerSpecies())` into the target
  string var instead of reading party slot 0.
- `PlayFirstMonCry()` now plays `PlayCry_Script(GetTcgFollowerSpecies(),
  CRY_MODE_NORMAL)` when no live party monster exists, so `playfirstmoncry`
  uses the real starter cry.
- `GetTcgFollowerMon()` (new in `src/tcg.c`) builds a valid temporary
  `struct Pokemon` from the saved follower species with `CreateMonWithIVs`,
  full HP, a valid Ability, the species base friendship, no status and the
  egg/bad-egg flags cleared.
- `GetFollowerAction()` uses that temporary monster when the party is empty.
  Emotion weights, friendship, HP percentage, status, Ability and type
  effectiveness now use real follower data instead of the forced
  `EventScript_FollowerLovesYou` fallback.
- `ScrCmd_bufferleadmonspeciesname()` and `ScrCmd_bufferpartymonnick()` fall
  back to the saved follower species name when the party is empty. This also
  protects field-move and sibling scripts that buffer a party nickname.
- `TryStartFollowerTransformEffect()` now checks `GetFirstLiveMon()` for
  `NULL` before calling `MonKnowsMove()` or `GetMonAbility()`.
- `ObjectEventSetPokeballGfx()` uses a regular Poké Ball for the TCG follower
  instead of the Strange Ball fallback.

### 36.3 Follower audit

The remaining `GetFirstLiveMon()` consumers were reviewed:

| Caller | TCG behavior |
|:--|:--|
| `GetFollowerInfo()` | Uses the saved species (H3.27). |
| `GetFollowerAction()` | Uses the temporary follower monster (H3.28). |
| `TryStartFollowerTransformEffect()` | `NULL` guard; no transform effect without a live party. |
| `IsFollowerFieldMoveUser()` | `NULL` guard; returns `FALSE` when there is no party monster. |
| `ObjectEventSetPokeballGfx()` | Regular Poké Ball for the TCG follower. |
| Fishing follower bonus | `NULL` guard; no friendship bonus without a live party. |
| Battle and storage code | Runs only with a populated party or compares pointers. |

No remaining follower path calls `GetMonData()` on a `NULL` monster, and no
follower dialogue buffers the `"Bad Egg"` nickname.

### 36.4 H3.28 build (2026-12-05)

- `py -3 tools/audit_tcg_data.py`: **PASS**.
- `py -3 tools/validate_all_decks.py`: **PASS** (871 decks).
- `git diff --check`: **PASS**.
- Full `make firered -j12` build: **EXIT 0**.
- `pokefirered.gba` timestamp: **2026-12-05 02:26:20**.
- EWRAM 93.91% (246,192 B / 256 KiB), IWRAM 87.23% (28,584 B / 32 KiB),
  ROM 46.20% (15,502,040 B / 32 MiB). Only the standard linker RWX-segment
  warning remains.
- ROM SHA-256: `43F8F1E84D015E3319040E143DBB9BA44CC09A0BAA808B66DCA997E98768181D`.

---

## 37. H3.29: global Pokédex sync and Viridian tutorial cleanup

H3.29 makes card ownership visible to the Pokédex counters and removes the
vanilla capture tutorial from Viridian City.

### 37.1 Global SEEN/OWNED synchronization

The Pokédex list already used `PlayerOwnsSpeciesCard()` to show cards in the
collection, but the numeric counters and Oak's checks only read the
`dexSeen`/`dexCaught` flag arrays. The following changes connect both views:

- `TcgPokedex_MarkOwnedCard()` maps a card ID to its real species and sets
  `FLAG_SET_SEEN` plus `FLAG_SET_CAUGHT` (the engine's owned flag). Cards with
  `SPECIES_NONE`, such as Clefairy Doll and Mysterious Fossil, are ignored.
- `TcgPokedex_MarkSeenCard()` sets only `FLAG_SET_SEEN` and is used for cards
  that enter the TCG board.
- `AddCardToBag()` now marks the species as owned after a successful add. This
  covers the starter deck, booster/gift/trade grants, scripted card gifts,
  catches, and legacy deck restoration.
- `SyncTcgPokedexFlags()` scans the TCG Pokémon pocket, the current deck and
  all custom decks, then marks every valid species. It runs when the Pokédex
  opens, when a saved game is loaded, and whenever
  `EnsureStarterDeckCardsInBag()` refreshes the collection.
- `GetNationalPokedexCount()` and `GetKantoPokedexCount()` therefore return the
  real SEEN/OWNED totals, and the Oak aides use the same values.

### 37.2 Battle SEEN rules

`TcgSetFieldCardStack()` and `TcgPushFieldCard()` now mark the placed card's
species as seen. These functions are the central path for:

- the initial Active and starting Bench cards;
- Basics played to the Bench;
- revived or searched cards placed on the field;
- evolutions pushed onto an existing field stack.

Cards that stay in the opponent's 20-card deck or hand are never marked by the
TCG code. The vanilla `sentOut` Pokédex pass remains, but it only covers party
slots actually sent out by the engine. Placeholder cards with `SPECIES_NONE`
are excluded from both paths.

### 37.3 Viridian City Old Man tutorial

- `ViridianCity_EventScript_DoTutorialBattle` no longer calls
  `StartOldManTutorialBattle`; the unused sibling script no longer calls it
  either.
- The old man now gives the restored Pokédex introduction: he notices the
  player's Pokédex, explains that catching updates its data, and asks whether
  the player knows how to catch a Pokémon. Instead of starting the tutorial
  battle, he then explains how to choose `FIGHT`, open the `BAG` on the wild
  Pokémon's Bench to reach the Poké Balls, throw a Poké Ball to catch it, or
  choose the `ESCAPE ROPE` to flee.
- The adapted `ThatWasEducationalTakeThis` closing follows the explanation
  before the Teachy TV is granted.
- The event still sets `VAR_MAP_SCENE_VIRIDIAN_CITY_OLD_MAN` to 2 and keeps the
  Teachy TV reward, so the road clears without a scripted battle.
- The Oak's lab early-rival battle no longer sets `BATTLE_TYPE_FIRST_BATTLE`.
  The vanilla Oak voiceover and party-menu tutorial cannot run with an empty
  TCG party, so the rival battle uses the normal TCG trainer flow. The legacy
  Birch first-battle path is not reachable in the FireRed TCG flow; the special
  tutorial launcher remains defined but has no reachable script caller.

### 37.4 H3.29 build (2026-12-05)

- `py -3 tools/audit_tcg_data.py`: **PASS**.
- `py -3 tools/validate_all_decks.py`: **PASS** (871 decks).
- `git diff --check`: **PASS**.
- Full `make firered -j12` build: **EXIT 0**.
- `pokefirered.gba` timestamp: **2026-12-05 03:03:25**.
- EWRAM 93.91% (246,192 B / 256 KiB), IWRAM 87.23% (28,584 B / 32 KiB),
  ROM 46.20% (15,503,000 B / 32 MiB). Only the standard linker RWX-segment
  warning remains.
- ROM SHA-256: `D0146C765D27E6ECE6A00BF2DD4800A885D6D3EE2E057B09BB3E60F74797D34B`.

---

## 38. H3.30: prize counts in the battle party-status balls

H3.30 makes the battle-intro Party Status Balls show the TCG prize counts for
both sides instead of the empty RPG party.

### 38.1 Root cause

The intro and switch summaries build an `HpAndStatus` array from
`gParties[...]`, and `CreatePartyStatusSummarySprites()` draws one ball per
slot. TCG mode intentionally keeps `gParties[B_TRAINER_PLAYER]` empty, so the
player's bar rendered as all empty balls. The rival's bar looked correct only
because the opponent party still contains the trainer's N team cards.

### 38.2 Fix

`SetTcgPartyStatusBalls()` is called from `CreatePartyStatusSummarySprites()`
whenever `BATTLE_TYPE_TCG` is set:

- **Player bar** (`isOpponent == FALSE`) uses
  `gTcgBattleState.opponentPrizeTarget` and `opponentPrizePoints`:
  - Trainer battle: `max(3, N)` at battle start, where N is the rival's
    vanilla team size (3 when `N <= 3`, otherwise N).
  - Wild battle: always 3.
- **Rival bar** (`isOpponent == TRUE`) uses
  `gTcgBattleState.playerPrizeTarget` and `playerPrizePoints`:
  - Trainer battle: N.
  - Wild battle: 1.
- `remaining = max(0, target - points)`. The first `remaining` balls are
  healthy, the next `target - remaining` balls are fainted, and the rest are
  empty slots. This keeps the same bar layout as a normal party summary while
  the prize counters change during the battle.
- Ball status icons are cleared because the TCG bars represent prizes, not a
  card's poison/burn/paralysis state.

The override covers both party-summary producers: the battle intro in
`battle_main.c` and `Cmd_drawpartystatussummary()` in
`battle_script_commands.c`. Every controller (player, opponent, link,
recorded and partner) reaches the same drawing function through
`BtlController_HandleDrawPartyStatusSummary()`. `battle_gfx_sfx_util.c` and
`battle_controller_player.c` only forward the draw request, so no other code
computes the ball count from `gPlayerPartyCount`.

### 38.3 H3.30 build (2026-12-05)

- `py -3 tools/audit_tcg_data.py`: **PASS**.
- `py -3 tools/validate_all_decks.py`: **PASS** (871 decks).
- `git diff --check`: **PASS**.
- Full `make firered -j12` build: **EXIT 0**.
- `pokefirered.gba` timestamp: **2026-12-05 03:15:01**.
- EWRAM 93.91% (246,192 B / 256 KiB), IWRAM 87.23% (28,584 B / 32 KiB),
  ROM 46.20% (15,503,256 B / 32 MiB). Only the standard linker RWX-segment
  warning remains.
- ROM SHA-256: `A0D419411C9F78B5C1C95A8718C376E99106410B968D2AD82CBF4C0F22486038`.

---

## 39. H3.31: trainer opening setup and assigned-deck audit

H3.31 removes the extra rival Pokémon that appeared on the Bench before the
first turn and documents how trainer decks are assigned.

### 39.1 Root cause

`InitTcgBattleState()` looped over `gPartiesCount[B_TRAINER_OPPONENT_A]` and,
for every vanilla team member, created a temporary card monster and called
`TcgSetFieldCardStack(B_SIDE_OPPONENT, m, cardId)`. Slot 0 became the Active
and slots 1 and above became a pre-filled Bench. That loop ran before the
assigned 20-card deck was shuffled and before the opening hand was drawn, so
the rival started the duel with extra Pokémon already in play.

### 39.2 Opening setup fix

The trainer branch now follows the TCG opening sequence strictly:

1. Build the assigned 20-card deck and shuffle it.
2. Guarantee one real Basic Pokémon in the opening hand. Placeholder cards
   such as Clefairy Doll and Mysterious Fossil are excluded.
3. Draw the 5-card opening hand.
4. Clear every opponent party slot, place exactly one Basic as the Active in
   slot 0, remove it from the hand (4 hand cards remain), and set
   `gPartiesCount[B_TRAINER_OPPONENT_A] = 1`.
5. Leave Bench slots 1-3 empty. The first Bench Pokémon can only be played by
   the opponent's AI during its own turn through `TcgField_PlayBasic()`, with
   the normal `Tcg_BuildOpponentPlayMessage()` announcement.
6. Derive the opponent's Energy Zone types from the assigned 20-card deck
   instead of the removed vanilla field party.

Prize targets are unchanged: the player still needs N prizes from the rival's
vanilla team size, and the rival needs `max(3, N)`.

### 39.3 Assigned trainer decks

The project keeps the pre-assigned deck design. `BuildTemporaryTrainerDeck()`
copies the unique 20-card deck selected by `gTrainerVariantDecks` and
`gTrainerToDeckMap`; it does not rewrite species at battle setup and does not
mutate the deck after the opening hand is drawn.

`generate_trainer_variant_decks.py` builds those decks with phase-correct
evolution lines and validates:

- exactly 20 cards per deck;
- at most 2 copies per card and per species;
- at least one real Basic Pokémon;
- every Stage 1 has its Basic pre-evolution and every Stage 2 has its Stage 1
  and Basic line present.

`validate_all_decks.py` confirms the complete set of 871 decks (624 trainer
variants plus 247 thematic decks) with zero size, copy-limit or evolution
errors. The vanilla team is now used only for the N prize target, never to
pre-populate the rival's field or Bench.

### 39.4 H3.31 build (2026-12-05)

- `py -3 tools/audit_tcg_data.py`: **PASS**.
- `py -3 tools/validate_all_decks.py`: **PASS** (871 decks).
- `git diff --check`: **PASS**.
- Full `make firered -j12` build: **EXIT 0**.
- `pokefirered.gba` timestamp: **2026-12-05 03:41:56**.
- EWRAM 93.91% (246,192 B / 256 KiB), IWRAM 87.23% (28,584 B / 32 KiB),
  ROM 46.20% (15,503,032 B / 32 MiB). Only the standard linker RWX-segment
  warning remains.
- ROM SHA-256: `1003F61E13BFA40D8D8B7D567907E2920359955B5A9AECF6D03C48957EFA734C`.

---

## 40. H3.32: 16-character Default Deck names

H3.32 gives Default Decks a 16-character visible name budget without changing
Custom Decks or the `SaveBlock1` layout.

### 40.1 Separate name storage

- `struct TcgDefaultDeck` is used only by ROM data (`gDefaultDecks`) and has
  `u8 name[17]` (`DEFAULT_DECK_NAME_LENGTH 16` plus `EOS`).
- `struct TcgDeck` keeps its original `u8 name[16]` field. `customDecks` in
  `SaveBlock1` and the `SaveBlock1FreeSpace` assertion are unchanged.
- `tools/generate_tcg_data.py` now writes `gDefaultDecks` as
  `struct TcgDefaultDeck` and keeps up to 16 visible characters. The thematic
  deck copies remain `struct TcgDeck` and are truncated to 15 characters.
- `tools/validate_all_decks.py` verifies that all 32 default deck names are
  present and at most 16 characters.

### 40.2 Expanded names

| # | Before | After |
|--:|:--|:--|
| 0 | Bulbasaur Deck | Bulbasaur & Co. |
| 1 | Venusaur Bloom | Jungle Deck |
| 2 | Charmander Dec | Charmander & Co. |
| 3 | Blaine Quiz | Fire Charge |
| 4 | Squirtle Deck | Squirtle & Co. |
| 5 | Misty Crush | Blue Water |
| 6 | Erika Perfume | Flower Garden |
| 8 | Surge Shock | Yellow Flash |
| 9 | Power Gen | Power Generation |
| 10 | Brock Rock | Rock Crusher |
| 11 | Rock Crusher | All Fighting |
| 12 | Koga Ninja | Poison Deck |
| 13 | Venom Sting | Lovely Nidoran |
| 14 | Sabrina ESP | Psychic Power |
| 15 | Strange Psy | Strange Psyshock |
| 16 | Giovanni Boss | Great Quake |
| 17 | Team Rocket | Bad Guys |
| 18 | Rival Pallet | Rival's Pallet |
| 19 | Rival Cerulean | Rival's Cerulean |
| 20 | Rival Silph | Rival at Silph |
| 22 | Lorelei Ice | Antarctic Deck |
| 23 | Arctic Freeze | Quick Freeze |
| 24 | Bruno Might | Heated Battle |
| 25 | Muscles Fight | Full Strength |
| 26 | Agatha Ghost | Ghost Deck |
| 27 | Dark Haunter | Dream Eater |
| 28 | Lance Dragon | Legendary Dragon |
| 29 | Dragon Flame | Great Dragon |
| 30 | Legend Birds | Legendary Birds |
| 31 | Mythic Mewtwo | Mystic Mewtwo |

`Flower Power` (#7) and `Champion Blue` (#21) already matched the intended
official/story naming and were left unchanged.

The names are taken from, or are the closest 16-character form of, the
`poketcg`/`poketcg2-en` Auto Deck Machine and theme-deck lists.

### 40.3 UI rendering

- `GetDeckDisplayName()` returns the full `gDefaultDecks[].name` for the
  Default Decks view and for box 0 in Current Deck/View Only mode. Custom
  decks continue to use the 8-character PC box name.
- The PC Storage box title is now 96 pixels wide (three 32-pixel sprites) and
  uses `GetFontIdToFit(..., 96)`. All 16-character default names fit with
  `FONT_NORMAL` (the widest measured name is 92 pixels).
- The Choose Box popup keeps its fixed 64-pixel graphic frame and uses
  `GetFontIdToFit(..., 64)`: short names use `FONT_NORMAL`, while the longest
  names fall back to a narrower font inside that popup.
- No name is clipped or overlaps the scroll arrows.

The TCG card box remains 5x4 = 20 cards. Its card icons now use 29-pixel
horizontal spacing (6/5 = 1.2x the vanilla 24 pixels) and 30-pixel vertical
spacing (5/4 = 1.25x). The cursor, box-scroll animation and multi-move overlay
use the same constants so selection and movement stay aligned.

The first icon is also shifted so the smaller grid stays centered inside the
old 6x5 span: the grid is 116 pixels wide and 90 pixels tall versus the old
120x96, so `BOX_MON_ICON_BASE_X` is `102` (+2 pixels) and
`BOX_MON_ICON_BASE_Y` is `47` (+3 pixels). The cursor y base is
`BOX_MON_ICON_BASE_Y - 12 = 35`, and the multi-move overlay applies
`BOX_MON_ICON_BASE_X - 100` / `BOX_MON_ICON_BASE_Y - 44` offsets.

### 40.4 H3.32 build (2026-12-05)

- `py -3 tools/audit_tcg_data.py`: **PASS**.
- `py -3 tools/validate_all_decks.py`: **PASS** (871 decks, 0 name errors).
- `git diff --check`: **PASS**.
- Full `make firered -j12` build: **EXIT 0**.
- `pokefirered.gba` timestamp: **2026-12-05 04:21:43**.
- EWRAM 93.91% (246,192 B / 256 KiB), IWRAM 87.23% (28,584 B / 32 KiB),
  ROM 46.20% (15,503,352 B / 32 MiB). Only the standard linker RWX-segment
  warning remains.
- ROM SHA-256: `ACEB049887EBF94E9A0D5DB395A168125709F6372808A2A36AAB722F1BA8B34E`.

## 41. H3.33: card icon alignment

Trainer item art is 24x24 and `CopyItemIconPicTo4x4Buffer()` places it in the
top-left of its 32x32 sprite. Pokémon icons fill the full 32x32 sprite. Each UI
expects a different anchor, so H3.33 offsets the icon sprite per context
instead of changing the shared tile copy:

- **Bag Pokémon:** the preview cell is sized for the 24x24 item art. Pokémon
  icons now use `x2 = 20` / `y2 = 82` instead of `24` / `88`, moving them 4
  pixels left and 6 pixels up. Bag item icons are unchanged.
- **Deck (PC Storage):** item icons are shifted `+4` pixels right and down so
  they center inside the same 32x32 slot as Pokémon icons. This applies to the
  initial box fill, single-slot refreshes and the incoming scroll column.
- **Hand (party menu):** item icons use the 4-pixel base offset plus a 2-pixel
  extra downward nudge (`TCG_HAND_ITEM_ICON_EXTRA_Y`), for 6 pixels down total;
  their horizontal position was already correct.
- **PC Storage preview:** the item is drawn at a 16-pixel tile offset inside
  the 64x64 portrait; the portrait sprite gets `x2 = 4` / `y2 = 4` for items so
  the art is centered at 20 pixels. Pokémon previews reset both offsets to 0.
- **Summary screen:** the item icon sprite moves from `(40, 64)` to
  `(44, 68)`, centering the 24x24 art in the 64x64 Pokémon portrait.
- **Bench:** item icons also shift `+4` right and down to match the full-size
  Pokémon icons.
- The deck cursor position is intentionally unchanged.

`TCG_ITEM_ICON_OFFSET_X` and `TCG_ITEM_ICON_OFFSET_Y` in
`include/tcg_card_icons.h` hold the 4-pixel item offset. The incoming box-scroll
column now starts at `BOX_MON_ICON_BASE_Y` instead of the old `44`, and its item
icons keep the destination x offset so they do not snap back after scrolling.
`InitBoxMonSprites()` now uses the `count` sprite index consistently when it
writes item tiles, matching the sprite it actually created.

### 41.1 H3.33 build (2026-12-05)

- `py -3 tools/audit_tcg_data.py`: **PASS**.
- `py -3 tools/validate_all_decks.py`: **PASS** (871 decks, 0 name errors).
- `git diff --check`: **PASS**.
- Full `make firered -j12` build: **EXIT 0**.
- `pokefirered.gba` timestamp: **2026-12-05 04:45:58**.
- EWRAM 93.91% (246,192 B / 256 KiB), IWRAM 87.23% (28,584 B / 32 KiB),
  ROM 46.20% (15,503,480 B / 32 MiB). Only the standard linker RWX-segment
  warning remains.
- ROM SHA-256: `7EDBFAA7B3EF0F6ED851B7E1C27A3261C3E9A7FD4564B7E7D4D956C368575F1F`.

## 42. H3.34: preserve the trainer's signature opening Active

H3.31 made the rival's opening Active the first Basic Pokémon in the shuffled
assigned deck. That fixed the pre-filled Bench, but it also meant the rival
could open with Growlithe, Magmar or Eevee instead of the starter Charmander
that its vanilla party led with before H3.31.

H3.34 keeps the H3.31 rules and only changes which Basic is promoted into the
opening hand:

1. Read the first vanilla party species before clearing the opponent party.
2. While scanning the shuffled 20-card deck, remember the first real Basic as
   a fallback.
3. Prefer a Basic whose `species` matches that first vanilla party species.
4. Swap the chosen Basic to deck index 0, draw the 5-card hand, and promote
   `opponentHand[0]` as the single Active exactly as before.

The deck itself is still the pre-assigned 20-card trainer deck. Nothing is
rewritten at runtime; only the opening draw order is adjusted so the trainer's
signature Pokémon leads again when that species is present in the deck.

### 42.1 H3.34 build (2026-12-05)

- `py -3 tools/audit_tcg_data.py`: **PASS**.
- `py -3 tools/validate_all_decks.py`: **PASS** (871 decks, 0 name errors).
- `git diff --check`: **PASS**.
- Full `make firered -j12` build: **EXIT 0**.
- `pokefirered.gba` timestamp: **2026-12-05 05:17:59**.
- EWRAM 93.91% (246,192 B / 256 KiB), IWRAM 87.23% (28,584 B / 32 KiB),
  ROM 46.20% (15,503,544 B / 32 MiB). Only the standard linker RWX-segment
  warning remains.
- ROM SHA-256: `C203A7C153358C31AC2F473B37C5AD0BB7DEDBD0889F479F30F25063F5FAC0DF`.

## 43. H3.36: exact rival opening Active preference

H3.36 narrows the H3.34 preference to the opening hand and Active choice only.
It never changes the assigned 20-card deck, never adds cards and never places
anything on the Bench.

### 43.1 Preferred Basic resolution

- Only the first vanilla party slot (`slot 0`) is inspected.
- If that slot is a Basic, its species is the preferred species.
- If it is a Stage 1 or Stage 2, the code walks backwards through the TCG card
  `preEvoSpecies` chain until it reaches the Basic of that line:
  Ivysaur -> Bulbasaur, Alakazam -> Abra, Charizard -> Charmander, and so on.
- If the species has no TCG card, there is no preferred Basic and the default
  opening selection is used.

### 43.2 Opening-hand cases

The five-card hand is drawn before the preferred Basic is selected:

1. **Preferred Basic already in the opening hand:** no exchange is made. That
   Basic becomes the Active and every other card, including other Basics,
   stays in hand.
2. **Preferred Basic in the deck but outside the hand:** exactly one Basic
   from the hand is exchanged for it. If the hand has only one Basic, that is
   the Basic replaced; if it has several, only one is replaced and the others
   stay in hand. The displaced Basic goes back into the deck at the same deck
   position, so no card is lost or duplicated. If the hand has no Basic, the
   same opening-hand guarantee used for the player applies: the preferred
   Basic (or the default Basic when the preferred one is absent) is exchanged
   into the hand in place of a non-Basic card, so the hand always starts with
   at least one Basic.
3. **Preferred Basic not in the assigned deck:** no external card is injected.
   The default Basic is chosen from the shuffled hand. If the hand has no
   Basic, the first Basic from the remaining deck is exchanged into the hand.

The chosen Basic is then removed from the hand and placed as the single
opponent Active. The final opening counts are:

- 1 Active Pokémon;
- 0 Bench Pokémon;
- 4 cards in hand;
- 15 cards in the remaining deck;
- 20 cards total from the original assigned deck.

The deck order can change only through the single opening exchange. No card is
rewritten during the duel, and the Bench is still cleared before the Active is
placed.

### 43.3 H3.36 build (2026-12-05)

- `py -3 tools/audit_tcg_data.py`: **PASS**.
- `py -3 tools/validate_all_decks.py`: **PASS** (871 decks, 0 name errors).
- `git diff --check`: **PASS**.
- Full `make firered -j12` build: **EXIT 0**.
- `pokefirered.gba` timestamp: **2026-12-05 16:56:10**.
- EWRAM 93.91% (246,192 B / 256 KiB), IWRAM 87.23% (28,584 B / 32 KiB),
  ROM 46.21% (15,504,120 B / 32 MiB). Only the standard linker RWX-segment
  warning remains.
- ROM SHA-256: `D8343AA7770111810BEC901A50F6FAB91075E3E78A433DCA1683414458B4D280`.

## 44. H3.40: clean ten-slot HAND rebuild

The previous ten-slot attempt was reverted to H3.36 and the HAND menu was
rebuilt from the clean six-slot party menu. Earlier TCG work (H3.31-H3.36) is
unchanged.

### 44.1 Vanilla card tilemap crop

- The narrow hand card starts from the vanilla 18-column right-column card
  tilemap.
- Only the middle body columns are removed. The 14-column pattern keeps:
  - columns 0-4: left Poké Ball socket and left border;
  - columns 9-17: vanilla HP prefix/frame and rounded right border.
- The same 14-column pattern is used for all ten slots and for normal,
  selected and empty states.
- The left column starts at tile 1 and the right column at tile 16. Each card
  is 14 tiles wide and 3 tiles high.

### 44.2 Poké Ball sprites

- Every hand slot creates the native party-menu Poké Ball sprite.
- The sprite uses the vanilla tiles, palette and open/close animation.
- Its position uses the same relative offset as the vanilla right-column card:
  the Poké Ball sits in the left socket and animates when the slot is selected
  or deselected.

### 44.3 Card content

- The Pokémon/Trainer name is removed from HAND cards.
- Pokémon cards keep the vanilla HP prefix and frame from the wide tilemap:
  - HP bar frame at x = 56, width 48, on the upper row;
  - card number at x = 16 on the lower row;
  - numeric HP at x = 60 and max HP at x = 84 on the lower row.
- Trainer cards use the no-HP tilemap and keep the card number on the left and
  `ITEM`/`SUPPORTER` on the right.
- The lower text row uses y = 13 inside the slot window (3 pixels higher than
  the previous pass), so the card number, numeric HP and `ITEM`/`SUPPORTER`
  stay fully above the bottom border.
- The hand no longer shows the party `"You have no POKéMON."` message.

### 44.4 Navigation and CANCEL

- All ten slots are visible at once; hand scroll, arrows and pagination are
  removed.
- D-Pad Left/Right moves between columns of the same row; Up/Down moves
  between rows. Up from the first row and Down from the last row reach CANCEL;
  Up from CANCEL returns to the last card.
- CANCEL now uses the exact vanilla `sCancelButtonWindowTemplate`: tilemap
  position 24,17, size 6x2, palette 3 and `baseBlock` 0x1C7. Its BG1 palette
  area is the vanilla `23, 17, 7, 2` region, including the extra left column
  that belongs to the original button graphic.
- The hand slot windows were moved to `baseBlock` 0x1DF-0x383, the hand
  message window to 0x383 and the hand default message window to 0x3D3. This
  keeps every hand window out of the vanilla CANCEL/confirm base-block range
  (0x1C7-0x1DE), so no slot or message tilemap can overwrite the button.
- The earlier custom CANCEL template/palette attempts were removed.

### 44.5 H3.40 build (2026-12-05)

- `py -3 tools/audit_tcg_data.py`: **PASS**.
- `py -3 tools/validate_all_decks.py`: **PASS** (871 decks, 0 name errors).
- `git diff --check`: **PASS**.
- Full `make firered -j12` build: **EXIT 0**.
- `pokefirered.gba` timestamp: **2026-12-05 18:14:30**.
- EWRAM 94.30% (247,192 B / 256 KiB), IWRAM 87.23% (28,584 B / 32 KiB),
  ROM 46.21% (15,505,208 B / 32 MiB). Only the standard linker RWX-segment
  warning remains.
- ROM SHA-256: `71E1D90B1EB3487D1D2E250A64833AEA577ADC4C31F73E6ECF55D32E4B89C993`.

### 44.6 Staggered left column

- The five left-column slots (0, 2, 4, 6, 8) are raised by one tile (8
  pixels) relative to the right column (1, 3, 5, 7, 9).
- Left-column window tops are 0, 3, 6, 9 and 12 tiles; right-column tops stay
  at 1, 4, 7, 10 and 13.
- The left-column card icons, Poké Balls and internal element coordinates are
  shifted by the same 8 pixels. Right-column coordinates and the CANCEL button
  are unchanged.
- The message window and all `baseBlock` allocations are unchanged.

### 44.7 H3.43 build (2026-12-05)

- `py -3 tools/audit_tcg_data.py`: **PASS**.
- `py -3 tools/validate_all_decks.py`: **PASS** (871 decks, 0 name errors).
- `git diff --check`: **PASS**.
- Full `make firered -j12` build: **EXIT 0**.
- `pokefirered.gba` timestamp: **2026-12-05 18:22:24**.
- EWRAM 94.30% (247,192 B / 256 KiB), IWRAM 87.23% (28,584 B / 32 KiB),
  ROM 46.21% (15,505,208 B / 32 MiB). Only the standard linker RWX-segment
  warning remains.
- ROM SHA-256: `246E3B1E51856A7F3A89D93614B61B4757DB705D6616E4681A2F0E09E3DB0D19`.

### 44.8 Hand icon bounce fix

- The vanilla `AnimateSelectedPartyIcon()` contains an old six-slot special
  case: `x == 16` applies `y2 = -4`, while every other x applies `x2 = -4`.
  In the new 2x5 grid this made left icons sit too high and right icons move
  horizontally when selected.
- HAND now bypasses that special case. Every Pokémon icon starts at
  `x2 = 0, y2 = 0`, and the selected state uses the vanilla
  `SpriteCB_BouncePartyMonIcon` callback, which only changes `y2` for the
  vertical bounce. Deselection restores `x2 = 0, y2 = 0`.
- Trainer-card icons keep their existing callback and vertical nudge.

### 44.9 H3.44 build (2026-12-05)

- `py -3 tools/audit_tcg_data.py`: **PASS**.
- `py -3 tools/validate_all_decks.py`: **PASS** (871 decks, 0 name errors).
- `git diff --check`: **PASS**.
- Full `make firered -j12` build: **EXIT 0**.
- `pokefirered.gba` timestamp: **2026-12-05 18:28:15**.
- EWRAM 94.30% (247,192 B / 256 KiB), IWRAM 87.23% (28,584 B / 32 KiB),
  ROM 46.21% (15,505,240 B / 32 MiB). Only the standard linker RWX-segment
  warning remains.
- ROM SHA-256: `118473CC89CE278AB3F71DCD308591E8CBFD54475367653015C30D8D0F5F1166`.

### 44.10 HAND BG0 baseBlock map

The action submenu corruption was a real BG0 `baseBlock` collision. The hand
slot windows had been placed at 0x1DF-0x383, which overlapped the dynamic
templates used by `AddWindow()` for `Do what with this PKMN?` and the action
list (`0x279`, `0x299`, `0x2E9`, `0x39D`).

The final hand map is:

| Range | Owner |
|:--|:--|
| 0x40-0x4B | hand CANCEL |
| 0x4C-0x57 | hand confirm |
| 0x63-0x206 | ten hand slot windows (14x3 each) |
| 0x207-0x256 | hand `WIN_MSG` (20x4) |
| 0x257-0x278 | hand default message window (17x2) |
| 0x279+ | vanilla dynamic action/message templates |

The dynamic templates are untouched, so opening `SEND OUT / SUMMARY / CANCEL`
or `USE / SUMMARY / CANCEL` can no longer overwrite any hand card tile.

### 44.11 H3.45 build (2026-12-05)

- `py -3 tools/audit_tcg_data.py`: **PASS**.
- `py -3 tools/validate_all_decks.py`: **PASS** (871 decks, 0 name errors).
- `git diff --check`: **PASS**.
- Full `make firered -j12` build: **EXIT 0**.
- `pokefirered.gba` timestamp: **2026-12-05 18:33:01**.
- EWRAM 94.30% (247,192 B / 256 KiB), IWRAM 87.23% (28,584 B / 32 KiB),
  ROM 46.21% (15,505,304 B / 32 MiB). Only the standard linker RWX-segment
  warning remains.
- ROM SHA-256: `9B377C7AB75C0BDB6F433DA897D1BB9F24D8CEE5A901F66A22EB7189A8BFF97A`.

### 44.12 Hand HP text and Trainer labels

- HAND HP strings are built as one combined right-aligned string:
  `HP/ MAX` (for example `50/ 50`). This removes both the duplicated
  `50/ / 50` and the gap before the slash.
- `ITEM`/`SUPPORTER` are right-aligned with `GetStringRightAlignXOffset()`
  using the same right edge as the numeric HP field (x = 84 + 18 = 102 in the
  hand card), so both labels end on the same vertical line.
- Trainer cards print their card name on the upper row, in the space that is
  occupied by the HP bar on Pokémon cards. Pokémon cards still show no name.
- The lower row remains card number on the left and HP or ITEM/SUPPORTER on
  the right.

### 44.13 H3.46 build (2026-12-05)

- `py -3 tools/audit_tcg_data.py`: **PASS**.
- `py -3 tools/validate_all_decks.py`: **PASS** (871 decks, 0 name errors).
- `git diff --check`: **PASS**.
- Full `make firered -j12` build: **EXIT 0**.
- `pokefirered.gba` timestamp: **2026-12-05 19:01:41**.
- EWRAM 94.30% (247,192 B / 256 KiB), IWRAM 87.23% (28,584 B / 32 KiB),
  ROM 46.21% (15,505,432 B / 32 MiB). Only the standard linker RWX-segment
  warning remains.
- ROM SHA-256: `530B2FEACC9B3B13F9F3A4C623F9C9436E08BA7508218029C637D4D42F2970AA`.

## 45. Music replacement implementation

The FireRed-only music implementation is documented in
[`docs/tcg_music_plan.md`](tcg_music_plan.md). The final scope keeps Hoenn and
Emerald music out of the replacement set. Of 98 FireRed BGM candidates, 81 are
replaced with TCG tracks and 17 are deliberately kept original. The
deduplicated TCG catalogue still contains 51 musical tracks after collapsing
TCG1/TCG2 duplicates.

H3.37 replaced the earlier m4a/CGB experiment with the GBS interpreter
architecture from `PokemonHnS-Development/master`. The TCG songs are no longer
converted to `Nxx`/`TIE` data; they are emitted as GBS assembly by
`tools/port_tcg_music.py`, executed by `src/gbs.c`, and played through the GBA
CGB channels. Generated tracks live under `sound/songs/tcg/` and are compiled
by the normal `make firered` audio rules. `sound/song_table.inc` keeps the
original `gSongTable` and registers 81 `song_gbs` entries in `gGBSSongTable`,
which `GetSong` consults before falling back to the vanilla table. Sound
effects and `MUS_DUMMY` are untouched.

### 45.1 H3.34 build (2026-12-06)

- `py -3 tools/audit_tcg_data.py`: **PASS**.
- `py -3 tools/validate_all_decks.py`: **PASS** (871 decks, 0 name errors).
- `git diff --check`: **PASS**.
- Full `make firered -j12` build: **EXIT 0**.
- `pokefirered.gba` timestamp: **2026-12-06 03:03:55**.
- EWRAM 94.30% (247,192 B / 256 KiB), IWRAM 87.23% (28,584 B / 32 KiB),
  ROM 45.78% (15,360,452 B / 32 MiB). Only the standard linker RWX-segment
  warning remains.
- ROM SHA-256: `8312C84BBC3F3D18BDA2A830E8D75065F0248AB52E246D85374242DFB99B0D18`.

### 45.2 H3.35 m4a audio hang fix (historical, superseded by H3.37)

This section documents the intermediate m4a/CGB pipeline. It is kept for
history only; H3.37 removed that pipeline in favour of the GBS interpreter.

The H3.34 build emitted `TIE` for notes longer than 96 ticks but did not emit
the paired `EOT`. In `m4a`, `TIE`/`EOT` are note commands; an unterminated tie
corrupts the channel command stream and can freeze the mixer on the first long
note. Long notes now use consecutive `Nxx` retriggers with the correct total
duration, `TEMPO` is written only on track 1, and the generator validates every
song before writing it.

`tools/port_tcg_music.py` now rejects `TIE`/`EOT`, zero-tick `GOTO` loops,
cross-track or missing labels, unsupported `Nxx`/`Wxx` values, out-of-range
`VOICE`/`VOL`/`PAN`, `TEMPO` outside track 1, wrong track counts/pointers and
missing `.align 2`.

- `py -3 tools/port_tcg_music.py`: **PASS** (51 tracks regenerated and validated).
- `py -3 tools/audit_tcg_data.py`: **PASS**.
- `py -3 tools/validate_all_decks.py`: **PASS** (871 decks, 0 name errors).
- `git diff --check`: **PASS**.
- Full `make firered -j12` build: **EXIT 0**.
- `pokefirered.gba` timestamp: **2026-12-06 03:41:20**.
- EWRAM 94.30% (247,192 B / 256 KiB), IWRAM 87.23% (28,584 B / 32 KiB),
  ROM 45.77% (15,357,800 B / 32 MiB). Only the standard linker RWX-segment
  warning remains.
- ROM SHA-256: `363A4A8ACF47F5726CA21BBC922B741E0ED8CB818EC19466BE66243B0A427845`.

### 45.3 H3.37 GBS interpreter port (2026-12-06)

The previous route either hung on the first map or produced silent BGM because
it converted the TCG note stream to m4a/CGB voices. H3.37 replaces it with the
exact playback mechanism used by `PokemonHnS-Development/master`.

Ported files:

| File | Role |
|:--|:--|
| `src/gbs.c` | GBS command interpreter, note timing and CGB register writes |
| `include/gbs.h` | `GBSTrack` overlay and GBS command/channel enums |
| `src/data/gbs.h` | GBC frequency table, TCG wave instruments, noise groups |
| `asm/macros/gbs.inc` | `gbs_switch`, `note`, `rest`, `note_type`, `volume_envelope`, `duty_cycle`, `stereo_panning`, `sound_loop`, `sound_jump`, `sound_ret` |

Integration points:

1. `MPlayExtender` installs `ply_gbs_switch` in jump-table slot 5 (command
   `0xB6`, `GBP`). `0xB6` is unused by the vanilla m4a command set.
2. A GBS track begins with `gbs_switch <channel>`: `KEYSH 0`, the m4a tempo
   command and `GBP`. `ply_gbs_switch` sets `gbsIdentifier` and initialises
   `struct GBSTrack` over the existing `MusicPlayerTrack`.
3. `MPlayMain` dispatches to `GBSMain` when the upper nibble of
   `patternLevel` (the shared `gbsIdentifier` field) is non-zero. `TrackStop`
   calls `GBSTrack_Stop` for GBS tracks.
4. `GetSong` searches `gGBSSongTable` first. `m4aSongNumStart`,
   `m4aSongNumStartOrChange`, `m4aSongNumStop` and `m4aSongNumContinue` all use
   it, so start and stop always resolve to the same GBS header. `gSongTable`
   is never rewritten.
5. `asm/macros/m4a.inc` gains the `song_gbs` macro. `sound/song_table.inc`
   keeps the vanilla entries and appends 81 `song_gbs` records plus a
   `0xFFFFFFFF` terminator.

Converter behaviour (`tools/port_tcg_music.py`):

- The TCG note encoding (pitch high nibble, `length - 1` low nibble) is
  identical to GBS, so notes and rests pass through unchanged.
- `speed N` becomes `note_type N`. A GBS tempo of 256 makes a note of length
  `L` last exactly `N * L` frames, matching the TCG engine.
- `volume_envelope`, `duty`, `wave`, `stereo_panning` and `preset` map to their
  GBS equivalents. On the wave channel the wave index occupies the envelope
  low nibble, as in the GBS interpreter.
- `Loop`, `music_call` and `music_ret` are expanded; `MainLoop`/`EndMainLoop`
  become a label plus `sound_jump`; `music_end` becomes `sound_ret`.
- The TCG wave instruments replace the Crystal patterns in `src/data/gbs.h`.
- The generator is idempotent: it rewrites only the `gGBSSongTable` block.

H3.37 validation:

- `py -3 tools/port_tcg_music.py --write-table`: **PASS** (51 GBS tracks, 81
  registrations).
- `py -3 tools/audit_tcg_data.py`: **PASS**.
- `py -3 tools/validate_all_decks.py`: **PASS** (871 decks, 0 name errors).
- `git diff --check`: **PASS**.
- Full `make firered -j12` build: **EXIT 0**.
- EWRAM 94.30% (247,192 B / 256 KiB), IWRAM 87.24% (28,588 B / 32 KiB),
  ROM 46.44% (15,581,880 B / 32 MiB). Only the standard linker RWX-segment
  warning remains.
- ROM SHA-256:
  `E9F446CA988AF4F29DDAB7DCB81620CA5641098550A39540CF1790EFE6A99363`.

### 45.4 H3.38 metallic timbre fix (2026-12-06)

The first GBS build still layered a strong metallic tone over the music. Two
root causes were found by comparing the TCG engine with the ported GBS engine.

**Ch4 noise instruments.** The port reused Crystal/HnS noise groups. Several of
those groups contain `NR43` bytes with bit 3 set, selecting the 7-bit LFSR
(robotic/metallic noise). Every TCG noise instrument in
`poketcg2-en/src/audio/noise_instruments.asm` is 15-bit. H3.38 generates a
TCG-derived group: each instrument is decoded from its `pan`, `NR41`, `NR42`,
`NR44`, initial `NR43` and `NR43` sequence; one GBS triplet is emitted per step
with the hardware envelope decay applied; a silent triplet stops the noise at
the end of the TCG sequence. GBS noise steps now run one byte per frame, as in
the TCG engine. A static check confirms zero 7-bit LFSR values in the TCG
source and in the emitted C table.

**Ch3 wave volume.** `LoadWavePattern` wrote `velocity << 5`, while the TCG
engine writes its volume nibble directly to `NR32` (`volume << 4`). The old
shift produced half volume or mute depending on the TCG volume value, which
changed the wave timbre and exposed the noise layer. It now uses
`velocity << 4`.

Verified without changes: TCG1 `dn` wave nibbles pack to the same bytes as the
TCG2 `db` tables, so the wave order and high-nibble-first packing are correct;
`duty` maps to the same `NR11`/`NR21` bits; vibrato is not applied and `NR10`
is cleared, so no FM-like modulation or carried sweep is introduced;
`SoundInit` keeps `SOUND_ALL_MIX_FULL` like HnS and the GBS master volume is
reduced to `NR50` `0x55`.

H3.38 validation:

- `py -3 tools/port_tcg_music.py`: **PASS** (51 GBS tracks regenerated).
- `py -3 tools/port_tcg_music.py --no-generate --verify`: **PASS**.
- `py -3 tools/audit_tcg_data.py`: **PASS**.
- `py -3 tools/validate_all_decks.py`: **PASS** (871 decks, 0 errors).
- `git diff --check`: **PASS**.
- Full `make firered -j12` build: **EXIT 0**.
- EWRAM 94.30% (247,192 B / 256 KiB), IWRAM 87.24% (28,588 B / 32 KiB),
  ROM 46.44% (15,582,072 B / 32 MiB).
- ROM SHA-256:
  `4814296A4488880B8A89D5DAA6E7512ED65408AB768A3FD44FCDD5D55F2723F9`.

## 46. TCG battle message style audit (H3.39)

H3.39 compares every player-visible TCG battle string against the vanilla
FireRed strings in `src/battle_message.c`. The audit covers the central
`tcg_battle_text.h` table and the inline strings in
`battle_controller_player.c`, `battle_controller_opponent.c`, `tcg.c`,
`tcg_field.c` and `battle_util.c`. All placeholders (`{B_PLAYER_NAME}`,
`{B_TRAINER1_NAME}`, `{B_OPPONENT_MON1_NAME}`, `{PKMN}`, card names and battle
control codes) are preserved, and no message path was removed, so every action
still prints text.

### 46.1 Style rules adopted

- Maximum two visible lines per battle message, matching FireRed's battle
  textbox; long sentences are split with `\n` at natural phrase boundaries.
- Sentence case inside sentences: `paralyzed`, `confused`, `burned`,
  `asleep`, `Heads`, `Tails`. Keywords such as `Prize`, `Knocked Out`,
  `Energy`, `Supporter` and `Bench` keep their TCG capitalisation.
- FireRed contractions and cadence: `can't`, `It's`, `There's`, `You already`.
- Entry/switch/retreat use FireRed's trainer language: `used`, `sent out`,
  `Go!`, `Come back!`, `withdrew`.
- Status application and checkup reuse FireRed's exact verbs: `fell asleep`,
  `woke up`, `is fast asleep`, `became confused`, `was poisoned`,
  `was burned`, `was cured of paralysis`, `was healed of its burn`.
- Card and Power announcements use `used`, not `played`, for Trainer Cards,
  matching FireRed's `"<TRAINER> used <ITEM>!"`.
- In-battle evolution uses the old card name as the subject, following
  FireRed's `"<POKEMON> evolved into <EVOLVED>!"` structure.

### 46.2 Comparative table

| Situation | Before (H3.38) | FireRed reference | Applied (H3.39) |
|:--|:--|:--|:--|
| Sleep application | ` is now\nAsleep!` | ` fell asleep!` | ` fell\nasleep!` |
| Sleep checkup (wake) | ` is cured\nof Sleep.` | ` woke up!` | ` woke up!` |
| Sleep checkup (stay) | ` is still\nAsleep.` | ` is fast asleep.` | ` is fast\nasleep.` |
| Paralysis application | ` is now\nParalyzed!` | ` is paralyzed, so it may be unable to move!` | ` is now\nparalyzed!` |
| Paralysis cure | ` is cured\nof Paralysis.` | ` was cured of paralysis!` | ` was cured of\nparalysis!` |
| Paralysis action block | `This {PKMN} is\nparalyzed!` | ` couldn't move because it's paralyzed!` | `It can't move because\nit's paralyzed!` |
| Confusion application | ` is now\nConfused!` | ` became confused!` | ` became\nconfused!` |
| Confusion (foe) | `The foe's {PKMN}\nis Confused!` | ` became confused!` | `The foe's {PKMN}\nbecame confused!` |
| Sleep action block | `This {PKMN} is\nasleep!` | ` is fast asleep.` | `It can't move because\nit's fast asleep!` |
| Poison application | ` is now\nPoisoned!` | ` was poisoned!` | ` was\npoisoned!` |
| Burn application | ` is now\nBurned!` | ` was burned!` | ` was\nburned!` |
| Burn cure | ` is cured\nof Burn.` | ` was healed of its burn!` | ` was healed of\nits burn!` |
| Player sleep | `Your {PKMN} is\nnow Asleep!` | ` fell asleep!` | `Your {PKMN}\nfell asleep!` |
| Powers blocked | `{PKMN} Powers\nare blocked!` | `Pokémon` / ability text | `Pokémon Powers\nare blocked!` |
| Trainer card use | `<Trainer> played\n<Card>!` | `<TRAINER> used <ITEM>!` | `<Trainer> used\n<Card>!` |
| Opponent card use | `The foe played\n<Card>!` / `Foe <Trainer> played` | `<TRAINER> used <ITEM>!` | `The foe used\n<Card>!` / `<Trainer> used` |
| Switch to Active | `<name> switched to\nthe Active spot!` | `Go! <POKEMON>!` | `<name>, go!` |
| Retreat | `<name> retreated to\nthe Bench!` | `<POKEMON>, that's enough! Come back!` | `<name>, come back!` |
| Opponent switch | `The foe switched\nPokemon!` | ` sent out <POKEMON>!` | `The foe sent out\na {PKMN}!` |
| Opponent evolution | `A foe Pokemon\nevolved!` | ` evolved into <EVOLVED>!` | `The foe's {PKMN}\nevolved!` |
| Player evolution | `Evolved into\n<New>!` | `<POKEMON> evolved into <EVOLVED>!` | `<Old> evolved into\n<New>!` |
| Evolution (foe) | `A foe {PKMN}\nevolved!` | ` evolved into <EVOLVED>!` | `The foe's {PKMN}\nevolved!` |
| Stat rose (player) | `'s attack\nrose!` | `'s Attack rose!` | `'s Attack\nrose!` |
| Stat rose (foe) | `The foe's attack\nrose!` | `'s Attack rose!` | `The foe's Attack\nrose!` |
| Cannot retreat | `Unable to Retreat.` | `can't escape!` / `can't move!` | `It can't retreat\nright now!` |
| No Bench | `No {PKMN} on\nthe Bench.` | `There's no one on the Bench!` | `There's no one\non the Bench.` |
| Already retreated | `Already retreated\nthis turn!` | `It already moved!` | `It already\nretreated!` |
| Bench cannot retreat | `Bench PKMN cannot\nretreat!` | `can't move!` | `A Benched {PKMN}\ncan't retreat!` |
| Choose new Active | `Choose a Benched\nPKMN to become Active!` | `Choose a POKéMON.` | `Choose your new\nActive {PKMN}!` |
| Must choose Active | `You must choose a\nnew Active PKMN!` | `You must choose a POKéMON!` | `You must choose a\nnew Active {PKMN}!` |
| Energy already attached | `Energy was already\nattached this turn!` | `can't use that now!` | `You already attached\nEnergy this turn!` |
| First-turn attack | `Turn 1: Cannot attack!` | `can't move!` | `You can't attack\non the first turn!` |
| Supporter limit | `You can only play one\nSupporter per turn!` | `can't use that now!` | `You can only use one\nSupporter per turn!` |
| Card cannot be used | `This card cannot be used\nright now!` | `can't use that now!` | `This card can't be used\nright now!` |
| Coin flip | `Coin flip: HEADS!` / `TAILS!` | sentence-case battle text | `Coin flip: Heads!` / `Tails!` |
| Intro coin flip | `Coin flip: HEADS!` | sentence-case battle text | `Coin flip: Heads!` |
| Prize draw | ` drew a Prize!` | TCG-specific | unchanged |
| Knocked Out | ` was Knocked\nOut!` | `<POKEMON> fainted!` | unchanged (TCG term) |
| Generic effect fallback | `<Card>'s\neffect resolved!` | `<TRAINER> used <ITEM>!` | unchanged (fallback only) |
| Inline "Pokemon" | `...a foe Pokemon!` | `POKéMON` / `{PKMN}` | `...a foe {PKMN}!` |
| Inline effect line lengths | `Healing Wind healed 20 HP from each Pokemon!` | two-line battle text | `Healing Wind healed\n20 HP from each {PKMN}!` |

### 46.3 Scope notes

- `battle_message.c` only contains the seven TCG intro mappings
  (`STRINGID_TCG_*`). All other battle text lives in `tcg_battle_text.h` and
  the TCG battle controllers, so those files were audited too.
- No new message was added to a path that previously printed nothing; the
  H3.24 "never silent" rule is preserved.
- TCG-specific terms (`Prize`, `Knocked Out`, `Bench`, `Energy`, `Supporter`,
  `Active`) are kept because they are the game's rules vocabulary. FireRed
  grammar and sentence case are applied around them.

### 46.4 H3.39 validation

- `py -3 tools/audit_tcg_data.py`: **PASS** (463 cards, 394 moves, 624
  trainers/decks).
- `py -3 tools/validate_all_decks.py`: **PASS** (871 decks, 0 errors).
- `git diff --check`: **PASS**.
- Full `make firered -j12` build: **EXIT 0**.
- EWRAM 94.30% (247,192 B / 256 KiB), IWRAM 87.24% (28,588 B / 32 KiB),
  ROM 46.44% (15,582,040 B / 32 MiB).
- ROM SHA-256:
  `F9996132B14FB5F3462DB223A01D5C6A6D46A11374D81040100837609B8953A5`.

## 47. FireRed prefix, retreat and message-centralisation rules (H3.39b)

This follow-up applies six strict rules to the TCG battle text and message
plumbing. It builds on the H3.39 audit.

### 47.1 Opponent naming: "Foe" and "Wild", not "The opposing"

The local expansion `master` branch is the unified Emerald-style table and uses
`sText_FoePkmnPrefix = "The opposing "`. That is not the FireRed convention.
The FireRed build uses `Foe ` for a rival trainer's Pokémon and `Wild ` for a
wild Pokémon; trainer actions use the trainer name/class, as in
`RIVAL BLUE sent out PIDGEOT!` or `ELITE FOUR LORELEI is about to use
SLOWBRO.` TCG now follows that convention:

- Player: `RED`.
- Rival trainer action: trainer name/class.
- Rival Pokémon: `Foe <name>`.
- Wild Pokémon: `Wild <name>`.

No player-facing TCG string uses `The opposing`, `the opposing`,
`opposing Pokémon` or `the opposing player`. The internal `TCG_TEXT_FOE_*`
macro names are kept only for source compatibility; their values use `Foe ` /
`Wild `.

Verified `pret/pokefirered/master:src/battle_message.c` lines:

- `sText_WildPkmnPrefix[] = _("Wild ")`
- `sText_FoePkmnPrefix[] = _("Foe ")`
- `sText_FoePkmnPrefix2[] = _("Foe")`
- `sText_WildPkmnAppeared[] = _("Wild {B_OPPONENT_MON1_NAME} appeared!\p")`
- `sText_Trainer1SentOutPkmn[] = _("{B_TRAINER1_CLASS} {B_TRAINER1_NAME} sent\nout {B_OPPONENT_MON1_NAME}!")`
- `sText_Trainer1WithdrewPkmn[] = _("{B_TRAINER1_CLASS} {B_TRAINER1_NAME}\nwithdrew {B_BUFF1}!")`
- `sText_PkmnThatsEnough[] = _("{B_BUFF1}, that's enough!\nCome back!")`
- `sText_AttackerUsedX[] = _("{B_ATK_NAME_WITH_PREFIX} used\n{B_BUFF2}")`

These replace the previous incorrect assumption that FireRed used
`"The opposing"`. The expansion `master` branch is Emerald-style; the real
FireRed source is the one above.

### 47.2 `POKéMON` vs `{PKMN}`

FireRed's dialogue uses the full `POKéMON` glyph sequence; `{PKMN}` (the
two-glyph compressed token, `PKMN = 53 54` in `charmap.txt`) is reserved for
compressed menu/class contexts. TCG battle dialogue now uses `POKéMON`
everywhere, while trainer-class tables and menu/compressed labels keep
`{PKMN}`. This matches the vanilla split and avoids mixing the two in the same
message box.

### 47.3 Manual Retreat uses the vanilla switch presentation

Manual Retreat is now treated as a standard FireRed switch, not as a generic
card effect:

- Player: `<POKEMON>, that's enough!\nCome back!` then `Go! <NEW_POKEMON>!`.
- Rival: `<TRAINER CLASS> <TRAINER NAME>\nwithdrew <POKEMON>!` then
  `<TRAINER CLASS> <TRAINER NAME> sent\nout <NEW_POKEMON>!`.
- Wild: `Wild <POKEMON>\nwas switched out!` then
  `Wild <NEW_POKEMON>\nstepped in!`.

The shared switch transition now requests the vanilla `B_ANIM_SWITCH_OUT_*`
ball-return animation before committing the new sprite and `B_ANIM_BALL_THROW`
for the send-out. The data swap, status/energy cleanup, `TcgBenchUi` refresh and
`TcgField_CompleteSwitch` invariants are unchanged.

Trainer Cards and move/Power effects that change Pokémon (`Switch`, `Gust of
Wind`, `Whirlwind`, `Roar`, `Super Scoop Up`, etc.) keep their own effect
messages; they do not use the "that's enough!/withdrew" retreat phrases. They
still use the common visual transition because the Active really changes.

### 47.4 Remaining battle strings audited

The same pass also normalised the untouched strings:

- Turn banner: player/trainer/wild name + `'s turn!`.
- Energy attachment: `<TRAINER> attached\n<type> Energy!` and the player
  variant remains `Attached <type> Energy\nto <name>!`.
- Coin flips: `Heads`/`Tails` sentence case.
- Status checkup: `woke up!`, `is fast asleep.`, `was cured of paralysis!`,
  `was healed of its burn!`.
- Action blocks: `It can't move because\nit's fast asleep!` /
  `...it's paralyzed!`.
- Switch/retreat errors: `It can't retreat\nright now!`,
  `It already\nretreated!`, `A Benched POKéMON\ncan't retreat!`.
- Trainer card errors: `This card can't be used\nright now!`,
  `You can only use one\nSupporter per turn!`.
- Evolution errors: `That POKéMON can't\nevolve!`,
  `You can't evolve\non the first turn!`.
- Inline Power/effect lines now use `POKéMON` and explicit two-line breaks.

### 47.5 Single message module

All TCG battle strings now live in `include/tcg_message.h`, the single source of
truth. `include/tcg_battle_text.h` was removed. `src/tcg_message.c` owns:

- The sequential message queue, fallback printing and UI suspension.
- Deferred effect-message queue.
- Shared name/prefix helpers:
  `TcgMessage_GetSideName`, `TcgMessage_GetSlotName`,
  `TcgMessage_GetBattlerName`.
- Shared retreat builders:
  `TcgMessage_BuildPlayerRetreat`, `TcgMessage_BuildOpponentRetreat`.
- Shared card formatters:
  `TcgMessage_BuildPlayerTrainerResult`,
  `TcgMessage_BuildOpponentTrainerResult`,
  `TcgMessage_BuildOpponentPlay`,
  `TcgMessage_BuildPlayerPlay`,
  `TcgMessage_BuildPlayerPlace`.

The battle controllers, `tcg.c`, `tcg_field.c`, `tcg_turn.c`,
`battle_message.c` and the battle utilities now consume those helpers instead of
composing their own strings. No message path was removed, so the H3.24
"never silent" rule is preserved.

### 47.6 Player / trainer / wild asymmetry

Every catalog entry was checked for the three possible actors. The shared
helpers produce the correct subject:

| Context | Player | Rival trainer | Wild |
|:--|:--|:--|:--|
| Draw cards | `RED drew 1 card!` | `LEADER BROCK drew 1 card!` | `Wild Pikachu drew 1 card!` |
| Turn banner | `RED's turn!` | `LEADER BROCK's turn!` | `Wild Pikachu's turn!` |
| Status | `Pikachu became confused!` | `Foe Pikachu became confused!` | `Wild Pikachu became confused!` |
| Switch out | `Pikachu, that's enough!\nCome back!` | `LEADER BROCK\nwithdrew Pikachu!` | `Wild Pikachu\nwas switched out!` |
| Switch in | `Go! Raichu!` | `LEADER BROCK sent\nout Raichu!` | `Wild Raichu\nstepped in!` |

Wild encounters never use a trainer name or a trainer-only phrase.

### 47.7 H3.39h validation

- `py -3 tools/audit_tcg_data.py`: **PASS**.
- `py -3 tools/validate_all_decks.py`: **PASS** (871 decks, 0 errors).
- `git diff --check`: **PASS**.
- Full `make firered -j12` build: **EXIT 0**.
- EWRAM 94.30% (247,192 B / 256 KiB), IWRAM 87.51% (28,676 B / 32 KiB),
  ROM 46.44% (15,582,328 B / 32 MiB).
- ROM SHA-256:
  `8F8BB5526A44508E32111ED10088C8CDF7EE9C0138968C7CF6806042E08E6AEE`.

### 47.9 Complete TCG battle-text audit

Every `TCG_TEXT_*` constant in the central catalog and every inline literal in `src/tcg_message.c` is listed below with its pre-audit value, the FireRed reference, and the final wording. TCG-only rule text has no direct FireRed equivalent and is marked accordingly.

| ID / Constante | Texto anterior | Patrón real FireRed | Texto final corregido |
|:--|:--|:--|:--|
| `TCG_TEXT_POWER_POSSESSIVE` | `'s\n` | `sText_AttackerUsedX` (`{B_ATK_NAME_WITH_PREFIX} used\n{B_BUFF2}`) | `'s\n` |
| `TCG_TEXT_POWER_SUFFIX` | `!` | `sText_AttackerUsedX` (`!`) | `!` |
| `TCG_TEXT_EFFECT_RESOLVED` | `'s\neffect resolved!` | `sText_AttackerUsedX` (efecto resuelto) | `'s\neffect resolved!` |
| `TCG_TEXT_NO_EFFECT` | `It had no effect!` | `sText_ButNoEffect` (`But it had no effect!`) | `It had no effect!` |
| `TCG_TEXT_DREW_CARDS` | ` drew\ncards!` | — (TCG; robo de cartas) | ` drew\ncards!` |
| `TCG_TEXT_COMPUTER_ERROR_RESULT` | `Both players drew\n5 cards; turn ends!` | — (TCG; sin equivalente directo) | `Both players drew\n5 cards; turn ends!` |
| `TCG_TEXT_LASS_RESULT` | `Both players shuffled\nTrainer cards!` | — (TCG; sin equivalente directo) | `Both players shuffled\nTrainer cards!` |
| `TCG_TEXT_RECOVERED_CARD` | ` recovered\na card!` | — (TCG; sin equivalente directo) | ` recovered\na card!` |
| `TCG_TEXT_SHUFFLED_HAND` | ` shuffled their\nhand into the deck!` | — (TCG; sin equivalente directo) | ` shuffled their\nhand into the deck!` |
| `TCG_TEXT_RESTORED` | ` restored\n` | `sText_PkmnRestoredHPUsing` | ` restored\n` |
| `TCG_TEXT_HP_SUFFIX` | `'s HP!` | `sText_PkmnRestoredHPUsing` | `'s HP!` |
| `TCG_TEXT_CURED` | ` cured\n` | `sText_PkmnsItemRestoredStatus` | ` cured\n` |
| `TCG_TEXT_CURED_SUFFIX` | `!` | `sText_PkmnsItemRestoredStatus` | `!` |
| `TCG_TEXT_CURED_SLEEP` | ` woke up!` | `sText_PkmnWokeUp` | ` woke up!` |
| `TCG_TEXT_STILL_ASLEEP` | ` is fast\nasleep.` | `sText_PkmnFastAsleep` | ` is fast\nasleep.` |
| `TCG_TEXT_CURED_PARALYSIS` | ` was cured of\nparalysis!` | `sText_PkmnHealedParalysis` | ` was cured of\nparalysis!` |
| `TCG_TEXT_BETWEEN_TURNS` | `Between Turns.` | `sText_PkmnFellAsleep`, `sText_PkmnWokeUp`, `sText_PkmnFastAsleep`, `sText_PkmnHurtByBurn`, `sText_PkmnHurtByPoison`, `sText_PkmnIsParalyzed`, `sText_PkmnBecameConfused`, `sText_TargetFainted` | `Between Turns.` |
| `TCG_TEXT_KNOCKED_OUT` | ` was Knocked\nOut!` | `sText_TargetFainted` | ` was Knocked\nOut!` |
| `TCG_TEXT_CONFUSED` | ` became\nconfused!` | `sText_PkmnBecameConfused` | ` became\nconfused!` |
| `TCG_TEXT_ASLEEP` | ` fell\nasleep!` | `sText_PkmnFellAsleep` | ` fell\nasleep!` |
| `TCG_TEXT_PARALYZED` | ` is now\nparalyzed!` | `sText_PkmnIsParalyzed` | ` is now\nparalyzed!` |
| `TCG_TEXT_POISONED` | ` was\npoisoned!` | `sText_PkmnWasPoisoned` | ` was\npoisoned!` |
| `TCG_TEXT_BURNED` | ` was\nburned!` | `sText_PkmnWasBurned` | ` was\nburned!` |
| `TCG_TEXT_CURED_BURN` | ` was healed of\nits burn!` | `sText_PkmnsItemHealedBurn` | ` was healed of\nits burn!` |
| `TCG_TEXT_POWERS_BLOCKED` | `POKéMON Powers\nare blocked!` | `sText_PkmnFellAsleep`, `sText_PkmnWokeUp`, `sText_PkmnFastAsleep`, `sText_PkmnHurtByBurn`, `sText_PkmnHurtByPoison`, `sText_PkmnIsParalyzed`, `sText_PkmnBecameConfused`, `sText_TargetFainted` | `POKéMON Powers\nare blocked!` |
| `TCG_TEXT_PASSIVE_POWER` | `This Power is\npassive.` | `sText_PkmnFellAsleep`, `sText_PkmnWokeUp`, `sText_PkmnFastAsleep`, `sText_PkmnHurtByBurn`, `sText_PkmnHurtByPoison`, `sText_PkmnIsParalyzed`, `sText_PkmnBecameConfused`, `sText_TargetFainted` | `This Power is\npassive.` |
| `TCG_TEXT_RETURNED_TO_HAND` | ` returned\nto your hand!` | `sText_PkmnThatsEnough` / `sText_Trainer1WithdrewPkmn` | ` returned\nto your hand!` |
| `TCG_TEXT_SHUFFLED_INTO_DECK` | ` shuffled\ninto the deck!` | `sText_Trainer1WithdrewPkmn` / `sText_PkmnThatsEnough` | ` shuffled\ninto the deck!` |
| `TCG_TEXT_CANNOT_RETREAT` | `It can't retreat\nright now!` | `sText_PkmnThatsEnough`, `sText_Trainer1WithdrewPkmn`, `sText_Trainer1SentOutPkmn`, `sText_WildPkmnAppeared`, `sText_GoPkmn`, `sText_PkmnWasDraggedOut` | `It can't retreat\nright now!` |
| `TCG_TEXT_NO_BENCH` | `There's no one\non the Bench.` | `sText_PkmnThatsEnough`, `sText_Trainer1WithdrewPkmn`, `sText_Trainer1SentOutPkmn`, `sText_WildPkmnAppeared`, `sText_GoPkmn`, `sText_PkmnWasDraggedOut` | `There's no one\non the Bench.` |
| `TCG_TEXT_RETREAT_CHOOSE_BENCH` | `Choose a Benched\nPOKéMON to switch with!` | `sText_PkmnThatsEnough`, `sText_Trainer1WithdrewPkmn`, `sText_Trainer1SentOutPkmn`, `sText_WildPkmnAppeared`, `sText_GoPkmn`, `sText_PkmnWasDraggedOut` | `Choose a Benched\nPOKéMON to switch with!` |
| `TCG_TEXT_NOT_ENOUGH_ENERGY` | `Not enough\nEnergy!` | `sText_PkmnThatsEnough`, `sText_Trainer1WithdrewPkmn`, `sText_Trainer1SentOutPkmn`, `sText_WildPkmnAppeared`, `sText_GoPkmn`, `sText_PkmnWasDraggedOut` | `Not enough\nEnergy!` |
| `TCG_TEXT_MOVE_BLOCKED` | `This move can't\nbe used now!` | `sText_PkmnThatsEnough`, `sText_Trainer1WithdrewPkmn`, `sText_Trainer1SentOutPkmn`, `sText_WildPkmnAppeared`, `sText_GoPkmn`, `sText_PkmnWasDraggedOut` | `This move can't\nbe used now!` |
| `TCG_TEXT_ATTACK_ASLEEP` | `It can't move because\nit's fast asleep!` | `sText_PkmnThatsEnough`, `sText_Trainer1WithdrewPkmn`, `sText_Trainer1SentOutPkmn`, `sText_WildPkmnAppeared`, `sText_GoPkmn`, `sText_PkmnWasDraggedOut` | `It can't move because\nit's fast asleep!` |
| `TCG_TEXT_ATTACK_PARALYZED` | `It can't move because\nit's paralyzed!` | `sText_PkmnThatsEnough`, `sText_Trainer1WithdrewPkmn`, `sText_Trainer1SentOutPkmn`, `sText_WildPkmnAppeared`, `sText_GoPkmn`, `sText_PkmnWasDraggedOut` | `It can't move because\nit's paralyzed!` |
| `TCG_TEXT_BENCH_CANNOT_ATTACK` | `This move can't be used\nfrom the Bench!` | `sText_PkmnThatsEnough`, `sText_Trainer1WithdrewPkmn`, `sText_Trainer1SentOutPkmn`, `sText_WildPkmnAppeared`, `sText_GoPkmn`, `sText_PkmnWasDraggedOut` | `This move can't be used\nfrom the Bench!` |
| `TCG_TEXT_BENCH_CANNOT_RETREAT` | `A Benched POKéMON\ncan't retreat!` | `sText_PkmnThatsEnough`, `sText_Trainer1WithdrewPkmn`, `sText_Trainer1SentOutPkmn`, `sText_WildPkmnAppeared`, `sText_GoPkmn`, `sText_PkmnWasDraggedOut` | `A Benched POKéMON\ncan't retreat!` |
| `TCG_TEXT_RETREAT_ALREADY` | `It already\nretreated!` | `sText_PkmnThatsEnough`, `sText_Trainer1WithdrewPkmn`, `sText_Trainer1SentOutPkmn`, `sText_WildPkmnAppeared`, `sText_GoPkmn`, `sText_PkmnWasDraggedOut` | `It already\nretreated!` |
| `TCG_TEXT_END_TURN_CONFIRM` | `Actions still available.\nEnd the turn?` | `sText_PkmnThatsEnough`, `sText_Trainer1WithdrewPkmn`, `sText_Trainer1SentOutPkmn`, `sText_WildPkmnAppeared`, `sText_GoPkmn`, `sText_PkmnWasDraggedOut` | `Actions still available.\nEnd the turn?` |
| `TCG_TEXT_WHERE_SHOULD_PREFIX` | `Where should\n` | `sText_PkmnThatsEnough`, `sText_Trainer1WithdrewPkmn`, `sText_Trainer1SentOutPkmn`, `sText_WildPkmnAppeared`, `sText_GoPkmn`, `sText_PkmnWasDraggedOut` | `Where should\n` |
| `TCG_TEXT_WHERE_SHOULD_SUFFIX` | ` go?` | `sText_PkmnThatsEnough`, `sText_Trainer1WithdrewPkmn`, `sText_Trainer1SentOutPkmn`, `sText_WildPkmnAppeared`, `sText_GoPkmn`, `sText_PkmnWasDraggedOut` | ` go?` |
| `TCG_TEXT_WHO_EVOLVE_PREFIX` | `Who should evolve\ninto ` | `sText_PkmnThatsEnough`, `sText_Trainer1WithdrewPkmn`, `sText_Trainer1SentOutPkmn`, `sText_WildPkmnAppeared`, `sText_GoPkmn`, `sText_PkmnWasDraggedOut` | `Who should evolve\ninto ` |
| `TCG_TEXT_WHO_EVOLVE_SUFFIX` | `?` | `sText_PkmnThatsEnough`, `sText_Trainer1WithdrewPkmn`, `sText_Trainer1SentOutPkmn`, `sText_WildPkmnAppeared`, `sText_GoPkmn`, `sText_PkmnWasDraggedOut` | `?` |
| `TCG_TEXT_NO_PKMN_EVOLVE` | `There is no POKéMON\nhere to evolve!` | `sText_PkmnThatsEnough`, `sText_Trainer1WithdrewPkmn`, `sText_Trainer1SentOutPkmn`, `sText_WildPkmnAppeared`, `sText_GoPkmn`, `sText_PkmnWasDraggedOut` | `There is no POKéMON\nhere to evolve!` |
| `TCG_TEXT_CANNOT_EVOLVE_INTO_SUFFIX` | ` can't evolve\ninto ` | `sText_PkmnThatsEnough`, `sText_Trainer1WithdrewPkmn`, `sText_Trainer1SentOutPkmn`, `sText_WildPkmnAppeared`, `sText_GoPkmn`, `sText_PkmnWasDraggedOut` | ` can't evolve\ninto ` |
| `TCG_TEXT_GOT_BASIC` | ` got a Basic\nPOKéMON!` | `sText_PkmnThatsEnough`, `sText_Trainer1WithdrewPkmn`, `sText_Trainer1SentOutPkmn`, `sText_WildPkmnAppeared`, `sText_GoPkmn`, `sText_PkmnWasDraggedOut` | ` got a Basic\nPOKéMON!` |
| `TCG_TEXT_TRAINER_NO_SWITCH_BENCH` | `No benched POKéMON\navailable to switch!` | `sText_PkmnThatsEnough`, `sText_Trainer1WithdrewPkmn`, `sText_Trainer1SentOutPkmn`, `sText_WildPkmnAppeared`, `sText_GoPkmn`, `sText_PkmnWasDraggedOut` | `No benched POKéMON\navailable to switch!` |
| `TCG_TEXT_CHOOSE_NEW_ACTIVE` | `Choose your new\nActive POKéMON!` | `sText_PkmnThatsEnough`, `sText_Trainer1WithdrewPkmn`, `sText_Trainer1SentOutPkmn`, `sText_WildPkmnAppeared`, `sText_GoPkmn`, `sText_PkmnWasDraggedOut` | `Choose your new\nActive POKéMON!` |
| `TCG_TEXT_MUST_CHOOSE_ACTIVE` | `You must choose a\nnew Active POKéMON!` | `sText_PkmnThatsEnough`, `sText_Trainer1WithdrewPkmn`, `sText_Trainer1SentOutPkmn`, `sText_WildPkmnAppeared`, `sText_GoPkmn`, `sText_PkmnWasDraggedOut` | `You must choose a\nnew Active POKéMON!` |
| `TCG_TEXT_DRAGGED_OUT` | ` was dragged\nout!` | `sText_PkmnWasDraggedOut` | ` was dragged\nout!` |
| `TCG_TEXT_DEVOLVED` | ` devolved!` | — (TCG; evolución inversa) | ` devolved!` |
| `TCG_TEXT_EVOLVED` | ` evolved!` | `gText_CongratsPkmnEvolved` | ` evolved!` |
| `TCG_TEXT_EVOLVED_INTO` | ` evolved into\n` | `gText_CongratsPkmnEvolved` | ` evolved into\n` |
| `TCG_TEXT_ATTACK_ROSE` | `'s Attack\nrose!` | `sText_PkmnThatsEnough`, `sText_Trainer1WithdrewPkmn`, `sText_Trainer1SentOutPkmn`, `sText_WildPkmnAppeared`, `sText_GoPkmn`, `sText_PkmnWasDraggedOut` | `'s Attack\nrose!` |
| `TCG_TEXT_DEFENSE_ROSE` | `'s Defense\nrose!` | `sText_PkmnThatsEnough`, `sText_Trainer1WithdrewPkmn`, `sText_Trainer1SentOutPkmn`, `sText_WildPkmnAppeared`, `sText_GoPkmn`, `sText_PkmnWasDraggedOut` | `'s Defense\nrose!` |
| `TCG_TEXT_EXCLAMATION` | `!` | `sText_PkmnThatsEnough`, `sText_Trainer1WithdrewPkmn`, `sText_Trainer1SentOutPkmn`, `sText_WildPkmnAppeared`, `sText_GoPkmn`, `sText_PkmnWasDraggedOut` | `!` |
| `TCG_TEXT_THE_CARD` | `The card` | `sText_PkmnThatsEnough`, `sText_Trainer1WithdrewPkmn`, `sText_Trainer1SentOutPkmn`, `sText_WildPkmnAppeared`, `sText_GoPkmn`, `sText_PkmnWasDraggedOut` | `The card` |
| `TCG_TEXT_A_CARD` | `a card` | `sText_PkmnThatsEnough`, `sText_Trainer1WithdrewPkmn`, `sText_Trainer1SentOutPkmn`, `sText_WildPkmnAppeared`, `sText_GoPkmn`, `sText_PkmnWasDraggedOut` | `a card` |
| `TCG_TEXT_ATTACHED` | `Attached ` | `sText_PlayerUsedItem` / `sText_Trainer1UsedItem` | `Attached ` |
| `TCG_TEXT_ENERGY_ALREADY` | `You already attached\nEnergy this turn!` | `sText_PlayerUsedItem` / `sText_Trainer1UsedItem` (efecto TCG) | `You already attached\nEnergy this turn!` |
| `TCG_TEXT_TURN1_NO_ATTACK` | `You can't attack\non the first turn!` | `sText_PlayerUsedItem` / `sText_Trainer1UsedItem` (efecto TCG) | `You can't attack\non the first turn!` |
| `TCG_TEXT_TURN1_NO_ENERGY` | `No Energy is\navailable this turn!` | `sText_PlayerUsedItem` / `sText_Trainer1UsedItem` (efecto TCG) | `No Energy is\navailable this turn!` |
| `TCG_TEXT_ENERGY_REMOVED` | `'s Energy\nwas removed` | — (TCG; retirada de Energía) | `'s Energy\nwas removed` |
| `TCG_TEXT_ENERGY_GENERATED` | `Generated a\n` | — (TCG; generación de Energía) | `Generated a\n` |
| `TCG_TEXT_ENERGY_GENERATED_SUFFIX` | ` Energy!` | — (TCG; generación de Energía) | ` Energy!` |
| `TCG_TEXT_TURN1_NO_ENERGY_MSG` | `No Energy this turn.` | `sText_PlayerUsedItem` / `sText_Trainer1UsedItem` (efecto TCG) | `No Energy this turn.` |
| `TCG_TEXT_TURN1_NO_SUPPORTER` | `You can't use a Supporter\non the first turn!` | `sText_PlayerUsedItem` / `sText_Trainer1UsedItem` (efecto TCG) | `You can't use a Supporter\non the first turn!` |
| `TCG_TEXT_SUPPORTER_ALREADY` | `You can only use one\nSupporter per turn!` | `sText_PlayerUsedItem` / `sText_Trainer1UsedItem` (efecto TCG) | `You can only use one\nSupporter per turn!` |
| `TCG_TEXT_TRAINER_GENERIC` | `This card can't be used\nright now!` | `sText_PlayerUsedItem` / `sText_Trainer1UsedItem` (efecto TCG) | `This card can't be used\nright now!` |
| `TCG_TEXT_TRAINER_HAY_FEVER` | `Hay Fever prevents\nItem cards!` | `sText_PlayerUsedItem` / `sText_Trainer1UsedItem` (efecto TCG) | `Hay Fever prevents\nItem cards!` |
| `TCG_TEXT_TRAINER_NO_TARGET` | `No valid target for\nthis card!` | `sText_PlayerUsedItem` / `sText_Trainer1UsedItem` (efecto TCG) | `No valid target for\nthis card!` |
| `TCG_TEXT_TRAINER_BENCH_FULL` | `The Bench is full!` | `sText_PlayerUsedItem` / `sText_Trainer1UsedItem` (efecto TCG) | `The Bench is full!` |
| `TCG_TEXT_TRAINER_NO_DAMAGE` | `That POKéMON has no\ndamage to heal!` | `sText_PlayerUsedItem` / `sText_Trainer1UsedItem` (efecto TCG) | `That POKéMON has no\ndamage to heal!` |
| `TCG_TEXT_TRAINER_NO_STATUS` | `That POKéMON has no\nSpecial Condition!` | `sText_PlayerUsedItem` / `sText_Trainer1UsedItem` (efecto TCG) | `That POKéMON has no\nSpecial Condition!` |
| `TCG_TEXT_TRAINER_NO_ENERGY` | `Not enough Energy to\ndiscard!` | `sText_PlayerUsedItem` / `sText_Trainer1UsedItem` (efecto TCG) | `Not enough Energy to\ndiscard!` |
| `TCG_TEXT_TRAINER_DECK_EMPTY` | `Your deck is empty!` | `sText_PlayerUsedItem` / `sText_Trainer1UsedItem` (efecto TCG) | `Your deck is empty!` |
| `TCG_TEXT_TRAINER_NO_EVOLUTION` | `No valid evolution\ntarget!` | `sText_PlayerUsedItem` / `sText_Trainer1UsedItem` (efecto TCG) | `No valid evolution\ntarget!` |
| `TCG_TEXT_NO_ACTIVE` | `There's no Active\nPOKéMON!` | `sText_PlayerUsedItem` / `sText_Trainer1UsedItem` (efecto TCG) | `There's no Active\nPOKéMON!` |
| `TCG_TEXT_POWER_BLOCKED_STATUS` | `This POKéMON can't\nuse its Power!` | `sText_PlayerUsedItem` / `sText_Trainer1UsedItem` (efecto TCG) | `This POKéMON can't\nuse its Power!` |
| `TCG_TEXT_POWER_ALREADY` | `This Power was already\nused this turn!` | `sText_PlayerUsedItem` / `sText_Trainer1UsedItem` (efecto TCG) | `This Power was already\nused this turn!` |
| `TCG_TEXT_POWER_BLOCKED_GLOBAL` | `POKéMON Powers are\nblocked this turn!` | `sText_PlayerUsedItem` / `sText_Trainer1UsedItem` (efecto TCG) | `POKéMON Powers are\nblocked this turn!` |
| `TCG_TEXT_CARD_PLAY_FAILED` | `That card can't be\nplayed here!` | `sText_PlayerUsedItem` / `sText_Trainer1UsedItem` (efecto TCG) | `That card can't be\nplayed here!` |
| `TCG_TEXT_FOE_FIELD` | `You can't use\nthe foe's field!` | `sText_PlayerUsedItem` / `sText_Trainer1UsedItem` (efecto TCG) | `You can't use\nthe foe's field!` |
| `TCG_TEXT_DISABLED_PREFIX` | `{COLOR 8}{SHADOW 0}` | `sText_PlayerUsedItem` / `sText_Trainer1UsedItem` (efecto TCG) | `{COLOR 8}{SHADOW 0}` |
| `TCG_TEXT_ENERGY_TO` | ` Energy\nto ` | `sText_PlayerUsedItem` / `sText_Trainer1UsedItem` (efecto TCG) | ` Energy\nto ` |
| `TCG_TEXT_WHAT_WILL` | `What will ` | — (menú TCG; sin equivalente directo) | `What will ` |
| `TCG_TEXT_DO` | ` do?` | — (menú TCG; sin equivalente directo) | ` do?` |
| `TCG_TEXT_FOE_IN_PLAY` | `A foe is in play.\n{B_BUTTON}BACK` | — (menú TCG; sin equivalente directo) | `A foe is in play.\n{B_BUTTON}BACK` |
| `TCG_TEXT_DO_WHAT_WITH` | `Do what with\nthis POKéMON?` | — (menú TCG; sin equivalente directo) | `Do what with\nthis POKéMON?` |
| `TCG_TEXT_SELECT_PKMN` | `Select a POKéMON.\n{B_BUTTON}CANCEL` | — (menú TCG; sin equivalente directo) | `Select a POKéMON.\n{B_BUTTON}CANCEL` |
| `TCG_TEXT_ACTION_MENU_MAIN` | `PLAY{CLEAR_TO 56}DECK\nHAND{CLEAR_TO 56}END TURN` | — (menú TCG; sin equivalente directo) | `PLAY{CLEAR_TO 56}DECK\nHAND{CLEAR_TO 56}END TURN` |
| `TCG_TEXT_BENCH_EMPTY` | `That Bench slot is\nempty!` | — (menú TCG; sin equivalente directo) | `That Bench slot is\nempty!` |
| `TCG_TEXT_BENCH_OCCUPIED` | `That Bench slot is\nalready occupied!` | — (menú TCG; sin equivalente directo) | `That Bench slot is\nalready occupied!` |
| `TCG_TEXT_BENCH_FULL` | `The Bench is full!` | — (menú TCG; sin equivalente directo) | `The Bench is full!` |
| `TCG_TEXT_ACTION_MENU_ACTIVE` | `FIGHT{CLEAR_TO 56}ENERGY\nSUMMARY{CLEAR_TO 56}DONE` | — (menú TCG; sin equivalente directo) | `FIGHT{CLEAR_TO 56}ENERGY\nSUMMARY{CLEAR_TO 56}DONE` |
| `TCG_TEXT_ACTION_MENU_BENCH` | `FIGHT{CLEAR_TO 56}ENERGY\nSUMMARY{CLEAR_TO 56}DONE` | — (menú TCG; sin equivalente directo) | `FIGHT{CLEAR_TO 56}ENERGY\nSUMMARY{CLEAR_TO 56}DONE` |
| `TCG_TEXT_ACTION_MENU_ACTIVE_GRAY` | `FIGHT{CLEAR_TO 56}{COLOR 8}{SHADOW 0}ENERGY{COLOR 13}{SHADOW 15}\nSUMMARY{CLEAR_TO 56}DONE` | — (menú TCG; sin equivalente directo) | `FIGHT{CLEAR_TO 56}{COLOR 8}{SHADOW 0}ENERGY{COLOR 13}{SHADOW 15}\nSUMMARY{CLEAR_TO 56}DONE` |
| `TCG_TEXT_ACTION_MENU_BENCH_GRAY` | `FIGHT{CLEAR_TO 56}{COLOR 8}{SHADOW 0}ENERGY{COLOR 13}{SHADOW 15}\nSUMMARY{CLEAR_TO 56}DONE` | — (menú TCG; sin equivalente directo) | `FIGHT{CLEAR_TO 56}{COLOR 8}{SHADOW 0}ENERGY{COLOR 13}{SHADOW 15}\nSUMMARY{CLEAR_TO 56}DONE` |
| `TCG_TEXT_ACTION_MENU_ACTIVE_FIGHT_GRAY` | `{COLOR 8}{SHADOW 0}FIGHT{CLEAR_TO 56}ENERGY{COLOR 13}{SHADOW 15}\nSUMMARY{CLEAR_TO 56}DONE` | — (menú TCG; sin equivalente directo) | `{COLOR 8}{SHADOW 0}FIGHT{CLEAR_TO 56}ENERGY{COLOR 13}{SHADOW 15}\nSUMMARY{CLEAR_TO 56}DONE` |
| `TCG_TEXT_ACTION_MENU_BENCH_FIGHT_GRAY` | `{COLOR 8}{SHADOW 0}FIGHT{CLEAR_TO 56}ENERGY{COLOR 13}{SHADOW 15}\nSUMMARY{CLEAR_TO 56}DONE` | — (menú TCG; sin equivalente directo) | `{COLOR 8}{SHADOW 0}FIGHT{CLEAR_TO 56}ENERGY{COLOR 13}{SHADOW 15}\nSUMMARY{CLEAR_TO 56}DONE` |
| `TCG_TEXT_ACTION_MENU_ACTIVE_BOTH_GRAY` | `{COLOR 8}{SHADOW 0}FIGHT{CLEAR_TO 56}ENERGY{COLOR 13}{SHADOW 15}\nSUMMARY{CLEAR_TO 56}DONE` | — (menú TCG; sin equivalente directo) | `{COLOR 8}{SHADOW 0}FIGHT{CLEAR_TO 56}ENERGY{COLOR 13}{SHADOW 15}\nSUMMARY{CLEAR_TO 56}DONE` |
| `TCG_TEXT_ACTION_MENU_BENCH_BOTH_GRAY` | `{COLOR 8}{SHADOW 0}FIGHT{CLEAR_TO 56}ENERGY{COLOR 13}{SHADOW 15}\nSUMMARY{CLEAR_TO 56}DONE` | — (menú TCG; sin equivalente directo) | `{COLOR 8}{SHADOW 0}FIGHT{CLEAR_TO 56}ENERGY{COLOR 13}{SHADOW 15}\nSUMMARY{CLEAR_TO 56}DONE` |
| `TCG_TEXT_ACTION_MENU_FOE` | `-----{CLEAR_TO 56}-----\nSUMMARY{CLEAR_TO 56}DONE` | — (menú TCG; sin equivalente directo) | `-----{CLEAR_TO 56}-----\nSUMMARY{CLEAR_TO 56}DONE` |
| `TCG_TEXT_RETREAT_LABEL` | `Retreat` | — (menú TCG; sin equivalente directo) | `Retreat` |
| `TCG_TEXT_COST_PREFIX` | `COST/` | — (menú TCG; sin equivalente directo) | `COST/` |
| `TCG_TEXT_DAMAGE_SUFFIX` | ` DMG` | — (menú TCG; sin equivalente directo) | ` DMG` |
| `TCG_TEXT_PARTNER_PREFIX` | `Partner will use:\n` | — (menú TCG; sin equivalente directo) | `Partner will use:\n` |
| `TCG_TEXT_CHOOSE_PKMN` | `Choose a POKéMON\nfor ` | `gText_ChoosePokemon` (selección) | `Choose a POKéMON\nfor ` |
| `TCG_TEXT_CHOOSE_FOE_PKMN` | `Choose the target\nPOKéMON for ` | `gText_ChoosePokemon` (selección) | `Choose the target\nPOKéMON for ` |
| `TCG_TEXT_COIN_HEADS` | `Coin flip: Heads!` | — (TCG; moneda) | `Coin flip: Heads!` |
| `TCG_TEXT_COIN_TAILS` | `Coin flip: Tails!` | — (TCG; moneda) | `Coin flip: Tails!` |
| `TCG_TEXT_COIN_FLIP_PREFIX` | `Coin flip: ` | — (TCG; moneda) | `Coin flip: ` |
| `TCG_TEXT_COIN_MULTI_SUFFIX` | `/3 heads!` | — (TCG; moneda) | `/3 heads!` |
| `TCG_TEXT_PRIZE_DREW` | ` drew a Prize!` | — (TCG; Premios) | ` drew a Prize!` |
| `TCG_TEXT_PRIZE_DREW_MULTI_PREFIX` | ` drew\n` | — (TCG; Premios) | ` drew\n` |
| `TCG_TEXT_PRIZES_SUFFIX` | ` Prizes!` | — (TCG; Premios) | ` Prizes!` |
| `TCG_TEXT_ALL_PRIZES` | ` took all\nthe Prizes!` | — (TCG; Premios) | ` took all\nthe Prizes!` |
| `TCG_TEXT_SINKHOLE` | `Sinkhole: 20 damage!` | — (TCG; sin equivalente directo) | `Sinkhole: 20 damage!` |
| `TCG_TEXT_PLAYER_BENCH_OUT` | `No Benched POKéMON!\nYou lose!` | — (TCG; Bench Out) | `No Benched POKéMON!\nYou lose!` |
| `TCG_TEXT_BATTLE_DRAW` | `The battle ended\nin a draw!` | `sText_PlayerBattledToDrawTrainer1` | `The battle ended\nin a draw!` |
| `TCG_TEXT_TURN_PLAYER_SUFFIX` | `'s turn!` | `sText_WildPkmnAppeared`, `sText_Trainer1SentOutPkmn`, `sText_GoPkmn`, `{B_TRAINER1_NAME_WITH_CLASS}` | `'s turn!` |
| `TCG_TEXT_NO_ENERGY_AVAILABLE` | `No Energy is available\nthis turn!` | `sText_WildPkmnAppeared`, `sText_Trainer1SentOutPkmn`, `sText_GoPkmn`, `{B_TRAINER1_NAME_WITH_CLASS}` | `No Energy is available\nthis turn!` |
| `TCG_TEXT_WILD_CONFIRM_PREFIX` | `Do you want to battle\nwild ` | `sText_WildPkmnAppeared` | `Do you want to battle\nwild ` |
| `TCG_TEXT_WILD_CONFIRM_SUFFIX` | `?` | `sText_WildPkmnAppeared` | `?` |
| `TCG_TEXT_INTRO_DRAW_TRAINER` | `{B_PLAYER_NAME} and {B_TRAINER1_NAME_WITH_CLASS}\ndrew 5 cards!\p` | `{B_TRAINER1_NAME_WITH_CLASS}` (`sText_Trainer1SentOutPkmn` pattern) | `{B_PLAYER_NAME} and {B_TRAINER1_NAME_WITH_CLASS}\ndrew 5 cards!\p` |
| `TCG_TEXT_INTRO_DRAW_WILD` | `{B_PLAYER_NAME} drew 5 cards!\p` | — (TCG; robo inicial) | `{B_PLAYER_NAME} drew 5 cards!\p` |
| `TCG_TEXT_INTRO_FIRST_PLAYER` | `Coin flip: Heads!\n{B_PLAYER_NAME} takes the 1st turn!\p` | — (TCG; moneda inicial) | `Coin flip: Heads!\n{B_PLAYER_NAME} takes the 1st turn!\p` |
| `TCG_TEXT_INTRO_FIRST_OPPONENT` | `Coin flip: Tails!\n{B_TRAINER1_NAME_WITH_CLASS} takes the 1st turn!\p` | `{B_TRAINER1_NAME_WITH_CLASS}` (`sText_Trainer1...` pattern) | `Coin flip: Tails!\n{B_TRAINER1_NAME_WITH_CLASS} takes the 1st turn!\p` |
| `TCG_TEXT_INTRO_FIRST_WILD` | `Coin flip: Tails!\pWild {B_OPPONENT_MON1_NAME}\ntakes the 1st turn!\p` | `sText_WildPkmnAppeared` | `Coin flip: Tails!\pWild {B_OPPONENT_MON1_NAME}\ntakes the 1st turn!\p` |
| `TCG_TEXT_INTRO_CHOOSE_BASIC` | `Choose a Basic POKéMON\nto place in the Arena.\p` | `gText_ChoosePokemon` | `Choose a Basic POKéMON\nto place in the Arena.\p` |
| `TCG_TEXT_MUST_PLACE_ACTIVE` | `You must place an\nActive POKéMON first!` | — (TCG; colocación inicial) | `You must place an\nActive POKéMON first!` |
| `TCG_TEXT_CANNOT_EVOLVE_TARGET` | `That POKéMON can't\nevolve!` | `gText_CongratsPkmnEvolved` | `That POKéMON can't\nevolve!` |
| `TCG_TEXT_EVOLVE_FIRST_TURN` | `You can't evolve\non the first turn!` | `gText_CongratsPkmnEvolved` | `You can't evolve\non the first turn!` |
| `TCG_TEXT_EVOLVE_SAME_TURN` | `This POKéMON can't evolve\non the turn it was placed!` | `gText_CongratsPkmnEvolved` | `This POKéMON can't evolve\non the turn it was placed!` |
| `TCG_TEXT_EVOLVE_ALREADY` | `This POKéMON already\nevolved this turn!` | `gText_CongratsPkmnEvolved` | `This POKéMON already\nevolved this turn!` |
| `TCG_TEXT_EVOLVE_POWER_BLOCKED` | `Prehistoric Power\nprevents evolution!` | `gText_CongratsPkmnEvolved` | `Prehistoric Power\nprevents evolution!` |

### 47.10 Inline literals in `src/tcg_message.c`

| Función / literal | Texto anterior | Patrón real FireRed | Texto final corregido |
|:--|:--|:--|:--|
| `TcgMessage_GetSideName(): `Wild `` | `Wild ` | `sText_FoePkmnPrefix` / `sText_WildPkmnPrefix` / `{B_TRAINER1_NAME_WITH_CLASS}` | `Wild ` |
| `TcgMessage_GetSideName(): ` `` | ` ` | `sText_FoePkmnPrefix` / `sText_WildPkmnPrefix` / `{B_TRAINER1_NAME_WITH_CLASS}` | ` ` |
| `TcgMessage_GetSideName(): `Rival`` | `Rival` | `sText_FoePkmnPrefix` / `sText_WildPkmnPrefix` / `{B_TRAINER1_NAME_WITH_CLASS}` | `Rival` |
| `TcgMessage_GetSlotName(): `Wild `` | `Wild ` | `sText_FoePkmnPrefix` / `sText_WildPkmnPrefix` / `{B_TRAINER1_NAME_WITH_CLASS}` | `Wild ` |
| `TcgMessage_GetSlotName(): `Foe `` | `Foe ` | `sText_FoePkmnPrefix` / `sText_WildPkmnPrefix` / `{B_TRAINER1_NAME_WITH_CLASS}` | `Foe ` |
| `TcgMessage_GetBattlerName(): `Wild `` | `Wild ` | `sText_FoePkmnPrefix` / `sText_WildPkmnPrefix` / `{B_TRAINER1_NAME_WITH_CLASS}` | `Wild ` |
| `TcgMessage_GetBattlerName(): `Foe `` | `Foe ` | `sText_FoePkmnPrefix` / `sText_WildPkmnPrefix` / `{B_TRAINER1_NAME_WITH_CLASS}` | `Foe ` |
| `TcgMessage_BuildPlayerRetreat(): `, that's enough!\nCome back!`` | `, that's enough!\nCome back!` | `sText_PkmnThatsEnough`, `sText_GoPkmn`, `sText_Trainer1WithdrewPkmn`, `sText_Trainer1SentOutPkmn` | `, that's enough!\nCome back!` |
| `TcgMessage_BuildPlayerRetreat(): `Go! `` | `Go! ` | `sText_PkmnThatsEnough`, `sText_GoPkmn`, `sText_Trainer1WithdrewPkmn`, `sText_Trainer1SentOutPkmn` | `Go! ` |
| `TcgMessage_BuildOpponentRetreat(): `Wild `` | `Wild ` | `sText_PkmnThatsEnough`, `sText_GoPkmn`, `sText_Trainer1WithdrewPkmn`, `sText_Trainer1SentOutPkmn` | `Wild ` |
| `TcgMessage_BuildOpponentRetreat(): `\nwas switched out!`` | `\nwas switched out!` | `sText_PkmnThatsEnough`, `sText_GoPkmn`, `sText_Trainer1WithdrewPkmn`, `sText_Trainer1SentOutPkmn` | `\nwas switched out!` |
| `TcgMessage_BuildOpponentRetreat(): `Wild `` | `Wild ` | `sText_PkmnThatsEnough`, `sText_GoPkmn`, `sText_Trainer1WithdrewPkmn`, `sText_Trainer1SentOutPkmn` | `Wild ` |
| `TcgMessage_BuildOpponentRetreat(): `\nstepped in!`` | `\nstepped in!` | `sText_PkmnThatsEnough`, `sText_GoPkmn`, `sText_Trainer1WithdrewPkmn`, `sText_Trainer1SentOutPkmn` | `\nstepped in!` |
| `TcgMessage_BuildOpponentRetreat(): `\nwithdrew `` | `\nwithdrew ` | `sText_PkmnThatsEnough`, `sText_GoPkmn`, `sText_Trainer1WithdrewPkmn`, `sText_Trainer1SentOutPkmn` | `\nwithdrew ` |
| `TcgMessage_BuildOpponentRetreat(): ` sent\nout `` | ` sent\nout ` | `sText_PkmnThatsEnough`, `sText_GoPkmn`, `sText_Trainer1WithdrewPkmn`, `sText_Trainer1SentOutPkmn` | ` sent\nout ` |
| `TcgMessage_BuildPlayerTrainerResult(): ` healed\nall POKéMON!`` | ` healed\nall POKéMON!` | `sText_PlayerUsedItem` / `sText_PkmnsItem...` / `sText_PkmnThatsEnough` | ` healed\nall POKéMON!` |
| `TcgMessage_BuildPlayerTrainerResult(): ` placed\na POKéMON!`` | ` placed\na POKéMON!` | `sText_PlayerUsedItem` / `sText_PkmnsItem...` / `sText_PkmnThatsEnough` | ` placed\na POKéMON!` |
| `TcgMessage_BuildPlayerTrainerResult(): ` was placed\non your Bench!`` | ` was placed\non your Bench!` | `sText_PlayerUsedItem` / `sText_PkmnsItem...` / `sText_PkmnThatsEnough` | ` was placed\non your Bench!` |
| `TcgMessage_BuildPlayerTrainerResult(): `Go! `` | `Go! ` | `sText_PlayerUsedItem` / `sText_PkmnsItem...` / `sText_PkmnThatsEnough` | `Go! ` |
| `TcgMessage_BuildPlayerTrainerResult(): ` drew 2 cards!`` | ` drew 2 cards!` | `sText_PlayerUsedItem` / `sText_PkmnsItem...` / `sText_PkmnThatsEnough` | ` drew 2 cards!` |
| `TcgMessage_BuildPlayerTrainerResult(): ` shuffled\nits hand; drew 5!`` | ` shuffles hand;\ndraws 5!` | `sText_PlayerUsedItem` / `sText_PkmnsItem...` / `sText_PkmnThatsEnough` | ` shuffled\nits hand; drew 5!` |
| `TcgMessage_BuildPlayerTrainerResult(): ` shuffled\nits hand; drew 4!`` | ` shuffles hand;\ndraws 4!` | `sText_PlayerUsedItem` / `sText_PkmnsItem...` / `sText_PkmnThatsEnough` | ` shuffled\nits hand; drew 4!` |
| `TcgMessage_BuildPlayerTrainerResult(): ` shuffled a\nTrainer card away!`` | ` shuffled a\nTrainer card away!` | `sText_PlayerUsedItem` / `sText_PkmnsItem...` / `sText_PkmnThatsEnough` | ` shuffled a\nTrainer card away!` |
| `TcgMessage_BuildPlayerTrainerResult(): ` shuffled up to\n3 cards away!`` | ` shuffled up to\n3 cards away!` | `sText_PlayerUsedItem` / `sText_PkmnsItem...` / `sText_PkmnThatsEnough` | ` shuffled up to\n3 cards away!` |
| `TcgMessage_BuildPlayerTrainerResult(): ` reordered the\ntop 5 cards!`` | ` reordered the\ntop 5 cards!` | `sText_PlayerUsedItem` / `sText_PkmnsItem...` / `sText_PkmnThatsEnough` | ` reordered the\ntop 5 cards!` |
| `TcgMessage_BuildPlayerTrainerResult(): ` put a card\non the deck!`` | ` put a card\non the deck!` | `sText_PlayerUsedItem` / `sText_PkmnsItem...` / `sText_PkmnThatsEnough` | ` put a card\non the deck!` |
| `TcgMessage_BuildPlayerTrainerResult(): ` put an\nEvolution on deck!`` | ` put an\nEvolution on deck!` | `sText_PlayerUsedItem` / `sText_PkmnsItem...` / `sText_PkmnThatsEnough` | ` put an\nEvolution on deck!` |
| `TcgMessage_BuildPlayerTrainerResult(): ` took\na POKéMON!`` | ` took\na POKéMON!` | `sText_PlayerUsedItem` / `sText_PkmnsItem...` / `sText_PkmnThatsEnough` | ` took\na POKéMON!` |
| `TcgMessage_BuildPlayerTrainerResult(): ` moved a card\ninto the deck!`` | ` moved a card\ninto the deck!` | `sText_PlayerUsedItem` / `sText_PkmnsItem...` / `sText_PkmnThatsEnough` | ` moved a card\ninto the deck!` |
| `TcgMessage_BuildPlayerTrainerResult(): ` drew an\nEvolution card!`` | ` drew an\nEvolution card!` | `sText_PlayerUsedItem` / `sText_PkmnsItem...` / `sText_PkmnThatsEnough` | ` drew an\nEvolution card!` |
| `TcgMessage_BuildPlayerTrainerResult(): ` searched\nfor an Evolution!`` | ` searched\nfor an Evolution!` | `sText_PlayerUsedItem` / `sText_PkmnsItem...` / `sText_PkmnThatsEnough` | ` searched\nfor an Evolution!` |
| `TcgMessage_BuildPlayerTrainerResult(): ` searched\nfor a card!`` | ` searched\nfor a card!` | `sText_PlayerUsedItem` / `sText_PkmnsItem...` / `sText_PkmnThatsEnough` | ` searched\nfor a card!` |
| `TcgMessage_BuildPlayerTrainerResult(): ` recovered\na Fossil!`` | ` recovered\na Fossil!` | `sText_PlayerUsedItem` / `sText_PkmnsItem...` / `sText_PkmnThatsEnough` | ` recovered\na Fossil!` |
| `TcgMessage_BuildPlayerTrainerResult(): ` recovered\na POKéMON!`` | ` recovered\na POKéMON!` | `sText_PlayerUsedItem` / `sText_PkmnsItem...` / `sText_PkmnThatsEnough` | ` recovered\na POKéMON!` |
| `TcgMessage_BuildPlayerTrainerResult(): ` traded\na card!`` | ` traded\na card!` | `sText_PlayerUsedItem` / `sText_PkmnsItem...` / `sText_PkmnThatsEnough` | ` traded\na card!` |
| `TcgMessage_BuildPlayerTrainerResult(): ` shuffled\n2 cards!`` | ` shuffled\n2 cards!` | `sText_PlayerUsedItem` / `sText_PkmnsItem...` / `sText_PkmnThatsEnough` | ` shuffled\n2 cards!` |
| `TcgMessage_BuildOpponentTrainerResult(): ` drew\ncards!`` | ` drew\ncards!` | `sText_Trainer1UsedItem` / `sText_Trainer1SentOutPkmn` | ` drew\ncards!` |
| `TcgMessage_BuildOpponentTrainerResult(): ` drew 2 cards!`` | ` drew 2 cards!` | `sText_Trainer1UsedItem` / `sText_Trainer1SentOutPkmn` | ` drew 2 cards!` |
| `TcgMessage_BuildOpponentTrainerResult(): ` shuffled\nyour hand; draw 5!`` | `Your hand was\nshuffled; draw 5!` | `sText_Trainer1UsedItem` / `sText_Trainer1SentOutPkmn` | ` shuffled\nyour hand; draw 5!` |
| `TcgMessage_BuildOpponentTrainerResult(): ` shuffled\nyour hand; draw 4!`` | `Your hand was\nshuffled; draw 4!` | `sText_Trainer1UsedItem` / `sText_Trainer1SentOutPkmn` | ` shuffled\nyour hand; draw 4!` |
| `TcgMessage_BuildOpponentTrainerResult(): ` shuffled\nyour Trainer card away!`` | `Up to 3 of your\ncards were shuffled!` | `sText_Trainer1UsedItem` / `sText_Trainer1SentOutPkmn` | ` shuffled\nyour Trainer card away!` |
| `TcgMessage_BuildOpponentTrainerResult(): ` shuffled\n3 of your cards away!`` | — (nuevo) | `sText_Trainer1UsedItem` / `sText_Trainer1SentOutPkmn` | ` shuffled\n3 of your cards away!` |
| `TcgMessage_BuildOpponentTrainerResult(): ` shuffled its\nhand away!`` | ` shuffled its\nhand away!` | `sText_Trainer1UsedItem` / `sText_Trainer1SentOutPkmn` | ` shuffled its\nhand away!` |
| `TcgMessage_BuildOpponentTrainerResult(): ` reordered the\ntop 5 cards!`` | ` reordered the\ntop 5 cards!` | `sText_Trainer1UsedItem` / `sText_Trainer1SentOutPkmn` | ` reordered the\ntop 5 cards!` |
| `TcgMessage_BuildOpponentTrainerResult(): ` put a card\non its deck!`` | ` put a card\non its deck!` | `sText_Trainer1UsedItem` / `sText_Trainer1SentOutPkmn` | ` put a card\non its deck!` |
| `TcgMessage_BuildOpponentTrainerResult(): ` put an\nEvolution on deck!`` | ` put an\nEvolution on deck!` | `sText_Trainer1UsedItem` / `sText_Trainer1SentOutPkmn` | ` put an\nEvolution on deck!` |
| `TcgMessage_BuildOpponentTrainerResult(): ` recovered\na card!`` | ` recovered\na card!` | `sText_Trainer1UsedItem` / `sText_Trainer1SentOutPkmn` | ` recovered\na card!` |
| `TcgMessage_BuildOpponentTrainerResult(): ` got a\nBasic POKéMON!`` | ` got a\nBasic POKéMON!` | `sText_Trainer1UsedItem` / `sText_Trainer1SentOutPkmn` | ` got a\nBasic POKéMON!` |
| `TcgMessage_BuildOpponentTrainerResult(): ` took\na POKéMON!`` | ` took\na POKéMON!` | `sText_Trainer1UsedItem` / `sText_Trainer1SentOutPkmn` | ` took\na POKéMON!` |
| `TcgMessage_BuildOpponentTrainerResult(): ` moved a card\ninto the deck!`` | ` moved a card\ninto the deck!` | `sText_Trainer1UsedItem` / `sText_Trainer1SentOutPkmn` | ` moved a card\ninto the deck!` |
| `TcgMessage_BuildOpponentTrainerResult(): ` drew an\nEvolution card!`` | ` drew an\nEvolution card!` | `sText_Trainer1UsedItem` / `sText_Trainer1SentOutPkmn` | ` drew an\nEvolution card!` |
| `TcgMessage_BuildOpponentTrainerResult(): ` searched for\nan Evolution!`` | ` searched for\nan Evolution!` | `sText_Trainer1UsedItem` / `sText_Trainer1SentOutPkmn` | ` searched for\nan Evolution!` |
| `TcgMessage_BuildOpponentTrainerResult(): ` searched for\na card!`` | ` searched for\na card!` | `sText_Trainer1UsedItem` / `sText_Trainer1SentOutPkmn` | ` searched for\na card!` |
| `TcgMessage_BuildOpponentTrainerResult(): ` recovered\na Fossil!`` | ` recovered a Fossil\nfrom the discard!` | `sText_Trainer1UsedItem` / `sText_Trainer1SentOutPkmn` | ` recovered\na Fossil!` |
| `TcgMessage_BuildOpponentTrainerResult(): ` recovered\na POKéMON!`` | ` recovered a POKéMON\nfrom the discard!` | `sText_Trainer1UsedItem` / `sText_Trainer1SentOutPkmn` | ` recovered\na POKéMON!` |
| `TcgMessage_BuildOpponentTrainerResult(): ` restored\n`` | ` restored\n` | `sText_Trainer1UsedItem` / `sText_Trainer1SentOutPkmn` | ` restored\n` |
| `TcgMessage_BuildOpponentTrainerResult(): `'s HP!`` | `'s HP!` | `sText_Trainer1UsedItem` / `sText_Trainer1SentOutPkmn` | `'s HP!` |
| `TcgMessage_BuildOpponentTrainerResult(): ` cured\n`` | ` cured\n` | `sText_Trainer1UsedItem` / `sText_Trainer1SentOutPkmn` | ` cured\n` |
| `TcgMessage_BuildOpponentTrainerResult(): ` healed\nall its POKéMON!`` | ` healed\nall its POKéMON!` | `sText_Trainer1UsedItem` / `sText_Trainer1SentOutPkmn` | ` healed\nall its POKéMON!` |
| `TcgMessage_BuildOpponentTrainerResult(): ` placed\na Basic POKéMON!`` | ` placed\na Basic POKéMON!` | `sText_Trainer1UsedItem` / `sText_Trainer1SentOutPkmn` | ` placed\na Basic POKéMON!` |
| `TcgMessage_BuildOpponentTrainerResult(): ` sent\nout `` | ` sent\nout ` | `sText_Trainer1UsedItem` / `sText_Trainer1SentOutPkmn` | ` sent\nout ` |
| `TcgMessage_BuildOpponentTrainerResult(): ` dragged out\na POKéMON!`` | ` dragged out\na POKéMON!` | `sText_Trainer1UsedItem` / `sText_Trainer1SentOutPkmn` | ` dragged out\na POKéMON!` |
| `TcgMessage_BuildOpponentTrainerResult(): ` returned\nto hand!`` | ` returned\nto hand!` | `sText_Trainer1UsedItem` / `sText_Trainer1SentOutPkmn` | ` returned\nto hand!` |
| `TcgMessage_BuildOpponentTrainerResult(): ` was shuffled\ninto the deck!`` | ` was shuffled\ninto the deck!` | `sText_Trainer1UsedItem` / `sText_Trainer1SentOutPkmn` | ` was shuffled\ninto the deck!` |
| `TcgMessage_BuildOpponentTrainerResult(): ` devolved!`` | ` devolved!` | `sText_Trainer1UsedItem` / `sText_Trainer1SentOutPkmn` | ` devolved!` |
| `TcgMessage_BuildOpponentTrainerResult(): ` evolved!`` | ` evolved!` | `sText_Trainer1UsedItem` / `sText_Trainer1SentOutPkmn` | ` evolved!` |
| `TcgMessage_BuildOpponentTrainerResult(): ` removed\nan Energy card!`` | ` removed\nan Energy card!` | `sText_Trainer1UsedItem` / `sText_Trainer1SentOutPkmn` | ` removed\nan Energy card!` |
| `TcgMessage_BuildOpponentTrainerResult(): `'s Attack\nrose!`` | `'s Attack\nrose!` | `sText_Trainer1UsedItem` / `sText_Trainer1SentOutPkmn` | `'s Attack\nrose!` |
| `TcgMessage_BuildOpponentTrainerResult(): `'s Defense\nrose!`` | `'s Defense\nrose!` | `sText_Trainer1UsedItem` / `sText_Trainer1SentOutPkmn` | `'s Defense\nrose!` |
| `TcgMessage_BuildOpponentTrainerResult(): ` fell asleep!`` | ` fell asleep!` | `sText_Trainer1UsedItem` / `sText_Trainer1SentOutPkmn` | ` fell asleep!` |
| `TcgMessage_BuildOpponentTrainerResult(): ` became\nconfused!`` | ` became\nconfused!` | `sText_Trainer1UsedItem` / `sText_Trainer1SentOutPkmn` | ` became\nconfused!` |
| `TcgMessage_BuildOpponentTrainerResult(): `Digger dealt\n10 damage!`` | `Digger dealt\n10 damage!` | `sText_Trainer1UsedItem` / `sText_Trainer1SentOutPkmn` | `Digger dealt\n10 damage!` |
| `TcgMessage_BuildOpponentTrainerResult(): ` placed\na POKéMON!`` | ` placed\na POKéMON!` | `sText_Trainer1UsedItem` / `sText_Trainer1SentOutPkmn` | ` placed\na POKéMON!` |
| `TcgMessage_BuildOpponentTrainerResult(): ` traded a card\nwith the deck!`` | ` traded a card\nwith the deck!` | `sText_Trainer1UsedItem` / `sText_Trainer1SentOutPkmn` | ` traded a card\nwith the deck!` |
| `TcgMessage_BuildOpponentTrainerResult(): ` shuffled 2 cards\ninto the deck!`` | ` shuffled 2 cards\ninto the deck!` | `sText_Trainer1UsedItem` / `sText_Trainer1SentOutPkmn` | ` shuffled 2 cards\ninto the deck!` |
| `TcgMessage_BuildOpponentTrainerResult(): `'s effect\nresolved!`` | `'s effect\nresolved!` | `sText_Trainer1UsedItem` / `sText_Trainer1SentOutPkmn` | `'s effect\nresolved!` |
| `TcgMessage_BuildOpponentPlay(): `\nused `` | `\nused ` | `sText_Trainer1UsedItem` | `\nused ` |
| `TcgMessage_BuildPlayerPlay(): ` used\n`` | ` used\n` | `sText_PlayerUsedItem` | ` used\n` |
| `TcgMessage_BuildPlayerPlace(): ` placed\n`` | ` placed\n` | — (TCG; sin equivalente directo) | ` placed\n` |


### 47.11 Inline messages in `src/tcg.c`

| Función / mensaje | Texto anterior | Patrón real FireRed | Texto final corregido |
|:--|:--|:--|:--|
| Damage Swap / Strange Behavior / Curse | `Moved 10 damage!` | `{B_DEF_NAME_WITH_PREFIX} was dragged out!` / daño con nombre | `Moved 10 damage from\n<SOURCE> to <TARGET>!` |
| Reel In | `Recovered a POKéMON\nfrom the discard!` | — (TCG; búsqueda en descarte) | `Recovered POKéMON\nfrom the discard!` |
| Rebirth | `Rebirth healed all damage!` | `{name} restored HP...` | `<POKéMON> healed\nall damage!` |
| Prehistoric Dream | `Prehistoric Dream added 10 damage!` | `{name}'s ... added damage!` | `<POKéMON> added\n10 damage!` |
| Energy Burn | `Energy was converted to Fire!` | `{name}'s ... was converted!` | `<POKéMON>'s Energy was\nconverted to Fire!` |
| Power failure | `The Power had no effect!` | `But it had no effect!` | `<POKéMON>'s Power had\nno effect!` |
| Unknown Power result | `The Power took effect!` | `{name} used {move}!` | `<CARD> took\neffect!` |
| Summon Minions | `Placed a POKéMON\non the Bench!` | `{TRAINER} sent out {name}!` | `Placed <POKéMON> and\n<POKéMON> on the Bench!` |
| Play Tricks | `Redistributed damage!` | — (TCG; multitarget) | `Redistributed damage\namong the foe's POKéMON!` |
| Power of Darkness | `Power of Darkness returned\na POKéMON to hand!` | `{name} returned to hand!` | `Power of Darkness returned\n<Foe/Wild POKéMON> to hand!` |
| Vine Pull | `Vine Pull dragged out\nthe foe POKéMON!` | `{B_DEF_NAME_WITH_PREFIX} was dragged out!` | `Vine Pull dragged out\n<Foe POKéMON>!` |
| Damage Power | `Damage was dealt to\na POKéMON!` | — (TCG; efecto de Power) | `<Power/carta> dealt\ndamage!` |
| Special Condition Power | `A Special Condition was applied!` | `{name} was poisoned/burned/...` | `<Power/carta> applied\na Special Condition!` |
| Return-to-hand Power | `The Active POKéMON\nreturned to hand!` | `{name} returned to hand!` | `<Foe/Wild POKéMON> returned\nto hand!` |

## 48. H3.41: centralised action preconditions and robustness guards

### 48.1 Shared precondition contract

All three action sources now expose one effect-level predicate that is used by
the player UI, the rival AI and the execution guard:

- `TcgPower_CanActivate(side, slot, powerId)` for manually activatable
  Pokémon Powers.
- `TcgTrainerRules_CanUse(cardId, side)` plus
  `TcgTrainerRules_GetFailureText(cardId, side)` for Trainer cards.
- `TcgMove_CanUse(side, info, moveSlot)` for 0-damage attacks whose entire
  result depends on a resource or target.

Damage attacks are always usable even when a secondary effect has no target.
The FIGHT menu renders a blocked Power/attack with the disabled text prefix.
Pressing A on it shows a reason and keeps the selector open. The hand menu
validates `TcgTrainerRules_CanUse()` before consuming a card, shows
`TcgTrainerRules_GetFailureText()` and returns the card to hand. The rival AI
calls the same predicates before choosing a Power or Trainer card.

### 48.2 Pokémon Power preconditions

| Power | Effect | Required precondition |
|:--|:--|:--|
| Solar Power | clears both Active conditions | at least one Active has a status/confusion |
| Energy Trans | moves Grass Energy to Active | a Benched Pokémon has Grass Energy |
| Sneak Attack | 10 damage to a foe | the foe has a living Pokémon |
| Pollen Stench | confuses a Pokémon | the foe Active is alive |
| Heal | heals 10 HP | the user is below max HP |
| Poison Mist | poisons the foe | the foe Active can receive a status |
| Gather Fire | moves Fire Energy to Active | a Benched Pokémon has Fire Energy |
| Energy Burn | converts Energy to Fire | the user has non-Fire Energy |
| Firegiver | attaches Fire Energy | always |
| Rain Dance | attaches Water Energy | a living Water Pokémon has room |
| Cowardice | returns Active to hand | the user is Active and a Bench replacement exists |
| Rebirth | heals all damage | the user has Energy and is damaged |
| Prehistoric Dream | +10 Fossil damage | the user is a Fossil Pokémon |
| Fossil Guidance | recovers a Fossil | a Fossil is in the discard and hand has room |
| Quickfreeze | paralyzes the foe | the foe Active can receive paralysis |
| Magnet | searches/draws | the deck is not empty |
| Peal of Thunder | 30 damage to a foe | the foe has a living Pokémon |
| Fossilize | returns Fossil evolutions | a Fossil evolution is on the field |
| Matter Exchange | discards and draws | hand and deck are not empty |
| Damage Swap | moves damage | own field is damaged and a Bench target exists |
| Strange Behavior | moves Bench damage | a Benched Pokémon is damaged |
| Reel In | recovers Pokémon | a Pokémon is in the discard and hand has room |
| Curse | moves foe damage | a foe is damaged and another foe target exists |
| Power of Darkness | returns a foe to hand | the foe has a living Pokémon |
| Play Tricks | redistributes foe damage | the foe field has damage |
| Long-Distance Hypnosis | confuses the foe | the foe Active can receive a status |
| Trickery | draws a card | the deck is not empty |
| Helping Hand | clears own Active condition | the own Active has a status/confusion |
| Evolutionary Light | searches an Evolution | the deck contains a Stage 1/2 |
| Healing Wind | heals every own Pokémon | an own Pokémon is damaged |
| Special Delivery | draws and returns a card | the deck is not empty |
| Step In | promotes this Bench Pokémon | the user is Benched and the Active is alive |
| Summon Minions | places Basic Pokémon | Bench space exists and the deck has a Basic |

### 48.3 Trainer card preconditions

| Category | Cards | Required precondition |
|:--|:--|:--|
| Healing | Potion, Super Potion, Full Heal, Pokémon Center | a damaged/statused target; Super Potion also needs discardable Energy |
| Revival | Revive, Max Revive | a Basic in the discard and Bench space |
| Energy removal | Energy Removal, Super Energy Removal | the target has Energy; Super Energy Removal also needs own Energy |
| Draw/search | Bill, Professor Oak, Bill's Teleporter, Challenge, Pokédex, Computer Search, Item Finder, Master Ball, Poké Receiver, Bill's PC, The Boss's Way, Moon Stone, Fossil Excavation | the required deck/discard/hand resource and hand space |
| Switching | Switch, Gust of Wind, Scoop Up, Super Scoop Up, Mr. Fuji, Devolution Spray, Pokémon Breeder | a legal target and, where relevant, Bench or hand space |
| Hand disruption | Lass, Rocket's Sneak Attack, The Rocket's Trap, Imposter Oak, Imposter Oak's Revenge, Gambler, Maintenance | the opponent/own hand contains the required card type and hand counts |
| Placement | Pokémon Flute, Revive, Max Revive | the destination Bench has space |
| Combat modifiers | Defender, Plus Power, Sleep, Imakuni?, Goop Gas Attack, Digger | a living Active/target |
| Other | Here Comes Team Rocket, Computer Error, Nightly Garbage Run, Recycle, Pokémon Trader, Pokémon Retransfer, Challenge | the deck/discard/hand has the required cards and room |

### 48.4 0-damage move preconditions

| Effect | Required precondition |
|:--|:--|
| `EFFECT_TCG_DRAW_CARD` | deck is not empty or hand has room |
| `EFFECT_TCG_HEAL_USER` | the user is below max HP |
| `EFFECT_TCG_DISCARD_USER_ENERGY` | the user has Energy |
| `EFFECT_TCG_DISCARD_TARGET_ENERGY` | the target has Energy |
| `EFFECT_TCG_SWITCH_OPPONENT`, `EFFECT_TCG_BENCH_SNIPER` | the opponent has a Bench target |
| `EFFECT_TCG_INFLICT_*` | the target can receive that status |
| `EFFECT_TCG_SCALING_ENERGY` | the user has Energy |
| `EFFECT_TCG_SCALING_BENCH` | the user has a Bench Pokémon |
| `EFFECT_TCG_SCALING_DAMAGE_SELF` | the user is damaged |
| `EFFECT_TCG_SCALING_DAMAGE_TARGET` | the target is damaged |

### 48.5 H3.40 robustness guards retained

- `SanitizeSpeciesId()` masks the TCG female/egg icon flag (`0x3FFF`) before the
  range check, so a stale icon ID can never reach `gSpeciesInfo` as `0x8000`.
- Summary and PC storage sanitize the species they read from a card box.
- The move selector resets its cursor and locks the first two frames, so the
  action-menu A edge cannot confirm a stale move. The move slot is clamped and
  the selected move is validated against the card's move list.
- `Tcg_ResolveFaints()` waits until both Actives exist and only awards prizes
  after an actual knockout; a first-turn Supporter can no longer trigger a
  false win through an empty rival field or an uninitialised prize target.
- Initial hand construction skips invalid card IDs and fills to exactly five
  cards; the remaining deck is compacted to exactly fifteen cards.
- `BattleAnim_ResetAll()` frees animation tiles/palettes, clears the script call
  stack, visual/sound counters and monbg trackers. This removes the
  "call depth not 0" assertion and accumulated blue-screen/VRAM leaks.
- `TcgAnim_RestoreBattleVisuals()` always restores BG0 scroll, blend/window
  registers, the battle textbox and surrounding windows after every
  Trainer/Power animation. Gather Fire (Totem Flare) no longer leaves its tint.
- Evolution refreshes call `HandleSpeciesGfxDataChange` synchronously after
  `BattleLoadMonSpriteGfx`, so tiles and palette change atomically.
- Switch/evolution clears `volatiles.substitute`, `substituteHP`,
  `behindSubstitute` and `transformSpecies`, preventing the Substitute doll
  from appearing after a retreat/evolution.

### 48.6 H3.41 validation

- `py -3 tools/audit_tcg_data.py`: **PASS**.
- `py -3 tools/validate_all_decks.py`: **PASS** (871 decks, 0 errors).
- `git diff --check`: **PASS**.
- Full `make firered -j12` build: **EXIT 0**.
- EWRAM 94.30% (247,192 B / 256 KiB), IWRAM 87.51% (28,676 B / 32 KiB),
  ROM 46.45% (15,584,824 B / 32 MiB).
- ROM SHA-256:
  `FE6C002F67CE067EAE7297063F08574262767A4DAA8341E20496DF04687A2395`.

## 49. H3.43: restore the move/message completion contract

### 49.1 Historical baseline and regression

The TCG turn/message handshake was established by the Phase I commit
("serialize TCG turns and battle messages"), extended by the end-turn/gray
feedback commit, and hardened against opponent stalls by the H2 runtime-prompt
commit. Those commits kept the move-animation completion in the engine's hands:
`Controller_HandleMoveAnimation()` waits for `gAnimScriptActive` and then for
`specificAnimActive`, while the TCG message owner advances independently only
after `TcgMessage_IsPrinting()` is false.

H3.41 introduced two changes that broke that contract:

- `TcgAnim_Reset()` called a new `BattleAnim_ResetAll()` that freed every
  animation sprite tag and zeroed `gAnimVisualTaskCount`,
  `gAnimSoundTaskCount` and the mon-animation task ids. If a reset/cleanup ran
  around a normal move animation, the controller's completion wait could be
  left with a task/flag that no longer matched the counters. The result was the
  `Squirtle used Pound!` softlock.
- The post-animation hook unconditionally called
  `LoadBattleTextboxAndBackground()` and `FillAroundBattleWindows()` after any
  Trainer/Power animation. Reloading BG0 and the textbox while the TCG message
  owner or text printer was still active displaced the printer and left
  `TcgMessage_IsBusy()` waiting forever. That produced the Attach Energy and
  Drew Cards softlocks.

### 49.2 Structural fix

- `BattleAnim_ResetAll()` now restores the pre-H3.40 completion contract: it
  clears deferred monbg tasks and the animation script stack, sets
  `gAnimScriptActive = FALSE`, and resets frame counters. It **does not** free
  sprite tags or zero the visual/sound task counters that belong to an active
  engine move animation.
- `TcgAnim_RestoreBattleVisuals()` now only resets BG0 scroll and clears
  blend/window registers. It never reloads the textbox.
- Textbox/background reload is conditional on
  `TcgAnim_ChangesBackground()` and only runs after the animation/message owner
  is idle. `B_ANIM_TOTEM_FLARE` and `B_ANIM_BEAK_BLAST_SETUP` were added to the
  background-change list so Gather Fire and Fire Energy still clear their tint
  without a universal reload.
- The Attach Energy return path waits for the cosmetic animation with a bounded
  watchdog, then restores only the background-changing effects before
  rebuilding the action submenu.
- The turn-start generated-Energy path performs the same conditional restore
  after its message/animation handshake.

### 49.3 Opening-hand invariant

`TcgHand_RepairOpeningHand()` is the single battle-start repair:

- removes zero/invalid hand entries,
- fills from the remaining deck while preserving the 20-card total,
- fills with a valid fallback card only if the deck is exhausted,
- restores the remaining deck to exactly 15 cards.

It is called after `InitTcgBattleState()` builds the deck and again at the HAND
UI boundary while the opening Active has not been placed. The invariant is
therefore exactly 5 hand + 15 deck before the first Active choice and 4 hand +
15 deck + 1 Active after it.

### 49.4 H3.43 validation

- `py -3 tools/audit_tcg_data.py`: **PASS**.
- `py -3 tools/validate_all_decks.py`: **PASS** (871 decks, 0 errors).
- `git diff --check`: **PASS**.
- Full `make firered -j12` build: **EXIT 0**.
- EWRAM 94.30% (247,192 B / 256 KiB), IWRAM 87.51% (28,676 B / 32 KiB),
  ROM 46.45% (15,585,496 B / 32 MiB).
- ROM SHA-256:
  `5898B58AC15F9AE3C2F6E0B42A73AC696FD4011F34FBD14D3214D6096E0E5F63`.

## 50. H3.44: Trainer Card empty-party icon guard

TCG battles do not use the RPG party. The Trainer Card still reads its six
party icon slots from `VAR_TRAINER_CARD_MON_ICON_*`, which can contain zero,
stale card IDs or the TCG icon flag (`0x8000`). `GetMonIconTiles()` maps an
invalid/`SPECIES_NONE` value to the question-mark icon, so the sixth Poké Ball
in the lower-right corner displayed a `?` even though `gPlayerPartyCount == 0`.

`TrainerCard_IsValidMonSpecies()` now sanitises the species
(`SanitizeSpeciesId`) and requires `species != SPECIES_NONE && species <
NUM_SPECIES`. Both the tilemap pass (`PrintPokemonIconsOnCard`) and the graphics
load (`LoadMonIconGfx`) skip every invalid slot. No MonIcon sprite, tile load or
tilemap write is performed for an empty slot, leaving the six engraved Poké
Balls as the clean background.

The remaining Trainer Card fields were checked: play time, money, Pokédex
counts, medals, stickers and the trainer ID/name do not read `gPlayerParty`.
Only the icon slots were affected.

### 50 validation

- `py -3 tools/audit_tcg_data.py`: **PASS**.
- `py -3 tools/validate_all_decks.py`: **PASS** (871 decks, 0 errors).
- `git diff --check`: **PASS**.
- Full `make firered -j12` build: **EXIT 0**.
- EWRAM 94.30% (247,192 B / 256 KiB), IWRAM 87.51% (28,676 B / 32 KiB),
  ROM 46.45% (15,585,496 B / 32 MiB).
- ROM SHA-256:
  `7C45B9C6709D8A033B44CDEBD61DC67F3CFA590ED13D9C7E771E8F275B1CDA98`.

## 51. H3.45: promotion-sentinel guard for AI Trainer cards

### 51.1 Root cause of `invalid species: 32768`

The TCG faint/promotion path temporarily stores `PARTY_SIZE` in
`gBattlerPartyIndexes[battler]` to mean "this battler does not occupy a party
slot yet". `GetBattlerMon()` indexed the party array directly with that value:

```c
return &GetBattlerParty(battler)[gBattlerPartyIndexes[battler]];
```

`PARTY_SIZE` is one past the end of the six-slot party array. The read landed in
the adjacent trainer party / unrelated EWRAM, whose first 16-bit value could be
`0x8000` (32768). The AI Trainer-card flow calls `TcgOpponent_RefreshField()`
after every card, which iterated that battler and passed the out-of-bounds
species to `SyncBattlerStructFromPartyMon()` / `GetSpeciesType()`, triggering
the `invalid species: 32768` assert.

### 51.2 Root cause of the `drew cards` softlock

The assert interrupted `Task_OpponentTrainerCard` after the Bill result message
was queued but before case 3 could set `sTcgOpponentActionFinished = TRUE`. The
linear AI turn driver therefore waited forever for an action that had already
crashed, leaving `"<RIVAL> drew cards!"` on screen.

### 51.3 Structural fix

- `GetBattlerMon()` now returns a zeroed static Pokémon when
  `gBattlerPartyIndexes[battler] >= PARTY_SIZE`; no party array is indexed out
  of bounds.
- `TcgOpponent_RefreshField()` skips any battler using the promotion sentinel
  before calling `GetMonData()` or `SyncBattlerStructFromPartyMon()`.
- `SyncBattlerStructFromPartyMon()` treats the sentinel as an absent battler:
  `species = SPECIES_NONE`, `hp = 0`, `gAbsentBattlerFlags` set, then returns.

This covers all 48 AI Trainer cards because every opponent Trainer-card effect
uses the same `Task_OpponentTrainerCard → TcgOpponent_RefreshField` pipeline.
Draw/search cards such as Bill, Professor Oak, Poké Receiver, Master Receiver,
Computer Search and Item Finder never pass a card ID into a species function;
the card ID remains a card ID at every layer.

### 51.4 H3.45 validation

- `py -3 tools/audit_tcg_data.py`: **PASS**.
- `py -3 tools/validate_all_decks.py`: **PASS** (871 decks, 0 errors).
- `git diff --check`: **PASS**.
- Full `make firered -j12` build: **EXIT 0**.
- EWRAM 94.30% (247,192 B / 256 KiB), IWRAM 87.51% (28,676 B / 32 KiB),
  ROM 46.45% (15,585,592 B / 32 MiB).
- ROM SHA-256:
  `BB845AA6C7E75F6D4BEDFFB298610E736D6BDC2ADD6826A44B839B75A9E93991`.

## 52. H3.46: rival draw-message handshake and stale submit sentinel

### 52.1 What was stuck after "drew cards"

Two AI-only flags could survive a lost Trainer/field task:

- `gBattleSpritesDataPtr->healthBoxesData[b].animFromTableActive` stayed 1
  when `Task_ClearBitWhenBattleTableAnimDone` was lost or a table animation was
  interrupted. `TcgTableAnimationActive(0)` in `Task_TcgOpponentTurn` case 2
  then remained true forever, so the driver never accepted
  `sTcgOpponentActionFinished`.
- `sTcgOpponentActionSubmitted` could stay true after a task had marked the
  action submitted but died before `BtlController_Complete()`. Both
  `TcgOpponent_SubmitAction()` and `OpponentSkipTcgTurn()` returned early on
  that flag, so no `BtlController_EmitTwoReturnValues()` ever reached the
  engine and `gBattleControllerExecFlags` had no pending bit to clear. The
  engine waited forever after the rival's draw message.

### 52.2 Structural fix

- `TcgAnim_Reset()` now clears `animFromTableActive` and `specialAnimActive`
  for every battler after resetting the animation script stack. A lost table
  animation can no longer keep `TcgTableAnimationActive()` true.
- The AI turn-driver timeout clears `sTcgOpponentActionSubmitted` together with
  `sTcgOpponentActionFinished`, so the next step can submit normally.
- `TcgOpponent_SubmitAction()` and `OpponentSkipTcgTurn()` suppress a second
  action only while `gBattleControllerExecFlags` still has the battler bit
  marked. If the bit is already gone, the stale submit flag is cleared and the
  action is emitted instead of deadlocking.

All rival draw routes converge on the same handshake: turn-start draw, Trainer
cards such as Bill/Oak, and attack/Power draws all end in a message plus
`Task_TcgOpponentTurn` case 2. The cleared `animFromTableActive` and submit
sentinel make that case advance deterministically to the next AI step.

### 52.3 H3.46 validation

- `py -3 tools/audit_tcg_data.py`: **PASS**.
- `py -3 tools/validate_all_decks.py`: **PASS** (871 decks, 0 errors).
- `git diff --check`: **PASS**.
- Full `make firered -j12` build: **EXIT 0**.
- EWRAM 94.30% (247,192 B / 256 KiB), IWRAM 87.51% (28,676 B / 32 KiB),
  ROM 46.45% (15,585,688 B / 32 MiB).
- ROM SHA-256:
  `C8AD851034A75DF2BC504E2D9EBE4A1BB655DF13ED2511B71890E99F4635C02D`.

## 53. H3.48: progress-aware rival recovery and opt-in diagnostics

### 53.1 Same root cause as the historical softlocks

Yes. Every earlier TCG softlock fix attacked the same invariant: no
continuation may wait forever on a message, animation or controller owner that
can be lost.

- `dc2789bfb7` (H3.7) made the rival Energy continuation wait a fixed 60
  frames and then reset the message owner instead of depending on
  `TcgMessage_IsBusy()`.
- `0961acc63a` (H3.11) centralized the engine answer in
  `TcgOpponent_SubmitAction()` and added per-step bounds.
- `61697c1c25` (H3.13) contributed the recovery primitive that survived:
  destroy the async owners, reset the message/animation owners and emit one
  deterministic pass. Its 900-frame trigger did **not** survive.
- `fa38048dfd` (H3.17) removed that 900-frame trigger because it counted from
  turn start and fired during a valid 90-frame message hold, desynchronizing
  the engine. Only the per-task bounds remained.
- `efbbda444f` (H3.15) provided the mGBA state-dump format that located the
  H3.17 false positive; H3.18 removed it from release builds.
- `6caf09885e` (H3.46) cleared the stale `animFromTableActive` and submitted
  sentinels. That was necessary but not sufficient: it did not restore a
  central owner, so the freeze persisted.

H3.48 therefore does not reintroduce either discarded theory. It reuses only
the verified H3.13 recovery primitive and applies the H3.17 lesson by replacing
the time-from-turn-start trigger with a progress-aware one.

The gap left by H3.17 is that a per-task timeout only runs while its task is
alive. If the turn driver or the message owner is lost after a Trainer result
(Bill, Professor Oak, or any other Item/Supporter/Power/move effect), nothing
owns `TcgTurn_IsBusy()`: `OpponentHandleChooseAction()` keeps returning because
the turn is "busy", the engine keeps the CHOOSEACTION bit marked, and the last
"drew cards" line stays on screen forever. This is the same failure class as the
Energy and Attach Energy softlocks, not a Bill/Oak-specific effect.

### 53.2 Structural fix

- A single progress-aware `Task_TcgOpponentMonitor` is armed for every rival
  turn, including the opening turn. It is not a time-from-turn-start watchdog.
  A frame counts as progress when any of these is true:
  - the turn-driver state/step or the finished/submitted signature changed;
  - the TCG message owner still exists (`TcgMessage_IsBusyRaw()`);
  - a TCG table or move animation still owns the engine.
- Only frames with no owner and no driver transition accumulate. At 120 such
  frames the monitor dumps `[TCG-HANG] monitor` plus the `[TCG-OPP]` snapshot;
  at 600 it performs the verified H3.13 recovery primitive: destroy the
  turn/field/Trainer tasks, reset the message and animation owners, clear the
  submitted sentinel, restore the player controller and emit one deterministic
  pass, or finish the opening turn. It does not restore H3.13's 900-frame
  time-from-turn-start trigger.
- Trainer, field and turn waits log at 120 frames and keep their own bounded
  resets. `TcgMessage_IsBusy()` also releases a leaked UI suspension
  (`[TCG-HANG] msg-ui-leak`), so a lost queue can never keep the player menu
  hidden behind the last rival message.

All 48 Trainer cards, 60 Pokemon Powers and 394 moves use this same
message/animation/SubmitAction pipeline, so the recovery covers every category
without per-card patches.

### 53.3 Opt-in diagnostics

All diagnostics are behind one macro in `include/tcg.h`:

```text
TCG_DEBUG_LOGS = 0   (default; format strings and calls compiled out)
TCG_DEBUG_LOGS = 1   (mGBA Tools -> View Logs -> Error)
```

Build the diagnostic ROM with:

```text
make firered -j12 TCG_DEBUG_LOGS=1
```

Active tags:

- `[TCG-OPP] tag=...` turn-driver snapshot: task, state, step, finished,
  submitted, force, message, animation, exec flags, main function and script
  pointer.
- `[TCG-AI] state/step` driver transitions plus 60-frame heartbeats.
- `[TCG-ACT] trainer-state / field-state` Item, Supporter and Power actions.
- `[TCG-MSG] show/queue/pop/print/printed/done/reset/drained` message owner
  lifecycle.
- `[TCG-HANG] monitor`, `msg-*`, `ai-step`, `trainer-*` 120-frame detectors.
- `[TCG-HANG] supervisor-recover` the deterministic 600-frame recovery.

### 53.4 H3.48 validation

- `py -3 tools/audit_tcg_data.py`: **PASS**.
- `py -3 tools/validate_all_decks.py`: **PASS** (871 decks, 0 errors).
- `git diff --check`: **PASS**.
- Clean default `make firered -j12`: **EXIT 0**, ROM 15,586,616 B,
  SHA-256 `378560FCEDE60D2817167F380CE8046AD75430C3058D596C27C17C15024C8E15`.
- Diagnostic `make firered -j12 TCG_DEBUG_LOGS=1`: **EXIT 0**, ROM
  15,590,008 B, SHA-256
  `65BA0DC1B0CD695AFF97F6CA69AB289363AD8989E9DA7DB9B9D5EC9A515DD50B`.
- Both builds: EWRAM 94.30% (247,200 B / 256 KiB), IWRAM 87.83% (28,780 B /
  32 KiB). ROM is 46.45% in the default build and 46.46% with diagnostics.
  Diagnostics add only 3,392 B of ROM and no EWRAM/IWRAM; with the flag off the
  strings and calls are compiled out.

## 54. H3.49: Safari Pokeblock throw replaced the player's Active sprite (global guard reverted in H3.51)

> Historical note: H3.51 reverted the global `TcgBattlerVisual_EnsureValid`
> hooks and the `battle_anim_throw.c` callback edit described below. Only the
> per-card animation remap from this section remains in the build.

### 54.1 Exact trigger

The small pink cube is the Safari Pokeblock particle
(`ANIM_TAG_POKEBLOCK` / `gPokeblockSpriteTemplate`). It was reached from
`B_ANIM_POKEBLOCK_THROW`:

- `CARD_POKEMON_CENTER` used `B_ANIM_POKEBLOCK_THROW`.
- Pokemon Power 16 (Moltres: Firegiver) used `B_ANIM_POKEBLOCK_THROW`.
- `CARD_MR_FUJI` used the sibling Safari script `B_ANIM_SAFARI_REACTION`.

`gBattleAnimGeneral_PokeblockThrow` begins with
`AnimTask_SetAttackerTargetLeftPos, 2, 0`. Argument 0 forces
`gBattleAnimAttacker = B_POSITION_PLAYER_LEFT` and
`gBattleAnimTarget = B_POSITION_OPPONENT_LEFT`, even when the rival is the side
that used the card. The particle callback then executes:

```c
gSprites[gBattlerSpriteIds[gBattleAnimAttacker]].callback =
    SpriteCB_TrainerThrowObject;
```

That overwrites the player's 64x64 Bulbasaur callback with the trainer-throw
callback. `SpriteCB_ThrowPokeBlock_Free` destroys the Pokeblock and restarts
frame 0, but it did not restore the battler callback. The healthbox stayed
correct because it reads party data, not the battler sprite. The visible
result was the Pokeblock particle at the player's Active position and no real
backsprite.

### 54.2 Structural fix

- `CARD_POKEMON_CENTER` now uses `B_ANIM_SIMPLE_HEAL`.
- `CARD_MR_FUJI` now uses `B_ANIM_HELD_ITEM_EFFECT`.
- Firegiver (Power 16) now uses `B_ANIM_HELD_ITEM_EFFECT`.
- `SpriteCB_ThrowPokeBlock_Free` now restores the attacker battler's
  `SpriteCallbackDummy`, frame 0 and visibility before destroying the
  Pokeblock. This also fixes the vanilla Safari throw cleanup.
- New `TcgBattlerVisual_EnsureValid(side)` validates the whole battler slot:
  - `gBattlerSpriteIds[battler]` is in use;
  - `data[0]` is the battler;
  - `images` is the battler frame buffer;
  - `oam.paletteNum` is the battler;
  - OAM is 64x64;
  - callback is `SpriteCallbackDummy` or `SpriteCallbackDummy_2`.
  If the slot still belongs to the battler, it reloads the species graphics,
  copies frame 0 and reloads the palette. If a particle reused the slot, it
  hides only an idle leftover and creates a fresh battler sprite; it never
  destroys a sprite that an active animation may still own.
- The guard runs from `TcgAnim_Reset()`, `TcgAnim_RestoreBattleVisuals()`,
  `TcgSettleBattlerVisual()` and `TcgTurn_Begin()` for both sides. This covers
  Minimize, Transform, Substitute, Smokescreen, Safari scripts and any future
  animation that hides, shrinks or repurposes the Active sprite.

### 54.3 Diagnostics

With `TCG_DEBUG_LOGS=1`:

- `[TCG-ANIM] req atk=... tgt=... anim=... arg=...` names every queued TCG
  animation.
- `[TCG-VIS] rebuild b=... old=... d0=... cb=... shape=... size=... species=...`
  identifies the exact stale slot and why it was rebuilt.

### 54.4 H3.49 validation

- `py -3 tools/audit_tcg_data.py`: **PASS**.
- `py -3 tools/validate_all_decks.py`: **PASS** (871 decks, 0 errors).
- `git diff --check`: **PASS**.
- Clean default `make firered -j12`: **EXIT 0**, ROM 15,587,512 B,
  SHA-256 `8CD1DB8D4686419EF460673925E04AF622610029688D2173300F6188B4144898`.
- Diagnostic `make firered -j12 TCG_DEBUG_LOGS=1`: **EXIT 0**, ROM
  15,591,128 B, SHA-256
  `2D0C59654F1D95BC809DE378E0BC0BFB835115CEE2E56BBA27FD0EE585702216`.
- Both builds: EWRAM 94.30% (247,200 B / 256 KiB), IWRAM 87.83% (28,780 B /
  32 KiB). Default ROM 46.45%, diagnostic ROM 46.47%.

## 55. H3.50: opening draw order and atomic lower-healthbox/bench group

### 55.1 Opening draw before the Active choice

The five-card opening hand is built during `InitTcgBattleState()`: the deck is
shuffled, a real Basic Pokemon is moved into the first five, and exactly five
cards are placed in `gTcgHand` while fifteen remain in the deck. The intro
message `"<PLAYER> and <RIVAL> drew 5 cards!"` is printed in
`BATTLE_INTRO_STATE_TCG_DREW_CARDS_TEXT`, before
`BATTLE_INTRO_STATE_TCG_CHOOSE_ACTIVE`.

Three gaps remained:

- `Task_OpenInitialHandAfterFade()` did not re-apply the five-card invariant
  before opening the party menu, so a short/malformed hand could be filled
  from the deck only after the Active was placed.
- `TcgHand_RepairOpeningHand()` filled a short hand but did not guarantee that
  one of the five cards was a real Basic Pokemon.
- `BeginTcgTurn()` drew a card at the start of Turn 1. After the player placed
  the Active (five cards minus one), that draw immediately produced a second
  five-card hand with a different top card.

H3.50:

- calls `TcgHand_RepairOpeningHand()` in
  `Task_OpenInitialHandAfterFade()` before `OpenHandPartyMenuInBattle()`;
- guarantees a real Basic in the opening five by swapping one in from the
  remaining deck, with the Bulbasaur fallback only for a deck that has no
  Basic at all;
- skips the turn-start draw while `gBattleTurnCounter == 0`. The first player
  therefore starts Turn 1 with the four cards left after placing the Active,
  one Active, no Bench and fifteen deck cards. Energy was already skipped for
  the first player by `GenerateTurnEnergy()`.

The second player's first turn still draws normally once the engine round
counter has advanced.

### 55.2 Bench group follows the lower healthbox, not the Active healthbox

`UpdateTcgBenchHealthboxes()` previously used the Active healthbox
(`gHealthboxSpriteIds[B_BATTLER_0/1]`) as the visibility source. Move
animations hide that healthbox, so the bench code skipped its whole update and
the 32x32 bench icons/HP labels could remain hidden or stale after the effect.

H3.50 makes the lower healthbox (`gHealthboxSpriteIds[2 + side]`) the master of
the group:

- `showBench` is true during `TCG_PHASE_CHOOSE_ACTIVE` and `TCG_PHASE_BATTLE`,
  independent of the Active healthbox.
- The lower healthbox pair is created during the opening Active choice, so the
  bench frame is visible before an Active exists. Empty slots show an empty
  frame, not stale data.
- When `showBench` is false, the lower healthbox, every bench icon and every
  HP label are hidden as one block. Icons are not destroyed on a visibility
  change; they are reused when the group returns.
- When `showBench` is true, the pair is shown and every icon/HP label is
  restored together. `CreateTcgBenchHealthboxPair()` still recreates a missing
  pair after a menu teardown.

Bench icons also reload their species icon palette in the in-place path.
`FreeAllSpritePalettes`/full-screen animation cleanup can free every OBJ
palette without destroying the icon sprite; the icon now reloads
`LoadMonIconPalettePersonality()` and rebinds `oam.paletteNum` instead of
remaining an invisible/stale-palette sprite.

Restoration hooks call `UpdateTcgBenchHealthboxes()` from:

- `TcgAnim_Reset()`;
- `TcgAnim_RestoreBattleVisuals()`;
- `TcgTurn_Begin()`;
- `TcgFieldSelection_StartPending()` for the opening field selector.

### 55.3 TcgBenchUi uses the same group owner

`TcgBenchUi` now derives visibility from the lower healthbox
(`gHealthboxSpriteIds[2 + side]`) instead of the Active healthbox. It creates
its side during `TCG_PHASE_CHOOSE_ACTIVE`/`TCG_PHASE_BATTLE` and, when hidden,
keeps its card-icon sprites and cached card IDs alive so a later show pass
cannot lose the bench. Destruction is reserved for an empty/fainted slot or a
real card change.

### 55.4 H3.50 validation

- `py -3 tools/audit_tcg_data.py`: **PASS**.
- `py -3 tools/validate_all_decks.py`: **PASS** (871 decks, 0 errors).
- `git diff --check`: **PASS**.
- Clean `make firered -j12` with `TCG_DEBUG_LOGS=0`: **EXIT 0**, ROM
  15,588,088 B, SHA-256
  `2E4AA46EB03BA54E4F0F7754E704A7ECCF16BE9C3D074B331521BB5C999AB8D0`.
- EWRAM 94.30% (247,200 B / 256 KiB), IWRAM 87.83% (28,780 B / 32 KiB),
  ROM 46.46%.

## 56. H3.51: revert the global Pokeblock guard, keep only the animation remap

### 56.1 What broke

H3.49 added a global `TcgBattlerVisual_EnsureValid()` and called it from
`TcgAnim_Reset()`, `TcgAnim_RestoreBattleVisuals()` and `TcgTurn_Begin()`.
That function did much more than check visibility:

- it called `SyncBattlerStructFromPartyMon()` and `GetBattlerMon()`;
- it reloaded the dex/species graphics with `BattleLoadMonSpriteGfx()`;
- it copied frame 0 with `HandleSpeciesGfxDataChange()`;
- it could hide an old slot and allocate a new `CreateBattlerSprite()`.

Those operations ran at every animation reset and turn boundary, including
while the engine still owned an active animation. The result was:

- general battle animations stopped running;
- `Sing` from Lapras stayed on `"Lapras used Sing!"` because the animation
  owner/controller handshake was disturbed before the move could finish;
- the rival's `Bill` re-entered the party/species path while the Trainer task
  was still resolving and surfaced `invalid species` again.

The `battle_anim_throw.c` edit in the same commit also changed the Safari
Pokeblock cleanup callback. It was not needed once the TCG cards stopped using
the Safari animation and was reverted with the global guard.

### 56.2 Surgical revert

Reverted to the pre-H3.49 versions:

- `include/tcg_visual.h`: removed the `TcgBattlerVisual_EnsureValid()`
  declaration.
- `src/battle_anim_throw.c`: restored the original
  `SpriteCB_ThrowPokeBlock_Free()`.
- `src/tcg_visual.c`: removed `TcgBattlerSpriteOwnsSlot()`, the strict
  64x64/callback validation, `TcgBattlerVisual_EnsureBattler()`,
  `TcgBattlerVisual_EnsureValid()`, the animation request logging and the
  `TcgSettleBattlerVisual()` rewrite.
- `src/tcg_turn.c`: removed the `EnsureValid()` calls.

The H3.50 bench/healthbox improvements are untouched: the two
`UpdateTcgBenchHealthboxes()` calls in `TcgAnim_Reset()` and
`TcgAnim_RestoreBattleVisuals()`, the turn-start call in `TcgTurn_Begin()`,
the opening draw order, the Basic guarantee and the lower-healthbox group all
remain.

### 56.3 The real Pokeblock fix: change only the card mapping

The pink cube came from the TCG data assigning Safari animations to cards that
have nothing to do with the Safari Zone. The clean fix is a data-level remap,
not an animation-engine guard:

- `CARD_POKEMON_CENTER`: `B_ANIM_POKEBLOCK_THROW` -> `B_ANIM_SIMPLE_HEAL`.
- `CARD_MR_FUJI`: `B_ANIM_SAFARI_REACTION` -> `B_ANIM_HELD_ITEM_EFFECT`.
- Power 16 (Moltres: Firegiver): `B_ANIM_POKEBLOCK_THROW` ->
  `B_ANIM_HELD_ITEM_EFFECT`.

No TCG card, Power or move now requests `B_ANIM_POKEBLOCK_THROW` or
`B_ANIM_SAFARI_REACTION`. The standard animation engine, `Sing`, `Bill` and
all other effects are left on their normal pipeline.

### 56.4 H3.51 validation

- `py -3 tools/audit_tcg_data.py`: **PASS**.
- `py -3 tools/validate_all_decks.py`: **PASS** (871 decks, 0 errors).
- `git diff --check`: **PASS**.
- Clean `make firered -j12` with `TCG_DEBUG_LOGS=0`: **EXIT 0**, ROM
  15,587,096 B, SHA-256
  `8164F439E959B1D35F7A3196ED37B9EC9D2F759CFADDB05A3D57332CBA76D4C9`.
- EWRAM 94.30% (247,200 B / 256 KiB), IWRAM 87.83% (28,780 B / 32 KiB),
  ROM 46.45%.

## 57. H3.52: Trainer/Power animation distribution

### 57.1 Before and after

The TCG trainer and Power tables used `B_ANIM_HELD_ITEM_EFFECT` as a fallback.
H3.52 redistributes those cases while preserving coherent shared families.

Trainer cards (48 total), most frequent before:

| Animation | Before | After |
|:--|--:|--:|
| `B_ANIM_HELD_ITEM_EFFECT` | 4 | 0 |
| `B_ANIM_SIMPLE_HEAL` | 2 | 2 |
| `B_ANIM_RESTORE_BG` | 1 | 4 |
| `B_ANIM_STATS_CHANGE` | 1 | 3 |
| `B_ANIM_ITEM_STEAL` | 1 | 3 |
| `B_ANIM_SNATCH_MOVE` | 0 | 3 |
| `B_ANIM_SILPH_SCOPED` | 1 | 2 |
| `B_ANIM_TURN_TRAP` | 1 | 2 |
| `B_ANIM_SUBSTITUTE_APPEAR` | 1 | 0 |

Pokemon Powers (60 total), most frequent before:

| Animation | Before | After |
|:--|--:|--:|
| `B_ANIM_PROTECTED_ITSELF` | 6 | 6 |
| `B_ANIM_HELD_ITEM_EFFECT` | 2 | 0 |
| `B_ANIM_SUBSTITUTE_APPEAR` | 2 | 0 |
| `B_ANIM_SWAP_TO_SUBSTITUTE` | 1 | 0 |
| `B_ANIM_FOG_CONTINUES` | 2 | 3 |
| `B_ANIM_LEECH_SEED_DRAIN` | 1 | 2 |
| `B_ANIM_WISH_HEAL` | 1 | 2 |
| `B_ANIM_TOTEM_FLARE` | 1 | 2 |
| `B_ANIM_GHOST_GET_OUT` | 1 | 2 |

Energy themes: Psychic moved from `B_ANIM_HELD_ITEM_EFFECT` to
`B_ANIM_MAGIC_ROOM`. `B_ANIM_HELD_ITEM_EFFECT` now has zero TCG users.

### 57.2 Trainer changes

| Card | Before | After | Reason |
|:--|:--|:--|:--|
| Mr. Fuji | Held Item | Restore BG | Returns a Benched Pokemon to the deck |
| Bill | Held Item | Stats Change | Card-draw sparkle family |
| Bill's Computer | Held Item | Item Steal | Evolution search/take |
| Poke Receiver | Held Item | Snatch Move | Basic search/grab |
| Pokemon Flute | Substitute Appear | Snatch Move | Places a Basic from discard; Substitute is prohibited |
| Master Ball | Mon Hit | Item Steal | Takes a Pokemon from the top seven |
| Computer Search | Focus Punch Setup | Snatch Move | Deck search |
| Pokedex | Ghost Get Out | Silph Scoped | Top-five scan |
| Recycle | Syrup Bomb | Restore BG | Returns a card to the deck |
| Nightly Garbage Run | Salt Cure | Restore BG | Recovers a Pokemon from discard |
| Here Comes Team Rocket | Shell Trap | Stats Change | Draw family |
| The Rocket's Trap | Ultra Burst | Turn Trap | Trap/shuffle theme |

### 57.3 Power changes

| Power | Before | After | Reason |
|:--|:--|:--|:--|
| 16 Firegiver | Held Item | Totem Flare | Fire Energy theme |
| 28 Go Underground | Substitute Appear | Fog Continues | Hidden/obscured, no sprite replacement |
| 38 Strange Behavior | Swap To Substitute | Leech Seed Drain | Transfers damage between Pokemon |
| 45 Puppet Master | Form Change Disguise | Trick Room | Control/illusion without a disguise script |
| 50 Trickery | Held Item | Wish Heal | Heals 10 HP and cycles the deck |
| 60 Summon Minions | Substitute Appear | Ghost Get Out | Summons hidden helpers |

### 57.4 Shared families kept

- `B_ANIM_PROTECTED_ITSELF` (six Powers plus Defender) remains the shield
  family: Green Shield, Dampening Shield, Neutralizing Shield, Darkness Veil,
  Thick Skinned, Guard.
- `B_ANIM_RESTORE_BG` covers the recover/return-to-deck family: Pokemon
  Recall, Mr. Fuji, Recycle and Nightly Garbage Run.
- `B_ANIM_SIMPLE_HEAL` / `B_ANIM_WISH_HEAL` / `B_ANIM_AQUA_RING_HEAL` /
  `B_ANIM_INGRAIN_HEAL` / `B_ANIM_HELD_ITEM_BERRY` remain the heal and revive
  families.
- `B_ANIM_STATS_CHANGE`, `B_ANIM_ITEM_STEAL` and `B_ANIM_SNATCH_MOVE` are
  shared by the draw/search/take families rather than forced into unrelated
  effects.

## 58. H3.53: vanilla Retreat return and send-out animations (send-out superseded by H3.54)

> Historical note: H3.54 replaced the H3.53 `B_ANIM_BALL_THROW` send-out step.
> That animation throws from the player catching position; H3.54 uses
> `StartSendOutAnim()`. The H3.53 return-animation fix remains valid.

### 58.1 Exact root cause

`TcgBattlerVisual_PlaySwitchTransition()` called `TcgAnim_RequestPair()` for
`B_ANIM_SWITCH_OUT_PLAYER_MON`, `B_ANIM_SWITCH_OUT_OPPONENT_MON` and
`B_ANIM_BALL_THROW`. `TcgAnim_RequestPair()` reaches
`TryHandleLaunchBattleTableAnimation()`, which always launches with
`ANIM_TYPE_GENERAL`:

```c
LaunchBattleAnimation(ANIM_TYPE_GENERAL, tableId);
```

Those three IDs are **SPECIAL** animations. Their numeric values collide with
general-table entries:

| Special ID used for Retreat | Value | General table entry actually played |
|:--|--:|:--|
| `B_ANIM_SWITCH_OUT_PLAYER_MON` | 1 | `B_ANIM_SUBSTITUTE_FADE` |
| `B_ANIM_SWITCH_OUT_OPPONENT_MON` | 2 | `B_ANIM_SUBSTITUTE_APPEAR` |
| `B_ANIM_BALL_THROW` | 3 | `B_ANIM_POKEBLOCK_THROW` |

That is why a rival retreat showed a Substitute on the rival and a Pokeblock
on the player: the TCG queue was indexing the general table with special IDs.
The card-level remaps in H3.51 could not remove this because the switch
transition itself requested the wrong table.

### 58.2 Fix

`Task_TcgSwitchSmoke()` is now a three-phase special-animation sequence:

1. `InitAndLaunchSpecialAnimation(..., B_ANIM_SWITCH_OUT_*_MON)` plays the
   vanilla return-to-ball animation on the outgoing Active.
2. Wait for `specialAnimActive`, commit the incoming species with
   `TcgBattlerVisual_SwitchChange()` and force the sprite visible.
3. `InitAndLaunchSpecialAnimation(..., B_ANIM_BALL_THROW)` plays the vanilla
   Poke Ball send-out; after it finishes, the bench/healthbox group is updated
   and the Active bounces.

`TcgAnim_Reset()` and `TcgBattlerVisual_PlaySwitchTransition()` reset the new
phase counter. The special-animation path is never queued through the general
table, so ids 1/2/3 can no longer resolve to Substitute or Pokeblock.

The existing retreat texts remain: `<Player>, that's enough! Come back!` /
`Go! <Pokemon>!` and `<Trainer> withdrew <Pokemon>!` /
`<Trainer> sent out <Pokemon>!`.

KO send-outs already use the vanilla battle script
`BattleScript_FaintedMonSendOutNew` with `returnatktoball`, `switchinanim` and
`waitstate`; that path is unchanged.

### 58.3 H3.52/H3.53 validation

- `py -3 tools/audit_tcg_data.py`: **PASS**.
- `py -3 tools/validate_all_decks.py`: **PASS** (871 decks, 0 errors).
- `git diff --check`: **PASS**.
- Clean `make firered -j12` with `TCG_DEBUG_LOGS=0`: **EXIT 0**, ROM
  15,587,736 B, SHA-256 `581D1B408501CB9D7C5274288704E2478CFC38525FB627F45B3E1A5DA39750C5`.
- EWRAM 94.30% (247,200 B / 256 KiB), IWRAM 87.83% (28,780 B / 32 KiB),
  ROM 46.46%.

## 59. H3.54: vanilla send-out position and retrospective audit

### 59.1 What master/FireRed does

In vanilla, a manual switch is two different operations:

1. `Cmd_returnatktoball` emits `CONTROLLER_RETURNMONTOBALL`.
   `Controller_ReturnMonToBall()` launches the **SPECIAL** animation
   `B_ANIM_SWITCH_OUT_PLAYER_MON` / `B_ANIM_SWITCH_OUT_OPPONENT_MON`. That
   script uses `AnimTask_SwitchOutBallEffect` at
   `gBattlerSpriteIds[gBattleAnimAttacker]`, so the outgoing Pokemon is
   retrieved on its own platform. Once it finishes, `FreeMonSprite()` removes
   the old battler sprite.
2. `Cmd_switchinanim` emits `CONTROLLER_SWITCHINANIM`.
   `BtlController_HandleSwitchInAnim()` calls `StartSendOutAnim()`, which
   chooses the player/opponent Poke Ball send-out type and throws the ball from
   the correct trainer side to the battler platform.

`B_ANIM_BALL_THROW` is **not** the send-out. Its script starts
`AnimTask_ThrowBall`, which creates the ball at fixed player coordinates
`(32, 80)` and targets `gBattleAnimTarget`. It is the catching/Safari throw,
not a switch-in.

### 59.2 The H3.54 correction

H3.53 had the return animation correct, but its phase 2 used the special
`B_ANIM_BALL_THROW` for the send-out. That is why a retreat looked like the
player throwing a ball at the rival.

`Task_TcgSwitchSmoke()` now follows the vanilla split:

1. **Return:** `InitAndLaunchSpecialAnimation(..., B_ANIM_SWITCH_OUT_*_MON)`.
2. **Free + send-out:** destroy the outgoing battler sprite, hide its active
   healthbox, set `gBattleResources->bufferA[battler][1] = 0`,
   `BattleLoadMonSpriteGfx()` and `StartSendOutAnim(battler, FALSE, FALSE,
   FALSE)` (the same core used by `CONTROLLER_SWITCHINANIM`).
3. **Finish:** wait for `ballAnimActive` to clear, destroy
   `gBattleControllerData`, restore the shadow callback and healthbox,
   `TcgBattlerVisual_SwitchChange()`, then bounce.

This is executed for both the player and the rival, so the ball always leaves
from the correct trainer side and returns/enters on the correct platform.
KO send-outs still use the untouched vanilla
`BattleScript_FaintedMonSendOutNew` (`returnatktoball`, `switchinanim`,
`waitstate`).

### 59.3 Retrospective audit: H3.19 to H3.54

**What worked and is now an invariant**

- `H3.45`: a promotion-sentinel battler must never index
  `gParties[trainer][PARTY_SIZE]`; `GetBattlerMon()` and the opponent refresh
  path return/skip an empty slot.
- `H3.50`: the five-card opening hand is drawn before the Active choice, the
  first player does not draw on Turn 1, and the lower healthbox plus bench
  icons are one atomic group.
- `H3.51`: global sprite rebuilds must not run from `TcgAnim_Reset()` or
  `TcgAnim_RestoreBattleVisuals()` while an animation still owns the engine.
- `H3.53`: GENERAL and SPECIAL animation tables are not interchangeable.
  Special IDs must go through `InitAndLaunchSpecialAnimation()`.
- `H3.54`: send-out uses `StartSendOutAnim()`, never the catching
  `B_ANIM_BALL_THROW`.

**What failed and why**

- `H3.49`: `TcgBattlerVisual_EnsureValid()` rebuilt species/sprite state from
  every animation boundary. It blocked general animations and broke `Sing` and
  `Bill`; reverted by H3.51.
- `H3.46`: clearing only the animation/submit sentinels did not replace the
  missing central owner; H3.48 added the progress-aware monitor.
- `H3.13/H3.17`: the 900-frame time-from-turn-start watchdog fired during valid
  message holds. H3.48 replaced it with a progress-aware trigger.
- `H3.41/H3.43`: broad animation resets and unconditional textbox reloads
  displaced the printer; completion must stay in the engine's hands.
- `H3.52`: card-level animation remaps alone could not remove the Pokeblock
  because the retreat transition itself used special IDs in the general queue.

**Recurring error patterns**

- `gBattleMons` vs `gParties` vs `TcgField` state desynchronization.
- GENERAL vs SPECIAL animation table collisions.
- Resetting an animation/queue owner while it is still active.
- Coupling turn continuation to a message/printer owner that may be lost.
- `PARTY_SIZE` used as an index instead of a sentinel.
- Bench visibility coupled to the Active healthbox instead of the lower
  healthbox.
- VRAM `baseBlock` / OAM slot reuse overwriting battler or UI tiles.

**Dead or obsolete code removed**

- H3.51 removed `TcgBattlerSpriteOwnsSlot()`,
  `TcgBattlerVisual_EnsureBattler()`, `TcgBattlerVisual_EnsureValid()`, the
  strict 64x64/callback validation and the `battle_anim_throw.c` callback edit.
- H3.53 removed the special-ID-through-general-queue path.
- H3.54 removed the unused `TCG_SWITCH_SMOKE_FRAMES` constant and stopped using
  `B_ANIM_BALL_THROW` for send-out.

**Structural consolidations**

- One special-animation launcher for switch-out and send-out.
- One atomic bench group owned by the lower healthbox.
- One opening-hand repair path with the five-card/Basic invariant.
- One progress-aware rival monitor instead of a time-based global watchdog.
- One per-card animation table with coherent shared families; no Safari,
  Substitute, Transform, Minimize or general-queue special IDs.

### 59.4 H3.54 validation

- `py -3 tools/audit_tcg_data.py`: **PASS**.
- `py -3 tools/validate_all_decks.py`: **PASS** (871 decks, 0 errors).
- `git diff --check`: **PASS**.
- Clean `make firered -j12` with `TCG_DEBUG_LOGS=0`: **EXIT 0**, ROM
  15,588,120 B, SHA-256
  `A03D1DE9DBA86F85AD79D22F79D3566214D01ACD5FAF743269FCF32EA0853CA7`.
- EWRAM 94.30% (247,200 B / 256 KiB), IWRAM 87.83% (28,780 B / 32 KiB),
  ROM 46.46%.

## 60. H3.55: Yes/No OAM priority and bench-icon reconstruction (visibility superseded by H3.56)

> H3.56 decouples the 32x32 bench icons from the transient healthbox
> visibility used by battle animations. The icons now stay visible for the
> whole effect instead of following a hidden lower-healthbox frame.

### 60.1 Yes/No window behind the lower healthbox

The TCG end-turn prompt uses `B_WIN_MSG` for the text and `B_WIN_YESNO` on
BG0 for the `YES / NO` choices. The lower healthbox pair and the 32x32 bench
icons are OBJ sprites. Battle animations call
`UpdateOamPriorityInAllHealthboxes(0, ...)`, which can leave those OBJ
sprites at priority 0. BG0 is also priority 0, and the sprite can win the
composition at the `B_WIN_YESNO` location, covering the prompt.

H3.55 adds `TcgBench_SetGroupPriority()` / `TcgBench_RestoreGroupPriority()`:

- while any combat Yes/No is open, the lower healthbox pair, its right half,
  the bench HP labels and the 32x32 icons are pushed to OAM priority 2, behind
  BG0;
- on A/B close, the healthbox/HP group returns to priority 1 and the icons to
  priority 0;
- the override is re-applied after `UpdateTcgBenchHealthboxes()` recreates a
  sprite, so a newly created icon cannot jump in front of the open prompt;
- `ResetTcgBenchIcons()` restores the normal priority before teardown, so a
  battle ending during the prompt cannot leave the group behind BG0.

Both the end-turn confirmation and the generic `CONTROLLER_YESNOBOX` use the
same priority pair.

### 60.2 Bench icons disappearing after effects

`UpdateTcgBenchIcon()` used only the cached
`sTcgBenchIconSpriteIds` + species/personality + `inUse` to decide that an
icon still existed. A battle animation can free the icon palette or recycle
the sprite slot for a particle; the cached ID remains `inUse`, so the
in-place branch repositioned a foreign/invisible sprite and the HP text stayed
without an icon.

H3.55 validates the real sprite identity before the in-place path:

```c
gSprites[iconId].images == GetMonIconPtr(species, personality)
&& gSprites[iconId].callback == SpriteCallbackDummy
```

If either check fails, the stale sprite is destroyed and `CreateMonIcon()`
rebuilds the 32x32 icon, reloads the species icon palette and rebinds
`oam.paletteNum`. The existing H3.50 restore hooks
(`TcgAnim_Reset`, `TcgAnim_RestoreBattleVisuals`, `TcgTurn_Begin`, opening
field selection) continue to call `UpdateTcgBenchHealthboxes()`, so a
destroyed or recycled icon is recreated on the next post-effect refresh.

### 60.3 Retrospective cleanup

- H3.55 removed the unused `FoeCountFieldPokemon()` and
  `FoeCountBenchPokemon()` helpers, which produced an unused-function warning.
- H3.54 had already removed the unused `TCG_SWITCH_SMOKE_FRAMES` constant and
  the `B_ANIM_BALL_THROW` send-out path.
- The special/general animation split, the atomic bench group and the
  progress-aware rival monitor remain unchanged.

### 60.4 H3.55 validation

- `py -3 tools/audit_tcg_data.py`: **PASS**.
- `py -3 tools/validate_all_decks.py`: **PASS** (871 decks, 0 errors).
- `git diff --check`: **PASS**.
- Clean `make firered -j12` with `TCG_DEBUG_LOGS=0`: **EXIT 0**, ROM
  15,588,824 B, SHA-256
  `1016CD93EA2C04D8903DBCC9D64DE7BBA4C42DB24E8B90786BB286751784BDD4`.
- EWRAM 94.30% (247,204 B / 256 KiB), IWRAM 87.83% (28,780 B / 32 KiB),
  ROM 46.46%.

## 61. H3.56: keep the 32x32 bench icons visible during animations (priority corrected by H3.57)

> H3.57 found that the H3.55/H3.56 "behind BG0" value of priority 2 was
> itself placing the icons behind BG2/BG3. The group now uses priority 1 and is
> reasserted on every animation priority change.

### 61.1 Exact hiding path

`UpdateTcgBenchIcon()` finished every in-place or newly created icon with:

```c
gSprites[iconId].invisible = gSprites[healthboxId].invisible;
```

That made the icon a child of the lower healthbox visibility. Battle
animations use two vanilla paths that hide that healthbox:

- `UpdateOamPriorityInAllHealthboxes(0, TRUE)` calls `TryToggleHealboxVisibility`
  / the bench-pair branch with priority 0, setting the lower healthbox and its
  right half invisible for the duration of the animation.
- `SetHealthboxSpriteInvisible()` on the active battler also hid the bench
  pair for the corresponding side and then called
  `UpdateTcgBenchHealthboxes()`.

`UpdateTcgBenchIcon()` then copied that `invisible` value to the 32x32 icons,
so the HP text stayed while the icon disappeared. The HP label was drawn from
the same update pass, which is why only the icon vanished.

### 61.2 Permanent visibility

H3.56 removes the coupling:

- `UpdateTcgBenchIcon()` takes an explicit `visible` parameter. It no longer
  reads `gSprites[healthboxId].invisible`.
- `UpdateTcgBenchHealthboxes()` passes `TRUE` for every occupied bench slot
  while the bench group exists (`CHOOSE_ACTIVE` / `BATTLE`) and `FALSE` only
  when the group is intentionally hidden (menu/teardown).
- The TCG branch of `UpdateOamPriorityInAllHealthboxes()` changes only the OAM
  priority of the lower pair; it no longer sets the lower healthbox/right half
  invisible for `B_HIDE_HEALTHBOX_IN_ANIMS`.
- `SetHealthboxSpriteInvisible()` no longer hides the lower pair when an
  active battler healthbox is hidden in a TCG battle. The bench group belongs
  to the lower healthbox layer, not to the active battler.
- `UpdateTcgBenchHealthboxes()` still forces the lower pair and every live
  bench icon visible after those paths, and the H3.55 identity check
  (`images == GetMonIconPtr`, callback dummy, palette rebind) recreates any
  icon whose sprite/palette was recycled.

The result is continuous visibility through attacks, background-changing
moves, Pokemon Powers, Trainer cards, coin flips, Retreat and send-out
animations; the HP text and the 32x32 icon now share the same lifetime.

### 61.3 H3.56 validation

- `py -3 tools/audit_tcg_data.py`: **PASS**.
- `py -3 tools/validate_all_decks.py`: **PASS** (871 decks, 0 errors).
- `git diff --check`: **PASS**.
- Clean `make firered -j12` with `TCG_DEBUG_LOGS=0`: **EXIT 0**, ROM
  15,588,856 B, SHA-256
  `50C82F6508A5A2BDD0CC7A0DD730074A7758BFF2E45A8D5EA5D0FAC1DEE4C7BA`.
- EWRAM 94.30% (247,204 B / 256 KiB), IWRAM 87.83% (28,780 B / 32 KiB),
  ROM 46.46%.

## 62. H3.57: bench-icon priority versus BG2/BG3 and animation refresh

### 62.1 Why the icons vanished at Yes/No

H3.55 pushed the bench group to OAM priority 2 whenever a Yes/No prompt was
open. The battle background uses:

| Layer | Priority |
|:--|--:|
| BG0 (text/windows, including `B_WIN_YESNO`) | 0 |
| BG1 | 0 |
| BG2 | 1 |
| BG3 (battlefield) | 3 |

An OBJ at priority 2 is behind BG2 (priority 1), so the icon, its HP label and
the lower healthbox frame could be hidden by the battlefield background. The
symptom was reproducible at `END TURN` because that path explicitly calls
`TcgBench_SetGroupPriority()`.

H3.57 uses **priority 1**, which is behind BG0 (the Yes/No window) but still in
front of BG2/BG3 like the normal lower healthbox. `TcgBench_RestoreGroupPriority()`
returns the icons to priority 0 and the healthboxes/HP to priority 1 after the
prompt closes.

### 62.2 Why the icons still vanished during animations

`UpdateOamPriorityInAllHealthboxes()` runs at the start and end of every battle
animation and changes the lower healthbox priority (and, for non-TCG battles,
visibility). H3.56 had decoupled icon visibility from the healthbox, but the
animation path still changed the lower pair independently and could leave the
icon layer unreasserted while the effect owned the screen.

H3.57 calls `UpdateTcgBenchHealthboxes()` at the end of
`UpdateOamPriorityInAllHealthboxes()` for TCG singles. That pass:

- forces the lower healthbox pair visible;
- passes `visible = TRUE` to every occupied bench slot
  (`UpdateTcgBenchIcon()` no longer reads `healthbox.invisible`);
- recreates any icon whose sprite/images/callback/palette was recycled;
- reapplies the active priority override, if any.

The group therefore remains continuously visible through attacks,
background-changing moves, Pokemon Powers, Trainer cards, coin flips, Retreat
and send-out animations. Priority 1 keeps it in front of the battlefield while
still allowing BG0 windows and their cursors to render in front.

### 62.3 H3.57 validation

- `py -3 tools/audit_tcg_data.py`: **PASS**.
- `py -3 tools/validate_all_decks.py`: **PASS** (871 decks, 0 errors).
- `git diff --check`: **PASS**.
- Clean `make firered -j12` with `TCG_DEBUG_LOGS=0`: **EXIT 0**, ROM
  15,588,888 B, SHA-256
  `FAC0701DB5E1FEC33120E8B7D6E224484041EC6032D55218C205CB1A87F62268`.
- EWRAM 94.30% (247,204 B / 256 KiB), IWRAM 87.83% (28,780 B / 32 KiB),
  ROM 46.46%.

## 63. H3.58: bench-icon subpriority, the Leech Seed stall and the 394-move audit

### 63.1 Bench icons behind the lower healthbox frame

The visible bench is the 32x32 Pokémon icon layer (`sTcgBenchIconSpriteIds`),
not the dormant `TcgBenchUi` card panel. The lower healthbox is a pair of
sprites (`gHealthboxSpriteIds[2 + side]`). H3.57 had already separated their
visibility lifetimes, but both layers still shared the same OAM subpriority
bucket. OAM draws sprites by priority, then subpriority, then creation order,
so the lower healthbox pair (created after the bench icons) won the tie and
drew its frame over the icons. The icons were "visible" in the sprite table
but covered on screen during and after animations.

H3.58 assigns an explicit subpriority split inside the group:

| Sprite | OAM priority | Subpriority |
|:--|--:|--:|
| Bench 32x32 icon | 0 (1 during Yes/No) | 0 |
| Bench HP label | 0 (1 during Yes/No) | 0 |
| Lower healthbox frame (left/right) | 1 | 1 |

The same split is reasserted by `TcgBench_SetGroupPriority()`,
`TcgBench_RestoreGroupPriority()`, `UpdateTcgBenchHealthboxes()` and the
per-slot refresh, so no animation or prompt path can collapse the two layers
back into one bucket. `UpdateOamPriorityInAllHealthboxes()` still ends with
`UpdateTcgBenchHealthboxes()` for TCG singles. The Yes/No group remains at
priority 1: behind BG0 windows, in front of BG2/BG3.

### 63.2 The Leech Seed stall: a category/effect mismatch, not a bad animation

The Leech Seed animation itself is finite (`waitforvisualfinish; end`). The
stall came from the move being classified twice, in two different ways:

1. the shared `MOVE_LEECH_SEED` row in `src/data/moves_info.h` still had
   `category = DAMAGE_CATEGORY_STATUS`, while the card data printed 20 damage;
2. `EFFECT_TCG_HEAL_USER` was a preprocessor alias of a vanilla effect,
   `EFFECT_POPULATION_BOMB`.

Every TCG effect had the same problem: all 25 `EFFECT_TCG_*` names were
`#define` aliases of vanilla effects. `GetMoveEffect()` therefore returned a
vanilla ID, and vanilla `switch (moveEffect)` branches, AI tables and move
scripts treated the card attack as the vanilla move. For Leech Seed the
shared row said "status move" while card data said "20 damage", so the
resolution pipeline and the post-animation effect disagreed about whether the
move had already resolved. The heal feedback was emitted for a move the
engine still treated as a zero-damage status move, and the battle stopped
waiting after the animation.

The exact combination was `DAMAGE_CATEGORY_STATUS` +
`EFFECT_TCG_HEAL_USER` (alias `EFFECT_POPULATION_BOMB`) + printed damage 20.
Three card slots used it: the Leech Seed cards (card ids 2, 5 and 64), all on
`MOVE_LEECH_SEED`.

### 63.3 The generic engine fix

The fix is not a Leech Seed special case:

- Leech Seed's shared row is now `DAMAGE_CATEGORY_SPECIAL`, matching its
  printed 20 damage and its Grass special animation. The category was wrong
  on its own, so it was corrected as well as the engine.
- All 25 TCG effects now have unique enum values in
  `include/constants/battle_move_effects.h`. `include/tcg.h` keeps only five
  TCG-to-TCG synonym aliases (`EFFECT_TCG_MULTI_COIN_HIT`,
  `EFFECT_TCG_FORCE_SWITCH`, `EFFECT_TCG_SELFDESTRUCT`,
  `EFFECT_TCG_ENERGY_BOOST`, `EFFECT_TCG_RAGE_DAMAGE_BOOST`). No TCG effect
  aliases a vanilla effect any more.
- Every `EFFECT_TCG_*` entry in `src/data/battle_move_effects.h` maps to
  `BattleScript_EffectHit`, an inert script: damage, coin flips, conditions,
  healing and energy riders are resolved only by
  `TcgMove_ApplyPostAnimationEffect()`.
- `TcgMove_ApplyPostAnimationEffect()` flushes the deferred TCG effect
  messages before returning, so no queued feedback can outlive the move and
  hold the move-end handshake open.
- `IsStatusMoveOnResolutionPath()` in `src/battle_move_resolution.c` makes
  the vanilla status branches (Taunt, Z-Move, Parental Bond, Rage, Emergency
  Exit, Stellar boost, stall bookkeeping) consult card data: a TCG card move
  with printed damage or a TCG effect is never treated as a vanilla status
  move, even if the shared row's category is STATUS.

### 63.4 The 394-move sweep

`tools/audit_tcg_move_flow.py` is the regression gate. It cross-references
all 394 distinct moves used by card attacks, the 697 card attack slots, the
`moves_info.h` category/effect and the effective enum/table entry.

Result after H3.58:

| Check | Result |
|:--|--:|
| Distinct moves used by cards | 394 |
| Card attack slots | 697 |
| Slots with a TCG effect | 532 |
| TCG effect enum ids | 25 |
| TCG effect ids aliasing vanilla effects | 0 |
| STATUS-category slots with printed damage | 119 |
| ... of those, distinct moves | 71 |
| Pre-fix Leech Seed-pattern slots | 3 |
| Unresolved effect / vanilla dispatch | 0 |

Before the fix the same sweep classified 122 slots / 115 cards / 72 distinct
moves as "printed damage on a vanilla STATUS row" (the extra three slots and
one move are Leech Seed). The other 71 moves remain STATUS-category by
design: Poison Powder, Stun Spore, String Shot, Thunder Wave, Toxic,
Whirlwind, Sand Attack, Growl, Leer, Glare, Confuse Ray, Supersonic, Sing,
Lovely Kiss, Grass Whistle, Spore-style sleep/status cards, screen/guard
cards, terrain cards and the zero-power effect cards. They are now safe for
two independent reasons: their card slot has damage > 0 or a TCG effect, so
`TcgMove_UsesCardEffect()` bypasses the vanilla status path, and their shared
move row, where it uses a TCG effect, can no longer dispatch a vanilla
effect.

The same protection covers the whole effect set, not just the drain family:
`EFFECT_TCG_SHIELD_NEXT_TURN` (93 slots), `EFFECT_TCG_COIN_DAMAGE_BONUS`
(62), `EFFECT_TCG_BENCH_SNIPER` (58), `EFFECT_TCG_INFLICT_PARALYSIS` (58),
`EFFECT_TCG_MULTI_COIN_HIT` (48), `EFFECT_TCG_INFLICT_POISON` (36),
`EFFECT_TCG_INFLICT_SLEEP` (25), `EFFECT_TCG_INFLICT_CONFUSION` (24),
`EFFECT_TCG_ENERGY_BOOST` (23), `EFFECT_TCG_HEAL_USER` (22),
`EFFECT_TCG_DISCARD_USER_ENERGY` (22), `EFFECT_TCG_DRAW_CARD` (20),
`EFFECT_TCG_SELF_DAMAGE_COIN` (15), `EFFECT_TCG_RAGE_DAMAGE_BOOST` (9),
`EFFECT_TCG_DISCARD_TARGET_ENERGY` (8), `EFFECT_TCG_SELFDESTRUCT` (6),
`EFFECT_TCG_DISABLE_MOVE` (2) and `EFFECT_TCG_BLIND_TARGET` (1).

The drain/heal family that shared Leech Seed's old path is
`EFFECT_TCG_HEAL_USER`: Absorb, Mega Drain, Leech Life, Leech Seed, Charge
Beam, Snore, Synchronoise, Vise Grip, Rest, Psych Up and Strength Sap. All of
them now leave the animation through the same flushed post-animation path,
and any card slot using them is covered by the sweep above.

### 63.5 H3.58 validation

- `py -3 tools/audit_tcg_data.py`: **PASS**.
- `py -3 tools/audit_tcg_move_flow.py`: **PASS**.
- `py -3 tools/validate_all_decks.py`: **PASS** (871 decks, 0 errors).
- `git diff --check`: **PASS**.
- Clean `make firered -j12` with `TCG_DEBUG_LOGS=0`: **EXIT 0**, ROM
  15,589,208 B, SHA-256
  `5FD5D9FB7DDE908AC0D043CBD27978A3C83D430C2C2467DC7CCC0F39295A1F0F`.
- EWRAM 94.30% (247,204 B / 256 KiB), IWRAM 87.83% (28,780 B / 32 KiB),
  ROM 46.46%.

## 64. H3.59: Recover, card-slot effects, PlusPower and the opening draw

### 64.1 Recover froze before its animation because the discard ran too early

`MOVE_RECOVER` is a shared `DAMAGE_CATEGORY_STATUS` row with 0 power. The
Starmie card (set B, number 25) prints 0 damage and owns
`EFFECT_TCG_DISCARD_USER_ENERGY`, so the card - not the shared row - is the
authority for what Recover does.

The discard itself was implemented inside `ApplyModifiersAfterDmgRoll()`, the
damage-roll helper. That runs before `CANCELER_MOVE_ANIMATION`: the game
discarded the Energy and queued the feedback while the move was still in the
pre-animation phase. For a 0-damage status move the same phase also emitted a
health-bar update for 0 damage, and the deferred message queue outlived the
point where the move had a clean animation handshake. The battle stopped after
`"Starmie used Recover!"` without starting the animation.

H3.59 moves `EFFECT_TCG_DISCARD_USER_ENERGY` out of the damage roll and into
`TcgMove_ApplyPostAnimationEffect()`. `CancelerHealthBarUpdate()` now skips
0-damage updates, so a utility move cannot wait on an empty HP-bar transition.
Recover then:

- checks that the Active has the card's printed Energy type (Water for Starmie)
  in `TcgMove_CanUse()`; without it the move is blocked in the selector with
  the normal "not enough Energy" message;
- discards exactly one Energy of that type with
  `DiscardEnergyTypeFromSlot()`;
- heals every damage counter (`hp = maxHP`) and emits the matching negative
  health-bar update;
- shows `"no effect"` and changes nothing if a forced/AI use has no typed
  Energy.

The same zero-damage discard pattern covered the other Recover cards
(`MOVE_RECOVER`, cards 269 and 462) and the utility cards Scavenge
(`MOVE_COSMIC_POWER`, card 277) and Barrier (`MOVE_BARRIER`, card 303). The 17
damaging cards that use the same effect (Ember, Flamethrower, Sacred Fire,
Fire Spin, Fire Blast, Fireworks and Thunderbolt variants) now discard the
card's own printed Energy type after their animation instead of an arbitrary
Energy before it.

### 64.2 Star Freeze and slot 0 / slot 1

The Energy that disappeared when Star Freeze was used came from Recover's
pre-animation discard: the previous move had already mutated the Energy count
before freezing. With the discard moved after the animation and restricted to
the card's typed Energy, Star Freeze cannot execute Recover's effect.

H3.59 also removes every ad-hoc `move == info->move1` effect lookup from the
attack pipeline. `TcgMove_GetCardMoveSlot()` and `TcgMove_GetCardEffect()` are
now the single authority for the card slot, and they are used by:

- the deterministic card damage in `DoMoveDamageCalcVars()`;
- the effect switch in `ApplyModifiersAfterDmgRoll()`;
- the post-animation switch in `TcgMove_ApplyPostAnimationEffect()`;
- self-damage and Bench-damage amount lookups.

If a card stores the same `MOVE_*` id in both attack slots, the helper falls
back to `gBattleStruct->chosenMovePositions`, removing the Pokemon Power
offset used by the four-slot menu (Power, move 1, move 2, Retreat). The 697
card attack slots were audited for `move1 == move2` ambiguity and for correct
menu-index propagation through `PlayerHandleChooseMove()` -> `bufferB[2]` ->
`chosenMovePositions` -> `gBattleMons.moves[]`.

### 64.3 PlusPower and the 48 Trainer cards

PlusPower requested `B_ANIM_STRONG_WINDS`, whose script loads the windstorm
background. `TcgAnim_ChangesBackground()` did not list that animation, so the
post-animation visual restore removed the background before the player could
see it. PlusPower now uses `B_ANIM_STATS_CHANGE`, which the Trainer animation
launcher already expands to the visible attack-up sparkle. `B_ANIM_STRONG_WINDS`,
`B_ANIM_TAILWIND` and `B_ANIM_ZMOVE_ACTIVATE` were added to the
background-changing list as well.

`LaunchBattleAnimation()` also falls back to `B_ANIM_STATS_CHANGE` when a
general animation id is out of range or has no script, so a bad card animation
can no longer leave an empty animation task alive forever.

`tools/audit_tcg_trainer_animations.py` now checks all 48 Trainer cards. Every
rule points at a defined, non-null `sBattleAnims_General` script, and every
script that loads a background appears in `TcgAnim_ChangesBackground()`.
Besides PlusPower, the audit fixed/verified Gust of Wind (Tailwind), Computer
Error (Z-Move activation) and Rocket's Sneak Attack (Gulp Missile placeholder).

### 64.4 Opening hand order

The duel now follows the requested order:

1. draw the five-card opening hand;
2. draw the Turn 1 card, leaving six cards;
3. choose the Active, leaving five cards in hand plus the Active.

The draw happens in `PlayerOpenInitialActiveHand()` before the hand menu opens,
and the opponent mirrors it while its opening hand is built. `BeginTcgTurn()`
still skips its draw on the first turn because that card was already drawn, so
the hand cannot jump to seven cards. The remaining deck is 14 cards and the
five-card hand invariant used by the opening repair is preserved.

### 64.5 H3.59 validation

- `py -3 tools/audit_tcg_data.py`: **PASS**.
- `py -3 tools/audit_tcg_move_flow.py`: **PASS**.
- `py -3 tools/audit_tcg_trainer_animations.py`: **PASS**.
- `py -3 tools/validate_all_decks.py`: **PASS** (871 decks, 0 errors).
- `git diff --check`: **PASS**.
- Clean `make firered -j12` with `TCG_DEBUG_LOGS=0`: **EXIT 0**, ROM
  15,590,200 B, SHA-256
  `E94C773BD0FFE17483D851B7F1A8718CD01C2A4D5763867CA68BE0AC29CE3DDB`.
- EWRAM 94.30% (247,204 B / 256 KiB), IWRAM 87.83% (28,780 B / 32 KiB),
  ROM 46.46%.

## 65. H3.60: rival Professor Oak/Bill invalid species and the animation boundary

### 65.1 Crash address resolution

The mGBA report `invalid species: 9539` (`0x2543`) at `src/pokemon.c:6411`
resolves as follows in the built ELF:

| Address | Symbol | Meaning |
|:--|:--|:--|
| `0x080440d3` | `GetBattlerYDelta + 0x0B` | `src/battle_anim_mons.c` species lookup |
| `0x081c179d` | `SanitizeSpeciesId + 0x49` | the assert at `src/pokemon.c:6411` |

`GetBattlerYDelta()` is reached from `GetBattlerSpriteFinal_Y()` when an
animation positions a Pok�mon sprite. Its species argument comes from
`gAnimBattlerSpecies[battler]` (or a stale `transformSpecies`), so `9539` was a
bad value already stored in that cache, not a valid card or move id.

### 65.2 Why the rival's Professor Oak/Bill poisoned the cache

`battle_anim.c` initialised `gAnimBattlerSpecies` for all four battler slots,
even though TCG normalizes the duel to two battlers and marks positions 2 and 3
as absent. Those absent slots can still resolve a stale party index.

`HandleSpeciesGfxDataChange()` had two unsafe behaviours:

- for `SPECIES_GFX_CHANGE_GHOST_UNVEIL` (the script used by Professor Oak's
  `B_ANIM_SILPH_SCOPED`) it wrote
  `gParties[B_TRAINER_OPPONENT_A][gBattlerPartyIndexes[battlerAtk]]` without
  checking the `PARTY_SIZE` promotion sentinel or the acting side;
- it stored every change in `transformSpecies`, including one-shot ghost/form
  changes, so the animation cache kept using a species after the effect ended.

A stale/recycled party slot therefore supplied `9539` as
`MON_DATA_SPECIES`. Oak's ghost-unveil was the first animation to exercise the
bad slot; Bill's `B_ANIM_STATS_CHANGE` then read the same poisoned cache and
crashed the same way. This is the same family as P8/P15, now explicit as
**P17: animation/party identity poisoning**.

### 65.3 Why Scratch softlocked afterwards

The bad species survived in the party/animation state. The next attack
(`Scratch`) used the same `GetBattlerYDelta()` path, and the opponent Trainer
task had already set `gBattlerControllerFuncs[0] = BattleControllerDummy`
before the failing animation. When the task aborted, its completion path did
not run, so the player controller and the message/animation owner stayed
unresolved. That is why a move that normally works stopped at the next input.

H3.60 adds two independent recoveries: the animation never receives an invalid
species, and `TcgSanitizeBattleSpecies()` repairs a corrupt party/battle species
at the next turn or field refresh instead of letting it reach the animation.

### 65.4 Structural fixes

- `battle_anim.c` only reads species for present battlers
  (`gBattlerPositions[i] != B_POSITION_ABSENT`) and clamps
  `species >= NUM_SPECIES` to `SPECIES_NONE`.
- `GetBattlerYDelta()` and `GetBattlerElevation()` range-check the species;
  `GetBattlerSpriteCoord2()` rejects absent battlers and stale transform
  species.
- `HandleSpeciesGfxDataChange()` sanitizes `targetSpecies`, stores
  `transformSpecies` only for a real Transform, guards the GHOST_UNVEIL party
  write behind `partyIndex < PARTY_SIZE`, and falls back to the resolved
  `monAtk` for the healthbox.
- Trainer rules no longer use `B_ANIM_SILPH_SCOPED`: Professor Oak uses the
  visible `B_ANIM_STATS_CHANGE`, Pok�dex uses `B_ANIM_ITEM_STEAL`.
- All opponent hand additions go through `TcgOpponentHandAdd()`;
  `TcgClampHandState()` clamps hand/deck/discard counts at every turn boundary
  and after a Trainer effect.
- `TcgSanitizeBattleSpecies()` zeroes a corrupt party/battle species at turn
  start and before field refreshes.
- `tools/audit_tcg_hand_anim.py` is the regression gate for direct hand pushes,
  raw `gParties[gBattlerPartyIndexes]` writes, absent-battler animation reads,
  GHOST_UNVEIL use by Trainer cards, and the turn-boundary sanitizers.

### 65.5 Taxonomy and roadmap update

The audit's P8/P15 family gains **P17: animation/party identity poisoning**:

| Pattern | Symptoms | Architectural cause | Hotspots |
|:--|:--|:--|:--|
| **P17** | `invalid species`, assert in `GetBattlerYDelta`, a later unrelated move softlocks | four-slot animation cache in a two-battler format; raw party index writes; one-shot changes stored as persistent transform; trainer task aborted before controller/message cleanup | `battle_anim.c`, `battle_anim_mons.c`, `battle_gfx_sfx_util.c`, `tcg_trainer_rules.c`, `battle_controller_opponent.c` |

Roadmap impact:

- **Fase C (audits):** add `audit_tcg_hand_anim.py` and run it before the build.
- **Fase D (single source of truth):** party/card identity must be resolved
  through `TcgField`/`GetBattlerMon` and never through a raw
  `gParties[...][gBattlerPartyIndexes]` expression.
- **Fase E (turn/messages):** any Trainer/Power animation that aborts must
  restore `gBattlerControllerFuncs[0]`, the message owner and the animation
  owner; the player turn may not start with `BattleControllerDummy`.

New invariants:

- **I16:** only present battlers may populate `gAnimBattlerSpecies`, and every
  species must be `< NUM_SPECIES`.
- **I17:** no `gParties[side][index]` write is allowed without
  `index < PARTY_SIZE`; `transformSpecies` is nonzero only for a real
  Transform.
- **I18:** opponent hand writes use `TcgOpponentHandAdd()` and every
  hand/deck/discard count is clamped at the turn boundary.
- **I19:** after any Trainer/Power, the player controller is a valid runner
  (not `BattleControllerDummy`) unless a menu owns it, and
  `TcgTurn_IsBusy()` is observable by the supervisor.

### 65.6 H3.60 validation

- `py -3 tools/audit_tcg_data.py`: **PASS**.
- `py -3 tools/audit_tcg_move_flow.py`: **PASS**.
- `py -3 tools/audit_tcg_trainer_animations.py`: **PASS**.
- `py -3 tools/audit_tcg_hand_anim.py`: **PASS**.
- `py -3 tools/validate_all_decks.py`: **PASS** (871 decks, 0 errors).
- `git diff --check`: **PASS**.
- Clean `make firered -j12` with `TCG_DEBUG_LOGS=0`: **EXIT 0**, ROM
  15,590,936 B, SHA-256
  `BF55A570BC5409274865D5DE066553E168C406BA73F978B1A5D82E0F4A50E8BF`.
- EWRAM 94.30% (247,204 B / 256 KiB), IWRAM 87.83% (28,780 B / 32 KiB),
  ROM 46.46%.

## 66. Refactor Phase A: verified dead code, unused macros and duplicate docs

Phase A removes only symbols, scripts and documentation blocks with zero
active references. The engine, card data and animation pipelines are unchanged.

### 66.1 Removed code and data

- `TcgCardIcon_Free()` (`src/tcg_card_icons.c` / `include/tcg_card_icons.h`):
  unused wrapper; `TcgCardIcon_FreeSharedItemPalette()` remains.
- `TcgAnim_RequestPair()` (`src/tcg_visual.c` / `include/tcg_visual.h`):
  unused wrapper; `TcgAnim_RequestPairWithArg()` remains.
- The 43 `ITEM_TCG_*` item aliases in `include/tcg.h`: the card table already
  stores real `equivItemId` values. The two remaining fallbacks now use
  `ITEM_NONE` (generator) and `ITEM_POKE_BALL` (Summary icon), so regenerated
  data cannot reference a removed macro.
- `TCG_HAND_VISIBLE` (`include/tcg_hand.h`): definition-only macro.
- 20 `TCG_TEXT_*` constants in `include/tcg_message.h` that were referenced
  only by the historical text-audit table: `TCG_TEXT_SHUFFLES_DECK`,
  `RECYCLE_RESULT`, `RECALL_RESULT`, `POKEDEX_RESULT`,
  `OPPONENT_IMPOSTER_OAK_RESULT`, `OPPONENT_IMPOSTER_REVENGE_RESULT`,
  `ROCKET_SNEAK_RESULT`, `OPPONENT_ROCKET_SNEAK_RESULT`,
  `ROCKETS_TRAP_RESULT`, `RESTORED_HP`, `CURED_STATUS`,
  `YOUR_MON_SUFFIX`, `HEALED_ALL`, `PLACED_GENERIC`, `SWITCHED_ACTIVE`,
  `RETREATED`, `YOUR_MON_ASLEEP`, `DIGGER_RESULT`, `POWER_NO_EFFECT`,
  `NO_USABLE_POWER`. Their historical rows were removed from §47.9.

### 66.2 Documentation and tools

- `docs/tcg.md` no longer duplicates the H3.48-H3.60 changelog. It keeps the
  architecture, contracts, stability notes and smoke checklist, and links to
  `docs/tcg_overhaul.md` for the full history.
- Removed 67 one-shot prototypes, inspection scripts, migration helpers and
  the stale `tools/tcg_compliance_audit.md`. The active pipeline keeps only
  `audit_*.py`, `validate_all_decks.py`, the generators, `tcg_asm_parser.py`,
  `tcg_species_fallback.py`, `port_tcg_music.py`, `update_moves_and_items.py`
  and `update_retreat_move.py`.

### 66.3 Phase A validation

- `py -3 tools/audit_tcg_data.py`: **PASS**.
- `py -3 tools/audit_tcg_move_flow.py`: **PASS**.
- `py -3 tools/audit_tcg_trainer_animations.py`: **PASS**.
- `py -3 tools/audit_tcg_hand_anim.py`: **PASS**.
- `py -3 tools/validate_all_decks.py`: **PASS** (871 decks, 0 errors).
- `git diff --check`: **PASS**.
- Clean `make firered -j12` with `TCG_DEBUG_LOGS=0`: **EXIT 0**, ROM
  15,590,904 B, SHA-256
  `F07F872060574CF1488D9A82C515D9B021A6B6D724B909115EF789D2D8D7B454`.
- EWRAM 94.30% (247,204 B / 256 KiB), IWRAM 87.83% (28,780 B / 32 KiB),
  ROM 46.46%.

## 67. Refactor Phase C: phase, slot and rules parity audits

Phase C turns the lessons from P1/P2/P9/P15/P17 into static gates. It does not
change battle behaviour; it changes what the build is allowed to accept.

### 67.1 `audit_tcg_effect_phase.py`

Parses the two effect switches and the move preconditions, then requires every
`EFFECT_TCG_*` used by a card to be in exactly one phase:

- damage roll (`ApplyModifiersAfterDmgRoll`),
- post-animation (`TcgMove_ApplyPostAnimationEffect`),
- or an explicit precondition-only set used by `TcgMove_CanUse` but by no card.

It also checks that the post-animation function flushes deferred messages and
that the health-bar canceler skips zero-damage updates. A future Recover-style
effect cannot be added to the pre-animation switch without failing the gate.

### 67.2 `audit_tcg_slots.py`

Requires damage, effects and self-damage to resolve through
`TcgMove_GetCardMoveSlot()` / `TcgMove_GetCardEffect()`. It rejects new
`move == info->move1/2` comparisons in the resolution files; only display/name
helpers may use them. The last description-only exception,
`TcgMoveCoinRequirement`, is removed in Phase B.

### 67.3 `audit_tcg_rules_parity.py`

Resolves `CARD_*` aliases and requires the 48 Trainer rules to match exactly the
48 player execution cases and the 48 opponent execution cases. A card added to
the rules table without both dispatch cases fails immediately.

### 67.4 Master runner

`tools/run_tcg_audits.py` executes every `tools/audit_*.py` plus
`tools/validate_all_decks.py`, prints a PASS/FAIL table and exits non-zero on
the first failing gate. This is the single command used before every clean
build.

### 67.5 Phase C validation

- `py -3 tools/run_tcg_audits.py`: **PASS** (9 scripts).
- `git diff --check`: **PASS**.
- Clean `make firered -j12` with `TCG_DEBUG_LOGS=0`: **EXIT 0**, ROM
  15,590,872 B, SHA-256
  `FFA61BF87D21EBD0124B5F423D3D9BBFA7062A0DC4B5E22BDE39A2B77BE15118`.
- EWRAM 94.30% (247,204 B / 256 KiB), IWRAM 87.83% (28,780 B / 32 KiB),
  ROM 46.46%.

## 68. Refactor Phase B: dormant bench panels and duplicated battle helpers

### 68.1 Dormant `TcgBenchUi` panel layer removed

`TcgBenchUi_Update()` had no caller. It was the only path that created the
panel, HP and card-icon sprites in `src/tcg_bench_ui.c`; the visible 32x32 bench
icons and HP labels are owned by `battle_interface.c`. Phase B keeps only the
live surface:

- `TcgBenchUi_GetSlotLayout()`,
- `TcgBenchUi_Reset()`,
- `TcgBenchUi_SetSelection()`, `HideSelection()`, `HideActionCursor()`,
- the private arrow sheet/palette and `UpdateArrow()`.

The panel OAM/templates, panel/HP graphics, palettes, sprite-ID tables and the
`BuildPanelGfx/CreateSide/DrawHp/UpdateSide/Update` chain are gone. EWRAM drops
from 247,204 B to 246,056 B; the 32x32 icon layer, HP labels and selection arrow
are unchanged.

### 68.2 One animation-table helper

`TcgStartTableAnimationPair()` was duplicated byte-for-byte in the player and
opponent controllers. It now lives in `src/tcg_visual.c` as
`TcgAnim_StartTablePair()` and both controllers call it. The `StatsChange`
argument and the target fallback remain identical.

### 68.3 One field refresh helper

`TcgPlayer_RefreshFieldGraphics()` and `TcgOpponent_RefreshField()` are replaced
by `TcgField_RefreshVisuals()` in `src/tcg_visual.c`. The shared implementation:

1. sanitizes battle species,
2. skips the `PARTY_SIZE` promotion sentinel,
3. syncs `gBattleMons` from the party,
4. restores sprite visibility/position and the healthbox,
5. defers palette settle,
6. refreshes the bench group.

The opponent-reveal gate is preserved, so the rival's Active stays hidden until
its send-out.

### 68.4 Last ad-hoc slot lookup removed

`TcgMoveCoinRequirement()` now resolves the description with
`TcgMove_GetCardMoveSlot()` instead of comparing `ctx->move` to
`info->move1/2`. `audit_tcg_slots.py` no longer needs the Phase-C exception and
fails on any new resolution-path comparison.

### 68.5 Phase B validation

- `py -3 tools/run_tcg_audits.py`: **PASS** (9 scripts).
- `git diff --check`: **PASS**.
- Clean `make firered -j12` with `TCG_DEBUG_LOGS=0`: **EXIT 0**, ROM
  15,588,056 B, SHA-256
  `96CB16F0B4C7277A309F6430037A54E41490E5135EC64814B57790B845B9222A`.
- EWRAM 93.86% (246,056 B / 256 KiB), IWRAM 87.83% (28,780 B / 32 KiB),
  ROM 46.46%.

## 69. H3.61-H3.68: turn ownership, draw feedback, messages, checkup and UX

### 69.1 H3.61 - opponent acts during the player turn

Pattern: **P7 (multi-owner continuation)** with P1 as the source of stale side
state.

- `Task_TcgOpponentTurn`, `Task_TcgOpponentFieldAction` and
  `Task_OpponentTrainerCard` now abort immediately when
  `currentTurnSide != B_SIDE_OPPONENT`.
- `AttachTurnEnergyToSlot()` rejects an attachment from the non-active side
  once `turnStarted` is set.
- `TcgTurn_End()` calls `TcgOpponent_CancelPendingTasks()` before returning
  control, so a late AI task cannot attach Energy or play a card in the
  player's turn.

### 69.2 H3.62 - draw message

Pattern: **P3 (message ownership)**.

`BeginTcgTurn()` now queues `TcgEffect_ShowDraw(side, 1, FALSE)` for every
normal turn draw; the opening Turn 1 draw does the same before the initial hand
is opened. The player controller and opponent task already wait for
`TcgMessage_IsBusy()` before opening the menu or running the next AI step, so
the line is read before the next state.

### 69.3 H3.63 - duplicate vanilla effectiveness message

Pattern: **P9 (vanilla script leakage)**.

`Cmd_resultmessage()` suppresses the vanilla
`MOVE_RESULT_SUPER_EFFECTIVE`, `NOT_VERY`, `EXTREMELY` and `MOSTLY` strings in
TCG battles. TCG Weakness/Resistance text is the authoritative message; the
effectiveness sound is unchanged.

### 69.4 H3.64 - messages cut before the printer finishes

Pattern: **P3 (printer/queue ownership)**.

`Cmd_critmessage()`, `Cmd_resultmessage()`, `Cmd_printstring()` and
`Cmd_printfromtable()` now wait while `TcgMessage_IsBusy()` in TCG battles. The
TCG queue already waits for `IsTextPrinterActiveOnWindow` and applies its hold
delay; the script can no longer overwrite a still-printing TCG line such as
`"Weakness added 20 damage!"`.

### 69.5 H3.65 - empty checkup message

Pattern: **P6 (state-driven UI)**.

`TcgHasBetweenTurnEffects()` gates `"Between Turns."`. The line is shown only
when a living battler has Poison/Burn/Sleep/Paralysis, a disabled move, or an
active Defender/PlusPower/blind effect. With no effect the checkup still resets
turn state, but no empty message is printed.

### 69.6 H3.66 - prize victory before Bench promotion

Pattern: **P1/P10 (single outcome owner)**.

`TcgResolveFaintSlot()` evaluates the prize target immediately after
`TcgDiscardFaintedSlot()` and before `TcgPromoteBenchToActive()`. If the KO
completed the player's or opponent's prize race, the Active slot is marked
empty and the resolver returns; no Bench Pok�mon is removed or promoted. Only a
continuing duel reaches the promotion branch.

### 69.7 H3.67 - permanent player Bench frame

Pattern: **P8/P13 (UI lifecycle)**.

`UpdateTcgBenchHealthboxes()` keeps the bench visible during the rival's
opening turn (`TCG_PHASE_INTRO` with `opponentOpeningTurnActive` or
`opponentActiveRevealed`) as well as during `CHOOSE_ACTIVE` and `BATTLE`.
`SetHealthboxSpriteVisible()` no longer hides a TCG bench on an Active refresh;
it hides only the vanilla party-ball indicator. Both bench containers and both
prize displays remain visible for the whole duel.

### 69.8 H3.68 - unused Energy prompt before FIGHT

Pattern: **P15/UX**.

Selecting FIGHT with `energyAvailable[player]` and
`energyAttachedSide != B_SIDE_PLAYER` opens
`"Energy unused! Attach to Active first?"` with Yes/No:

- **Yes:** attaches the generated Energy to the Active, plays the normal
  attach animation/message, waits for the message, then opens the move menu.
- **No/B:** opens the move menu directly.
- If Energy was already attached or is unavailable, FIGHT behaves exactly as
  before.

### 69.9 Roadmap coverage

| Phase | Covers | Missing contract added before execution |
|:--|:--|:--|
| **D (single source)** | H3.61 energy/side, H3.66 card/faint identity, H3.67 bench/card identity | `turnOwner`/`energyOwner` enum; `TcgTurn_AssertOwnership()`; one `TcgCard_SetHp/Faint` path that returns an outcome before promotion |
| **E (turn/messages)** | H3.61, H3.62, H3.64, H3.65, H3.68 | one message owner tag with printer-complete + minimum-hold; a turn-boundary task cancel; a side-aware action gate for player and AI |
| **F (renderer/tests)** | H3.63, H3.67 | permanent `TcgBench_IsVisible()` predicate; TCG result-message suppression test; draw/message ordering test |

The new `tools/audit_tcg_flow_invariants.py` gates the H3.61-H3.68 source
invariants and is executed by `tools/run_tcg_audits.py`.

### 69.10 H3.68 validation

- `py -3 tools/run_tcg_audits.py`: **PASS** (10 scripts).
- `git diff --check`: **PASS**.
- Clean `make firered -j12` with `TCG_DEBUG_LOGS=0`: **EXIT 0**, ROM
  15,589,560 B, SHA-256
  `FCB4E3EE2BBA99983C082231EC00A4362795FC1BD6EFCC3BD90A1F135D9C5527`.
- EWRAM 93.86% (246,056 B / 256 KiB), IWRAM 87.83% (28,780 B / 32 KiB),
  ROM 46.46%.

## 70. Refactor Phase D: single-source field, HP, energy and move-slot contracts

### 70.1 Field identity and evolution stack

`gTcgField.slots[]` is now treated as the authoritative field metadata and is
synchronized with the `gParties` projection through
`TcgField_Project(side, slot)`. `TcgField_AssertSlot()` provides a debug
invariant: a populated slot must have `depth >= 1` and
`stack[depth - 1] == GetMonCardId(mon)`. `TcgField_CanEvolve()` continues to
read the field-slot depth, not the party mirror.

### 70.2 HP mutation contract

New `TcgCard_SetHp()`, `TcgCard_Heal()` and `TcgCard_Damage()` are the only
TCG HP writers. All direct `SetMonData(MON_DATA_HP)` calls in `src/tcg.c`,
`src/tcg_field.c`, `src/tcg_trainer_cards.c` and the TCG effect paths of
`src/battle_util.c` were migrated. The contract is enforced by
`tools/audit_tcg_single_source.py`.

### 70.3 Energy authority

`activeEnergyCount` is removed. Its only read (`EFFECT_TCG_ENERGY_BOOST`) now
derives the value directly from `slotEnergyCount[side][0]`; all attach,
discard, swap and transfer paths use that same authority. This eliminates the
battler-index/side-index crossover behind H6.

### 70.4 Move/slot resolution

The existing `TcgMove_GetCardMoveSlot()` / `TcgMove_GetCardEffect()` pair remains
the single resolver used by damage, effects, self-damage and precondition
checks. `TcgMove_IsCardMove()` now delegates to the resolver instead of
duplicating `move1/move2` comparisons.

### 70.5 Phase D validation

- `py -3 tools/run_tcg_audits.py`: **PASS** (11 scripts).
- `git diff --check`: **PASS**.
- Clean `make firered -j12` with `TCG_DEBUG_LOGS=0`: **EXIT 0**, ROM
  15,589,080 B, SHA-256
  `A8F4555BE486CAAECFA6853BBC8CCFD52EF5E60287556D20787E9782D4FC1A93`.
- EWRAM 93.86% (246,052 B / 256 KiB), IWRAM 87.83% (28,780 B / 32 KiB),
  ROM 46.46%.

## 71. Refactor Phase E: turn ownership, message owners and supervision

### 71.1 Turn owner contract

`TcgTurn_StartSide()`, `TcgTurn_EndSide()`, `TcgTurn_AssertOwnership()` and
`TcgTurn_Supervise()` are the documented turn entry/exit contract.
`TcgTurn_SetBusyOwner()` records `busyOwner` in `TcgBattleState`
(`PLAYER`, `OPPONENT`, `MESSAGE`, `ANIMATION`), so a busy lock always has an
identifiable owner. `TcgTurn_AssertOwnership(side)` is enabled for invariant
builds and rejects a start/action from the wrong side.

`TcgTurn_End()` still cancels every pending opponent task; the existing
opponent monitor plus the new owner field form the symmetric supervision hook
for the player and AI.

### 71.2 Message owner and stable rendering

The queued message record now carries an `owner`, and
`TcgMessage_Cancel(owner)` cancels only the current message when that owner
matches, instead of relying exclusively on a global reset. The queue keeps the
single printer waiter: print completion (`IsTextPrinterActive`) plus the
minimum hold, and the battle-script commands wait for `TcgMessage_IsBusy()`
before advancing. H3.62 draw order, H3.63 effectiveness suppression, H3.64
printer completion and H3.65 checkup gating remain enforced.

### 71.3 H3.68 active-name prompt

The unused-Energy prompt now interpolates the Active card nickname:

`"Energy unused! Attach to <ActiveName> first?"`

The Yes/No flow is unchanged: Yes attaches and waits for the message before
opening the move menu; No/B opens the move menu directly.

### 71.4 Phase E validation

- `py -3 tools/run_tcg_audits.py`: **PASS** (12 scripts).
- `git diff --check`: **PASS**.
- Clean `make firered -j12` with `TCG_DEBUG_LOGS=0`: **EXIT 0**, ROM
  15,589,400 B, SHA-256
  `F16BD68C07BEC1EB85B6435AD305C72D8090E7ACFF098C256AB8A94F52CD9407`.
- EWRAM 93.86% (246,052 B / 256 KiB), IWRAM 87.83% (28,780 B / 32 KiB),
  ROM 46.46%.

## 72. Refactor Phase F: render lifecycle, regression tests and final audits

### 72.1 Single bench visibility predicate

`TcgBench_IsVisible(side)` is now the only bench visibility predicate. It is
used by `UpdateTcgBenchHealthboxes()` and
`SetHealthboxSpriteVisible()`. Both TCG bench containers and both prize
displays remain visible from the rival's opening turn through the end of the
duel; only the vanilla party-ball indicator is hidden.

### 72.2 Animation acquire/release contract

`TcgAnim_Acquire()` and `TcgAnim_Release()` document the exclusive animation
owner. Acquire fails if an animation is already active; release clears the
owner. The existing queue remains the single launcher and already refuses a
second animation while `gAnimScriptActive` is set.

### 72.3 Regression tests and audits

`test/tcg/tcg_invariants.c` contains the first TCG unit checks for distinct
message owners and the permanent bench predicate. The full battle harness
remains a separate investment: the inherited runner still rejects recorded
battle types, so the TCG integration tests are documented as the next harness
step rather than silently skipped.

New static gates:

- `audit_tcg_single_source.py` (Phase D field/HP/energy contracts),
- `audit_tcg_turn_messages.py` (Phase E turn owner + message owner),
- `audit_tcg_render_lifecycle.py` (Phase F bench/animation contracts).

`tools/run_tcg_audits.py` now runs 13 scripts.

### 72.4 Phase F validation

- `py -3 tools/run_tcg_audits.py`: **PASS** (13 scripts).
- `git diff --check`: **PASS**.
- Clean `make firered -j12` with `TCG_DEBUG_LOGS=0`: **EXIT 0**, ROM
  15,589,528 B, SHA-256
  `FC45E66587C925F96672D64AAF3EB48C774932C0641688A239D032354EABC27D`.
- EWRAM 93.86% (246,052 B / 256 KiB), IWRAM 87.83% (28,780 B / 32 KiB),
  ROM 46.46%.

## 73. H3.69: TCG party indicators and two-phase Retreat

### 73.1 Why the player's vanilla party balls stayed visible

`CreateIndicatorSprite()` created the vanilla party-ball indicator with
`invisible = FALSE`, and `UpdateIndicatorVisibilityAndType()` accepted explicit
`FALSE` calls from other redraw paths (the gimmick-palette branch of
`UpdateLvlInHealthbox()` and the animation visibility toggle). The rival's
indicator disappeared when its healthbox first wrote the card number
(`cardId != 0` calls the helper with `TRUE`), but the player's healthbox had
not gone through that refresh yet at the rival's opening send-out, so the
player's indicator remained visible until a later refresh.

The fix is twofold:

- `CreateIndicatorSprite()` now creates the indicator hidden when
  `BATTLE_TYPE_TCG` is set, so both Actives lose their vanilla party balls at
  the same moment (the indicators are created with the healthboxes, before
  either send-out).
- `UpdateIndicatorVisibilityAndType()` forces `invisible = TRUE` in TCG, so no
  card-number, animation-priority or level redraw can bring an indicator back.
  Prizes and the TCG Bench containers are separate sprites and are unaffected.

### 73.2 Where Retreat refreshed the incoming Active too early

The player Retreat branch in `Task_HandleFieldSelection()` called
`TcgForceSwitchSide()` before printing either Retreat line.
`TcgForceSwitchSide()` performs the party/data swap and calls
`TcgField_CompleteSwitch()`, which calls
`TcgBattlerVisual_PlaySwitchTransition()`. That transition destroyed the
outgoing sprite, loaded the incoming species and started the Poké Ball
send-out immediately. Because `"<old>, that's enough! Come back!"` and
`"Go! <new>!"` were queued afterwards, the incoming sprite, healthbox, name,
HP and energies were already present during the first line.

Retreat now uses the existing switch transition in two halves:

- `TcgBattlerVisual_HoldSwitchAfterReturn(side)` is set before the swap. The
  transition still plays the vanilla return-to-ball animation for the outgoing
  Active, then destroys/hides its sprite and healthbox and stops before the
  send-out.
- The new `Task_TcgPlayerRetreatPresentation()` shows only the withdrawal line,
  waits for the TCG message queue to drain, calls
  `TcgBattlerVisual_ReleaseSwitch(side)`, and prints `"Go! <new>!"`. The
  send-out half then loads the incoming sprite and healthbox, so name, HP and
  energies appear with the send-out line.
- After the second line the task runs the retreat triggers (Sinkhole, Vine
  Pull, etc.) in their original order and returns to the action menu.

Every other Active change (Switch, Gust, Step In, Cowardice, Vine Pull, Scoop
Up) never sets the hold mask and keeps the original single-shot transition.
The hold and sent masks are cleared by `TcgAnim_Reset()` and by every normal
task exit so an interrupted presentation cannot leave the switch stuck.

### 73.3 H3.69 validation

- `py -3 tools/run_tcg_audits.py`: **PASS** (13 scripts, including the
  extended `audit_tcg_render_lifecycle.py`).
- `git diff --check`: **PASS**.
- Clean `make firered -j12` with `TCG_DEBUG_LOGS=0`: **EXIT 0**, ROM
  15,589,976 B, SHA-256
  `591EC7C1F0DA3958017ABAE07EF11225DEDB68C8C875713DE231098D87179B1D`.
- EWRAM 93.89% (246,128 B / 256 KiB), IWRAM 87.83% (28,780 B / 32 KiB),
  ROM 46.46%.

## 74. H3.71: intro/turn order, cross-turn attach leak, printer-safe clears and silent Prizes

### 74.1 Opening draw before "Choose a Basic Pok�mon!"

The intro used to print `"Choose a Basic Pok�mon!"`, then
`PlayerOpenInitialActiveHand()` drew the Turn 1 card and immediately started
the fade to the hand. The draw line therefore printed while the screen was
already fading to black.

The Turn 1 draw now happens in `BATTLE_INTRO_STATE_PRINT_PLAYER_SEND_OUT_TEXT`
before `STRINGID_TCG_CHOOSE_INITIAL` is prepared. The state re-enters until
`TcgMessage_IsBusy()` clears, so the intro order is:

1. five-card opening hand,
2. the Turn 1 `+1` draw,
3. `"<player> drew 1 card!"` printed and held,
4. `"Choose a Basic Pok�mon!"`,
5. fade and hand selection.

`PlayerOpenInitialActiveHand()` keeps a fail-safe draw for any recovery path
but also returns while the draw message is still busy, so the fade can never
start over an incomplete line.

### 74.2 Turn banner before the draw

`PlayerHandleChooseAction()` called `TcgTurn_Begin()` first (which queues
`"<side> drew 1 card!"` inside `BeginTcgTurn()`) and only then queued the turn
banner. The queue is FIFO, so the draw appeared before `"<side>'s turn!"`.

The banner is now queued before `TcgTurn_Begin()`. Both the player controller
and the opponent controller already wait for the banner message before calling
`TcgTurn_Begin()`, so every normal turn reads:

`"<side>'s turn!"` -> `"<side> drew 1 card!"` -> generated-Energy line/menu.

### 74.3 Why the rival attachment appeared during the player's turn

`Task_TcgTurnStartMessage()` case 2 replayed the rival's last attachment at the
start of every player turn using
`gTcgBattleState.lastAttachedEnergyType[B_SIDE_OPPONENT]` and
`TcgMessage_GetSideName(B_SIDE_OPPONENT)`. `AttachTurnEnergyToSlot()` refreshes
that field on each rival turn, so the player's next turn printed
`"<rival> attached <type> Energy!"` right after the player's generated-Energy
line. It was not a stale queue entry: the line was rebuilt from the previous
rival turn's state.

That case is removed. The rival's attachment is announced only by the rival
field action during its own turn; the player turn-start task now goes directly
from the generated-Energy line to the action menu. The opponent side guard in
`AttachTurnEnergyToSlot()` (H3.61) still rejects any real cross-turn attach.

### 74.4 Rival attachment line cut mid-print

`Task_TcgOpponentFieldAction()` case 1 used a fixed 60-frame timer and then
called `TcgMessage_Reset()` plus `TcgUi_ClearWindowWithBattleFill(B_WIN_MSG)`
unconditionally. A longer line such as
`"<rival> attached\nan Energy card!"` needs more than 60 frames to print, so
the clear interrupted the printer and left the textbox empty until the next
step.

The case now waits for `TcgMessage_IsBusy()` (printer completion plus the
message owner's minimum hold) before starting the 60-frame reading hold and
clearing the window. No AI step can clear `B_WIN_MSG` while its printer is
active.

### 74.5 Prize draw messages removed

`Tcg_FormatPrizeMessage()` no longer builds the per-draw
`"<side> drew N Prizes!"` lines, and the related text macros were removed.
The pending prize counters are still cleared at the same point, and only the
`"took all the Prizes!"` outcome line remains. Prize counting, prize targets
and the victory check are unchanged.

### 74.6 H3.71 validation

- `py -3 tools/run_tcg_audits.py`: **PASS** (13 scripts; the turn/message and
  flow audits now cover banner/draw order, intro draw order, the cross-turn
  attach leak, printer-gated clears and Prize-draw suppression).
- `git diff --check`: **PASS**.
- Clean `make firered -j12` with `TCG_DEBUG_LOGS=0`: **EXIT 0**, ROM
  15,589,720 B, SHA-256
  `3104E7197033B6FADF59711055EA1B53731531D4EE251CFE2C03ECA4552C7E28`.
- EWRAM 93.89% (246,128 B / 256 KiB), IWRAM 87.83% (28,780 B / 32 KiB),
  ROM 46.46%.

## 75. H3.72: send-out wording, field-cursor gating, bench placement and silent victory

### 75.1 Rival Active send-out announcement

The rival's Active could appear with no `<rival> sent out <Pok�mon>!` line:
the intro's vanilla opponent send-out text could be skipped or overwritten by
the turn banner/draw, and the TCG promotion path relied on the same shared
string.

The TCG now owns the announcement:

- `TcgMessage_BuildOpponentSentOut()` prints
  `"<class + name> sent out\n<Pok�mon>!"`.
- `Task_TcgOpponentTurn()` prints it once per duel
  (`opponentSentOutAnnounced`), then the turn banner, then `TcgTurn_Begin()`
  and the draw.
- The vanilla `BATTLE_INTRO_STATE_TRAINER_SEND_OUT_TEXT` send-out text is
  skipped for TCG so the line cannot duplicate or be overwritten.
- The shared `sText_Trainer1SentOutPkmn` no longer says "to the Active Spot!",
  so vanilla promotion/switch-in scripts print `"<rival> sent out <Pok�mon>!"`
  as well.

Order for the rival: sent-out -> `"<rival>'s turn!"` -> `"<rival> drew 1 card!"`.

### 75.2 Player send-out wording

The player's initial send-out uses the vanilla `sText_GoPkmn`, which now reads
`"Go! <Pok�mon>!"` instead of `"Go! <Pok�mon> to the Active Spot!"`. Player
promotions already used the shorter vanilla `sText_GoPkmn2`.

### 75.3 Rival field cursor gating

Before the rival's Active is placed and revealed, the Play field selection must
stay on the player's own side. `TcgOpponentFieldIsSelectable()` requires both
`opponentActiveRevealed` and a living rival Active. `Task_HandleFieldSelection()`
clamps a stale opponent-side cursor back to the player's Active, and the normal
navigation path no longer moves from the player's Active to the rival's Active
or Bench while that predicate is false.

### 75.4 Unified Bench placement message

The rival's Basic Pok�mon placed on the Bench used
`TcgMessage_BuildOpponentPlay()` (`"<rival> used <card>!"`). Both sides now use
the same placement wording:

- Player: `"<player> placed\n<Pok�mon> on the bench!"`
- Rival: `"<rival> placed\n<Pok�mon> on the bench!"`

`TcgMessage_BuildOpponentPlace()` is selected only for
`OPP_FIELD_PLAY_BASIC` with a Bench slot; the Active placement path is
unchanged.

### 75.5 Silent Prize victory and vanilla battle close

All TCG Prize text was removed: `Tcg_FormatPrizeMessage()` is gone,
`TCG_TEXT_ALL_PRIZES` and the remaining Prize-draw macros were deleted, and
`Task_TcgTurnStartMessage()` only clears the pending counters before the
generated-Energy step. The prize race, prize targets and outcome checks are
unchanged.

The battle close is the vanilla `BattleScript_LocalTrainerBattleWon` path. For
TCG it now expands `STRINGID_PLAYERDEFEATEDTRAINER1` as
`"Player defeated <rival class + name>!"`, so a win by prizes or by leaving the
rival with no Pok�mon shows the standard defeat line before leaving the battle.

H3.70 (shared OBJ palette ownership for the Move Info window and animations)
remains open and is tracked separately.

### 75.6 H3.72 validation

- `py -3 tools/run_tcg_audits.py`: **PASS** (13 scripts; the turn/message and
  flow audits now cover send-out order, field-cursor gating, shared Bench
  placement wording, Prize-text absence and the TCG defeat line).
- `git diff --check`: **PASS**.
- Clean `make firered -j12` with `TCG_DEBUG_LOGS=0`: **EXIT 0**, ROM
  15,590,648 B, SHA-256
  `9CE847DB21841EC1C9747E95A1C7D6A1E969AF94025A0B9E5D996681F4E7FEBA`.
- EWRAM 93.89% (246,128 B / 256 KiB), IWRAM 87.83% (28,780 B / 32 KiB),
  ROM 46.46%.

## 76. H3.73/H3.74: summary-hand bounds, rival-first initialization and party-tray ordering

### 76.1 Hand summary navigation after a KO

The Hand summary caller passed `TcgHand_GetCount() - 1` as `maxMonIndex`.
When the hand count was zero after a KO/card effect, that expression wrapped to
255 and the summary screen was allowed to walk into zeroed `sTcgHandMons[]`
entries; a stale `gPartyMenu.slotId` could also start outside the current hand.

The bounds are now explicit:

- `CB2_ShowPokemonSummaryScreen()` computes
  `maxIndex = (handCount > 0) ? handCount - 1 : 0` and clamps the starting
  slot before calling the summary screen.
- `ShowPokemonSummaryScreen()` clamps `monIndex` to `maxMonIndex`.
- `AdvanceMonIndex()` skips `SPECIES_NONE` entries inside the valid range.
- `CursorCb_Summary()` refuses to open a summary for an empty/out-of-range hand
  slot.

The Hand can no longer start or navigate to a zeroed `struct Pokemon` after a
KO.

### 76.2 Rival-first opening reset

`TcgTurn_Begin()` iterated every battler and called `TcgStatus_SyncFromParty()`
even when the player battler had no Active yet. During a rival-first opening,
the player's party slot is still empty; `GetBattlerMon()` resolves the empty
sentinel mon and `TcgStatus_RefreshIcon()` reaches the healthbox update path
with `SPECIES_NONE`. H3.72's sent-out/banner resequencing moved the first
`TcgTurn_Begin()` into that window, which made the reset deterministic.

The fix:

- `TcgTurn_Begin()` skips the status/icon sync for battlers whose party slot is
  `SPECIES_NONE`.
- The opening turn again queues the sent-out line and banner before creating
  the turn task, restoring the pre-H3.72 ordering around the intro.
- The two opening-flow `assertf()` checks are compiled only with
  `TCG_DEBUG_ASSERTS`; a recoverable phase race can no longer reset a release
  build.

### 76.3 Vanilla party-ball tray behind the Bench

The leaking sprites were the vanilla `PartyStatusSummary` tray and its six
ball icons. `TcgBench_IsVisible()` only checked the TCG phase and
`opponentActiveRevealed`, so the Bench containers could be created while the
trays were still sliding/fading out.

`PartyStatusSummary_IsActive()` now reports whether any battler still has
`partyStatusSummaryShown`. `TcgBench_IsVisible()` returns false while that
predicate is true. Both hide-task completion paths
(`Task_HidePartyStatusSummary_BattleStart_2` and
`Task_HidePartyStatusSummary_DuringBattle`) clear the flag and then call
`UpdateTcgBenchHealthboxes()` when the last tray has finished, so the Bench
appears on the next frame with no ball-tray fragment behind it.

### 76.4 H3.73/H3.74 validation

- `py -3 tools/run_tcg_audits.py`: **PASS** (13 scripts; the hand/animation,
  flow and render audits now cover the hand-bound guards, rival-first absent
  battler guard, debug-only asserts and the party-tray/Bench ordering).
- `git diff --check`: **PASS**.
- Clean `make firered -j12` with `TCG_DEBUG_LOGS=0`: **EXIT 0**, ROM
  15,590,744 B, SHA-256
  `0491A5C242ED3FC9E0159EC6440E575E1BA970686D130F0579B391820148399D`.
- EWRAM 93.89% (246,128 B / 256 KiB), IWRAM 87.83% (28,780 B / 32 KiB),
  ROM 46.46%.

## 77. H3.75/H3.76/H3.77: attach-menu restore, rival-first trays and opening-order reset

### 77.1 Black move-name windows after YES on the unused-Energy prompt

`Task_TcgPlayerAttachEnergyThenFight()` opened the move menu as soon as
`TcgMessage_IsBusy()` cleared. The Energy-attach animation was still running:
its late `LoadBattleTextboxAndBackground()` / palette restore rewrote the BG0
tilemap and window palette after `PlayerHandleChooseMove()` had already filled
`B_WIN_MOVE_NAME_1..4`, leaving two black rectangles with no visible names.

The YES path now:

1. waits for `TcgMessage_IsBusy()` to clear,
2. waits for `TcgAnim_IsBusy()` and `IsBattleAnimScriptIdle()` with a bounded
   fallback,
3. calls `TcgAnim_RestoreBattleVisuals()`,
4. reloads the textbox/background and calls `FillAroundBattleWindows()`,
5. only then calls `TcgPlayer_OpenFightMenu()`, so the engine's normal
   `PlayerHandleChooseMove()` / `InitMoveSelectionsVarsAndStrings()` path builds
   the move windows on a clean BG0 layer.

The no-task fallback performs the same restore before opening the menu.

### 77.2 Rival-first opening left the player's tray visible

`Task_HidePartyStatusSummary` for the player is normally started from
`BtlController_HandleIntroTrainerBallThrow()` when that side sends out a
Pok�mon. In a rival-first opening the player has not sent anything out, so the
player's tray stayed on screen; `PartyStatusSummary_IsActive()` therefore kept
`TcgBench_IsVisible()` false and the rival Bench never appeared during Turn 1.

`TcgOpponent_StartOpeningTurn()` now calls
`BtlController_HideAllPartyStatusSummaries()`, which starts the hide task for
both sides. The two hide-task completions clear `partyStatusSummaryShown` and
call `UpdateTcgBenchHealthboxes()` when the last tray is gone, so both Bench
containers appear on the next frame and the rival's Turn 1 Bench plays are
visible.

### 77.3 Reset after "<rival> takes the first turn!"

H3.72 skipped the vanilla `BATTLE_INTRO_STATE_TRAINER_SEND_OUT_TEXT` print for
TCG. In the rival-first path that made `DoBattleIntro()` fall through into
`TcgOpponent_StartOpeningTurn()` without the vanilla send-out message/controller
handshake, and the TCG sent-out/banner messages were queued from the intro frame
itself. That was the deterministic reset immediately after the first-turn text.

The fix restores the vanilla intro order:

- `BATTLE_INTRO_STATE_TRAINER_SEND_OUT_TEXT` always prepares
  `STRINGID_INTROSENDOUT` (the shared string already carries the H3.72
  `"sent out <Pok�mon>!"` wording).
- `TcgOpponent_StartOpeningTurn()` marks the send-out as already announced, so
  the AI task prints only the turn banner and then starts the turn.
- The H3.73 guard in `TcgTurn_Begin()` still skips status/icon sync for battlers
  whose Active is not placed yet.

The rival-first sequence is again the vanilla intro send-out followed by
`"<rival>'s turn!"` and the AI turn, with the player side in a valid
"Active pending" state until the opening hand opens.

### 77.4 H3.75/H3.76/H3.77 validation

- `py -3 tools/run_tcg_audits.py`: **PASS** (13 scripts; the flow, hand/animation,
  render and single-source audits cover the animation restore, both-tray hide,
  shared intro send-out and absent-Active guard).
- `git diff --check`: **PASS**.
- Clean `make firered -j12` with `TCG_DEBUG_LOGS=0`: **EXIT 0**, ROM
  15,591,032 B, SHA-256
  `80B8D9F79A1D9D988E0A3A41D60B1AF19ACD8D8C32484E326AF305A09E13ADBD`.
- EWRAM 93.89% (246,128 B / 256 KiB), IWRAM 87.83% (28,780 B / 32 KiB),
  ROM 46.46%.

## 78. H3.78: cancelled wild encounter left a dangling monster-gfx allocation

### 78.1 Reproduction and trace

The diagnostic build reproduced the reset immediately after
`[TCG-INTRO] intro-ball-throw battler=1 ... trainerSprite=6`, followed by
`Bad I/O write 006`, `Invalid DMA source address: 0x00000000` and invalid video
register writes. The player side was correctly pending (`pSp=0`), the rival was
valid (`oSp=13`), and `pIdx=oIdx=0`.

That precise pattern identifies the first `StartSendOutAnim()` /
`BattleLoadMonSpriteGfx()` call for the rival, not the text formatter: the
monster-gfx source pointer was invalid.

### 78.2 Why cancelling a wild encounter triggered it

`CB2_InitBattle()` called `MoveSaveBlocks_ResetHeap()` before allocating the new
battle. When the previous wild encounter was declined at the TCG confirmation,
its battle allocations (notably `gMonSpritesGfxPtr`) could still be live. The
heap reset invalidated those blocks, but `gMonSpritesGfxPtr` stayed non-NULL;
`AllocateMonSpritesGfx()` returned early on the stale pointer, leaving
`spritesGfx[]` pointing at the reset/zeroed heap. The next trainer battle's
rival send-out then DMA-copied from address `0x00000000`.

`gBattlerPartyIndexes`, `gBattleMons` and the rival card data were valid in the
trace (`pIdx=0`, `oIdx=0`, `pSp=0`, `oSp=13`); the wild-cancel residue was the
heap-owned graphics/resources, not an out-of-range party index.

### 78.3 Fix

`CB2_InitBattle()` now releases the previous battle's heap-owned state while
the old heap is still valid, before `MoveSaveBlocks_ResetHeap()`:

```c
FreeMonSpritesGfx();
FreeBattleSpritesData();
FreeBattleResources();
MoveSaveBlocks_ResetHeap();
```

`AllocateBattleResources()`, `AllocateBattleSpritesData()` and
`AllocateMonSpritesGfx()` then allocate fresh blocks for the new battle. A
declined wild encounter can no longer leave a stale monster-gfx pointer that
the first rival send-out would DMA from.

The `[TCG-BOOT]` / `[TCG-INTRO]` traces introduced for the diagnosis remain
compiled out under `TCG_DEBUG_LOGS=0`.

### 78.4 H3.78 validation

- `py -3 tools/run_tcg_audits.py`: **PASS** (13 scripts; the flow audit now
  requires gfx/resources release before the battle heap reset).
- `git diff --check`: **PASS**.
- Clean `make firered -j12` with `TCG_DEBUG_LOGS=0`: **EXIT 0**, ROM
  15,595,544 B, SHA-256
  `5CF948FE53E96AB2A84DF184967CB4B512E9DCB9217D117D98400916F4E1E8CC`.
- EWRAM 93.89% (246,128 B / 256 KiB), IWRAM 87.83% (28,780 B / 32 KiB),
  ROM 46.48%.

## 79. H3.79: retrospective audit of H3.61-H3.78

### 79.1 Evaluation table

| Fix | Status | Residual risk / contract owner |
|:--|:--|:--|
| H3.61 turn ownership | Clean | `tcg_turn.c` owner guard + `AttachTurnEnergyToSlot()` side guard |
| H3.62 draw feedback | Clean | `BeginTcgTurn()` single draw/message path |
| H3.63 effectiveness | Clean | battle-script suppression gate |
| H3.64 printer waits | Clean | `TcgMessage_IsBusy()` in script commands |
| H3.65 checkup gating | Clean | `TcgHasBetweenTurnEffects()` |
| H3.66 outcome first | Clean | `TcgResolveFaints()` gameDecided order |
| H3.67 permanent Bench | Clean | `TcgBench_IsVisible()` + tray predicate |
| H3.68 Active-name prompt | Clean | `TcgPlayer_ShowEnergyFightPrompt()` |
| H3.69 indicators / Retreat | Clean | `UpdateIndicatorVisibilityAndType()` + switch hold masks |
| H3.70 OBJ palette ownership | **Consolidated** | `EnsureAbilityPopUpPalette()`; hidden indicator palettes are no longer loaded in TCG |
| H3.71 message order / Prize text | Clean | banner-before-draw, printer-gated clear, silent counters |
| H3.72 send-out / cursor / wording | Clean | shared send-out strings, `TcgOpponentFieldIsSelectable()` |
| H3.73 Hand/Summary bounds | Clean | hand-count clamp, `AdvanceMonIndex()` empty-slot skip |
| H3.74 party-tray ordering | **Consolidated** | `PartyStatusSummary_IsActive()` + `BtlController_HideAllPartyStatusSummaries()` |
| H3.75 attach-then-FIGHT restore | **Consolidated** | `TcgAnim_RestoreBattleLayer()` |
| H3.76 rival-first trays | Clean | both-side hide helper in `StartOpeningTurn()` |
| H3.77 intro send-out order | Clean | vanilla `STRINGID_INTROSENDOUT` path restored |
| H3.78 cancelled-wild cleanup | Clean | gfx/resources freed before `MoveSaveBlocks_ResetHeap()` |

### 79.2 Structural changes in H3.79

- `TcgAnim_RestoreBattleLayer()` is the single owner for the BG0/textbox/
  window-palette restore before an interactive menu opens. The attach-then-
  FIGHT path no longer duplicates `LoadBattleTextboxAndBackground()` /
  `FillAroundBattleWindows()` inline.
- `EnsureAbilityPopUpPalette()` owns the shared `TAG_ABILITY_POP_UP` lookup,
  load, failure fallback and slot rebinding. `TryToAddMoveInfoWindow()` and the
  Last Ball window use it and rebind `oam.paletteNum` if the palette moved.
- `Task_FreeAbilityPopUpGfx()` refuses to release the shared palette while the
  Move Info or Last Ball sprite exists.
- `LoadIndicatorSpritesGfx()` is a no-op in TCG: all gimmick/party-ball
  indicators are permanently hidden, so their three palettes must not consume
  OBJ slots needed by Move Info and animations.
- H3.78's diagnostic `[TCG-BOOT]` / `[TCG-INTRO]` traces remain, compiled out
  under `TCG_DEBUG_LOGS=0`.

### 79.3 New invariants

| Id | Invariant |
|:--|:--|
| **I20** | After a TCG animation, only `TcgAnim_RestoreBattleLayer()` may rebuild BG0/palette/window fill before opening a menu, and only when the message and animation owners are idle. |
| **I21** | Every battle entry frees monster gfx, battle sprite data and battle resources before `MoveSaveBlocks_ResetHeap()`; a cancelled wild encounter leaves no heap pointer behind. |
| **I22** | Intro -> Turn 1 -> menu follows the fixed order five-card draw, +1 draw message, Choose Basic, send-out text, banner, draw message. Both party trays must be hidden before the Bench becomes visible. |
| **I23** | Hand/Summary operations never use `count - 1` without an empty check, never start above the real last slot, and never navigate to a `SPECIES_NONE` entry. |
| **I24** | `TAG_ABILITY_POP_UP` is owned by `EnsureAbilityPopUpPalette()`; it is never freed while Move Info or Last Ball exists, and TCG never loads the three hidden gimmick-indicator palettes. |

### 79.4 Automated gates

`tools/audit_tcg_render_lifecycle.py`, `tools/audit_tcg_flow_invariants.py`
and `tools/audit_tcg_hand_anim.py` now enforce I20-I24 in addition to the
existing H3.61-H3.78 checks. `tools/run_tcg_audits.py` remains the single
13-script gate.

### 79.5 H3.79 validation

- `py -3 tools/run_tcg_audits.py`: **PASS** (13 scripts).
- `git diff --check`: **PASS**.
- Clean `make firered -j12` with `TCG_DEBUG_LOGS=0`: **EXIT 0**, ROM
  15,593,496 B, SHA-256
  `F7483615D0672A145D34AFAC299AC00F89AF299D4056A0FA3DEE55DFDA569E93`.
- EWRAM 93.89% (246,128 B / 256 KiB), IWRAM 87.83% (28,780 B / 32 KiB),
  ROM 46.47%.

## 80. H3.78b: residual healthbox/bench state between encounters

### 80.1 Reproduction and visual evidence

The reset still happened after H3.78 when the player declined a wild encounter
and then entered a trainer battle where the rival moved first; the reset landed
at `"<Trainer> sent out <Pokémon>!"`, after
`[TCG-INTRO] start-sendout`, with `Invalid DMA source address: 0x00000000`.

A second reproduction made the residual state visible: on the second consecutive
wild encounter the opponent healthbox at the top-left disappeared, and a half
healthbox appeared over the player's Bench (covering the lower half of the
incoming sprite). That is stale `gHealthboxSpriteIds[]` / Bench sprite ids from
the previous encounter, not a text or species problem: the party indices and
card data were valid in the trace.

### 80.2 Root cause

`ResetTcgBenchIcons()` deliberately preserves `sTcgBenchRightSpriteIds[]` while a
hand/deck/PC menu temporarily closes the battle screen. No other path
invalidated the TCG-owned ids at a real battle boundary. After a wild encounter
ended, `gHealthboxSpriteIds[]`, `gBattlerSpriteIds[]`, the Bench icon/HP ids and
the wild-shortcut ids could still name sprites from the previous battle. The
next battle then refreshed or hid those ids, writing through a reused or
out-of-range sprite slot and corrupting the healthbox/indicator state that the
rival send-out depends on.

### 80.3 Fix

`TcgBattle_ResetAllRuntimeState()` in `src/battle_interface.c` is the single
battle-boundary reset. It invalidates:

- `gHealthboxSpriteIds[0..3]` and `gBattlerSpriteIds[0..3]` to `MAX_SPRITES`;
- `sTcgBenchRightSpriteIds[]`, `sTcgBenchIconSpriteIds[][]`,
  `sTcgBenchHpSpriteIds[][]` and `sTcgWildShortcutSpriteIds[]` to `MAX_SPRITES`;
- the Bench icon species/personality, HP-sheet flags and the Bench OAM-priority
  override.

It is called from `CB2_InitBattle()` before `CB2_InitBattleInternal()` (and
therefore before `BattleInitAllSprites()` creates the Active healthboxes) and
from the battle-exit paths (`FreeResetData_ReturnToOvOrDoEvolutions()` before
`ResetSpriteData()`, and `FreeRestoreBattleData()`). H3.80 corrects the original
placement inside `InitTcgBattleState()`, which ran after the intro sprites
existed. The menu-close path keeps using `ResetTcgBenchIcons()`, so the Bench is
not destroyed when the battle screen is temporarily hidden.

Stale-id guards back up the reset at the use sites:

- `SetHealthboxSpriteInvisible()` / `SetHealthboxSpriteVisible()` validate the
  healthbar id and `oam.affineParam` before indexing `gSprites[]`;
- `UpdateIndicatorVisibilityAndType()`, `UpdateIndicatorOamPriority()` and
  `UpdateIndicatorLevelData()` validate the healthbox and indicator ids;
- `BattleLoadMonSpriteGfx()` returns without a DMA when the battler gfx slot or
  species palette is missing;
- `DoPokeballSendOutAnimation()` / `Task_DoPokeballSendOutAnim()` recover from a
  failed task/sprite creation;
- `CreateInvisibleSpriteWithCallback()` returns `MAX_SPRITES` instead of
  indexing a failed sprite.

### 80.4 Build infrastructure

The clean rebuild had exposed a separate Windows-only problem: `mapjson` was
invoked with all 939 `map.json` paths on one command line, which fails with
`Argument list too long` (and earlier copies of generated map data introduced
hidden-item flags from another project). `tools/mapjson/mapjson.cpp` now accepts
`@<file>` and expands a newline-separated path list. `map_data_rules.mk` writes
`$(OBJ_DIR)/map_json_files.txt` and passes it to both `groups` and
`event_constants`, so the map data is always regenerated from this repository
without hitting the OS argument limit. `tools/preproc/c_file.cpp` also uses
`%zu` for `size_t` so the tool builds with the current host compiler.

### 80.5 H3.78b validation

- `py -3 tools/run_tcg_audits.py`: **PASS** (13 scripts; the flow audit now
  requires the start/exit reset calls, the reset body markers and the
  `affineParam` guard).
- `git diff --check`: **PASS**.
- `make firered -j12` with `TCG_DEBUG_LOGS=0`: **EXIT 0**, ROM 15,591,736 B,
  SHA-256
  `4954EE7423E702E5E1AAA7FACF9F209804D813EA3C0D2D7D44FFE945FE3ED236`.
- EWRAM 93.89% (246,128 B / 256 KiB), IWRAM 87.83% (28,780 B / 32 KiB),
  ROM 46.47%.
- Runtime confirmation pending mGBA: two consecutive wild encounters (both
  healthboxes intact, no orphan Bench half-healthbox) and declined wild ->
  rival-first trainer (reaches rival send-out without reset).

## 81. H3.80: Active healthbox regression and rival-first intro softlock

### 81.1 Symptom

After H3.78b the battle no longer reset, but the rival Active healthbox (name,
card number and HP bar at the top-left) never appeared. In a wild encounter an
empty half healthbox was drawn over the enemy sprite; in a trainer battle the
`Weedle` box appeared over the enemy sprite with mismatched tiles. A rival-first
trainer battle then softlocked right after the send-out text.

### 81.2 Root cause

`CB2_InitBattleInternal()` runs `BattleInitAllSprites()` before it switches to
`BattleMainCB1`/`BattleMainCB2`. `BeginBattleIntro()` then calls
`BattleStartClearSetData()`, which calls `InitTcgBattleState()`. H3.78b invoked
`TcgBattle_ResetAllRuntimeState()` from `InitTcgBattleState()`, so it invalidated
`gHealthboxSpriteIds[0..1]` and `gBattlerSpriteIds[0..1]` *after* the intro had
already created those sprites.

The left half of each healthbox stayed alive but untracked, so
`SetHealthboxSpriteVisible()` and the positioning guards ignored it: the rival
box was left at its creation coordinates with its two OAM halves unlinked from
the bookkeeping, producing the displaced/corrupted box over the enemy sprite.
The rival intro then waited on a healthbox id that was `MAX_SPRITES`, so
`StartHealthboxSlideIn()` and `Intro_WaitForShinyAnimAndHealthbox()` could not
complete and `gBattleControllerExecFlags` stayed pending: the softlock after the
send-out text.

### 81.3 Fix

- `TcgBattle_ResetAllRuntimeState()` is no longer called from
  `InitTcgBattleState()`. It runs from `CB2_InitBattle()`, before
  `CB2_InitBattleInternal()` and `BattleInitAllSprites()` create the Active
  healthboxes.
- The exit path calls it from `FreeResetData_ReturnToOvOrDoEvolutions()` before
  `ResetSpriteData()` (and from `FreeRestoreBattleData()`), so the sprites are
  still alive when they are torn down.
- `DestroyTcgHealthboxPair()` destroys both linked halves
  (`gHealthboxSpriteIds[]` and `oam.affineParam`) before the id is set to
  `MAX_SPRITES`, so no half box can survive a battle boundary.
- `SetHealthboxSpriteInvisible()` / `SetHealthboxSpriteVisible()` reject an
  invalid or inactive id at entry.
- `StartHealthboxSlideIn()` refuses an invalid healthbox id and
  `Intro_WaitForShinyAnimAndHealthbox()` treats a missing box as already
  finished, so the rival intro always reaches its handshake even if a sprite is
  unavailable.

### 81.4 New invariant

| Id | Invariant |
|:--|:--|
| **I26** | `TcgBattle_ResetAllRuntimeState()` may run only before `BattleInitAllSprites()` creates the Active healthboxes (from `CB2_InitBattle()`) or at battle exit, and it destroys both OAM halves of every healthbox/bench pair before invalidating the ids. It must never run from `InitTcgBattleState()`. |

### 81.5 H3.80 validation

- `py -3 tools/run_tcg_audits.py`: **PASS** (13 scripts; the flow audit now
  requires the pre-sprite reset location, no reset in `InitTcgBattleState()`,
  both-half teardown and the invalid-id guards).
- `git diff --check`: **PASS**.
- `make firered -j12 TCG_DEBUG_LOGS=1`: **EXIT 0**, ROM 15,598,040 B, SHA-256
  `C3CB7645C0660FC96D2BFBA1F34B780B1D5D5C54965B011E6D66BF8F496CA9AA`.
- EWRAM 93.89% (246,128 B / 256 KiB), IWRAM 87.83% (28,780 B / 32 KiB),
  ROM 46.49%.
- Runtime confirmation pending mGBA: wild and trainer battles show the rival
  Active healthbox at the top-left with no orphan half box; a declined wild
  encounter followed by a rival-first trainer reaches the turn banner, draw and
  rival Turn 1 without a softlock.

## 82. H3.81: Bench-sniper damage softlock (Whirlwind)

### 82.1 Symptom

Using Pidgeotto's `Whirlwind` (`Deals 10 HP damage to 1 of opponent's Benched
Pokémon`) softlocked the duel after the attack. The move deals printed damage to
the Active and 10 HP to a Benched Pokémon of the Defending side.

### 82.2 Root cause

Pidgeotto's card data assigns `move1Effect = EFFECT_TCG_BENCH_SNIPER` to
`Whirlwind`. That effect was handled inside `ApplyModifiersAfterDmgRoll()`, i.e.
during the damage roll. It mutated the Benched party and called
`Tcg_ResolveFaints(FALSE)` before the Active's damage was applied. The faint
resolver then ran inside the damage calculation, which can award prizes, set
`gBattleOutcome`, discard the Bench slot and print a knock-out message while the
move/turn handshake is still mid-roll. The move script then had no reliable
state transition to close, leaving the turn pending: the softlock.

The effect also had no explicit "empty Bench" exit beyond a late no-effect line,
so the same path was fragile when the Defending side had no Bench.

### 82.3 Fix

`EFFECT_TCG_BENCH_SNIPER` now runs in the post-animation phase, not the damage
roll:

- `TcgApplyBenchSniper()` is called from
  `TcgMove_ApplyPostAnimationEffect()` (`CANCELER_TCG_POST_ANIMATION`) after the
  move animation and before the Active damage update.
- It selects the first legal Bench target (Go Underground and Aurora Veil are
  still honoured), applies the 10 HP damage, and queues the result message.
- It no longer calls `Tcg_ResolveFaints()`. The normal
  `Tcg_HandleFaintedMonActions()` pass owns the faint after the action, so a
  Bench KO cannot re-enter the resolver during the damage roll.
- If no Bench target exists, it queues the no-effect line and returns; no input
  cursor, task, controller flag or turn wait is opened.
- `EFFECT_TCG_FORCE_SWITCH` (an alias of `EFFECT_TCG_SWITCH_OPPONENT`) moved out
  of the damage roll for the same reason, although no card currently assigns it.

The tooltip wording "1 of opponent's Benched Pokémon" does not imply an
interactive cursor in this implementation: the attack path has no Bench target
selector and always resolves the first legal Bench target. Trainer-card
switches (Gust of Wind, Switch, Step In, Vine Pull) use the separate field
selector and keep their own handshake.

### 82.4 Shared mechanism audit

All 58 card attack slots that use `EFFECT_TCG_BENCH_SNIPER` share the fixed
handler, so all of them had the same latent softlock. The distinct card/move
pairs are:

Dark Ivysaur / Fury Strikes; Butterfree / Whirlwind; Arbok / Terror Strike;
Dark Arbok / Poison Vapor; Dark Golbat / Flitter; Venomoth / Stir Up Twister;
Victreebel / Lure; Exeggutor / Teleport; Vulpix / Foxfire; Ninetales / Lure;
Rapidash / Kick Away; Dark Rapidash / Flame Pillar; Seadra / Water Bomb;
Dark Starmie / Spinning Shower; Articuno / Blizzard; Articuno / Ice Breath;
Pikachu / Spark; Raichu / Gigashock; Dark Raichu / Surprise Thunder;
Magnemite / Superconductivity; Dark Magneton / Magnetic Lines;
Electrode / Chain Lightning; Dark Electrode / Energy Bomb; Diglett / Dig Under;
Dugtrio / Earthquake; Dugtrio / Earth Wave; Machoke / Focus Blast;
Dark Machoke / Drag Off; Dark Machoke / Knock Back; Machamp / Fling;
Dark Machamp / Fling; Graveler / Boulder Smash; Graveler / Earthquake;
Cubone / Bone Toss; Dark Marowak / Bone Headbutt; Hitmonlee / Stretch Kick;
Hitmonchan / Mach Punch; Abra / Psychic Beam; Dark Alakazam / Teleport Blast;
Gengar / Dark Mind; Hypno / Dark Mind; Mewtwo / Telekinesis; Pidgey / Whirlwind;
Pidgeotto / Whirlwind; Pidgeot / Slicing Wind; Pidgeot / Gale;
Clefairy / Follow Me; Dark Clefable / Dark Song; Meowth / Coin Hurl;
Meowth / Cat Punch; Dark Persian / Fascinate; Hitmontop / Mach Punch;
Hoothoot / Whirlwind; Natu / Psychic Beam; Noctowl / Slicing Wind;
Noctowl / Gale; Smeargle / Coin Hurl.

Other Benched-Pokémon damage is not part of the attack damage roll: Pokémon
Powers such as Play Tricks redistribute damage through the Power executor, and
Trainer/Power effects call `Tcg_ResolveFaints()` only after their own mutation
and message step. No attack opens an interactive Bench/field selector.

### 82.5 New invariant

| Id | Invariant |
|:--|:--|
| **I27** | The damage roll never mutates the Benched party or resolves faints. Bench-damage and forced-switch attack effects run in `TcgMove_ApplyPostAnimationEffect()`, and the normal faint pass owns their KOs. A Bench effect with no legal target queues the no-effect line and closes without waiting for input. |

### 82.6 H3.81 validation

- `py -3 tools/run_tcg_audits.py`: **PASS** (13 scripts; the effect-phase audit
  now rejects Bench/switch effects in the damage roll, any
  `Tcg_ResolveFaints()` call in the damage roll, and a Bench sniper without the
  empty-Bench exit).
- `git diff --check`: **PASS**.
- `make firered -j12` with `TCG_DEBUG_LOGS=0`: **EXIT 0**, ROM 15,591,960 B,
  SHA-256
  `9BB995F1B176BB31FDD4E8A8135BB474A730E6A2337AA51DF519280B134D186C`.
- EWRAM 93.89% (246,128 B / 256 KiB), IWRAM 87.83% (28,780 B / 32 KiB),
  ROM 46.47%.
- Runtime confirmation pending mGBA: Whirlwind completes against an empty Bench
  and against a Bench with 10 HP or more, and the turn returns to the menu.

## 83. H3.82: FireRed battle prefix convention

### 83.1 Convention

`src/battle_message.c` owns the vanilla prefix table. FireRed opens a sentence
with `Foe ` or `Wild ` and uses the lowercase `foe ` / `wild ` form when the name
appears inside a sentence. `src/data/tcg_cards.h` already uses the lowercase
form in card text.

### 83.2 Root cause

The vanilla prefix table had been modernized to `The opposing ` / `The wild `,
so every message built from `B_TXT_ATK_NAME_WITH_PREFIX` and the other
sentence-start placeholders printed the later-generation wording. In addition,
the TCG name helpers always produced the capitalized prefix, and the Trainer
result builders reused that string inside sentences. That produced
`The opposing Wartortle used Bite!` and `Potion restored Foe Charmander's HP!`.

### 83.3 Fix

- `sText_FoePkmnPrefix` is `Foe `, `sText_FoePkmnPrefixLower` is `foe `,
  `sText_WildPkmnPrefix` is `Wild ` and `sText_WildPkmnPrefixLower` is `wild `.
  The vanilla `STRINGID_USEDMOVE` path now prints
  `Foe Wartortle used Bite!` and the `..._WITH_PREFIX2` placeholders print the
  lowercase form inside a sentence.
- `TcgMessage_GetSlotNameMid()` returns `foe <name>` / `wild <name>`;
  `TcgMessage_GetSlotName()` keeps the sentence-start form.
- `TcgMessage_LowercaseSidePrefix()` lowers a leading `Foe `/`Wild ` so a
  Trainer result can reuse an already-built nickname without duplicating the
  lookup.
- Potion, Super Potion and Full Heal results use the lowercase form:
  `Potion restored foe Charmander's HP!` and
  `Full Heal cured foe Charmander!`.
- The Pokémon Power damage-transfer lines use the mid-sentence helper:
  `Moved 10 damage from foe <A> to foe <B>!`.
- Sentence-start uses keep the capital form: `Foe Wartortle used Bite!`,
  `Foe Wartortle is asleep!`, `Foe <name> was dragged out!`,
  `Wild <name> was switched out!`.
- The `STRINGID_USEDMOVE` handler uses `TcgMove_GetCardMoveName()` for TCG card
  attacks. The printed name comes from the card data, not the vanilla
  `gMoveNames` table that is capped at `MOVE_NAME_LENGTH`.
- `TcgEffect_ShowNoEffect()` builds `It had no effect on foe <name>!` (or
  `It had no effect!` without a target) instead of the telegraphic
  `<name>: no effect!` form.

### 83.4 Corrected strings

| Before | After |
|:--|:--|
| `The opposing Wartortle used Bite!` | `Foe Wartortle used Bite!` |
| `The wild Caterpie used String Shot!` | `Wild Caterpie used String Shot!` |
| `Potion restored Foe Charmander's HP!` | `Potion restored foe Charmander's HP!` |
| `Full Heal cured Foe Charmander!` | `Full Heal cured foe Charmander!` |
| `Moved 10 damage from Foe X to Foe Y!` | `Moved 10 damage from foe X to foe Y!` |
| `Metapod used Mysterious P` | `Metapod used Mysterious Powder!` |
| `Foe Charmander: no effect!` | `It had no effect on foe Charmander!` |
| vanilla `..._WITH_PREFIX2` mid-sentence text | `foe `/`wild ` |

### 83.5 New invariant

| Id | Invariant |
|:--|:--|
| **I28** | The vanilla prefix table is the only authority for `Foe `/`Wild ` and `foe `/`wild `. TCG strings never embed `The opposing`/`The wild`, and a name placed inside a sentence uses the lowercase prefix unless the sentence or line starts with it. |

### 83.6 H3.82 validation

- `py -3 tools/run_tcg_audits.py`: **PASS** (13 scripts; the turn/message audit
  now checks the vanilla prefix table, rejects `The opposing`/`The wild` in TCG
  strings, rejects uppercase ` Foe ` inside a string, and requires the
  mid-sentence helper).
- `git diff --check`: **PASS**.
- `make firered -j12` with `TCG_DEBUG_LOGS=0`: **EXIT 0**, ROM 15,594,328 B,
  SHA-256
  `D6D6A3092AC490E175CFE0337530473F730E2EC093EA631255D6ACB5ADE1B994`.
- EWRAM 93.92% (246,200 B / 256 KiB), IWRAM 87.83% (28,780 B / 32 KiB),
  ROM 46.47%.
- Runtime confirmation pending mGBA: rival attack, long card attack names,
  Potion, Full Heal, no-effect and damage-transfer messages follow the
  convention above.

## 84. H3.83: rival Retreat uses the two-half switch

### 84.1 Symptom

The player Retreat already split the outgoing and incoming presentation, but a
rival Retreat committed the incoming sprite and healthbox during the withdrawal
line (`"... enough! Come back!"`), before the `"<Trainer> sent out <Pokemon>!"`
line.

### 84.2 Root cause

`Task_TcgOpponentFieldAction()` called `TcgForceSwitchSide(B_SIDE_OPPONENT)`
without `TcgBattlerVisual_HoldSwitchAfterReturn(B_SIDE_OPPONENT)` and then
queued both retreat lines at once. The smoke task therefore ran both halves
immediately.

### 84.3 Fix

The rival retreat sets the hold before the swap, releases it on failure, and
uses states 7 and 8 of the field-action task: the first line prints the
withdrawal while the incoming side is held; the second line releases the hold
and prints `"<Trainer> sent out <Pokemon>!"` with the incoming sprite,
healthbox, HP and Energy committed. `TcgAnim_Reset()` still clears the hold
mask, so every abnormal exit commits the pending switch and forces the sprite
visible.

### 84.4 H3.83 validation

## 85. H3.84: Active sprite restore after vanilla animations

### 85.1 Symptom

After `Whirlwind`, the rival Active sprite flew off-screen and never came back.

### 85.2 Root cause

`TcgAnim_RestoreBattleVisuals()` only cleared blend registers and rebuilt the
Bench group. It did not reset the Active sprite's `x2`/`y2`, `invisible` flag or
affine matrix, so a vanilla animation that displaced or hid the sprite left it
in that state.

### 85.3 Fix

`TcgRestoreActiveSprite()` runs for every battler on every animation exit. For a
living Active that is not held by a switch, it resets `invisible`, `x2`, `y2`,
the affine transform via `ResetSpriteRotScale()`, and the OAM priority; it also
re-shows the healthbox. The Trainer portrait and held switch halves are
excluded. This covers Whirlwind, Roar, Teleport, Fly, Dig, Bounce, Dive,
Explosion, Self-Destruct, Substitute, Minimize, Double Team and every other
vanilla animation used by a TCG card.

### 85.4 H3.84 validation

## 86. H3.85: Rain Dance target selector and stale move command

### 86.1 Symptom

Blastoise's Rain Dance attached the Water Energy to Blastoise without asking,
and the next FIGHT press executed `"Blastoise used Giant Tail!"` before the
move menu opened.

### 86.2 Root cause

The Rain Dance case in `ExecutePokemonPower()` always chose the first living
Water Pokemon. The Power also returned to the action menu without clearing the
pending move command, so a stale `gChosenMoveByBattler` / `bufferB` move index
made the next FIGHT press execute an unrelated card attack.

### 86.3 Fix

- `TcgPower_NeedsFieldTarget()` and `TcgPower_IsValidTarget()` declare which
  Powers need a field target. Rain Dance accepts a living Water Pokemon with
  room for another Energy.
- The player Power flow opens the field selector with
  `TCG_FIELD_ACTION_POWER_TARGET`, navigates only through valid targets, and
  stores the choice in `pendingPowerTargetSlot`. `ExecutePokemonPower()` uses
  that slot; the AI keeps its deterministic fallback when the slot is `0xFF`.
- `TcgPlayer_ClearPendingMoveCommand()` runs on every return to the action
  menu and clears `gChosenMoveByBattler`, `gCurrentMove`,
  `gMoveSelectionCursor`, `chosenMovePositions` and the stale `bufferB` action/
  move bytes. No Power, item or Trainer can replay a move after it returns.

### 86.4 H3.85 validation

## 87. H3.86: YES/NO windows always above the healthbox group

### 87.1 Symptom

Intermittently, the player Active healthbox drew over the `YES / NO` window of
`"Energy unused! Attach to Bulbasaur first?"`.

### 87.2 Root cause

Move animations set every healthbox to `oam.priority = 0` at their start and
restore `1` at their end. A missed or interrupted restore left the box in front
of BG0, where all dialogue windows live.

### 87.3 Fix

- `TcgBattle_EnsureHealthboxPriority()` is the single owner that forces every
  healthbox, healthbar, indicator, Bench half, Bench icon and Bench HP label to
  `oam.priority = 1`.
- `TcgAnim_RestoreBattleVisuals()`, `TcgAnim_Reset()`,
  `UpdateOamPriorityInAllHealthboxes()` (on restore), and
  `SetHealthboxSpriteVisible()` all reassert it.
- `HandleBattleWindow()` calls it whenever any battle window is opened, so the
  YES/NO prompt, Trainer/Power confirmations and every other dialogue window
  are always drawn above the box group.

### 87.4 H3.86 validation

## 88. H3.87: no vanilla critical-hit line in TCG

### 88.1 Symptom

After a TCG damage bonus line (`"... boosted by 30!"`), the vanilla
`"A critical hit!"` message appeared.

### 88.2 Root cause

TCG card damage is deterministic and already explained by the card effect
message, but the shared damage path could still roll a vanilla critical hit and
`Cmd_critmessage()` printed it.

### 88.3 Fix

`IsCriticalHit()` returns `FALSE` for `BATTLE_TYPE_TCG`, and `Cmd_critmessage()`
advances the script without printing `STRINGID_CRITICALHIT`. The TCG bonus,
Weakness, resistance and protection messages are unchanged.

### 88.4 H3.82-H3.87 combined validation

- `py -3 tools/run_tcg_audits.py`: **PASS** (13 scripts; the turn/message,
  render-lifecycle and flow audits now cover H3.82-H3.87).
- `git diff --check`: **PASS**.
- `make firered -j12` with `TCG_DEBUG_LOGS=0`: **EXIT 0**, ROM 15,594,328 B,
  SHA-256
  `D6D6A3092AC490E175CFE0337530473F730E2EC093EA631255D6ACB5ADE1B994`.
- EWRAM 93.92% (246,200 B / 256 KiB), IWRAM 87.83% (28,780 B / 32 KiB),
  ROM 46.47%.
- Runtime confirmation pending mGBA: rival Retreat halves, Whirlwind sprite
  return, Rain Dance selector, FIGHT after a Power, and YES/NO priority.

## 89. H3.88: sent-out line uses the bare Pokemon name

### 89.1 Symptom

A rival send-out printed `RIVAL TERRY sent out Foe Charmander!`.

### 89.2 Root cause

`TcgMessage_BuildOpponentSentOut()` built the Pokemon name with
`TcgMessage_GetSlotName()`, which adds the `Foe `/`Wild ` prefix. Vanilla
FireRed uses `{B_OPPONENT_MON1_NAME}`, the bare battler nickname, in
`STRINGID_INTROSENDOUT` and the other sent-out strings; the Trainer name
already identifies the side.

### 89.3 Fix

`TcgMessage_BuildOpponentSentOut()` reads the opponent nickname directly and
prints `"<Trainer> sent out <Pokemon>!"`. The same bare-name rule applies to
the KO replacement script and to `TcgMessage_BuildOpponentRetreat()`, which
already used the raw nickname.

### 89.4 FireRed comparison table

| Category | FireRed vanilla (`src/battle_message.c`) | TCG after H3.88 |
|:--|:--|:--|
| Trainer send-out | `{B_TRAINER1_NAME_WITH_CLASS} sent out {B_OPPONENT_MON1_NAME}!` | `"<Trainer> sent out <Pokemon>!"` (bare name) |
| Rival/wild at sentence start | `sText_FoePkmnPrefix` = `Foe `, `sText_WildPkmnPrefix` = `Wild ` | `Foe <name>` / `Wild <name>` |
| Rival/wild mid-sentence | `sText_FoePkmnPrefixLower` = `foe `, `sText_WildPkmnPrefixLower` = `wild ` | `foe <name>` / `wild <name>` (e.g. `Full Heal cured foe Charmander!`) |
| Player Pokemon | bare nickname, no prefix | bare nickname, no prefix |

### 89.5 H3.88 validation

- The turn/message audit rejects a prefixed slot-name helper inside
  `TcgMessage_BuildOpponentSentOut()` and any `sent out Foe `/`sent out foe `
  literal.
- Combined build: **EXIT 0**, ROM 15,594,328 B, SHA-256
  `D6D6A3092AC490E175CFE0337530473F730E2EC093EA631255D6ACB5ADE1B994`.

## 90. H3.89: KO promotion cannot loop

### 90.1 Symptom

After the player's Active fainted, selecting a Benched Pokemon at
`"Choose your new Active Pokemon!"` did nothing and the selector reopened
forever.

### 90.2 Root cause

The promotion confirm branch called `TcgPromotion_SelectBenchSlot(slot)` and,
on failure, only reprinted the prompt. If the pending promotion side had been
cleared by a stale cleanup (or the selected slot had become invalid), the
confirm returned to the same selector without committing a replacement.

### 90.3 Fix

The confirm branch now:
- restores `pendingPromotionSide = B_SIDE_PLAYER` when the battle is still live
  and the side was cleared;
- stores the selected slot in `pendingPromotionSlot`;
- retries with the first legal living Bench slot if the selected one is
  rejected;
- calls `TcgPromotion_SelectBenchSlot()`, which promotes the card, clears the
  pending side/slot and queues the faint animation mask;
- then hands the controller to `PlayerBufferRunCommand` and calls
  `TcgPromotion_ContinueFaint()`.

A successful promotion always clears the pending KO state, so the selector
cannot reopen for the same KO.

### 90.4 New invariant

| Id | Invariant |
|:--|:--|
| **I35** | A confirmed KO promotion always commits a living Bench card to `party[0]`, clears `pendingPromotionSide`/`pendingPromotionSlot` and queues the faint animation mask; a rejected slot falls back to the first legal Bench card instead of reopening the prompt. |

### 90.5 H3.89 validation

- The flow audit requires the pending-side restore, the legal-Bench fallback,
  the fallback commit and the successful-promotion clear.
- Combined build: **EXIT 0**, ROM 15,594,328 B, SHA-256
  `D6D6A3092AC490E175CFE0337530473F730E2EC093EA631255D6ACB5ADE1B994`.

## 91. H3.89b: promotion regression from the shared menu cleanup

### 91.1 Symptom

The post-KO promotion still looped after H3.89: selecting a living Bench
Pokemon at `"Choose your new Active Pokemon!"` did not commit the replacement
and the prompt reopened.

### 91.2 Exact regression line

Commit `8da46fc2a6` added this call at the top of
`TcgFlow_ReturnToMainMenu()`:

```c
TcgPlayer_ClearPendingMoveCommand(battler);
```

The helper also rewrote the engine action buffer:

```c
gBattleResources->bufferB[battler][1] = B_ACTION_NOTHING_FAINTED;
gBattleResources->bufferB[battler][2] = 0;
gBattleResources->bufferB[battler][3] = 0;
```

`TcgFlow_ReturnToMainMenu()` is the shared return path that runs before
`PlayerHandleChooseAction()`, which is also the function that opens the KO
promotion selector. Clearing `chosenMovePositions` and the `bufferB` action/
move bytes there ran while the pending faint/switch-in handshake still owned
the action state, so the promotion confirm could not commit and the selector
reopened.

### 91.3 Fix

- The shared `TcgFlow_ReturnToMainMenu()` no longer clears the move command.
- `TcgPlayer_ClearPendingMoveCommand()` no longer touches `bufferB`.
- The cleanup now runs from `PlayerHandleChooseAction()` only after the
  `TcgPromotion_IsPending()` check has returned, i.e. only when the normal
  action menu is actually built.
- The H3.89 pending-side restore and legal-Bench fallback remain in the
  promotion confirm.

This restores the `591fdeaf69` promotion behavior while keeping the H3.85
stale-move fix.

### 91.4 New invariant

| Id | Invariant |
|:--|:--|
| **I36** | Pending move cleanup never runs while a KO promotion is pending and never rewrites `bufferB`; it runs only after the promotion check, when the normal action menu is built. |

### 91.5 H3.89b validation

- `py -3 tools/run_tcg_audits.py`: **PASS** (13 scripts; the flow audit now
  requires the cleanup to appear after the promotion check and the helper to
  leave `bufferB` untouched).
- `git diff --check`: **PASS**.
- `make firered -j12` with `TCG_DEBUG_LOGS=0`: **EXIT 0**, ROM 15,594,328 B,
  SHA-256
  `D6D6A3092AC490E175CFE0337530473F730E2EC093EA631255D6ACB5ADE1B994`.
- EWRAM 93.92% (246,200 B / 256 KiB), IWRAM 87.83% (28,780 B / 32 KiB),
  ROM 46.47%.
- Runtime confirmation pending mGBA: select a Bench Pokemon after a KO, see it
  promoted once and the action menu return.

## 92. H3.89c: promotion diagnostics and window-priority scope

### 92.1 Remaining symptom

The promotion loop persisted after H3.89b, so another line from the
H3.82-H3.87 block still ran during the promotion handshake.

### 92.2 Remaining regression line

Commit `8da46fc2a6` added this to `HandleBattleWindow()`:

```c
if ((gBattleTypeFlags & BATTLE_TYPE_TCG) && !(flags & WINDOW_CLEAR))
    TcgBattle_EnsureHealthboxPriority();
```

`HandleBattleWindow()` is a low-level battle-script helper used by the faint/
switch-in and party-status presentation, not only by the YES/NO prompt. Running
the healthbox priority sweep for every window during the KO promotion
handshake could disturb the presentation/controller state before
`TcgPromotion_SelectBenchSlot()` committed the replacement.

### 92.3 Fix

The priority sweep is now restricted to the YES/NO box coordinates
(`24,8,29,13`), which is the only window that actually needs to sit above the
healthbox group. Other battle windows no longer trigger it.

`[TCG-PROMO]` diagnostics were added at:
- `TcgPlayer_StartFaintPromotionSelection()` entry (pending side, action, slot,
  outcome);
- the `TCG_FIELD_ACTION_PROMOTE_ACTIVE` confirm (side, slot, pending side,
  action, outcome, species, HP);
- `TcgPromotion_SelectBenchSlot()` entry and every rejection reason;
- the failed-slot fallback;
- `TcgPromotion_ContinueFaint()` (outcome, mask, pending side).

They are compiled out at `TCG_DEBUG_LOGS=0` and visible in mGBA's error log at
`TCG_DEBUG_LOGS=1`.

### 92.4 New invariant

| Id | Invariant |
|:--|:--|
| **I37** | Only the YES/NO battle window may force the healthbox/bench OAM group priority; faint, promotion and other script windows never run the priority sweep. |

### 92.5 H3.89c validation

- `py -3 tools/run_tcg_audits.py`: **PASS** (13 scripts).
- `git diff --check`: **PASS**.
- `make firered -j12 TCG_DEBUG_LOGS=1`: **EXIT 0**, diagnostic ROM
  15,600,824 B, SHA-256
  `79FCBF6151FA69B3B1F11150DF66C2CB6F0B2FE053730A09CC06AEC968C8CB0B`.
- EWRAM 93.92% (246,200 B / 256 KiB), IWRAM 87.83% (28,780 B / 32 KiB),
  ROM 46.49%.
- Runtime confirmation pending mGBA: the `[TCG-PROMO]` sequence must show
  `confirm -> select -> continue` and the selector must not reopen.

## 93. H3.89d: field-action id collision broke the KO promotion

### 93.1 Exact cause

The `[TCG-PROMO]` trace showed the selector reopening with `action=0` on every
frame, never reaching the confirm branch. The reason was the field-action table:

```c
#define TCG_FIELD_ACTION_TRAINER_TARGET 4
#define TCG_FIELD_ACTION_POWER_TARGET   5
#define TCG_FIELD_ACTION_PROMOTE_ACTIVE 5
#define TCG_FIELD_ACTION_RETREAT        6
```

`8da46fc2a6` added `TCG_FIELD_ACTION_POWER_TARGET` as `5`, which is also
`TCG_FIELD_ACTION_PROMOTE_ACTIVE`. The confirm branch checks POWER_TARGET
before PROMOTE_ACTIVE, so pressing A in `"Choose your new Active Pokemon!"`
entered the Power-target branch: it validated the slot as a generic Power
target, set `sTcgFieldSelectAction = TCG_FIELD_ACTION_NONE`, and called the
Power resolution path with the stale Power source. No promotion was committed,
so the next frame reopened the promotion selector and reprinted the prompt.

### 93.2 Fix

The action ids are unique again:

```c
#define TCG_FIELD_ACTION_TRAINER_TARGET 4
#define TCG_FIELD_ACTION_PROMOTE_ACTIVE 5
#define TCG_FIELD_ACTION_RETREAT        6
#define TCG_FIELD_ACTION_POWER_TARGET   7
```

The flow audit now parses every `TCG_FIELD_ACTION_*` define and fails on any
duplicate value.

### 93.3 New invariant

| Id | Invariant |
|:--|:--|
| **I38** | Every `TCG_FIELD_ACTION_*` id is unique; a selector branch may never alias another selector action. |

### 93.4 H3.89d validation

- `py -3 tools/run_tcg_audits.py`: **PASS** (13 scripts; the flow audit now
  rejects duplicate field-action ids).
- `git diff --check`: **PASS**.
- `make firered -j12` with `TCG_DEBUG_LOGS=0`: **EXIT 0**, ROM 15,594,648 B,
  SHA-256
  `15B47535E359D2E1C7357004EC2FFE69B7ACB7C00250C94847B7FC4B4A8C034E`.
- EWRAM 93.92% (246,200 B / 256 KiB), IWRAM 87.83% (28,780 B / 32 KiB),
  ROM 46.48%.
- Runtime confirmation pending mGBA: select a Bench Pokemon after a KO; it is
  promoted once and the selector closes.

## 94. H3.91: HAND 7th card highlight and confirm crash

### 94.1 Symptom

With seven or more cards in HAND, moving to the seventh card (index 6, row 4
left) showed no selection highlight, and pressing A reset the game.

### 94.2 Root cause

`src/party_menu.c` tracks Trainer-card icon sprites in:

```c
static EWRAM_DATA u8 sTcgTrainerIconSpriteIds[PARTY_SIZE];
```

The table is indexed by `menuBox->windowId`, not by party slot. In the HAND
layout slots 6..9 map to windows 7..10, so slot 6 wrote `sTcgTrainerIconSpriteIds[7]`
and the later slots wrote indices 8..10, all past the six-element array. The
out-of-bounds writes landed in the adjacent EWRAM (`sTcgHandMons`), corrupting
the projected seventh card and the menu state; the highlight disappeared and
the A confirm reset the game.

### 94.3 Fix

The table now covers every hand window:

```c
#define TCG_HAND_WINDOW_COUNT (TCG_HAND_MAX + 1)
static EWRAM_DATA u8 sTcgTrainerIconSpriteIds[TCG_HAND_WINDOW_COUNT];
```

`ResetTcgTrainerIconTracking()` and the sprite lookup loop use
`TCG_HAND_WINDOW_COUNT`, so slots 6..9 (windows 7..10) are valid. The rest of
the HAND layout already used `TCG_HAND_MAX` for `sTcgHandMons`, the party menu
boxes and the slot count.

### 94.4 New invariant

| Id | Invariant |
|:--|:--|
| **I39** | Every HAND per-slot or per-window table covers `TCG_HAND_MAX` cards and `TCG_HAND_MAX + 1` windows; no `PARTY_SIZE`-sized table is indexed by a hand slot or hand window id. |

### 94.5 H3.91 validation

- `py -3 tools/run_tcg_audits.py`: **PASS** (13 scripts; the render-lifecycle
  audit now requires the hand-sized sprite table, hand projection, box array,
  slot count and window count).
- `git diff --check`: **PASS**.
- `make firered -j12` with `TCG_DEBUG_LOGS=0`: **EXIT 0**, ROM 15,594,648 B,
  SHA-256
  `A5F77829973617E02605B865B4E440F7DFCB2B29407AF08790FF925B014ABF66`.
- EWRAM 93.92% (246,204 B / 256 KiB), IWRAM 87.83% (28,780 B / 32 KiB),
  ROM 46.48%.
- Runtime confirmation pending mGBA: 1, 6, 7, 8, 9 and 10 cards navigate and
  highlight every slot; A is safe on every valid card.

## 95. H3.90: architecture hygiene and dead-code audit

### 95.1 Scope

The audit covered every change from the H3.79 close-out through H3.91:
healthbox lifecycle, rival-first intro, Bench sniper, FireRed text, rival
Retreat, animation restore, Rain Dance and the KO promotion sequence.

### 95.2 Dead code and failed-attempt residue removed

| Item | File | Reason |
|:--|:--|:--|
| `pendingPromotionSlot` state field and all writes | `include/tcg.h`, `src/tcg.c`, `src/battle_controller_player.c` | Written during the H3.89 attempts but never read; `TcgPromotion_SelectBenchSlot()` uses its argument. |
| Duplicate `Wild ` prefix in `TcgMessage_GetBattlerName()` | `src/tcg_message.c` | Replaced by the shared `TcgMessage_GetSlotNameEx()` path. |
| Duplicate `Wild ` prefix in `TcgMessage_GetSideName()` | `src/tcg_message.c` | Wild side names now use the shared slot-name formatter. |
| Duplicate `Wild ` prefix in the wild branch of `TcgMessage_BuildOpponentRetreat()` | `src/tcg_message.c` | Both lines now use the shared formatter. |
| Per-sprite priority writes in `SetHealthboxSpriteVisible()` | `src/battle_interface.c` | Replaced by the single `TcgBattle_EnsureHealthboxPriority()` owner. |

The H3.89b `bufferB` writes and the H3.89c every-window priority sweep were
already removed in their respective fixes; no other failed guard remains.

### 95.3 Structural consolidations

- **Prefix ownership:** the only `Foe `/`foe `/`Wild `/`wild ` literals now live
  in `TcgMessage_GetSlotNameEx()`. All side, slot, battler and wild-retreat
  names flow through it.
- **Healthbox priority ownership:** `TcgBattle_EnsureHealthboxPriority()` is the
  only function that writes the group's BG0-relative priority. Visibility
  helpers only change `invisible` and then call it.
- **Promotion ownership:** `pendingPromotionSide` is the only promotion state;
  the dead selected-slot field is gone.
- **Diagnostics:** all `[TCG-PROMO]` traces use `TCG_LOG()` and are compiled out
  at `TCG_DEBUG_LOGS=0`.

### 95.4 New automated gate

`tools/audit_tcg_dead_code.py` is now part of `run_tcg_audits.py` (the runner
globs `audit_*.py`). It fails when:
- a static `Tcg*` helper has no caller besides its definition;
- an exported `Tcg*` helper has no caller;
- the orphaned `pendingPromotionSlot` flag reappears;
- a `[TCG-PROMO]` trace is emitted outside `TCG_LOG()`.

### 95.5 New invariant

| Id | Invariant |
|:--|:--|
| **I40** | TCG modules contain no unreferenced `Tcg*` helper and no write-only state flag. Prefix formatting, healthbox priority and KO promotion each have one owner. |

### 95.6 H3.90 validation

- `py -3 tools/run_tcg_audits.py`: **PASS** (14 scripts).
- `git diff --check`: **PASS**.
- `make firered -j12` with `TCG_DEBUG_LOGS=0`: **EXIT 0**, ROM 15,594,616 B
  (32 B smaller than H3.91), SHA-256
  `8980EB1E1B9159B7C0569AC1ABF3E8F70AE5470905A916428280E60E5C035C53`.
- EWRAM 93.92% (246,204 B / 256 KiB), IWRAM 87.83% (28,780 B / 32 KiB),
  ROM 46.48%.

## 96. H3.92: Energy Burn and interactive Bench sniping

### 96.1 Energy Burn in the Game Boy games

The `poketcg` and `poketcg2-en` sources implement Energy Burn as a continuous
Power, not a menu activation. `HandleEnergyBurn` is called automatically by
`CheckIfEnoughEnergiesToAttack` before any cost check
(`poketcg/src/engine/duel/core.asm`, `poketcg2-en/src/engine/bank01.asm`). It:

- returns immediately unless the Active card is Charizard;
- returns if `CheckIsIncapableOfUsingPkmnPower` reports Asleep, Confused,
  Paralyzed, Toxic Gas or Goop Gas Attack;
- zeroes every colored attached-energy count and sets the Fire count to the
  total attached Energy; double colorless Energy remains separate.

There is no "not enough Energy" check for selecting Energy Burn, because the
Power is never selected manually.

### 96.2 H3.92a implementation

`TcgSlotHasEnergyBurn()` is the single continuous-Power query. It checks the
card's `pokemonPowerId == 15`, Goop/Toxic suppression and the Active status,
then makes every attached Energy count as Fire. It is used by:

- `HasEnoughEnergyForAttack()`: all non-colorless requirements are satisfied by
  the total attached count while Energy Burn is active;
- `TcgMove_CanUse()` for `EFFECT_TCG_DISCARD_USER_ENERGY`, so Fire Spin is
  selectable even when no printed Fire Energy is attached;
- the `EFFECT_TCG_DISCARD_USER_ENERGY` execution, which discards any one
  attached Energy instead of requiring a printed Fire Energy.

Energy Burn was removed from `TcgPowerIsManuallyActivatable()`; selecting it in
the PKMN Power menu now uses the standard passive-Power message instead of a
cost error. The other continuous Powers were checked: Rain Dance, Energy Trans,
Gather Fire, Strange Behavior, Damage Swap, Strikes Back, Transparency, Thick
Skinned, Neutralizing Shield and Invisible Wall are already handled by their
damage/effect queries.

### 96.3 H3.92b interactive Bench sniper

`EFFECT_TCG_BENCH_SNIPER` still runs in the post-animation phase. For the
player it now queues `pendingBenchSniperSide`/`pendingBenchSniperDamage` and the
action/faint poll opens `TCG_FIELD_ACTION_BENCH_SNIPER` over the rival Bench.
The selector only visits legal targets (Go Underground and Aurora Veil are
excluded), applies the queued damage on A, prints the damage line, and lets the
normal faint pass resolve a Bench KO and its Prize.

The AI keeps its deterministic first-legal-target rule. With no legal Bench
target, the effect prints `It had no effect!` and does not open a selector or
block the turn. Other effects keep their own rules: random Bench damage,
all-Bench splash, forced switch and self-destruct are unchanged; the 58
`EFFECT_TCG_BENCH_SNIPER` slots are the only "choose 1 Benched Pokemon" attack
family.

### 96.4 New invariants

| Id | Invariant |
|:--|:--|
| **I41** | Energy Burn is a continuous Power: it is never manually activated, never reports an energy error, and all attached Energy counts as Fire for cost, FIGHT usability and Fire Spin's discard while Charizard is not status/Power-locked. |
| **I42** | A player Bench-sniper attack queues its target request, opens a selector only when a legal rival Bench target exists, applies damage after confirmation and leaves the faint/Prize pass to the normal resolver. The AI keeps the automatic first-legal-target rule. |

### 96.5 H3.92 validation

- `py -3 tools/run_tcg_audits.py`: **PASS** (14 scripts; the effect-phase audit
  now requires the queued player/AI Bench-sniper path and the empty-Bench exit).
- `git diff --check`: **PASS**.
- `make firered -j12` with `TCG_DEBUG_LOGS=0`: **EXIT 0**, ROM 15,595,896 B,
  SHA-256
  `F9F1F30A004BABECB92AA2F101FF5FF8C8138C0A5153C1FC21EBF704A98CDAD8`.
- EWRAM 93.92% (246,204 B / 256 KiB), IWRAM 87.83% (28,780 B / 32 KiB),
  ROM 46.48%.
- Runtime confirmation pending mGBA: Charizard with mixed Energy selects Fire
  Spin and Energy Burn shows the passive message; Pidgeotto's Whirlwind opens
  the rival Bench selector and applies the chosen target's damage.

## 97. H3.93: catalog-wide attacks, Powers, Trainers and FireRed naming

### 97.1 Audit method

The 463-card catalog was regenerated from `poketcg2-en` (with `poketcg` as the
fallback) and then audited at three levels:

- **Card data**: every `move1Effect`/`move2Effect`, every `pokemonPowerId`,
  every Trainer `effect commands` label and every generated description.
- **Resolution**: every `EFFECT_TCG_*` handler and every manually activatable
  Power against its printed ASM description and effect-command label.
- **UI**: every display literal, its window and its FireRed pixel width.

The two new static audits are `tools/audit_tcg_powers.py` and
`tools/audit_tcg_card_text.py`; `tools/audit_tcg_effect_phase.py` and
`tools/audit_tcg_rules_parity.py` were extended for the Bench and Trainer
invariants below.

### 97.2 Power classification corrections

The catalog assigns `pokemonPowerId` by first appearance, so the id is only a
key; the behaviour comes from the printed text. Comparing the 60 ids with the
`poketcg`/`poketcg2-en` `POKEMON_POWER` blocks found seven classification
errors, all fixed:

| Power | Id | Printed timing | Before | After |
|:--|--:|:--|:--|:--|
| Sneak Attack | 6 | "When you play Dark Golbat..." | manual + on-play | on-play only |
| Firegiver | 16 | "When you put Moltres into play..." | manual + on-play | on-play only |
| Quickfreeze | 25 | "When you put Articuno into play..." | manual + on-play | on-play only |
| Peal of Thunder | 27 | "When you put Zapdos into play..." | manual + on-play | on-play only |
| Reel In | 39 | "When you play Dark Slowbro..." | manual + on-play | on-play only |
| Summon Minions | 60 | "When you play Dark Dragonite..." | manual + on-play | on-play only |
| Rebirth | 19 | "As often as you like during your turn..." | on-play + manual | manual only |

The resulting classes are 24 manual, 8 on-play and 28 passive/continuous
Powers. No id belongs to two classes.

### 97.3 Effect corrections

| Card / Power | Printed rule (poketcg / poketcg2-en) | Before | After |
|:--|:--|:--|:--|
| Weezing **Poison Mist** (13) | Heads: until the end of your next turn, Poisoned Pokémon take 20 HP instead of 10 | Poisoned the Defending Pokémon | Sets `poisonMistTurns = 2`; `HandleEndTurnPoison` uses 20 HP for those checkups |
| Magnemite **Magnet** (26) | Heads: search the deck for a Basic Magnemite and put it onto the Bench | Drew it to hand, or drew a card on tails | Searches the deck and places the Basic on the Bench; tails does nothing |
| Vileplume **Heal** (8) | Heads: remove 1 damage counter from 1 of your Pokémon | Healed only the source slot | Opens the own-field selector, then heals the chosen Pokémon |
| Charmander **Gather Fire** (14) | Attach 1 Fire Energy from another of your Pokémon to Charmander | Always attached to the Active | Attaches to Charmander's actual slot from any other own slot |
| Venusaur **Solar Power** (2) | Clear Sleep/Confusion/Paralysis/Poison from both Actives | Cleared every status, including Burn | Clears only the printed conditions |
| Dark Gloom **Pollen Stench** (7) | Heads confuses the foe, tails confuses your Active | Ignored status immunity | Respects Thick Skinned / Aurora Veil through `TcgSideCanReceiveStatus` |
| Gengar **Curse** (41) | Move 1 damage counter between foe Pokémon | Skipped Go Underground targets | Moves the counter; Go Underground only prevents attack damage |
| Alakazam **Damage Swap** (37) | Move 1 damage counter between your Pokémon | Skipped Go Underground targets | Moves the counter between any legal own slots |
| Slowbro **Strange Behavior** (38) | Move 1 damage counter from 1 of your Pokémon to Slowbro | Bench sources only | Any other own Pokémon is a legal source |
| Tentacool **Cowardice** (18) | Can't be used the turn Tentacool was played | Usable immediately | Blocked by `turnMonPlaced` |
| Dark Starmie **Rebirth** (19) | Discard Dark Starmie and all attached cards; put a random Staryu from the deck in its place | Healed all damage and discarded Energy | Discards the card, replaces the slot with a Basic Staryu from the deck at full HP |

The 48 Trainer cards keep their one-to-one player/opponent execution cases and
their target types were re-checked against their printed text. Revive, Max
Revive and Pokémon Flute correctly target the discard pile even though their
text mentions the Bench; the extended rules-parity audit allows that case.

### 97.4 Documented abstraction exceptions

The port models Prizes as points, not as a per-card Prize pile, and it has no
generic "look at a hidden card" or type-change viewer. Four Powers therefore
keep a deterministic, documented simplification rather than a false menu:

| Power | Id | Port behaviour |
|:--|--:|:--|
| Shift | 10 | Kept out of the manual menu; no type-change viewer exists |
| Peek | 30 | Kept out of the manual menu; no hidden-card viewer exists |
| Trickery | 50 | Cycles the top deck card because Prizes are abstract points |
| Matter Exchange / Reel In / Special Delivery | 36 / 39 / 58 | Deterministic last-card / first-legal-card pick instead of a hand/discard cursor |

These are the only remaining parity exceptions; every other manual Power has
its target selector, its status/Power lock and its `CanActivate` precondition.

### 97.5 `PKMN` -> `POKéMON` pixel evaluation

FireRed's in-game UI convention is **`POKéMON`** (all caps plus é), not the
mixed-case `Pokémon`: the decomp's own strings use `POKéMON INFO`,
`POKéMON SKILLS`, `RENTAL POKéMON` and the `POKéMON` pocket label. Mixed-case
`Pokémon` appears only in a few dialogue/credits lines. The TCG strings already
used `POKéMON`, so they were left in that FireRed form; only the GBC `PKMN`
abbreviation was expanded.

Widths use the real `gFontNormalLatinGlyphWidths` table. In the FireRed normal
font `POKéMON` is **34 px** and `PKMN` is **22 px**, so expanding the
abbreviation costs 12 px per occurrence.

| Surface | Before | After | Budget | Decision |
|:--|:--|:--|--:|:--|
| TCG battle literals (`tcg_message.h`, `tcg_message.c`, `tcg.c`, player controller) | already `POKéMON` | unchanged | 208 px (message) / 112 px (prompt) | Already FireRed-correct |
| Party-menu active-spot message | `Only Basic {PKMN} can` | `Only Basic POKéMON can` | 208 px (88 px used) | Replace |
| TCG retreat description | `Switch Active {PKMN} with` | `Switch Active POKéMON with` | 154 px (123 px used) | Replace |
| TCG stage labels | `Basic {PKMN}` / `Stage 1 {PKMN}` | `Basic POKéMON` / `Stage 1 POKéMON` | 63 px (`Stage 1 POKéMON` is 66 px) | Keep `{PKMN}`: it would overflow |
| TCG Power header | `(PKMN POWER)` | `(POKéMON POWER)` | 72 px (69 px used) | Replace |
| Card catalog descriptions | already `POKéMON` | unchanged | 144/154 px (max 127 px) | Already correct |

Macro identifiers such as `TCG_TEXT_SELECT_PKMN` keep the abbreviation because
they are not rendered. Generic engine strings outside the TCG UI (trainer
classes, storage, generic party messages) are intentionally unchanged. The
result is zero rendered `PKMN` in the TCG catalog, menus, battle text and card
summary except the deliberately kept 9-tile stage label.

### 97.6 New invariants

| Id | Invariant |
|:--|:--|
| **I43** | Every `pokemonPowerId` is in exactly one of manual, on-play or passive; every manual Power has an execution case and a `CanActivate` case; every on-play Power has a trigger and is never in the manual list. |
| **I44** | Every TCG display line fits its FireRed window budget (`Pokémon` is 24 px), and no TCG UI string renders `POKéMON` or `{PKMN}`. |
| **I45** | A Trainer whose text moves a Benched Pokémon uses a Bench/any/discard selector, never the no-target path. |

### 97.7 Attack effect parity against `poketcg2-en`

`tools/audit_tcg_effect_parity.py` reads the authoritative ASM descriptions and
compares them with the generated effect. Six attacks had a printed coin-to-hit
or attack-disable rule but were generated as a damage shield; all six now use
the dedicated handler:

| Card | Attack | Printed rule | Before | After |
|:--|:--|:--|:--|:--|
| Magmar | Smokescreen | Foe flips to attack next turn | Shield | `EFFECT_TCG_BLIND_TARGET` |
| Horsea | Smokescreen | Foe flips to attack next turn | Shield | `EFFECT_TCG_BLIND_TARGET` |
| Dark Jolteon | Lightning Flash | Foe flips to attack next turn | Shield | `EFFECT_TCG_BLIND_TARGET` |
| Sandshrew | Sand-attack | Foe flips to attack next turn | Shield | `EFFECT_TCG_BLIND_TARGET` |
| Eevee | Sand-attack | Foe flips to attack next turn | Shield | `EFFECT_TCG_BLIND_TARGET` |
| Slowpoke | Amnesia | Choose 1 foe attack; it can't be used | Shield | `EFFECT_TCG_DISABLE_MOVE` |

The same audit reports 21 Bench attacks whose printed rule is multi-target,
own-Bench or switch-based while the port still uses the single-target
`EFFECT_TCG_BENCH_SNIPER` model. They are listed here so the remaining work is
explicit rather than hidden:

| Family | Cards |
|:--|:--|
| Switch the Defending Pokémon | Butterfree/Pidgey/Pidgeotto Whirlwind, Arbok Terror Strike, Venomoth Stir Up Twister, Rapidash Kick Away, Dark Machoke Knock Back, Machamp Fling, Dark Marowak Bone Headbutt, Pidgeot Gale |
| Damage each opposing Benched Pokémon | Dark Arbok Poison Vapor, Dark Starmie Spinning Shower, Raichu Gigashock, Dark Raichu Surprise Thunder, Electrode Chain Lightning, Dugtrio Earth Wave, Graveler Boulder Smash, Dark Clefable Dark Song |
| Damage your own Bench | Articuno Blizzard, Dugtrio/Graveler Earthquake |

Whirlwind is the one deliberate exception: the H3.94 request defines it as
20 damage to the Active plus 10 to the chosen Bench target, while the ASM text
says the opponent switches the Defending Pokémon. The port keeps the requested
H3.94 behaviour for Whirlwind and leaves the other switch cards in the
single-target model until a dedicated switch/multi-Bench effect block exists.

### 97.8 H3.93 validation

- `py -3 tools/run_tcg_audits.py`: **PASS** (17 scripts, including the new
  power-classification, pixel-width and attack-parity audits).
- `git diff --check`: **PASS**.
- `make firered -j12` with `TCG_DEBUG_LOGS=0`: **EXIT 0**, ROM 15,597,496 B,
  SHA-256
  `36E330FD0F62D41DDD9481CEA7ED5A0A0D75B5347C68EB51584E55E0D32ED908`.
- EWRAM 93.92% (246,212 B / 256 KiB), IWRAM 87.83% (28,780 B / 32 KiB),
  ROM 46.48%.

## 98. H3.94: Bench-target ordering and absolute Active visibility

### 98.1 Why Whirlwind kept hiding the rival Active

`gBattleAnimMove_Whirlwind` ends with `AnimTask_SlideOffScreen` on
`ANIM_TARGET`. That task increments `x2` every frame until the target is past
the screen. `H3.84` restored the Active from the menu/animation callers, but
those callers could run while the slide task was still alive; the next
`SlideOffScreen` frame then moved the sprite off-screen again. The restore was
also gated by `gMain.callback2 == BattleMainCB2`, so a restore that ran during a
transition silently did nothing.

H3.94 moves the guarantee to the only point where the animation script is
provably idle: `Controller_DoMoveAnimation` case 3, after
`!gAnimScriptActive` and before `BtlController_Complete`. The new
`TcgAnim_EnsureActiveVisible()`:

- runs only in TCG battles;
- calls `TcgRestoreActiveSprite()` for every living Active (skipping a switch
  that is explicitly held);
- clears the engine's `battlerData[battler].invisible` flag as well as the
  sprite's `invisible`, `x2`, `y2` and affine state;
- rebuilds the Bench healthboxes and their priority.

Because no slide task can run after `!gAnimScriptActive`, this is the last
write and cannot be overwritten.

### 98.2 New flow: select -> announce -> animate -> apply

For a player Bench-target attack:

1. In FIGHT, `HandleInputChooseMove` detects
   `EFFECT_TCG_BENCH_SNIPER` through `TcgMove_GetCardEffect` **before**
   `TcgPlayer_EmitSelectedMove`.
2. If a legal rival Bench target exists, `TcgBenchSniper_Begin` stores the
   attacker/damage and `TcgPlayer_StartBenchSniperSelection` opens
   `TCG_FIELD_ACTION_BENCH_SNIPER` over the rival Bench.
3. `A` stores the exact slot with `TcgBenchSniper_SetTarget` and only then calls
   `TcgPlayer_EmitSelectedMove`, so `"<Mon> used <Move>!"` and the animation
   start after the choice.
4. `B` clears the request, restores the battle layer and calls
   `PlayerHandleChooseMove`, returning to FIGHT without spending the move, its
   Energy or the turn.
5. The post-animation `TcgApplyBenchSniper` applies the flat 10 HP to the stored
   slot and leaves the faint/Prize pass to the normal resolver.

If the rival has no legal Bench target:

- **Group A** (`moveDamage > 0`, e.g. Pidgeotto Whirlwind at 20) still attacks
  the Active and prints `It had no effect!` for the Bench part;
- **Group B** (`moveDamage == 0`, e.g. Stretch Kick) is blocked in FIGHT with
  `It had no effect!` and never plays an Active-only animation.

### 98.3 Bench-attack catalog

**Group A - Active damage + one Bench target (34 slots).** The Active animation
runs normally and the Active visibility guarantee restores the sprite.

| Card | Move | Active damage |
|:--|:--|--:|
| Butterfree | Whirlwind | 20 |
| Arbok | Terror Strike | 10 |
| Dark Arbok | Poison Vapor | 10 |
| Venomoth | Stir Up Twister | 20 |
| Vulpix | Foxfire | 10 |
| Rapidash | Kick Away | 20 |
| Dark Rapidash | Flame Pillar | 30 |
| Seadra | Water Bomb | 20 |
| Articuno | Blizzard | 50 |
| Pikachu | Spark | 20 |
| Raichu | Gigashock | 30 |
| Dark Raichu | Surprise Thunder | 30 |
| Dark Magneton | Magnetic Lines | 30 |
| Electrode | Chain Lightning | 20 |
| Dark Electrode | Energy Bomb | 30 |
| Dugtrio | Earthquake | 70 |
| Dugtrio | Earth Wave | 30 |
| Dark Machoke | Drag Off | 20 |
| Dark Machoke | Knock Back | 30 |
| Machamp | Fling | 50 |
| Graveler | Boulder Smash | 30 |
| Graveler | Earthquake | 50 |
| Dark Marowak | Bone Headbutt | 20 |
| Hitmonchan | Mach Punch | 20 |
| Dark Alakazam | Teleport Blast | 30 |
| Gengar | Dark Mind | 30 |
| Hypno | Dark Mind | 30 |
| Pidgey | Whirlwind | 10 |
| Pidgeotto | Whirlwind | 20 |
| Pidgeot | Gale | 20 |
| Dark Clefable | Dark Song | 20 |
| Hitmontop | Mach Punch | 20 |
| Hoothoot | Whirlwind | 10 |
| Noctowl | Gale | 20 |

**Group B - Bench only, no Active damage (24 slots).** The vanilla Active
animation is skipped; only the chosen Bench slot receives the impact.

| Card | Move |
|:--|:--|
| Dark Ivysaur | Fury Strikes |
| Dark Golbat | Flitter |
| Victreebel | Lure |
| Exeggutor | Teleport |
| Ninetales | Lure |
| Dark Starmie | Spinning Shower |
| Articuno | Ice Breath |
| Magnemite | Superconductivity |
| Diglett | Dig Under |
| Machoke | Focus Blast |
| Dark Machamp | Fling |
| Cubone | Bone Toss |
| Hitmonlee | Stretch Kick |
| Abra | Psychic Beam |
| Mewtwo | Telekinesis |
| Pidgeot | Slicing Wind |
| Clefairy | Follow Me |
| Meowth | Coin Hurl |
| Meowth | Cat Punch |
| Dark Persian | Fascinate |
| Dark Persian | Fascinate |
| Natu | Psychic Beam |
| Noctowl | Slicing Wind |
| Smeargle | Coin Hurl |

The other Bench families are unchanged because they do not choose a single
target: random/all-Bench damage, forced switch and self-destruct keep their own
resolvers. The 58 `EFFECT_TCG_BENCH_SNIPER` slots are exactly the two groups
above.

### 98.4 New invariants

| Id | Invariant |
|:--|:--|
| **I46** | A player Bench-sniper target is chosen in FIGHT before the move line/animation; `B` cancels to FIGHT without spending the attack, Energy or turn. |
| **I47** | Group B Bench-only attacks never run the Active animation; Group A keeps the normal Active animation and still applies the chosen Bench damage. |
| **I48** | At the end of every TCG move animation, every living Active without a held switch has `invisible = FALSE`, `x2 = y2 = 0`, a normal affine matrix and a visible healthbox. |

### 98.5 H3.94 validation

- `py -3 tools/run_tcg_audits.py`: **PASS** (16 scripts; the effect-phase audit
  now checks the pre-animation selector, the `B` cancel, the Group B animation
  skip and the `Controller_DoMoveAnimation` completion hook).
- `git diff --check`: **PASS**.
- `make firered -j12` with `TCG_DEBUG_LOGS=0`: **EXIT 0**.
- Runtime target: Pidgeotto Whirlwind selects the rival Bench first, then plays
  the 20-damage Active animation and the 10-damage Bench hit; the rival Active
  is visible and centered after the animation.

## 99. H4.0: Phase 0 test harness, catalog and flow baselines

Phase 0 introduces the baseline infrastructure without functional game-code
changes. The detailed reports are `docs/tcg_phase0_baseline.md` and
`docs/tcg_phase4_checklist.md`.

### 99.1 Harness and unified runner

- `build/tcg_host_test/` (ignored by git) compiles the real pure TCG modules
  `tcg_hand.c`, `tcg_turn.c`, `tcg_field.c`, `tcg_trainer_rules.c` and
  `tcg_trainer_cards.c` against minimal host stubs.
- `tools/run_tcg_tests.py` unifies the native harness, `tools/run_tcg_audits.py`
  and `mgba-rom-test` when the tool and a test ROM/ELF are available (otherwise
  the ROM layer is explicitly reported as `SKIP`).
- The native baseline executes 75 checks with 5 intentional failures for the
  open H4.3/H4.4 bugs (consumed failed Trainer card loss, Sleep/Imakuni? status
  immunity and Sleep precondition).

### 99.2 Deterministic baseline tests

- `test/tcg/tcg_render_baseline.c` exposes `TcgAnim_Reset()` leaving the Active
  hidden/displaced and Bench icon palette binding to the failed `0xFF` lookup;
  it also freezes Active/Bench/healthbox/YES-NO priority and cursor-palette
  invariants.
- `test/tcg/tcg_effects_baseline.c` exposes failed consumed Trainer card loss
  (`Bill's Teleporter`, `Sleep!`), status immunity and Sleep precondition for
  `Sleep!`/`Imakuni?`, and `Go Underground` blocking Pokemon Power damage
  against a Benched Dugtrio.
- `test/tcg/tcg_invariants.c` keeps its original message-owner and permanent
  Bench checks.
- The Phase 0 quick animation/layer audit added six concrete Phase 1 items to
  `docs/tcg_phase0_baseline.md` section 5: arrow palette failure and priority
  ownership, unchecked healthbox ids in `UpdateOamPriorityInAllHealthboxes()`,
  overloaded animation acquire/queue count, reset/restore asymmetry, and
  timeout path cancellation.

### 99.3 Catalog, reference and historical regression baselines

- `test/tcg/bench_attack_allowlist.json` version 1 freezes the 21 pending
  multi-target/own-Bench/switch-Bench attacks. `audit_tcg_effect_parity.py`
  fails on unlisted or silently resolved entries.
- `test/tcg/reference_crosscheck_baseline.json` version 1 freezes the TCG 1
  (`poketcg`) vs TCG 2 (`poketcg2-en`) cross-check: 221/434 non-Energy cards,
  186/251 unique names, exact-label data and animation differences, 12 catalog
  name differences, 32 confirmed effect discrepancy slots and the systemic
  generic-effect limits to resolve in Phase 4.
  `tools/audit_tcg_reference_baseline.py` recomputes both source and catalog
  sides and fails on drift.
- `tools/audit_tcg_non_regression.py` executes the NR-01..NR-32 matrix stored in
  `test/tcg/non_regression_checklist.tsv`, covering every historical fix from
  messages and healthboxes through switch/Retreat, rival-first intro, KO
  promotion, Bench Out, HAND 7/10, Energy Burn, Bench selection, Active
  visibility and window/textbox palettes.

### 99.4 H4.0 validation

- `py -3 tools/run_tcg_audits.py`: **PASS** (19 scripts, including the new
  non-regression and reference baselines and the frozen 21-attack allowlist).
- `py -3 tools/run_tcg_tests.py`: native layer **FAIL (expected baseline, 75
  checks / 5 failures)**; static audits **PASS**; ROM layer **SKIP** (no test
  ROM/ELF built in this phase).
- `git diff --check`: **PASS**.
- No functional game code was modified in Phase 0.

## 100. H4.1: Phase 1 sprites, palettes, render priorities and animations

### 100.1 Active restoration and clean animation closure

- `TcgAnim_Reset()` now calls a single `TcgRestoreAllActiveSprites()` owner
  after aborting the script stack and clearing animation sentinels. For every
  living Active without a held switch it clears `invisible`, `x2`, `y2`,
  affine rotation/scale/objMode flags, restores OAM priority 1 and its battler
  subpriority, re-shows the healthbox, clears `battlerData[b].invisible`, and
  reasserts the Bench group, blend registers and battle palettes. Normal and
  timeout exits now share this path.
- `TcgAnim_RestoreBattleVisuals()` no longer returns early when
  `gMain.callback2` is not `BattleMainCB2`; transition/menu callers still get
  sprite, blend, Bench-group and palette normalization.
  `TcgAnim_EnsureActiveVisible()` uses the same Active restore helper.
- `TcgAnim_Acquire()/Release()` now use a dedicated `sTcgAnimOwned` flag, so
  an exclusive animation owner cannot consume or overwrite queued requests.
  Queue overflow returns `FALSE` instead of silently dropping the oldest
  request.
- Timeout paths (animation queue, Energy settle and switch smoke) call
  `TcgAnim_ResetForTimeout()`, which invokes the new
  `BattleAnim_AbortAll()` before restoring sprites. `BattleAnim_AbortAll()`
  frees every tracked animation gfx/palette tag, zeroes lost visual/sound task
  counters, resets the deferred monbg tasks and clears the script callback/stack
  so temporary assets cannot leak into a rebuilt menu layer.

### 100.2 Safe OBJ palettes and centralized BG palette restore

- `UpdateTcgBenchIcon()` checks the `IndexOfSpritePaletteTag()` result before
  writing `oam.paletteNum`. On OBJ palette exhaustion it leaves the previous
  valid binding untouched and hides the icon (fail closed) instead of writing
  the invalid `0xFF` sentinel; the creation path also refuses to create an icon
  without its palette.
- `TcgCardIcon_GetSharedItemPalette()` validates the live tag on every call
  and reloads after `FreeAllSpritePalettes()`. `TcgCardIcon_CreateSprite()`
  checks the species icon palette before and after creation and destroys the
  sprite if the palette is missing.
- `TcgUi_RestoreBattlePalettes()` in `src/tcg_message.c` is the single owner
  for BG palette 0 (`gBattleTextboxPalette`), palette 1 (window frame),
  palette 5 (`gBattleWindowTextPalette`) and the private cursor palette 6. It
  runs from `TcgUi_ClearWindowWithBattleFill()`, `TcgUi_End()`,
  `TcgMessage_Reset()`, `TcgAnim_Reset()`, `TcgAnim_RestoreBattleVisuals()`
  and `TcgAnim_RestoreBattleLayer()`.

### 100.3 Render priorities, Bench arrow and healthbox id guards

- The Bench selection arrow uses a static 8x16 ROM asset (derived from the
  textbox cursor tile with colour 1 transparent) instead of copying the live
  BG0 VRAM tile. Its palette load checks the `0xFF` failure result, releases
  orphan arrow tiles on failure and hides cleanly until a bank is available.
- `TcgBenchUi_SetPriority()` puts the arrow in the same OAM group as the Bench
  frames/icons: priority 1 (behind BG0 windows, in front of BG2/BG3) with
  subpriority 2 above the frames (subpriority 1) and icons/HP labels (0). It
  is wired into `TcgBench_SetGroupPriority()`,
  `TcgBench_RestoreGroupPriority()`, `TcgBattle_EnsureHealthboxPriority()` and
  the generic animation priority hook.
- `UpdateOamPriorityInAllHealthboxes()` and `TryToggleHealboxVisibility()` now
  validate every healthbox, linked right-half and healthbar sprite id before
  indexing `gSprites[]`, eliminating out-of-bounds writes from stale or missing
  sprite ids. `TcgBattle_EnsureHealthboxPriority()` also reasserts the
  frame/subpriority split for Active and Bench healthboxes.

### 100.4 Phase 1 validation

- `test/tcg/tcg_render_baseline.c`: all five ROM baseline tests pass under
  mGBA (`mgba-rom-test`): Active `TcgAnim_Reset` restoration, callback-transition
  `TcgAnim_RestoreBattleVisuals`, animation acquire/release exclusivity,
  palette-exhaustion fail-closed behavior and healthbox/Bench/arrow priority +
  cursor-palette checks. The test fixture now calls `FreeAllSpritePalettes()`
  when resetting the battle context, matching the real battle setup so leftover
  test-runner palettes cannot fill the 16 OBJ banks and trip the fail-closed
  icon path.
- `test/tcg/tcg_invariants.c`: both TCG invariant tests pass under mGBA; the
  include order was fixed so the test object builds again.
- `test/tcg/tcg_effects_baseline.c`: the four H4.3/H4.4 baseline tests still
  report FAIL as intended for later phases; Phase 1 does not change them.
- The TCG ROM test ELF was linked with the test runner plus the three TCG test
  sources. As in the Makefile `check` flow, `gTestRunnerHeadless` and
  `gTestRunnerArgv` were patched on a copy of the ELF before running
  `mgba-rom-test`, so only the selected test file executed headlessly.
- `tools/audit_tcg_render_lifecycle.py` and
  `tools/audit_tcg_non_regression.py` encode the H4.1 guards while keeping all
  NR-01..NR-32 rows intact.
- `py -3 tools/run_tcg_audits.py`: **PASS** (19 scripts).
- `make firered -j12`: **EXIT 0**.
- `git diff --check`: **PASS**.

## 101. H4.2: Phase 2 soft locks and state machine

### 101.1 Centralized player flow watchdog

- `include/tcg_flow.h` and `src/tcg_flow.c` add the pure `TcgFlowGuard`
  deadline engine. A player flow arms it with a wait kind, battler, stage and
  frame budget; `TcgFlowGuard_Update()` resets the counter on a changing state
  signature or while a live message/animation owner exists, and only counts
  frames where every owner is idle and static. The default player budget is
  `TCG_FLOW_PLAYER_RECOVER_FRAMES = 600` frames, with a 120-frame log threshold
  matching the opponent monitor.
- `src/battle_controller_player.c` adds `Task_TcgPlayerMonitor` and
  `TcgPlayerFlow_BeginWatch()/EndWatch()/SetStage()/Recover()`. The monitor
  covers Deck/Hand/Initial-hand/Summary fade callbacks, opening and normal hand
  completion callbacks, Retreat presentation, Power animation, Trainer card
  activation (before/after effect execution), attach-Energy-then-FIGHT,
  turn-start messages, action-menu waits and full-screen error waits.
- Interactive user-facing menus and selectors disarm the guard when they hand
  control to input, so an idle player in the main menu, HAND, field selection,
  summary or Deck storage is never treated as a stall. A live menu callback is
  recorded while open; when the callback changes for the return path, the
  guard enforces the configured return timeout.
- Recovery is centralized: it destroys player-owned flow tasks, clears the
  turn busy owner, releases the Retreat switch hold, resets messages and
  animations, clears pending field/Trainer/Power/selection state, restores the
  battle palettes and callback, and returns control to `PlayerHandleChooseAction`
  (or resets the opening Active phase to the intro machine). A Trainer card
  removed from hand is returned only when recovery happens before effect
  execution, so executed cards are never duplicated.
- `TcgTurn_End()` now clears `gTcgBattleState.busyOwner` along with the internal
  busy flag. `TcgOpponent_CancelPendingTasks()` also destroys the opponent
  monitor task so no supervisor survives a side boundary.

### 101.2 `PlayerHandleChooseAction` audit

- A stale `TCG_PHASE_CHOOSE_ACTIVE` with an already placed Active is normalized
  to `TCG_PHASE_BATTLE`; a live opening choice re-arms the hand fade instead of
  returning from the controller callback with no successor.
- A pending KO promotion always reprograms the selector or resolves the faint
  state deterministically when the selector cannot open, instead of spinning
  on the same engine action command.
- The inactive-side pass path and busy/message retry path always leave a valid
  controller programmed. A stuck `TcgTurn_IsBusy()` with no live task/message/
  animation owner is covered by the player watchdog.
- `PlayerOpenInitialActiveHand()` permits reopening the opening hand from a
  stale `CHOOSE_ACTIVE` phase while still refusing placement after an Active
  exists.

### 101.3 Bounded Digger and chained feedback

- `TcgResolveDigger()` is bounded by `TCG_FLOW_DIGGER_MAX_FLIPS = 6`. If no
  coin produces heads within the bound, the first flipper takes the 10 damage
  as a deterministic fallback, so the duel cannot freeze and at most six coin
  lines are produced before the result line.
- `TCG_MSG_QUEUE_SIZE` and `TCG_EFFECT_MSG_SIZE` are raised from 8 to 24. The
  sequential and deferred effect buffers now hold every line of an audited
  chained resolution (multi-coin roll + summary + Weakness/PlusPower + status
  rider + Bench damage + KO/result lines) without dropping the oldest feedback.
  Overflow/drop counters and pending-count accessors are exposed for tests;
  the message owner still has its bounded 300-frame watchdog so a lost printer
  can never block turn advance.

### 101.4 Automated ROM test runner and flow coverage

- `tools/run_tcg_tests.py` now builds the minimal headless test ELF when stale
  (with explicit TCG test sources and the MSYS toolchain environment), parses
  the ELF32 symbol table in Python, patches `gTestRunnerHeadless`,
  `gTestRunnerSkipIsFail`, `gTestRunnerN`, `gTestRunnerI` and
  `gTestRunnerArgv` on a per-test copy, and invokes
  `tools/mgba/mgba-rom-test.exe` directly. No manual ELF patching or hydra step
  is required.
- Default green ROM suites are `test/tcg/tcg_render_baseline.c` (5 pass),
  `test/tcg/tcg_invariants.c` (2 pass) and the new
  `test/tcg/tcg_flow.c` (13 pass). The H4.3/H4.4 effects baseline remains
  intentionally red and can be run explicitly with
  `--rom-test test/tcg/tcg_effects_baseline.c` (4 expected failures).
- `test/tcg/tcg_flow.c` covers rival-first intro handoff, player/rival turn
  alternation and busy clearing, turn end and energy cleanup, KO promotion,
  chained KO Final Beam promotion, Bench Out, Retreat switch and hold release,
  Energy attach, B-button cancel state, stuck fade recovery, stuck
  presentation task recovery, chained effect message retention and bounded
  Digger. Its battle-context fixture calls `FreeAllSpritePalettes()` just like
  `RenderBaseline_ResetBattleContext()` so repeated tests never exhaust the
  16 OBJ palette banks.
- The native host harness (`build/tcg_host_test/main.c`, ignored by git) adds
  deterministic flow-guard deadline/progress checks, rival-first/player/rival
  turn-contract checks and bounded Digger/deterministic fallback checks. It now
  runs 102 checks with 5 failures, all belonging to the intentionally open
  H4.3/H4.4 baseline.
- `tools/audit_tcg_flow_invariants.py` encodes the H4.2 watchdog, Digger bound,
  queue-headroom and flow-fixture palette guards while keeping the 19-script
  audit count unchanged.

### 101.5 Phase 2 validation

- `py -3 tools/run_tcg_audits.py`: **PASS** (19/19 scripts).
- `py -3 tools/run_tcg_tests.py`:
  - native host harness: 102 checks / 5 intentional H4.3/H4.4 baseline
    failures (still red as expected);
  - static audits: **PASS** (19/19);
  - ROM `tcg_render_baseline.c`: **PASS** (5/5);
  - ROM `tcg_invariants.c`: **PASS** (2/2);
  - ROM `tcg_flow.c`: **PASS** (13/13).
- `py -3 tools/run_tcg_tests.py --skip-native --skip-audits --rom-test
  test/tcg/tcg_effects_baseline.c`: 4 intentional H4.3/H4.4 failures intact.
- `make firered -j12`: **EXIT 0** (EWRAM 250,856 B / 256 KB, IWRAM 28,780 B /
  32 KB, ROM 15,602,392 B / 46.50%).
- `git diff --check`: **PASS**.

## 102. H4.3: Phase 3 Trainer conservation, selectors and state cleanup

### 102.1 Trainer card conservation on every exit

- Both `ExecuteTrainerCardEffect()` and `ExecuteOpponentTrainerCardEffect()`
  now resolve through a single finalizer (`player_trainer_done` /
  `opponent_trainer_done`). Every path that removes the acting card from hand
  reaches that finalizer; when `TcgTrainerRules_ShouldConsume(cardId, success)`
  is true the card is recorded in the acting side's discard pile, and when it
  is false the controller returns the card to hand (or discards it only if the
  hand is full). All 48 current Trainer rules use `CONSUME_ON_USE`, so a
  consumed card that fails its coin flip or target check (`Bill's Teleporter`
  tails, `Sleep!` tails, `Recycle` tails, missing targets, full hand/deck,
  etc.) now lands in discard instead of disappearing.
- Precondition rejection and cancellation before execution still return the
  card intact: `TcgTrainerCards_CancelPendingUse()` and
  `Tcg_ReturnPendingCardToHand()` restore the pending card, clear
  `pendingTrainerCard`, `pendingTrainerTarget`, `pendingTrainerSelections`,
  `pendingTrainerSelectionCount`, `pendingFieldCard`, `pendingFieldAction`
  and `TcgTurn_SetBusy()`. The player recovery path returns a pending card only
  when the flow failed before `TCG_FLOW_STAGE_RESOLVING`, so an executed card
  is never duplicated. Opponent task cancellation returns an unexecuted card
  if the turn boundary kills the task before state 2.
- `CARD_SCOOP_UP`, `CARD_SUPER_SCOOP_UP` and `CARD_MR_FUJI` now collect every
  card in the target's evolution stack (base plus under-cards) before moving
  it to hand or deck, and fail without touching the field if the destination
  cannot hold the entire stack. The opponent `Devolution Spray` no longer
  fabricates a pre-evolution card from the card database: it requires the real
  under-card in the field stack, matching the player path. `Pokemon Breeder`
  effects also guard the three-card stack depth. These close stack-card loss
  paths that the single-card fixtures would not catch.
- Rules/data fixes exposed by the deterministic suite:
  - `Poke Receiver`'s precondition now uses `RULE_FILTER_BASIC_NOT_SPECIAL`
    (excluding Mysterious Fossil and Clefairy Doll), matching its effect.
  - `Pokedex` now requires a non-empty deck before it is usable.
  - Dark evolution detection (`The Boss's Way`, deck filters and the opponent
    evolution draw) uses the authoritative card-ID table in
    `TcgTrainerRules_IsDarkEvolution()` instead of comparing raw name bytes;
    card names are charmap-encoded at runtime, so the old ASCII prefix check
    never matched on ROM builds.

### 102.2 Interactive Trainer selectors and cancellation

- `TcgBattleState` gains `pendingTrainerSelections[3]` and
  `pendingTrainerSelectionCount` (`TCG_TRAINER_MAX_SELECTIONS = 3`).
  `TcgTrainerCards_GetSelectionStageCount()`,
  `TcgTrainerCards_SelectionRequired()` and
  `TcgTrainerCards_BuildSelectionList()` define the deterministic choice lists
  for 15 search/recovery cards: `Item Finder`, `Computer Search`,
  `Pokemon Trader` (two stages: hand then deck), `Master Ball` (top seven),
  `Recycle`, `Pokemon Recall`, `Bill's PC`, `Moon Stone`, `The Boss's Way`,
  `Poke Receiver`, `Fossil Excavation`, `Revive`, `Max Revive`,
  `Pokemon Flute` and `Nightly Garbage Run` (up to three picks). Lists exclude
  already-picked occurrences by count, so duplicate card IDs work correctly.
- `Task_TcgTrainerActivate` state `6` is the player picker: `TcgMessage_Print`
  shows `Card x/y` plus `A:OK  B:CANCEL`; D-pad cycles the list, `A` records
  the choice and advances to the next stage (or to effect execution on the
  final stage), and `B` calls `TcgPlayer_CancelTrainerPicker()`, which resets
  the message/window, calls `TcgTrainerCards_CancelPendingUse()` (returning the
  card intact and clearing pending/busy/field state), disarms the flow watch
  and returns to the main menu. While a human is choosing, the player flow
  watchdog is disarmed so an idle picker is not treated as a stall.
- Player effects honor the selected card IDs for deck/discard/hand search and
  recovery (`TakeCardFromPlayerDeck`, `TakeCardFromPlayerDiscardToHand`,
  `TradePokemonCardWithDeck`, `PutChosenPlayerDiscardOnTopDeck`, and the
  `Nightly Garbage Run`/`Revive`/`Pokemon Flute` paths). The opponent remains
  deterministic first-legal while sharing the same conservation finalizer.
- `TcgTest_SetCoinOverride()` (compiled only under `TESTING`) forces heads or
  tails for ROM tests even when shuffles consume RNG. Its storage is
  zero-initialized in `.bss` because the test linker script does not map
  `.data` for `src/*.o`.

### 102.3 Deterministic Trainer tests

- New `test/tcg/tcg_trainers.c` covers all 48 Trainer rules for both player
  and rival, on both forced coin outcomes, with 20-card multiset conservation
  checks (`hand + deck + discard + field stacks`), acting-card discard
  placement, empty-precondition rejection, invalid target slots, pending
  selector cleanup and B-button cancellation for every card. It also checks
  the 15 selector cards' list building/stage counts, honors non-default chosen
  cards for Recycle/Master Ball/Computer Search/Pokemon Trader, and verifies
  evolved field stacks through Scoop Up, Super Scoop Up and Mr. Fuji (including
  full-hand refusal).
- `tools/run_tcg_tests.py` adds `test/tcg/tcg_trainers.c` to the default green
  ROM suite list; its comments and failure summary now identify only H4.4 as
  intentionally open until Phase 4.
- The host harness (`build/tcg_host_test/main.c`, ignored by git) adds
  selector-list/cancellation checks for the new API, reaching 122 checks with
  only the 3 intentional H4.4 baseline failures remaining.
  `test/tcg/tcg_effects_baseline.c`'s H4.3 conservation test now passes; the
  three H4.4 tests remain red as planned.

### 102.4 Phase 3 validation

- `py -3 tools/run_tcg_audits.py`: **PASS** (19/19 scripts, including all
  NR-01..NR-32 non-regression rows).
- `py -3 tools/run_tcg_tests.py --rebuild-rom`:
  - native host harness: 122 checks / 3 intentional H4.4 baseline failures;
  - static audits: **PASS** (19/19);
  - ROM `tcg_render_baseline.c`: **PASS** (5/5);
  - ROM `tcg_invariants.c`: **PASS** (2/2);
  - ROM `tcg_flow.c`: **PASS** (13/13);
  - ROM `tcg_trainers.c`: **PASS** (10/10).
- `py -3 tools/run_tcg_tests.py --skip-native --skip-audits --rom-test
  test/tcg/tcg_effects_baseline.c`: H4.3 baseline **PASS** (1/1); 3 H4.4
  failures intact for Phase 4.
- `make firered -j12`: compilation and link **EXIT 0** (EWRAM 250,904 B /
  256 KB, IWRAM 28,780 B / 32 KB, ROM 15,606,488 B / 46.51%). The standard
  target's final `objcopy` copy to `pokefirered.gba` reported `Invalid
  argument` because a running mGBA GUI held that file open; repeating the
  identical build with `FILE_NAME=pokefirered_verify` completed **EXIT 0** with
  the same object set, sizes and memory usage.
- `git diff --check`: **PASS**.

## 103. H4.4: Phase 4 catalog, Bench/switch attacks, Powers and reference parity

H4.4 closes the Phase 4 checklist: all 21 frozen Bench/switch attack families
and all 32 confirmed effect discrepancies use card-specific rule data, the
Pokémon Power and Trainer status discrepancies are resolved, the catalog and
animations follow the documented TCG 2 baseline, and the H4.4 baseline tests
are green.

### 103.1 Data-driven attack rules

- New `include/tcg_attack_rules.h` and `src/tcg_attack_rules.c` define
  `struct TcgAttackRule` and a 58-entry `sTcgAttackRules[]` table. It covers the
  21 Bench/switch families, the 32 discrepancy slots (Poison Vapor is shared
  between both lists) and 6 species-surrogate/Jigglypuff slots (`Gyarados`,
  `Jigglypuff`, `Hoothoot`, `Houndoom`, `Noctowl`, `Tyranitar`).
- Damage-phase kinds (`TCG_DMG_MULTI_COIN`, `…ALL_OR_NOTHING`,
  `…DAMAGE_COUNTERS`, `…POISON_BONUS`, `…MASS_EXPLOSION`, `…POLTERGEIST`)
  compute base/coin/scaled damage in `TcgAttackRules_ModifyDamage()` before
  Weakness, PlusPower and passive Power modifiers in
  `ApplyModifiersAfterDmgRoll()`.
- Post-phase kinds (`TCG_POST_SWITCH_OPP`, `…BENCH_ALL_OPP`, `…BENCH_ALL_OWN`,
  `…BLIZZARD`, `…BENCH_CHOOSE`, `…BENCH_RANDOM_EACH`, `…CHAIN_LIGHTNING`,
  `…DARK_STARMIE`, `…STATUS_DUAL`, `…SELF_DAMAGE`, `…SAND_VEIL`,
  `…ROCKET_TACKLE`, `…BARRIER`, `…DISCARD_FIRE`, `…ZAPDOS_THUNDERSTORM`,
  `…MOUNTAIN_BREAKER`, `…OMASTAR_GRIP`, `…MASS_EXPLOSION`) run through
  `TcgAttackRules_ApplyPost()` in `TcgMove_ApplyPostAnimationEffect()`.
  Post rules run before the legacy single-target `EFFECT_TCG_BENCH_SNIPER`
  fallback, and the Active defender being KOed no longer early-returns before
  switch/self-damage riders (Ram, Knock Back, etc.).
- `attackShield[MAX_BATTLERS_COUNT]` models all-damage/all-effect attack
  shields (`Sand Veil`, `Rocket Tackle`, `Barrier`) with the same next-turn
  expiry as Defender; `slotTypeOverride[][]` stores Shift's effective type.
- `TcgAttackRules_CanUse()` enforces Barrier's Psychic Energy and Flames of
  Rage's 2 Fire Energy discard preconditions through `TcgMove_CanUse()`.
- `test/tcg/bench_attack_allowlist.json` is version 2 with **0 pending
  entries**. `tools/audit_tcg_effect_parity.py` now requires the empty
  allowlist, all 21 slots to use `EFFECT_TCG_RULE_POST`, and zero unresolved
  multi-target/switch attacks on `EFFECT_TCG_BENCH_SNIPER`.
- `test/tcg/reference_crosscheck_baseline.json` is version 2:
  `confirmed_effect_discrepancies` became `resolved_effect_discrepancies`
  (all 32 rows kept with their `resolved_effect`), plus updated effect-slot
  counts, `variant_policy` and `bench_attack_allowlist` metadata.
- Card data and move rows were patched directly in `src/data/tcg_cards.h` and
  `src/data/moves_info.h`; `tools/generate_tcg_data.py` was left at HEAD
  because regeneration produced unrelated description/deck-name churn. The
  catalog test and baseline audit verify the edited data directly.

### 103.2 Pokémon Powers and status Trainers

- **Go Underground:** removed the Bench guard from `TcgPowerDamageSlot()`;
  attack resolution and Bench targeting still respect Go Underground, while
  Power damage and damage-counter movement reach Benched Diglett/Dugtrio.
- **Active Power status rule:** active/field Power queries now fail while the
  owning Active is Asleep, Paralyzed or Confused; `Thick Skinned` respects Goop
  Gas Attack/Toxic Gas.
- **Manual/UI Powers:** `Shift` (field selector + opponent non-Colorless
  fallback, effective type tracking), `Peek` (minimal hidden-card viewer;
  top deck / foe hand / foe deck), and `Trickery` (cycles the top deck card
  instead of healing) are manually activatable. `Peal of Thunder` targets any
  other living Pokémon in play; `Final Beam` scales 20 damage per attached
  Water Energy (capped at 255).
- **Interactive Power picker:** `pendingPowerSelections[3]` and
  `pendingPowerSelectionCount` plus `TcgPower_SelectionRequired()`,
  `TcgPower_GetSelectionStageCount()`, `TcgPower_BuildSelectionList()` and
  `TcgPower_CancelPendingUse()` back a picker in
  `Task_TcgPlayerPowerAnimation` state 3 for `Matter Exchange` (1 stage),
  `Reel In` (up to 3 stages) and `Special Delivery` (1 stage). It reuses the
  Trainer message-list UI (`Card x/y`, `A:OK  B:CANCEL`, D-pad cycle, `B`
  cancels and clears pending state); AI/empty selections keep deterministic
  fallbacks. `TcgReturnSlotToHand()` returns the full evolution stack with
  hand-capacity checks and transfers the type override.
- **Passive Powers:** `Dark Wave` and `Darkness Veil` roll 0/10/20
  bonus/reduction (10 deterministic for AI); `Dampening Shield` and
  `Green Shield` use field-wide Power queries and effective types.
- **Power animations:** fixed the player Power animation path, which was
  passing the already-mapped animation id through `TcgPowerAnimation()` a
  second time; the table now yields its intended animation (with
  `B_ANIM_STATS_CHANGE` only for Frenzy 31).
- **Trainers:** `Sleep!` and `Imakuni?` effects and `CanUse` preconditions call
  `TcgSideCanReceiveStatus()`; `TcgStatus_Set()`/`TcgStatus_SetConfusion()`
  refuse immune targets (Thick Skinned, Aurora Veil, etc.).

### 103.3 Catalog and animation remaps

- `MoltresLv37` (80 HP, retreat 1, Dry Up + Fire Wing, no Power),
  `MagnemiteLv15` (Magnet + Superconductivity) and `MeowthLv14` (Scratch 10 +
  Clear Profit) follow TCG 2; the TCG 1-style Moltres layout remains available
  as `MoltresLv40` (Firegiver + Dive Bomb).
- Animation remaps: Sonicboom cards -> `MOVE_TEARFUL_LOOK`
  (`gBattleAnimMove_TearfulLook`), Double Kick cards -> `MOVE_THUNDEROUS_KICK`
  (`gBattleAnimMove_LowSweep`), Sharp Sickle -> the repurposed `MOVE_MEMENTO`
  row with `gBattleAnimMove_TearfulLook`, Dark Machamp Fling ->
  `MOVE_NIGHT_SLASH`, while Teleport and Mega Punch keep their matching native
  scripts.
- Justified exceptions are recorded in `docs/tcg_phase4_checklist.md`
  section 5: TCG 2 default with no runtime TCG 1 switch, 12 preserved UI
  names, Firegiver attaching 1 Fire Energy in the Energy-less 20-card deck
  model, Trickery cycling the top deck card because Prizes are abstract
  points, and Peek as a minimal message viewer.

### 103.4 Deterministic tests

- `test/tcg/tcg_effects_attacks.c` (6 tests): rule indexing, 21 Bench/switch
  families (forced switch, all-Bench, own-Bench, chosen/random Bench, Blizzard,
  Chain Lightning, Spinning Shower, Bone Headbutt, Zapdos Thunderstorm),
  coin/scaling/poison/board-count damage, dual-status/shield/self-damage
  riders, and Omastar/Rhydon/Poltergeist/Mountain Breaker.
- `test/tcg/tcg_powers.c` (5 tests): 60-id classification (26 manual, 8
  on-play, 26 passive) and animation ids; Shift, Peek, Trickery, Matter
  Exchange, Reel In and Special Delivery; manual utility Powers; on-play
  Powers; passive queries for Go Underground, Aurora Veil, Thick Skinned,
  Goop Gas, Energy Burn and active status blocking.
- `test/tcg/tcg_catalog.c` (6 tests): 463 cards (431 base + 32 surrogates),
  48 Trainers, 60 Power ids, TCG 2 data differences, all 21 Bench and 32
  discrepancy rule rows, v2 effect-slot counts and animation remaps.
- `test/tcg/tcg_effects_baseline.c`: all four H4.3/H4.4 baselines are green
  (message tasks are reset at the end of the immunity/Power baseline tests).
- `test/tcg/tcg_flow.c`: the chained-KO Final Beam fixture now attaches one
  Water Energy, matching the corrected per-Water-Energy scaling.
- Host harness (`build/tcg_host_test/main.c`, ignored by git) now compiles
  `src/tcg_attack_rules.c` with section GC and covers the 58-entry rule table,
  Bench/switch metadata, preconditions, damage scaling, the catalog/Power
  source invariants and the 21/32 slot counts: **542 checks, 0 failures**.
- `tools/run_tcg_tests.py` adds the three new ROM suites plus the H4.4
  baseline to the default list, compiles `tcg_attack_rules.c` into the native
  harness, and no longer describes H4.4 as intentionally failing.

### 103.5 Phase 4 validation

- `py -3 tools/run_tcg_tests.py`: **EXIT 0**
  - native host harness: **542 checks, 0 failures**;
  - static audits and deck validation: **PASS (19/19)**, including NR-01..NR-32
    and `Powers: 60 catalog ids | 26 manual | 8 on-play | 26 passive | 0 UI-dependent`;
  - ROM `tcg_render_baseline.c`: **PASS (5/5)**;
  - ROM `tcg_invariants.c`: **PASS (2/2)**;
  - ROM `tcg_flow.c`: **PASS (13/13)**;
  - ROM `tcg_trainers.c`: **PASS (10/10)**;
  - ROM `tcg_effects_baseline.c`: **PASS (4/4)**;
  - ROM `tcg_effects_attacks.c`: **PASS (6/6)**;
  - ROM `tcg_powers.c`: **PASS (5/5)**;
  - ROM `tcg_catalog.c`: **PASS (6/6)**.
- `make firered -j12 FILE_NAME=pokefirered_verify`: **EXIT 0**
  (EWRAM 250,968 B / 256 KB, IWRAM 28,784 B / 32 KB, ROM 15,614,936 B /
  46.54%).
- `git diff --check`: **PASS**.

## 104. H4.5: legacy cleanup and limited-card redesigns

H4.5 removed the remaining legacy approximation layer and gave every limited
Power, Trainer and attack an original, documented effect.

### 104.1 Dead-code and legacy-effect cleanup

- Removed the retired TCG effect enums and handlers:
  `EFFECT_TCG_SHIELD_NEXT_TURN`, `EFFECT_TCG_DRAW_CARD`,
  `EFFECT_TCG_SWITCH_OPPONENT`/`EFFECT_TCG_FORCE_SWITCH`,
  `EFFECT_TCG_INFLICT_BURN`, `EFFECT_TCG_PLUS_20_NEXT_TURN`,
  `EFFECT_TCG_COIN_OR_NOTHING`, `EFFECT_TCG_DISCARD_ALL_ENERGY`,
  `EFFECT_TCG_SCALING_BENCH` and `EFFECT_TCG_SCALING_DAMAGE_TARGET`.
- Removed the dead `Default utility Pokemon Power` fallback from
  `ExecutePokemonPowerInternal()`, the dead continuous Energy Burn case from
  the same switch, the unused `TcgReorderPriority()` helper, and the unused
  `canSelectTarget` local in `BattleControllerPlayer_HandleInputChooseMove()`.
- Replaced the obsolete `ReorderTopDeckCards()` Pokedex helper with
  `TakeTopBasicToHand()` and removed the old `PutChosenPlayerDiscardOnTopDeck`
  use for Pokemon Retransfer (kept only for Recycle).
- Updated the tertiary tool references from the retired enum names to
  `EFFECT_TCG_RULE_POST`; production `make firered -j12` emits no TCG code
  warnings (only the linker RWX-segment warning).
- `battle_move_resolution.c` now decides Bench-only animation skipping solely
  through `TcgAttackRules_IsBenchOnly()`, and the Bench selector is shared by
  `EFFECT_TCG_BENCH_SNIPER` (Spark/Dark Mind) and rule
  `TCG_POST_BENCH_CHOOSE` attacks.

### 104.2 Original H4.5 redesigns

| Category | Card / Power | H4.5 effect |
|:--|:--|:--|
| Power 16 | `Firegiver` | On play, flip a coin: heads Burns the foe Active; always attaches 1 Fire Energy to Moltres. |
| Power 50 | `Trickery` | Reveal top 2 cards: take a Trainer to hand and put the other revealed card on the bottom; no Trainer leaves the deck unchanged. |
| Power 30 | `Peek` | Reveal the top deck card: put a Basic onto the Bench if there is room, otherwise send it to the bottom. |
| Power 36 | `Matter Exchange` | Discard 1 chosen hand card: draw 2 if it was a Pokemon card, otherwise draw 1. |
| Power 58 | `Special Delivery` | Put 1 chosen hand card on top of the deck, then draw 2. |
| Power 21 | `Clairvoyance` | Passive: at turn start, draw 1 extra card when the opponent holds 5+ cards in hand. |
| Trainer 394 | `Challenge!` | Discard 1 Energy from the foe Active; if it has none, draw 2. |
| Trainer 430 | `Team Rocket!` | Draw 1 card per living Dark Pokemon you have in play (minimum 1, maximum 4). |
| Trainer 414 | `Pokedex` | Look at the top 4 cards; take the first Basic into hand and put the remaining revealed cards on the bottom. |
| Trainer 413 | `Pokemon Retransfer` | Shuffle the chosen Evolution from discard into the deck, then draw 1. |

The 137 migrated attack slots (125 base + 12 surrogate slots) no longer use
the generic shield/draw/bench approximations. They are stored in
`TcgAttackRule` with the new
`TCG_POST_GUARD`, `NEXT_BOOST`, `SWITCH_SELF`, `ATTACK_LOCK`, `TRAINER_LOCK`,
`HALVE_NEXT`, `DESTINY_BOND`, `MIX_UP`, `HAND_RESET`,
`DISCARD_RANDOM_FOE_HAND`, `REORDER_TOP`, `SKIP_DRAW`, `RETURN_SELF`,
`CHANGE_TYPE_FOE`, `CHANGE_TYPE_RESIST`, `TEXTURE_MAGIC`, `WILDFIRE`,
`DISCARD_FOE_ENERGY`, `SHORT_CIRCUIT`, `ATTACH_ENERGY`,
`ENERGY_DISCARD_DRAW`, `SNIPE_RANDOM`, `DAMAGE_ACTIVE`, `COPY_FOE_ATTACK`,
`MYSTERY_ATTACK`, `FILL_BENCH_BASIC`, `SEARCH_DECK`, `DRAW`,
`CLEAR_PROFIT`, `BONE_TOSS`, `FLAME_PILLAR`, `ENERGY_BOMB`,
`RETURN_FOE_ACTIVE`, `EAT`, `ROCK_BLAST`, `DEVOLVE_FOE` and the new damage
kinds `TCG_DMG_HALF_HP`/`TCG_DMG_OWN_DAMAGE`, with matching card text.
Only Pikachu `Spark` and Gengar/Hypno `Dark Mind` retain the interactive
single-target `EFFECT_TCG_BENCH_SNIPER` path (3 card slots).

The reference cross-check baseline moved to **version 3** with the new
`catalog_effect_slot_counts`
(`EFFECT_HIT` 153, `EFFECT_TCG_BENCH_SNIPER` 3, `EFFECT_TCG_RULE_DAMAGE` 19,
`EFFECT_TCG_RULE_POST` 160, all other families unchanged, 644 slots total).

### 104.3 Tests and validation

- `test/tcg/tcg_effects_attacks.c` adds an H4.5 test covering guards, next
  attack boosts, Tail Wag attack lock, self/forced switch, Fling, Call for
  Family search, Headache trainer lock, Super Fang half-HP, Withdraw, Salt
  Water and Afternoon Nap: **7 tests**.
- `test/tcg/tcg_powers.c` now covers the redesigned Peek, Trickery, Matter
  Exchange, Special Delivery, Firegiver and Clairvoyance: **5 tests**.
- `test/tcg/tcg_trainers.c` adds an H4.5 test for Challenge!, Team Rocket!,
  Pokedex and Pokemon Retransfer: **11 tests**.
- `test/tcg/tcg_catalog.c` asserts 195 rule rows / 179 base rule slots and the
  v3 effect counts; the host harness now reports **957 checks, 0 failures**.
- `py -3 tools/run_tcg_tests.py` passed **EXIT 0** (19 audits before the H4.6
  invariant script, host 957/0, 8 ROM suites / 53 tests) and
  `make firered -j12` completed **EXIT 0** with EWRAM 250,988 B, IWRAM
  28,784 B, ROM 15,624,856 B.

## 105. H4.6: final documentation, invariant audit and project closure

### 105.1 Documentation synchronization

- `docs/tcg.md` section 4.5 now describes the 60-Power classification, field
  target selectors, the interactive Power picker, the H4.5 Power redesigns and
  Go Underground/Energy Burn/Final Beam contracts.
- `docs/tcg.md` section 7.1 lists the H4.5 Trainer redesigns and remaining
  approximations; section 7.3 records the full content audit, the 137 migrated
  attack slots, legacy cleanup and design exceptions; sections 2, 3.3, 4.4,
  4.6, 6.5, 6.6, 8, 9, 13.3 and 13.5 describe the current architecture,
  palette ownership, animations, test layers, watchdog and conservation
  invariants.
- `docs/tcg_phase4_checklist.md` remains the H4.4 reference-parity record;
  `docs/tcg_overhaul.md` sections 103-105 close the H4.1-H4.5 implementation
  log.

### 105.2 Final invariant audit

- New `tools/audit_tcg_h4_invariants.py` checks:
  - exact 1:1 coverage between the 195 `TcgAttackRule` rows and the 195 catalog
    `EFFECT_TCG_RULE_*` slots, unique rows, and implemented damage/post phases;
  - retired generic TCG effects absent from enum/catalog/moves and
    `EFFECT_TCG_BENCH_SNIPER` restricted to Spark/Dark Mind;
  - one shared 15-color item palette, fail-closed mon/bench palette handling and
    the reload of OBJ palettes in the flow fixture;
  - the `TcgFlowGuard` watchdog contract, player controller wiring and
    deterministic ROM/host tests;
  - evolution-stack/card conservation and selector/bench-target wiring;
  - H4.5 redesigned descriptions and removal of the dead default Power helper.
- `tools/run_tcg_audits.py` now runs **20 scripts** (19 previous audits plus
  `audit_tcg_h4_invariants.py`).

### 105.3 Final test tool index

| Tool / file | Role |
|:--|:--|
| `tools/run_tcg_tests.py` | Unified entry point: native host build/run, all audits, test ELF build and every ROM suite through mGBA. Supports `--skip-native`, `--skip-audits`, `--skip-rom`, `--rebuild-rom`, `--rom <elf>`, `--rom-test <source>` (repeatable). |
| `tools/run_tcg_audits.py` | Runs all 20 `audit_*.py` scripts plus `validate_all_decks.py`. |
| `tools/audit_tcg_h4_invariants.py` | H4.1-H4.5 attack-rule, palette, watchdog, conservation and cleanup invariants. |
| `tools/audit_tcg_reference_baseline.py` | Verifies both reference decompilations against baseline v3 and the 32 resolved discrepancy rows. |
| `tools/audit_tcg_effect_parity.py` | Verifies the 21 resolved Bench/switch families and the empty v2 allowlist. |
| `tools/audit_tcg_effect_phase.py` | Verifies every TCG effect's damage-roll/post-animation phase and Bench selector wiring. |
| `tools/audit_tcg_powers.py` | Verifies the 60-Power classification (26 manual / 8 on-play / 26 passive) and implementations. |
| `tools/audit_tcg_data.py`, `tools/validate_all_decks.py`, `tools/audit_tcg_card_text.py` | Catalog/move/surrogate/trainer-deck data, 871 deck validation and FireRed text-width budgets. |
| `test/tcg/tcg_render_baseline.c` | 5 tests: palettes, render priorities, Active/Bench restore. |
| `test/tcg/tcg_invariants.c` | 2 tests: message owners, Bench visibility. |
| `test/tcg/tcg_flow.c` | 13 tests: flow/watchdog recovery, Digger bound, faint/promotion/final-beam flow. |
| `test/tcg/tcg_trainers.c` | 11 tests: 48 Trainers both sides/coins with 20-card conservation, selectors, cancel, evolved stacks, H4.5 redesigns. |
| `test/tcg/tcg_effects_baseline.c` | 4 tests: H4.3 Trainer conservation and H4.4 Go Underground/status-immunity baselines. |
| `test/tcg/tcg_effects_attacks.c` | 7 tests: 21 Bench/switch families, 32 discrepancies, scaling, status/shield/self-damage and H4.5 rule redesigns. |
| `test/tcg/tcg_powers.c` | 5 tests: 60 Power ids, animation mapping, H4.4/H4.5 Power redesigns and passive queries. |
| `test/tcg/tcg_catalog.c` | 6 tests: 463 cards, 48 Trainers, 60 Power ids, TCG 2 data differences, rule coverage, v3 slot counts and animation remaps. |
| `build/tcg_host_test/main.c` | Ignored native harness: 957 checks, 0 failures. |

### 105.4 H4 series closure and final validation

- H4.0 (Phase 0 baseline), H4.1 (render/palette closure), H4.2 (flow watchdog
  and bounded actions), H4.3 (Trainer conservation and selectors), H4.4
  (reference parity, data-driven attacks, Power/Trainer status fixes), H4.5
  (legacy cleanup and limited-card redesigns) and H4.6 (documentation,
  invariant audit and clean closure) are complete.
- `py -3 tools/run_tcg_tests.py`: **EXIT 0**
  - native host harness: **957 checks, 0 failures**;
  - static audits and deck validation: **PASS (20/20)**;
  - ROM suites: `render` 5/5, `invariants` 2/2, `flow` 13/13, `trainers`
    11/11, `effects_baseline` 4/4, `effects_attacks` 7/7, `powers` 5/5,
    `catalog` 6/6 (53/53 total).
- Final clean production build `make firered -j12` (`TCG_DEBUG_LOGS=0`):
  **EXIT 0**; EWRAM **250,988 B / 256 KB**, IWRAM **28,784 B / 32 KB**, ROM
  **15,624,856 B / 32 MB**.
- `git diff --check`: **PASS**.
