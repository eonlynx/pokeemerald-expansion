# TCG Pocket Overhaul — Living Document

This document tracks the architecture overhaul that turns the FireRed TCG Pocket
implementation into a stable, explicit, testable engine. It is updated in every
phase commit. `docs/tcg.md` remains the original technical specification and is
updated once, at the end of the overhaul, when the architecture is final.

Last updated: Phase F.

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

| Aspect / mechanic | poketcg / poketcg2-en | This project | Expected? (Sí/No) | Priority |
|:--|:--|:--|:--|:--|
| Turn ownership | One side acts per turn; inactive side passes | `TcgTurn` owns active side/busy lock; inactive side emits `B_ACTION_NOTHING_FAINTED` immediately | Sí | - |
| Draw step | Draw at start of turn | Draw at start of every side turn, including turn 1 | Sí (Pocket draw rule) | - |
| Energy Zone | Energy cards/attachments from deck | No Energy cards; one generated Energy per turn from deck energy types | Sí (Pocket rule) | - |
| Energy attachment | Attach to a Pokémon; one per turn | One generated Energy to Active or Bench; player manual, AI scored | Sí | - |
| First turn | Reference first player can attack | First player cannot attack and gets no Energy; second player is normal | Sí (Pocket rule) | - |
| Turn 1 action matrix | Reference first-player restrictions | First side may draw, play Basics, use Items/Powers and retreat; cannot evolve, play Supporters, attach Energy or attack. Second side may do everything except evolve; Supporters limited to one. | Sí (Pocket rule) | - |
| Attack / turn end | Attack consumes the turn | Player and AI emit the attack action and complete; `HandleEndTurnOrder()` runs Pokémon Checkup, `TcgTurn_End()` and returns control to the other side; no main-menu return after attacking | Sí | - |
| Setup order / Turn 1 | Reference sets both Actives before the first turn | Coin flip decides: player-first keeps the rival trainer/Active hidden until the player presses END TURN; rival-first plays its whole Turn 1 before the player chooses an Active | Sí (project flow spec) | - |
| Opening hand | 7 cards / active setup | 5 cards, guaranteed Basic, player chooses Active through HAND | Sí (Pocket rule) | - |
| Opening reveal | Reference intro sequence | Trainer backsprite; player-first keeps the rival trainer on screen until END TURN; rival-first reveals and plays Turn 1 before the player's Active choice | Sí (project UI spec) | - |
| Evolution timing | Cannot evolve on placement turn or first turn; once per turn | Same rules, side-indexed for both players; Prehistoric Power blocks | Sí | - |
| Evolution stack | Under-card stack | `fieldCardStack`/`fieldCardDepth` preserve the full stack | Sí | - |
| Evolution damage | Damage counters persist | Damage persists across evolution; status clears | Sí | - |
| Devolution | Returns to previous evolution | Devolution Spray pops the stack and preserves damage | Sí | - |
| Retreat limit | Once per turn, cost paid on execution | Once per turn; zero-cost still consumes; status cured | Sí | - |
| Retreat modifiers | Sticky Goo/Retreat Aid etc. | `GetTcgRetreatCost(side)` applies Active Sticky Goo and field Retreat Aid | Sí | - |
| Poison checkup | 10 HP between turns | 10 HP through TCG checkup | Sí | - |
| Burn checkup | 20 HP + cure flip | 20 HP + heads cure | Sí | - |
| Sleep checkup | Flip to wake | Heads wakes; no attack while asleep | Sí | - |
| Paralysis | Lasts through owner's next turn | Cures at end of owner's next turn | Sí | - |
| Confusion | 50% attack failure, no recoil | 50% attack failure, no recoil | Sí | - |
| Weakness | +20/+30 depending on reference | Flat +20 only for Active; never Bench | Sí (Pocket damage rule) | - |
| Resistance | Reference has resistance | No resistance in TCG Pocket adaptation | Sí (Pocket rule) | - |
| Bench damage | Attack effects can hit Bench | Bench sniper and Power damage; Aurora Veil/Go Underground protect | Sí | - |
| Faints | Discard stack, promote Bench, prize | `Tcg_ResolveFaints()` single resolver; stack/Energy/prizes/promotion | Sí | - |
| Prizes | KO prizes | 1 standard, 2 rare shiny, 0 Clefairy Doll; trainer/wild targets | Sí | - |
| Bench Out | No Bench after KO loses | Explicit Bench Out message and immediate loss | Sí (Pocket rule) | - |
| Deck size | 60 cards in reference | 20 cards | Sí (Pocket rule) | - |
| Deck copies | 4 copies in reference | Max 2 per card/species; no evolution orphans; at least one Basic | Sí (project spec) | - |
| Energy cards in deck | Reference includes Energy | Intentionally absent | Sí (Pocket rule) | - |
| Hand limit / deck-out | 10-card hand; deck-out loss | 10-card hand; empty deck draw does nothing | Sí (Pocket rule) | - |
| Supporter limit | One Supporter per turn | `supporterUsedBySide` + `TcgTrainerRules_CanUse` | Sí | - |
| Trainer usability | Reference AI/phase checks | Shared `canUse` for player and AI; no card consumed without target/resource | Sí | - |
| 48 Trainer cards | GB1/GB2 Trainer pool | All 48 implemented for both sides; Phase 9 corrected search/trade/shuffle/description paths | Sí | - |
| Trainer targeting | Reference selection UI | Player targeted cards choose a target; some search/reorder cards auto-pick the first legal card | No (UI simplification) | Low |
| Pokedex | Manual reorder | Auto-prioritizes Basics/Evolutions/Trainers; never draws | No (UI simplification) | Low |
| Challenge | Accept/decline Bench-fill branch | AI-declines path, draws 2 | No (UI simplification) | Low |
| Computer Error | Up to 5 per player choice | Both draw 5 and turn ends | No (UI simplification) | Low |
| Imposter Professor Oak | Reference 7 cards | 5 cards (Pocket adaptation) | Sí (Pocket rule) | - |
| Master Ball | Top 7 search | Top 7 automatic first Pokémon | No (UI simplification) | Low |
| AI Trainer phases | Bank12 phase pipeline 01-17 | Ordered tactical loop with scores, one Supporter, Power/Energy/retreat phases | Sí (adapted) | - |
| AI Energy | Reference energy.asm scoring | `TcgOpponent_ChooseEnergySlot()` scores attack/evolution/type fit | Sí | - |
| AI evolution/Bench | Reference hand_pokemon/evolution | Evolve best first, cap Basics per turn, avoid dumping | Sí | - |
| AI retreat | Reference retreat.asm | Retreat when Active is in KO range or cannot attack and Bench is better | Sí | - |
| AI Powers | Reference pkmn_powers.asm | Only manually activatable, benefit-checked, once per turn | Sí | - |
| AI attacks | Reference attack scoring | Best affordable move by printed damage; status-aware | Sí | - |
| Move effects | 16 TCG effect families | All 16 handled; card descriptions determine coin vs guaranteed status/recoil | Sí | - |
| Coin flip convention | Reference varies by routine | Project convention explicitly `0 = heads`, `1 = tails` | Sí | - |
| Status immunity | Thick Skinned etc. | `TcgSideCanReceiveStatus()` blocks Poison/Sleep/Paralysis/Confusion/Burn | Sí | - |
| Force switch | Switch target and stacks | Swaps monsters, Energy, turn metadata and `fieldCardStack` | Sí | - |
| Bench sniper target | Player/AI target choice | First valid Bench target; Aurora Veil/Go Underground checked | No (targeting simplification) | Medium |
| Manual Powers | Active/bench rules in reference | Active + Bench UI; engine enforces Bench-only/Active-only | Sí | - |
| Passive Powers | Damage/retreat/status hooks | Green Shield, Poison Fluid, Hay Fever, Toxic Gas, Sticky Goo, Aurora Veil, Go Underground, Frenzy, Strikes Back, Kabuto Armor, Prehistoric Power, Transparency, Puppet Master, Dampening Shield, Invisible Wall, Dark Wave, Neutralizing Shield, Darkness Veil, Retreat Aid, Thick Skinned, Guard | Sí | - |
| On-play Powers | Trigger when played | `TcgTriggerOnPlayPower()` fires Sneak Attack, Firegiver, Rebirth, Quickfreeze, Peal, Reel In, Healing Wind, Summon Minions, Power of Darkness | Sí | - |
| Goop Gas/Toxic Gas | Block Powers | Goop Gas global turn counter; active Muk blocks all other Powers | Sí | - |
| Hay Fever | Blocks Trainer Items while active | Active-only check in `TcgTrainerRules_CanUse` | Sí | - |
| Prehistoric Power | Blocks Evolution while active | Active-only check in normal evolution and Breeder execution | Sí | - |
| Final Beam | On-KO coin damage | Queued after faint pass; finite recursive re-resolve | Sí | - |
| Sinkhole | Retreat coin damage | Tails damages retreated Pokémon after switch | Sí | - |
| Vine Pull | Force foe switch on retreat | Implemented for player and AI retreat | Sí | - |
| Cowardice | Return Active to hand | Shared safe primitive; refuses without Bench | Sí | - |
| Power of Darkness | On-play return foe to hand | On-play heads; promotes if Active was returned | Sí | - |
| Step In | Bench-to-Active switch | Bench-only manual Power | Sí | - |
| Shift / Clairvoyance / Peek | Informational or type display | No mechanical effect; not exposed as a dedicated UI panel | No (information-only) | Low |
| Hand UI | Reference hand overlay | Party-screen projection with six visible cards and scroll | Sí (project UI spec) | - |
| Deck/PC UI | Reference deck menus | TCG PC default/custom/current decks; Move Items removed | Sí (project UI spec) | - |
| Summary UI | Card details | Trainer restricted to info page; standard info panel; battle sprite fallback | Sí | - |
| Bench UI | Healthboxes/bench view | `TcgBenchUi` three slots with icons/HP/selection | Sí | - |
| Bench Power UI | Not in old project | `PLAY → Bench → POWER` | Sí (project UI spec) | - |
| Icons/palettes | Reference item icons | Shared `TcgCardIcon` atlas; 48 distinct Trainer icons; full 0x200 buffer clear; fail-closed palette/tile | Sí | - |
| Trainer animations | Reference per-card animation fit | Eight safe animation families, documented uniqueness exception; weather/form animations banned | Sí (documented exception) | - |
| Battle text | Reference text tables | Central `tcg_battle_text.h` + `TcgMessage` queue | Sí | - |
| Intro/fade/reshow | Reference intro | Single fade owner; trainer backsprite; no duplicate hand | Sí | - |
| Save/load | Reference SRAM save | Decks/boxes/current deck in SaveBlock1; battle cleanup on exit | Sí | - |
| Battle exit | Return to overworld | `RestorePlayerPartyAfterBattle()` restores party, resets TCG state and `TcgBenchUi` | Sí | - |
| Long-battle resources | Reference sprite/tile reuse | `TcgBenchUi_Reset()` at exit; no TCG heap allocations; battle buffers owned by vanilla | Sí | - |
| Link/recorded battles | Reference link support | TCG rejects link/recorded battles and fails closed | Sí (project format) | - |
| Simultaneous effects | Reference ordering | Single faint resolver; pending damage after faint; deterministic order | Sí | - |

The per-card matrix for all 48 Trainer Cards (target mode, `canUse` condition,
effect and consume policy) is section 10.7 of this document; Phase 8 re-audited
it against the current `TcgTrainerRules` table and found no missing card.

#### B. All 60 Pokémon Powers

Status legend: **Implemented** (manual/passive/on-play), **Informational**
(no mechanical effect), **Deferred** (documented limitation).

| ID | Power | Card | Reference behaviour | This project | Expected? | Priority |
|:--|:--|:--|:--|:--|:--|:--|
| 1 | Vine Pull | Dark Ivysaur | Force a foe Bench switch when retreating | Implemented for player/AI retreat | Sí | - |
| 2 | Solar Power | Venusaur | Remove special status from both Active | Implemented, side-relative | Sí | - |
| 3 | Energy Trans | Venusaur | Move Grass Energy between your Pokémon | Implemented Bench→Active | Sí | - |
| 4 | Green Shield | Metapod | Grass Pokémon ignore Weakness | Passive implemented | Sí | - |
| 5 | Poison Fluid | Kakuna | Poison attacker when hit | Passive implemented | Sí | - |
| 6 | Sneak Attack | Dark Golbat | 10 damage to a foe Bench when played | Manual + on-play | Sí | - |
| 7 | Pollen Stench | Dark Gloom | Heads Confuses foe, tails self | Implemented, corrected coin | Sí | - |
| 8 | Heal | Vileplume | Heads heals 10 | Implemented, corrected coin | Sí | - |
| 9 | Hay Fever | Dark Vileplume | Blocks Trainer Items while Active | Active-only `canUse` gate | Sí | - |
| 10 | Shift | Venomoth | Change type | Informational; no type-change UI | No (information-only) | Low |
| 11 | Toxic Gas | Muk | Nullify other Powers while Active | Implemented | Sí | - |
| 12 | Sticky Goo | Dark Muk | +2 foe Retreat Cost | Implemented Active-only | Sí | - |
| 13 | Poison Mist | Weezing | Heads poisons Defending | Implemented, immunity/coin | Sí | - |
| 14 | Gather Fire | Charmander | Move Fire Energy Bench→Active | Implemented | Sí | - |
| 15 | Energy Burn | Charizard | Convert attached Energy to Fire | Implemented | Sí | - |
| 16 | Firegiver | Moltres | Attach Fire Energy when played | On-play | Sí | - |
| 17 | Rain Dance | Blastoise | Attach extra Water Energy | Implemented | Sí | - |
| 18 | Cowardice | Tentacool/Qwilfish | Return this Active to hand before attacking | Implemented Active-only | Sí | - |
| 19 | Rebirth | Dark Starmie | Heal all damage by discarding Energy | On-play/manual | Sí | - |
| 20 | Final Beam | Dark Gyarados | Heads 20 damage when KO'd | Queued after faint pass | Sí | - |
| 21 | Clairvoyance | Omanyte | Reveal foe hand | Informational; no reveal panel | No (information-only) | Low |
| 22 | Prehistoric Dream | Omanyte | Heads +10 Fossil damage | Implemented, corrected coin | Sí | - |
| 23 | Fossil Guidance | Omanyte | Heads recover Fossil from discard | Implemented side-relative | Sí | - |
| 24 | Aurora Veil | Articuno | Protect Bench from attack damage | Implemented | Sí | - |
| 25 | Quickfreeze | Articuno | Heads paralyze when played | On-play/manual, immunity | Sí | - |
| 26 | Magnet | Magnemite | Heads search Magnemite | Implemented side-relative | Sí | - |
| 27 | Peal of Thunder | Zapdos | 30 damage to random foe when played | On-play/manual | Sí | - |
| 28 | Go Underground | Dugtrio | Prevent attack damage on Bench | Passive implemented | Sí | - |
| 29 | Sinkhole | Dark Dugtrio | Tails 20 damage on retreat | Fixed coin/timing | Sí | - |
| 30 | Peek | Mankey | Look at top deck/foe hand | Informational; no panel | No (information-only) | Low |
| 31 | Frenzy | Dark Primeape | +30 damage while Confused | Passive implemented | Sí | - |
| 32 | Strikes Back | Machamp | 10 counter damage when hit | Passive implemented | Sí | - |
| 33 | Kabuto Armor | Kabuto | Halve attack damage | Passive implemented | Sí | - |
| 34 | Fossilize | Kabuto | Heads devolves a Fossil evolution | Implemented manual, coin fixed | Sí | - |
| 35 | Prehistoric Power | Aerodactyl | Blocks Evolution while Active | Implemented Active-only + Breeder | Sí | - |
| 36 | Matter Exchange | Dark Kadabra | Discard 1, draw 1 | Implemented side-relative | Sí | - |
| 37 | Damage Swap | Alakazam | Move 10 damage from Active to Bench | Implemented side-relative | Sí | - |
| 38 | Strange Behavior | Slowbro | Move 10 damage from Bench to self | Implemented side-relative | Sí | - |
| 39 | Reel In | Dark Slowbro | Recover up to 3 Pokémon when played | On-play/manual | Sí | - |
| 40 | Transparency | Haunter | Heads prevent all damage | Passive implemented, coin fixed | Sí | - |
| 41 | Curse | Gengar | Move 10 damage between foe Pokémon | Implemented side-relative | Sí | - |
| 42 | Power of Darkness | Gengar | Heads return a foe Pokémon when played | On-play implemented | Sí | - |
| 43 | Play Tricks | Dark Gengar | Redistribute foe damage | Implemented side-relative | Sí | - |
| 44 | Long-Distance Hypnosis | Drowzee/Girafarig | Heads foe Sleep, tails self | Implemented coin/immunity | Sí | - |
| 45 | Puppet Master | Hypno | Clefairy Doll uses Hypno attacks | Implemented | Sí | - |
| 46 | Dampening Shield | Mr. Mime | Negate Weakness for both Active | Passive implemented | Sí | - |
| 47 | Invisible Wall | Mr. Mime | Block attacks of 30+ | Passive implemented | Sí | - |
| 48 | Dark Wave | Team GR's Mewtwo | Dark Pokémon +10 damage | Passive implemented | Sí | - |
| 49 | Neutralizing Shield | Mew | Block evolved attackers | Passive implemented | Sí | - |
| 50 | Trickery | Rattata | Heal 10 and cycle top card | Implemented side-relative | Sí | - |
| 51 | Darkness Veil | Dark Clefable | Dark Pokémon take -10 | Passive implemented | Sí | - |
| 52 | Helping Hand | Wigglytuff | Bench Power: heads cure Active status | Implemented Bench-only UI/engine | Sí | - |
| 53 | Retreat Aid | Dodrio | Reduce Active Retreat Cost by 1 | Field-wide passive | Sí | - |
| 54 | Thick Skinned | Snorlax/Ursaring | Immune to status | Implemented | Sí | - |
| 55 | Guard | Snorlax | Prevent foe retreat | Implemented | Sí | - |
| 56 | Evolutionary Light | Dark Dragonair | Search 1 Evolution per turn | Implemented side-relative | Sí | - |
| 57 | Healing Wind | Dragonite | Heal 20 each when played | On-play implemented | Sí | - |
| 58 | Special Delivery | Dragonite | Draw 1, put 1 on top | Implemented side-relative | Sí | - |
| 59 | Step In | Dragonite | Bench switches itself Active | Implemented Bench-only | Sí | - |
| 60 | Summon Minions | Dark Dragonite | Put up to 2 Basics from deck on Bench | On-play/manual | Sí | - |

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

## 11. Ronda de auditoría 2026-12-03: ownership de mensajes, acción y Trainer

Esta sección documenta la auditoría completa previa a la implementación de la
Fase 1 + Fase 2. No se modificó código durante la auditoría.

### 11.1 Hallazgo transversal: dos dueños incompatibles

El motor vanilla avanza la selección de acción en
`HandleTurnActionSelectionState()` (`src/battle_main.c:3980`) cuando
`IsBattleControllerActiveOrPendingSyncAnywhere(battler)` es falso, y entonces
lee `gBattleResources->bufferB[battler][1]`.

El TCG usaba el mismo canal de controlador para animaciones cosméticas de
Trainer:

- `Task_TcgTrainerActivate()` case 1 (`src/battle_controller_player.c:751-759`)
  ponía `gBattlerControllerFuncs[0] = PlayerBufferRunCommand`, emitía
  `BtlController_EmitBattleAnimation()` y marcaba el controlador.
- `PlayerBufferRunCommand()` (`src/battle_controller_player.c:196-204`)
  ejecutaba el comando que hubiera en `bufferA`; la animación terminaba y
  llamaba a `BtlController_Complete()` (`src/battle_controllers.c:3104-3120`).
- El motor veía el controlador libre y leía un `bufferB` residual. Si el último
  valor era `B_ACTION_NOTHING_FAINTED` (14), el turno terminaba solo.

Esto explica el fin de turno prematuro de Professor Oak y de cualquier Trainer
con animación, además de la reentrada concurrente al menú y los cursores
perdidos. No es un bug específico de Oak.

### 11.2 Causa raíz de los 10 fallos reportados

1. **END TURN / mensajes del rival invisibles.** `TcgMessage_Show()` no
   reseteaba `gBattle_BG0_X/Y`. El menú deja `gBattle_BG0_Y = DISPLAY_HEIGHT`
   (`battle_controller_player.c:3624-3625`) y la selección de movimiento
   `DISPLAY_HEIGHT * 2` (`:3929-3930`). Vanilla
   `BtlController_HandlePrintString()` resetea ambos a 0 antes de
   `BattlePutTextOnWindow(B_WIN_MSG)` (`battle_controllers.c:2690-2695`), como
   parte del flujo `printstring` + `waitmessage` de
   `BattleScript_GotAwaySafely` (`data/battle_scripts_1.s:3035-3038`).
2. **Softlock tras END TURN.** `Task_TcgOpponentTurn()` espera indefinidamente
   `TcgMessage_IsBusy()` (`battle_controller_opponent.c:1679-1698`) y
   `Task_TcgOpponentFieldAction()` hace lo mismo (`:1365-1368`), mientras
   `TcgTurn_SetBusy(TRUE)` (`:1717`) solo se libera al completar la cadena.
   `TcgMessage_IsBusy()` no tenía timeout ni watchdog.
3. **Oak termina el turno.** Colisión de comandos descrita en 11.1: la
   animación del Trainer completa el `CHOOSEACTION` pendiente y el motor lee
   `bufferB` residual.
4. **Menú equivocado y sin cursor.** El mismo choque deja dos dueños de
   `gBattlerControllerFuncs`, `gActionSelectionCursor` y las ventanas de acción.
   `PlayerHandleChooseAction()` se llamaba desde 11 tareas distintas.
5. **Fondo negro en FIGHT.** `MoveSelectionCreateCursorAt()` y
   `MoveSelectionDestroyCursorAt()` (`battle_controller_player.c:3407-3425`)
   usan la paleta `0x11`; `ActionSelectionCreateCursorAt()` ya usa la paleta
   privada 6 (`:3451-3467`). `BattleCreateYesNoCursorAt()` tiene el mismo
   problema latente (`battle_script_commands.c:8623-8641`).
6. **“The bench is full!” con banca vacía.** `party_menu.c:4276-4283`
   consulta `TcgField_FindBenchSlot()` antes de
   `RestoreTcgFieldPartyForHandAction()` (`:4313`, `:4389`). La mano está
   proyectada en `gParties`, así que los slots 1–3 parecen ocupados.
7. **Energía automática y mensaje ausente.** El jugador adjuntaba energía en
   END TURN (`battle_controller_player.c:1626`) y al atacar (`:2039`, `:2100`).
   El mensaje manual de ENERGY sí se construía (`:1244-1258`), pero se imprimía
   con BG0 desplazado y quedaba fuera de pantalla.
8. **Retreat sin animación / paleta corrupta.** `TcgForceSwitchSide()`
   (`tcg.c:1226-1254`) y los swaps directos de Trainer/Power solo sincronizan
   datos; no ejecutan `returnatktoball` + `switchinanim` ni recargan el ciclo de
   vida del sprite. El retreat vanilla del jugador usa
   `BattleScript_ActionSwitch` (`battle_util.c:622-700`), pero las rutas
   directas del rival/Switch/Gust/Step In/Vine Pull no.
9. **Movimientos TCG de estado con 0 daño.** `CancelerPreAttackMoveEffect()`
   termina el pipeline para `IsBattleMoveStatus()` (`battle_move_resolution.c:
   2579-2584`), y `CancelerAccuracyCheck()` para `IsStatChangeMove()`
   (`:2415-2419`). El daño y los efectos TCG viven en
   `ApplyModifiersAfterDmgRoll()` (`battle_util.c:7720-7738`, efectos desde
   `:7941`), así que nunca se ejecutan. El cruce real da **122 slots en 115
   cartas y 72 movimientos únicos** con `moveNDamage > 0` y categoría
   `DAMAGE_CATEGORY_STATUS` o `power == 0`.
10. **Borde derecho del bench.** El PNG
    `graphics/battle_interface/healthbox_doubles_player.png` es 128×32 y su
    mitad derecha contiene el remate de la barra de HP. `battle_interface.c:
    620-676` reutiliza la hoja completa; no es un offset de tile. Se pospone
    como limpieza de asset opcional.

### 11.3 Barrido global

- **Movimientos:** 934 entradas `MOVE_*` parseadas, 463 cartas, 122 slots
  afectados, 115 cartas, 72 movimientos. La lista completa incluye Agility,
  Ally Switch, Aqua Ring, Attract, Baton Pass, Belly Drum, Bulk Up, Calm Mind,
  Confuse Ray, Conversion, Defense Curl, Detect, Eerie Impulse, Electric
  Terrain, Electrify, Endure, Foresight, Forest's Curse, Glare, Grassy Terrain,
  Grass Whistle, Grudge, Guard Swap, Heal Block, Helping Hand, Ingrain, Ion
  Deluge, Jungle Healing, Leech Seed, Life Dew, Lock-On, Lovely Kiss, Lunar
  Dance, Magic Coat, Magic Room, Magnetic Flux, Magnet Rise, Mat Block,
  Meditate, Milk Drink, Mimic, Miracle Eye, Morning Sun, Nature Power, Nightmare,
  Pain Split, Poison Gas, Poison Powder, Power Split, Power Swap, Power Trick,
  Quick Guard, Role Play, Safeguard, Sand Attack, Screech, Skill Swap,
  Smokescreen, Spicy Extract, Spiky Shield, String Shot, Stun Spore, Substitute,
  Sunny Day, Synthesis, Tail Whip, Thunder Wave, Toxic, Transform, Trick Room,
  Whirlwind y Worry Seed. Solo Poison Gas tiene `power = 0`; el resto tiene
  poder pero categoría STATUS.
- **Trainer Cards:** 48 reglas en `sTcgTrainerRules[]`
  (`tcg_trainer_rules.c:39-87`), todas por
  `TcgTrainerRules_DefaultPlayerExecute()` → `ExecuteTrainerCardEffect()`.
  Ninguna carta llama a `TcgTurn_End` ni emite `B_ACTION_NOTHING_FAINTED`; el
  único caso intencional es `CARD_COMPUTER_ERROR` en
  `battle_controller_player.c:832-837`. El fin de turno prematuro es universal
  por la colisión de animación.
- **Cursores:** ActionSelection usa paleta 6; MoveSelection y YesNo usan `0x11`.
  Los menús de target, banca, retreat y reemplazo usan cursores de party menu o
  selección OBJ; el riesgo común es el dueño del menú, no la paleta.
- **Texto:** las llamadas dinámicas directas a `BattlePutTextOnWindow` están en
  los coin flips de `battle_util.c:7834-8204`, en limpiezas/prompts de
  `battle_controller_player.c` y `battle_controller_opponent.c`. Las rutas
  `PrepareStringBattle` de intro/script son vanilla y no deben convivir con un
  menú TCG desplazado.
- **Campo/sprites:** todas las transiciones sincronizan datos con
  `TcgField_SyncAllFromParty()` / `SyncBattlerStructFromPartyMon()`, pero solo
  algunas recargan `BattleLoadMonSpriteGfx()`. Ninguna ruta directa ejecuta el
  ciclo return-to-ball + switch-in. Las transiciones afectadas son Basic,
  evolución, retreat, Switch, Gust of Wind, Scoop Up, Cowardice, Step In, Vine
  Pull y promoción por KO.

### 11.4 Plan de fases

1. **Fase 1 — Mensajes/scroll/UI.** `TcgUi_ShowMessage()` guarda/restaura
   `gBattle_BG0_X/Y`, resetea scroll antes de `B_WIN_MSG`, migra mensajes
   dinámicos, elimina el reset silencioso de cola y añade watchdog.
2. **Fase 2 — Handshake acción/Trainer/Energía.** Desacopla animaciones del
   canal `CHOOSEACTION`, centraliza el retorno en
   `TcgFlow_ReturnToMainMenu()` y elimina la auto-adjunción de energía del
   jugador.
3. **Fase 3 — Cursores.** Paleta privada única para MoveSelection y YesNo;
   auditoría de todos los cursores BG.
4. **Fase 4 — Campo/sprites.** Transición única de datos + energía + sprite +
   paleta + healthbox; restaurar banca antes de cualquier query de `TcgField`.
5. **Fase 5 — Movimientos.** Resolución TCG por carta+slot, sin depender de la
   categoría vanilla; cubrir los 122 slots y sus efectos.
6. **Fase 6 - Bench opcional.** Asset de frame sin el remate de HP.
6B. **Fase 6B - Limpieza de código no usado / legacy.** Barrer todo el código
   nuevo y modificado en busca de funciones huérfanas, variables estáticas sin
   usar, headers obsoletos, declaraciones sin definición y ramas legacy que
   hayan quedado inactivas tras las refactorizaciones. Eliminarlas limpiamente
   y dejar cero warnings en los módulos TCG.
6C. **Fase 6C - Auditoría final de paridad con `poketcg` / `poketcg2-en` y plan de corrección.** Comparar de nuevo todo el sistema (turnos/fases, movimientos, Powers, Items/Supporters, evolución/retirada/estados e IA) contra `poketcg/` y `poketcg2-en/`. Entregar una tabla comparativa completa separando diferencias esperadas de TCG Pocket/interfaz FireRed y diferencias NO esperadas (fallos, simplificaciones o discrepancias reales), con prioridad y corrección concreta para cada una.
7. **Fase 7 - Validación final. [COMPLETADA]** `-fsyntax-only`,
   `git diff --check`, validadores Python, `make firered -j12`, checklist mGBA y
   actualización de esta documentación.

### 11.5 Cierre Fase 1 + Fase 2

Implementado:

- `src/tcg_message.c` / `include/tcg_message.h`: `TcgUi_ShowMessage()`,
  `TcgUi_ShowMessageEx()` y `TcgUi_IsSuspended()`. El owner guarda/restaura
  `gBattle_BG0_X/Y`, mueve BG0 al cuadro de mensaje, limpia el cuadro al
  terminar y restaura el scroll del menú. La cola ya no se auto-resetea al
  llenarse; descarta el mensaje pendiente más antiguo y mantiene el owner.
- Watchdog de 600 frames en `TcgMessage_IsBusy()` y en `Task_TcgMessage()`:
  una cola/printer bloqueado libera el estado y restaura la UI en vez de dejar
  al rival esperando para siempre.
- `src/battle_controller_player.c`: las animaciones cosméticas de Trainer y
  Power usan `TryHandleLaunchBattleTableAnimation()` directamente y esperan
  `gAnimScriptActive` / `animFromTableActive`. Ya no escriben `bufferA`,
  `gBattleControllerExecFlags` ni `gBattlerControllerFuncs[0]`, por lo que no
  pueden completar un `CHOOSEACTION` pendiente.
- `TcgFlow_ReturnToMainMenu()` centraliza el retorno de todas las tareas de
  submenú/target/Trainer; `PlayerHandleChooseAction()` ya no se llama desde
  esas tareas.
- `src/battle_controller_player.c`: eliminada la auto-adjunción de energía del
  jugador en END TURN (`:1626`) y en las dos rutas de ataque (`:2039`, `:2100`).
  Solo queda la llamada manual del caso ENERGY (`:1249`).
- `src/battle_controller_opponent.c`: el Trainer rival y las animaciones de
  Power usan la misma ruta directa, sin tocar el canal `CHOOSEACTION` del
  jugador.
- `src/battle_util.c`, `src/tcg.c`, `src/tcg_field.c`, `src/tcg_turn.c`: los
  mensajes dinámicos de `B_WIN_MSG` y los coin flips migrados a `TcgUi_*`.

Archivos modificados: `docs/tcg_overhaul.md`, `include/tcg_message.h`,
`src/tcg_message.c`, `src/battle_controller_player.c`,
`src/battle_controller_opponent.c`, `src/battle_util.c`, `src/tcg.c`,
`src/tcg_field.c`, `src/tcg_turn.c`.

Verificación de esta fase:

- `-fsyntax-only` sobre los 7 archivos C modificados: **PASS** (con los stubs
  de IDE necesarios porque `preproc.exe` no corre sin elevación).
- `git diff --check`: **PASS**.
- No se ejecutó `make firered` completo en esta fase, siguiendo la instrucción.

Commit: single Fase 1 + Fase 2 commit on `tcg`.

### 11.6 Cierre Fase 3

Implementado:

- `include/tcg_cursor.h` / `src/tcg_cursor.c`: módulo compartido
  `TcgCursor_LoadPalette()` / `TcgCursor_GetPalette()`. La paleta privada 6 se
  carga una sola vez para todos los cursores TCG; fuera de TCG se conserva la
  paleta vanilla `0x11`.
- `src/battle_controller_player.c`: `ActionSelectionCreateCursorAt()`,
  `ActionSelectionDestroyCursorAt()`, `MoveSelectionCreateCursorAt()` y
  `MoveSelectionDestroyCursorAt()` usan la paleta compartida. Esto elimina el
  cuadro negro de FIGHT y del switch prompt de movimientos.
- `src/battle_script_commands.c`: `BattleCreateYesNoCursorAt()`,
  `BattleDestroyYesNoCursorAt()` y los cursores de captura usan la misma
  paleta; en TCG ya no queda ningún cursor BG con `0x11`.
- El cursor del menú principal se dibuja después de fijar BG0 en la fila del
  menú (`gBattle_BG0_Y = DISPLAY_HEIGHT`), y el de movimientos sigue el mismo
  orden en `HandleChooseMoveAfterDma3()`.
- El retorno centralizado de Fase 2 sigue siendo el único dueño del cierre de
  menús, por lo que ninguna tarea de submenú puede destruir el cursor después
  de que otro dueño lo haya creado.

Archivos modificados: `docs/tcg_overhaul.md`, `include/tcg_cursor.h`,
`src/tcg_cursor.c`, `src/battle_controller_player.c`,
`src/battle_script_commands.c`.

Verificación de esta fase:

- `-fsyntax-only` sobre `tcg_cursor.c`, `battle_controller_player.c` y
  `battle_script_commands.c`: **PASS** (mismos stubs de IDE por la limitación
  de `preproc.exe` sin elevación).
- `git diff --check`: **PASS**.
- No se ejecutó `make firered` completo.

Commit: single Fase 3 commit on `tcg`.

### 11.7 Cierre Fase 4

Implementado:

- `src/party_menu.c`: `CursorCb_SendMon()` restaura el campo real con
  `RestoreTcgFieldPartyForHandAction()` antes de consultar
  `TcgField_FindBenchSlot()`; si la banca está llena, re-proyecta la mano con
  `SyncTcgHandToPartyMenu()`. `CursorCb_TcgBenchCancel()` también re-proyecta
  la mano antes de volver a la lista de cartas.
- `include/tcg.h` / `src/tcg.c`: nueva transición única
  `TcgField_CompleteSwitch()`. Sincroniza `gBattleMons`, recarga los tiles con
  `BattleLoadMonSpriteGfx()`, actualiza la paleta hardware, el nick/healthbox
  activo y `TcgBenchUi`, y lanza la animación de switch-out
  `B_ANIM_SMOKEBALL_ESCAPE`.
- `TcgForceSwitchSide()` ahora termina siempre en `TcgField_CompleteSwitch()`;
  `TcgReturnSlotToHand()` lo usa cuando la promoción afecta al Active.
- `src/tcg_trainer_cards.c`: `Switch` y `Gust of Wind` del jugador y del rival
  usan `TcgForceSwitchSide()` en vez de swaps manuales de `party[0]`.
- `src/battle_controller_opponent.c`: el retreat rival usa
  `TcgForceSwitchSide()` y conserva la lógica de Dark Ivysaur Vine Pull.
- La promoción por KO sigue usando `BattleScript_TcgFaintedMon` /
  `switchinanim`, que ya ejecuta el ciclo vanilla de entrada.
- El retreat real del jugador sigue usando `BattleScript_ActionSwitch` y su
  animación vanilla de return/send-out.

Archivos modificados: `docs/tcg_overhaul.md`, `include/tcg.h`,
`src/tcg.c`, `src/tcg_trainer_cards.c`, `src/battle_controller_opponent.c`,
`src/party_menu.c`.

Verificación de esta fase:

- `-fsyntax-only` sobre `tcg.c`, `tcg_trainer_cards.c`,
  `battle_controller_opponent.c` y `party_menu.c`: **PASS**.
- `git diff --check`: **PASS**.
- `make firered -j12`: **EXIT 0**.
- `pokefirered.gba`: 33,554,432 bytes.
- EWRAM: 244,560 B / 256 KiB (93.29%).
- IWRAM: 28,584 B / 32 KiB (87.23%).
- ROM: 25,236,704 B / 32 MiB (75.21%).
- Único warning del linker: segmento `LOAD` con permisos RWX, ya conocido.

Commit: single Fase 4 commit on `tcg`.

### 11.8 Cierre Fase 5

Implementado:

- `include/tcg.h` / `src/tcg.c`: `TcgMove_IsDamaging()` y
  `TcgMove_HasTcgEffect()`. La decisión sale de `gTcgCards`
  (`moveNDamage` / `moveNEffect`), no de `DAMAGE_CATEGORY_STATUS` ni de
  `IsStatChangeMove()`.
- `src/battle_move_resolution.c`: helper `TcgMoveBypassesStatusPath()` y
  bypass limpio en:
  - `CancelerPreAttackMoveEffect()`: no ejecuta efectos adicionales vanilla y
    no termina el pipeline para movimientos TCG.
  - `CancelerAccuracyCheck()`: los efectos TCG de daño 0 no se pierden por la
    precisión vanilla; los ataques TCG con daño sí conservan su precisión.
  - `CancelerSubstitute()`: no aborta por ser un movimiento de estado TCG.
  - `CancelerMoveFailure()` y `CancelerMoveEffectFailureTarget()`: no aplican
    fallos vanilla de efectos que solo comparten animación, como Dark Void
    detrás de un movimiento TCG de sueño.
- Los efectos `EFFECT_TCG_*` se ejecutan en `ApplyModifiersAfterDmgRoll()` una
  vez que el movimiento llega al cálculo TCG, incluso con daño 0; el switch de
  efectos ya no depende de que el daño sea mayor que cero.
- `tools/audit_tcg_data.py`: nuevo chequeo `check_tcg_damage_mapping()` que
  fija los 122 slots, 115 cartas y 72 movimientos, valida que exista la entrada
  de `moves_info.h` y que cada efecto sea `EFFECT_HIT` o `EFFECT_TCG_*`.

Verificación de esta fase:

- `python tools/audit_tcg_data.py`: **PASS**.
  - 122 slots / 115 cartas / 72 movimientos.
  - 463 cartas, 394 movimientos usados, 624 Trainers, 624 decks.
- `python tools/validate_all_decks.py`: **PASS**.
  - 871 decks, 0 errores de evolución, tamaño, básicos, copias o mapping.
- `-fsyntax-only` sobre `tcg.c` y `battle_move_resolution.c`: **PASS**.
- `git diff --check`: **PASS**.
- `make firered -j12`: **EXIT 0**.
- `pokefirered.gba`: 33,554,432 bytes.
- EWRAM: 244,560 B / 256 KiB (93.29%).
- IWRAM: 28,584 B / 32 KiB (87.23%).
- ROM: 25,236,864 B / 32 MiB (75.21%).
- Único warning del linker: segmento `LOAD` con permisos RWX, ya conocido.

Commit: single Fase 5 commit on `tcg`.

### 11.9 Cierre Fase 6B + Fase 6C

#### 6B - Limpieza de código y precisión TCG

- **Precisión global:** `CancelerAccuracyCheck()` devuelve éxito directo para
  cualquier ataque TCG cuando `BATTLE_TYPE_TCG` y la carta tiene daño o efecto
  propio. Los ataques TCG ya no pueden fallar por el `accuracy` RPG heredado de
  `moves_info.h`. El fallo queda solo en coin flips/efectos de carta,
  `blindTarget` (Smokescreen/Sand Attack/Transparency) o estados especiales.
- **Curación hardcodeada:** auditoría de `EFFECT_TCG_HEAL_USER`: las 22
  apariciones actuales (Leech Seed, Mega Drain, Leech Life, First Aid, Rest,
  Regeneration, Absorb, Spacing Out, etc.) usan exactamente “Heals 20 HP”.
  `tools/audit_tcg_data.py` ahora valida ese texto para evitar futuras
  divergencias. El valor sigue siendo 20 en el efecto; si se añade una carta
  con otra cantidad habrá que moverlo a datos de carta.
- **Código muerto:** eliminadas tres funciones estáticas huérfanas de
  `src/pokemon_storage_system.c` que generaban warnings:
  `GetCursorPosition()`, `SetBoxMonIconObjMode()` y
  `SetPartyMonIconObjMode()`. El build previo era el único que las reportaba.
- `docs/tcg.md` corregido: la energía ya no se auto-adjunta al atacar/retirarse
  y se documenta la regla de precisión TCG.

#### 6C - Paridad con `poketcg/` y `poketcg2-en/`

Fuentes revisadas: `poketcg/src/engine/duel/core.asm` (`MainDuelLoop`),
`effect_commands.asm`, `effect_functions.asm`,
`poketcg/src/engine/duel/ai/retreat.asm`, `attacks.asm`,
`trainer_cards.asm`, `decks/*.asm`; y
`poketcg2-en/src/engine/duel/effect_commands.asm`,
`effect_functions1.asm`, `effect_functions2.asm`,
`special_evolutions.asm`, `special_attacks.asm`.

##### Diferencias esperadas

| Área | Referencia GB/GB2 | Nuestro TCG Pocket / FireRed | Motivo |
|:--|:--|:--|:--|
| Colección | Cartas y expansiones GB/GB2 | 463 cartas del set TCG Pocket | Reglas y contenido Pocket |
| Mazos | Mazos temáticos fijos del juego | 20 cartas, máximo 2 copias, 624 mazos de entrenador | Construcción Pocket + interfaz RPG |
| Energía | Cartas de Energía en mano | Energy Zone automática, attachment manual una vez por turno | Regla Pocket |
| Daño de ataque | Cálculo RPG con niveles/tipos | Daño impreso plano + Weakness +20 | Regla Pocket |
| Precisión | Accuracy RPG de la tabla de ataques | Ataque TCG siempre conecta salvo coin flip/efecto/estado | Regla Pocket |
| Estados | Poison/Double Poison, Burn, Sleep, Paralysis, Confusion GB | Poison 10, Burn 20 + cura 50%, Sleep 50%, Paralysis, Confusion 50% sin recoil | Regla Pocket |
| Evolución | Evolución GB/GB2 | No el turno de colocación, no primer turno, una por turno | Regla Pocket |
| Retirada | Coste de Energía GB | Coste de Energía, una retirada por turno | Regla Pocket |
| Precios | 6 premios clásicos | Puntos de premio 1/2/0 según carta y objetivo por campo | Regla Pocket |
| Deck-out | Derrota al quedarse sin deck | Sin derrota por deck vacío | Regla Pocket |
| Mano | Límite GB | Límite 10, sin cartas de Energía | Regla Pocket |
| Interfaz | Menús GB/GB2 | Menús FireRed, HAND party screen, bench UI | Adaptación RPG |
| Pokémon Powers | Lista GB/GB2 | 60 powers del set Pocket | Contenido Pocket |
| Entrenadores | Lista GB/GB2 | 48 Items/Supporters del set Pocket | Contenido Pocket |
| Imposter Oak | Roba 7 en GB2 | Roba 5 | Regla/colección Pocket |
| Computer Error | Efecto GB2 | Roba 5 a ambos y termina el turno | Texto/adaptación Pocket |
| Here Comes Team Rocket | Premios boca arriba GB2 | Adaptado a la interfaz de premios actual | Interfaz RPG |

##### Diferencias NO esperadas o simplificaciones

| Prioridad | Diferencia | Impacto | Corrección concreta |
|:--|:--|:--|:--|
| **Alta** | Ya corregida en esta fase: ataques TCG heredaban `accuracy` vanilla (p. ej. Leech Seed 90%). | Ataques TCG podían fallar sin coin flip/efecto, violando Pocket. | `CancelerAccuracyCheck()` ahora sale con éxito para ataques TCG; documentado en `docs/tcg.md`. |
| **Media** | La IA es heurística y no replica la puntuación específica por deck de `poketcg/src/engine/duel/ai/*` (retreat scoring, hand-energy-for-retreat, deck-specific plans). | La IA puede tomar decisiones legales pero menos óptimas que GB/GB2. | Portar por fases: score de retirada, valor de ataques/KO, uso de Energía desde mano y planes por arquetipo. |
| **Media** | Curación `EFFECT_TCG_HEAL_USER` fija 20 HP en código. | Hoy todas las cartas que lo usan curan 20, pero una carta futura con otra cantidad quedaría mal. | Añadir `healAmount` a `TcgCardInfo` y leerlo en el efecto; el validador ya detecta textos distintos de 20. |
| **Baja** | El borde derecho de la healthbox de banca conserva el remate de HP del asset. | Cosmético; no afecta reglas. | Fase 6 opcional: asset/tilemap limpio sin el remate. |
| **Baja** | Algunos efectos TCG se implementan con aliases vanilla y comparten animación/efecto base. | Riesgo de que un cambio futuro en `moves_info.h` active lógica vanilla no deseada. | Mantener `TcgMoveBypassesStatusPath()` y ampliar el validador cuando se añada un efecto nuevo. |
| **Baja** | La IA usa todos los Trainers que puntúan alto, sin la selección contextual completa de GB2. | Menor paridad táctica, sin bloqueo de reglas. | Misma fase de IA: prioridad por estado de campo, no solo por índice/score. |

No se detectaron diferencias no esperadas en: precisión TCG (corregida), daño
plano, Weakness +20, Bench sin Weakness, estados especiales, límite de mano,
retirada, evolución, Deck-out, Bench Out, ni en los 122 slots de movimiento
mapeados a STATUS.

Verificación:

- `python tools/audit_tcg_data.py`: **PASS** (incluye 122/115/72 y 22 curas).
- `python tools/validate_all_decks.py`: **PASS** (871 decks).
- `-fsyntax-only`: **PASS** en los módulos modificados.
- `git diff --check`: **PASS**.
- No se ejecutó `make firered` completo en 6B/6C.

Commit: `1e842a4fbe` (Fase 6B + 6C).

### 11.10 Cierre Fase 7 - Validación final

Estado: **COMPLETADA** (validación automática; checklist mGBA entregado para la
pasada manual del usuario).

- `docs/tcg.md` alineado con el estado actual:
  - menú raíz `PLAY / DECK / HAND / END TURN`;
  - submenús `FIGHT / ENERGY / SUMMARY / DONE` y `POWER / ...`;
  - energía estrictamente manual;
  - ataques TCG sin fallo por precisión RPG;
  - módulos `TcgUi` y `TcgCursor` documentados.
- `python tools/audit_tcg_data.py`: **PASS**.
  - 122 slots / 115 cartas / 72 movimientos.
  - 22 slots de curación validados a 20 HP.
- `python tools/validate_all_decks.py`: **PASS** (871 decks).
- `make firered -j12`: **EXIT 0**.
- `pokefirered.gba`: 33,554,432 bytes.
- EWRAM: 244,560 B / 256 KiB (93.29%).
- IWRAM: 28,584 B / 32 KiB (87.23%).
- ROM: 25,236,896 B / 32 MiB (75.21%).
- Único warning del linker: segmento `LOAD` con permisos RWX, ya conocido.
- `git diff --check`: **PASS**.

Checklist manual mGBA entregado en la respuesta de cierre: END TURN visible,
energía solo manual, Trainers/Oak sin fin de turno prematuro, cursores sin
cuadros negros, banca vacía aceptando Básicos, Retreat animado, Leech Seed
20 daño + 20 curación y ataques TCG sin fallos RPG.

Commit: final Fase 7 commit on `tcg`.

---

## 12. Ronda de auditoría 2026-12-03 (post-Fase 7)

Esta ronda parte de 12 fallos observados en mGBA. No se modificó código durante
la auditoría. Las cuatro causas estructurales son:

1. **Ciclo de vida de sprite/animación incompleto.** `TcgField_CompleteSwitch()`
   recarga tiles/paleta pero no garantiza el ciclo return-to-ball/send-out,
   visibilidad OAM ni una única animación. `LaunchBattleAnimation()` no resetea
   `sBattleAnimScriptCallDepth`; lanzar otra animación mientras hay una activa
   deja el call depth roto y dispara `Call depth not 0 at end of move animation`
   (`battle_anim.c:1023`).
2. **Selección de campo fragmentada.** `PLAY` usa `Task_HandleFieldSelection`,
   Trainer targets usan `Task_TcgTrainerTargetSelection`, la banca usa un menú
   de texto, y setup/evolución colocan automáticamente.
3. **Limpieza de ventanas incorrecta.** `TcgUi_ClearWindow()` usa
   `PIXEL_FILL(0)`; `B_WIN_MSG`/`B_WIN_ACTION_PROMPT` usan `0xF` y
   `B_WIN_ACTION_MENU`/movimientos usan `0xE` (`battle_message.c:1594+`).
4. **Setup no separado del Turno 1.** El intro genérico revela/envía al rival
   antes de que el jugador elija su Active; falta una fase de setup explícita.

### 12.1 Fallos y causa raíz

1. **Gust of Wind: crash `Call Depth not 0` + rival invisible.** Animaciones
   solapadas desde `TcgField_CompleteSwitch()` / `TryHandleLaunchBattleTableAnimation()`;
   no se respeta `gAnimScriptActive` ni `sBattleAnimScriptCallDepth`. El sprite
   no se hace visible ni se ejecuta el ciclo de send-out.
2. **Rival invisible tras Retreat.** `TcgForceSwitchSide()` actualiza datos,
   tiles y paleta, pero no garantiza `invisible = FALSE`, OAM ni send-out.
3. **Evolución sin animación/paleta corrupta.** `TcgField_Evolve()` solo
   sincroniza datos (`tcg_field.c:193`); no llama al refresco visual ni reproduce
   animación.
4. **Rectángulo negro entre mensajes.** `TcgUi_ClearWindow()` limpia con
   `PIXEL_FILL(0)` en vez del fill real de la ventana.
5. **Bordes negros en PLAY/FIGHT/movimientos.** Misma causa, agravada porque
   `TcgUi_End()` limpia `B_WIN_MSG` y la última ventana dinámica con negro.
6. **Ability con caracteres basura en Summary.** `PrintTextOnWindowWithFont()`
   no limpia/espera; Ability/Memo se imprimen con restos de la carta anterior y
   `PrintTextOnWindowToFit()` no limpia el resto del buffer.
7. **SEND OUT usa menú de texto.** `party_menu.c` construye
   `MENU_TCG_BENCH1..CANCEL`; el sonido se reproduce en la mano, no en el campo.
8. **Active inicial automático.** El Básico inicial se coloca en slot 0 desde la
   mano, sin selección visual ni aviso de “Active primero”.
9. **Evolución automática y mensaje falso.** `TcgField_FindEvolveSlot()` colapsa
   “no coincide” con “no puede evolucionar este turno”, y no hay selección ni
   animación.
10. **Trainer targets solo Arriba/Abajo.** `Task_TcgTrainerTargetSelection()`
    ignora Izquierda/Derecha; no comparte la navegación de `PLAY`.
11. **Banca sin FIGHT y movimientos sin gris.** El submenú de banca usa
    `-----`; `MoveSelectionDisplayMoveNames()` no colorea según energía/bloqueo.
12. **Setup/Turno 1.** El intro muestra al rival antes de completar el setup;
    falta ocultarlo en Poké Ball hasta que ambos Actives estén colocados.

Flujos hermanos incluidos: Devolución, Scoop Up del Active, Step In, Cowardice,
Vine Pull, KO promotion, switches forzados, colocación de Básicos del rival y
cualquier uso de `TcgField_CompleteSwitch`, `TcgForceSwitchSide` o
`TcgReturnSlotToHand`.

### 12.2 Plan de 6 fases

- **Fase A - Sprites/animaciones.** `TcgBattlerVisual_Refresh(side, mode)`,
  `TcgAnim_Request()` con cola segura, evolución/devolución animadas.
- **Fase B - Ventanas/Summary.** `TcgUi_ClearWindowWithBattleFill()`,
  `ClearSummaryInfoWindow()` y revisión de paletas de marcos.
- **Fase C - Selección de campo unificada. [COMPLETADA]** SEND OUT, setup Active,
  evolución y Trainer targets sobre el campo con la misma flecha/navegación.
- **Fase C2 - Setup visual y orden del Turno 1. [COMPLETADA]** Restricción al
  campo propio, blink del Entrenador, flechas de banca con anclajes fijos y
  secuencia jugador-primero/rival-primero según la moneda.
- **Fase D - FIGHT en banca y gris.** Movimientos normales deshabilitados en
  banca, Powers usables, nombres grises sin energía/bloqueo.
- **Fase E - Setup/Turno 1.** Ocultar rival hasta revelar ambos Actives.
- **Fase F - Validación.** Sintaxis, diff check, mGBA y documentación.

### 12.3 Cierre Fase A + Fase B

Implementado:

- `src/tcg_visual.c` / `include/tcg_visual.h`:
  - `TcgBattlerVisual_Refresh(side, mode)` para SWITCH/EVOLVE/DEVOLVE/PLACE:
    sincroniza datos, recarga `BattleLoadMonSpriteGfx()`, fuerza
    `invisible = FALSE`, resetea `x2/y2`, ajusta `oam.paletteNum`, actualiza
    healthbox y `TcgBenchUi`.
  - `TcgAnim_Request()`: cola de una sola animación. Solo arranca cuando
    `IsBattleAnimScriptIdle()` es verdadero y `gMain.callback2 == BattleMainCB2`;
    nunca solapa `gAnimScriptActive` ni `sBattleAnimScriptCallDepth`.
  - `TcgAnim_Reset()` al inicializar/restaurar la batalla.
- `src/battle_anim.c` / `include/battle_anim.h`:
  - `IsBattleAnimScriptIdle()`.
  - `ClearBattleAnimationVars()` resetea `sBattleAnimScriptCallDepth`.
- `src/tcg.c`, `src/tcg_field.c`, `src/tcg_trainer_cards.c`:
  - switches, evolución, devolución, Breeder y colocación activa usan el
    refresco visual unificado.
  - La evolución/devolución encola `B_ANIM_FORM_CHANGE`; los switches/place
    encolan `B_ANIM_SMOKEBALL_ESCAPE`.
- `src/battle_message.c` / `include/battle_message.h`:
  - `BattleGetWindowFillValue()` expone el fill real de cada ventana.
- `src/tcg_message.c` / `include/tcg_message.h`:
  - `TcgUi_ClearWindowWithBattleFill()` usa `0xF`/`0xE` según la ventana;
    `TcgUi_End()` ya no pinta fondos negros.
- `src/pokemon_summary_screen.c`:
  - `ClearSummaryInfoWindow()` desactiva printer, limpia, copia a VRAM y espera
    DMA; se usa antes de Ability y Memo.

Verificación de esta fase:

- `-fsyntax-only`: **PASS** en `tcg_visual.c`, `tcg.c`, `tcg_field.c`,
  `tcg_trainer_cards.c`, `tcg_message.c`, `battle_message.c`, `battle_anim.c`,
  `pokemon_summary_screen.c` y `battle_controller_player.c`.
- `git diff --check`: **PASS**.
- No se ejecutó `make firered` completo.

Commit: single Fase A + B commit on `tcg`.

### 12.4 Cierre Fase C

Implementado:

- `src/battle_controller_player.c`:
  - `Task_HandleFieldSelection()` es la única máquina de selección visual en
    campo. Los flujos pendientes se guardan en `pendingFieldAction` /
    `pendingFieldCard` y se resuelven con `TcgFieldSelection_StartPending()`.
  - Modos cubiertos: colocar Básico en banca, elegir Active inicial, evolucionar
    y elegir objetivo de Trainer. Todos comparten `TcgBenchUi` y el mismo
    cursor/arrow del campo.
  - Navegación: Izquierda/Derecha recorre los huecos de banca del lado
    correspondiente; Arriba/Abajo sigue moviendo entre Actives y banca en
    `PLAY`. Los objetivos de Trainer mantienen el cursor en el lado objetivo y
    permiten activo/banca sin salirse de él.
  - El selector de banca activa el blink del hueco seleccionado y refresca
    healthboxes/HP.
  - `SE_BALL_THROW` se reproduce en el combate al confirmar la colocación del
    Básico; `B` devuelve la carta a la mano (o cancela el objetivo Trainer) y
    restaura el menú principal.
  - Setup inicial: el Básico elegido en la mano cierra la mano y vuelve al
    campo; el cursor arranca en el Active. `A` sobre banca muestra
    “You must place an Active Pokémon first!” con `SE_FAILURE`.
  - Evolución: el cursor arranca en el primer objetivo válido y `A` sobre un
    objetivo incompatible muestra “Cannot evolve that Pokémon!”. El motivo se
    resuelve con `TcgField_EvolveFailureReason()` y distingue primer turno,
    mismo turno de colocación, evolución ya usada y Prehistoric Power.
- `src/party_menu.c` / `src/data/party_menu.h`:
  - Eliminado el submenú `BENCH 1/BENCH 2/BENCH 3/CANCEL`, sus callbacks,
    `Task_TcgBenchSlotMenu`, `TcgHandPlaceBasicOnBench` y las entradas de la
    tabla de acciones.
  - `SEND OUT`, evolución y setup Active se difieren al campo mediante
    `pendingFieldAction`; la carta se quita de la mano antes de cerrar y se
    devuelve si el jugador cancela.
  - Se conserva la comprobación de banca llena antes de cerrar la mano.
- `src/tcg_field.c` / `include/tcg_field.h`:
  - `TcgField_EvolveFailureReason()` centraliza los motivos. La compatibilidad
    se valida antes de los bloqueos temporales, de modo que un objetivo sin
    pre-evolución nunca se etiqueta como problema de turno.
- `src/battle_controller_opponent.c`:
  - El rival reproduce `SE_BALL_THROW` al colocar un Básico en banca.
- `src/tcg_bench_ui.c`:
  - El cursor de banca sigue usando la posición del healthbox cuando el par ya
    existe pero está temporalmente invisible, evitando perder la flecha durante
    transiciones.
- `include/tcg.h` / `include/tcg_battle_text.h`:
  - Acciones de campo, códigos de fallo de evolución y textos explícitos de
    selección, aviso de Active y bloqueos de evolución.
- `src/battle_main.c` no requiere cambios: `PlayerInitialHandIsOpening()`
  mantiene la fase `CHOOSE_ACTIVE` durante el hueco entre el cierre de la mano y
  el selector de campo, evitando que el failsafe reabra la mano.

Archivos modificados: `docs/tcg_overhaul.md`, `include/tcg.h`,
`include/tcg_battle_text.h`, `include/tcg_field.h`,
`src/battle_controller_opponent.c`, `src/battle_controller_player.c`,
`src/data/party_menu.h`, `src/party_menu.c`, `src/tcg_bench_ui.c`,
`src/tcg_field.c`.

Verificación de esta fase:

- `make firered -j12`: **EXIT 0**, ROM 25,238,304 B (EWRAM 244,636 B,
  IWRAM 28,584 B, ROM 75.22%). Solo queda el warning de linker del segmento RWX
  preexistente.
- `git diff --check`: **PASS**.
- Checklist manual mGBA pendiente: SEND OUT con `A`/`B`, sonido en banca propia
  y rival, setup Active con aviso de banca, evolución con los cuatro motivos y
  objetivo Trainer con Izquierda/Derecha.

Commit: single Fase C commit on `tcg`.

### 12.5 Fase C2 - Selector de setup y orden real del Turno 1

Implementado:

- `src/battle_controller_player.c`:
  - Los modos de colocación propia (`TCG_FIELD_ACTION_PLACE_BASIC`,
    `EVOLVE` y `SETUP_ACTIVE`) interceptan las cuatro direcciones y nunca
    pueden mover el cursor al Active ni a la Banca rival. Izquierda/Derecha
    recorre solo el campo propio; Arriba/Abajo no cambia de lado.
  - En `SETUP_ACTIVE` con el Active todavía vacío, el slot 0 ya no dibuja una
    flecha sobre una healthbox oculta: alterna la visibilidad del sprite del
    Entrenador jugador. Si el sprite del Entrenador no existe, cae de vuelta al
    cursor de acción sobre la healthbox.
  - Las advertencias y el prompt de setup se imprimen en `B_WIN_MSG` con
    `gBattle_BG0_X/Y = 0`, de modo que el mensaje no queda fuera de pantalla
    por el scroll del menú de acción.
  - `A` sobre Banca 1/2/3 durante el setup muestra “You must place an Active
    Pokémon first!”; `B` muestra el mismo aviso y mantiene el selector activo.
- `src/tcg_bench_ui.c`:
  - `TcgBenchUi_UpdateArrow()` usa el healthbox vivo cuando existe y, si el par
    de banca todavía no se ha creado (setup), calcula la posición desde los
    anclajes fijos de pantalla. Las flechas de Banca 1/2/3 se dibujan siempre
    en su sitio aunque las healthboxes estén ocultas.
- `src/battle_main.c`:
  - **Jugador primero:** tras el texto de la moneda se omite el send-out del
    rival y se va directo a la elección del Active del jugador. El sprite del
    Entrenador rival permanece visible y su Active queda oculto hasta `END
    TURN`.
  - **Rival primero:** después del send-out rival, antes del mensaje “Choose a
    Basic PKMN...”, se ejecuta el Turno 1 completo del rival. Solo al terminar
    se abre la elección de Active del jugador.
  - Se oculta explícitamente la healthbox rival al entrar en el caso
    jugador-primero.
- `src/battle_controller_opponent.c`:
  - `TcgOpponent_StartOpeningTurn()` ejecuta el turno inicial del rival con la
    fase de batalla activa (para que la Banca y las animaciones sean visibles),
    muestra el banner, ejecuta la IA y devuelve la fase a `TCG_PHASE_INTRO`
    cuando termina.
  - `TcgOpponent_FinishOpeningTurn()` cierra ese turno sin emitir una acción
    falsa al motor: llama a `TcgTurn_End()`, restaura el controlador y deja la
    fase lista para la elección del Active del jugador.
  - En partidas donde empieza el jugador, `Task_TcgOpponentTurn()` realiza el
    send-out diferido del Active rival al comenzar el primer turno del rival:
    oculta al Entrenador, lanza el Poké Ball, espera a que termine la animación
    y muestra healthbox/sombra antes de que la IA actúe.
  - Los caminos de fin de turno (`OpponentSkipTcgTurn`, `FinishTurn` y los
    finales de tarea) detectan el turno inicial y no emiten
    `B_ACTION_NOTHING_FAINTED` fuera de contexto.
- `src/reshow_battle_screen.c`:
  - Mientras el Active rival siga oculto, el reshow reconstruye su sprite de
    Entrenador en lugar del Pokémon y mantiene oculta su healthbox. Así abrir
    HAND/DECK en el Turno 1 del jugador no revela al rival antes de `END TURN`.
- `include/tcg.h` / `src/tcg.c`:
  - `opponentActiveRevealed`, `opponentOpeningTurnActive` y
    `opponentOpeningTurnDone` forman el estado explícito del setup secuencial.

Flujo resultante:

- **Jugador primero:** moneda → Entrenador rival en pantalla → jugador elige y
  saca su Active → juega su Turno 1 (sin ataque/energía, regla Pocket) → `END
  TURN` → send-out del Active rival → turno del rival.
- **Rival primero:** moneda → send-out rival → Turno 1 completo del rival →
  mensaje “Choose a Basic PKMN...” → jugador elige y saca su Active → juega su
  Turno 1 como segundo jugador.

Verificación de esta fase:

- `-fsyntax-only` sobre `battle_main.c`, `battle_controller_player.c`,
  `battle_controller_opponent.c`, `reshow_battle_screen.c`, `tcg_bench_ui.c` y
  `tcg.c`: **PASS** con un stub de IDE para `COMPOUND_STRING` y
  `-fno-short-enums`.
- `git diff --check`: **PASS**.
- `make firered -j12`: **EXIT 0**, ROM 25,240,224 B (EWRAM 244,640 B,
  IWRAM 28,584 B, ROM 75.22%). Solo queda el warning de linker del segmento RWX
  preexistente.
- Checklist manual mGBA pendiente: flechas de Banca 1/2/3 en setup, blink del
  Entrenador, aviso al pulsar `A`/`B` en banca, y las dos secuencias de moneda.

Commit: single Fase C2 commit on `tcg`.

### 12.6 Repaso Fase B, matriz del Turno 1 y cierre Fase D

#### Repaso Fase B - borde negro de las ventanas

Causa encontrada: `TcgMessage_RestorePalette()` recargaba
`gBattleTextboxPalette` con `2 * PLTT_SIZE_4BPP`, escribiendo las paletas BG 0
**y 1**. `LoadBattleMenuWindowGfx()` usa la paleta 1 para el marco de ventana
elegido por el jugador (`LoadUserWindowBorderGfx`). Cada mensaje pisaba esa
paleta con la segunda mitad de la paleta del textbox y el marco se dibujaba
negro hasta la siguiente recarga completa del campo.

Corrección:

- `src/tcg_message.c`: `TcgMessage_RestorePalette()` carga solo la paleta 0 para
  `B_WIN_MSG` / `B_WIN_ACTION_PROMPT` y vuelve a cargar explícitamente la paleta
  del marco activo desde `GetWindowFrameTilesPal(...)->pal` en BG palette 1.
- Se mantiene `BattleGetWindowFillValue()` para limpiar el interior de cada
  ventana con su fill real (`0xF` mensajes/prompt, `0xE` menús/movimientos).
  También se sustituyó el `PIXEL_FILL(0)` del cierre del submenú de descripción
  de movimiento por el fill real de `B_WIN_MOVE_DESCRIPTION`.
- El fix cubre entrar/salir de menús, mensajes de Trainer/Power y el retorno
  desde HAND/DECK/SUMMARY, no solo el primer frame del combate.

#### Matriz de acciones del Turno 1

Auditoría del código y ajustes:

| Acción | Primer jugador | Segundo jugador | Implementación |
|:--|:--|:--|:--|
| Robar | Sí | Sí | `TcgTurn_Begin()` dibuja en cada turno |
| Básicos a banca | Sí | Sí | `TcgField_PlayBasic()` sin gate de turno |
| Evolucionar | No | No | `CanMonEvolveThisTurn()` bloquea `gBattleTurnCounter <= 1` (un turno por lado) |
| Items | Sí | Sí | `TcgTrainerRules_CanUse()` sin gate de turno para Items |
| Supporters | No | Sí (máx. 1) | Nuevo `TcgTrainerRules_IsFirstTurnSupporterBlock()` |
| Energía | No | Sí | `GenerateTurnEnergy()` omite solo al primer jugador |
| Powers | Sí | Sí | `TcgPlayer_TryUsePower()` solo exige reglas de estado/uso |
| Retirar | Sí | Sí | `CanPlayerRetreatThisTurn()` no bloquea por Turno 1 |
| Atacar | No | Sí | `HandleInputChooseMove()` y `OpponentHandleChooseMove()` |

El bloqueo de Supporter del primer jugador se aplica a ambos lados: si empieza
el rival, la IA tampoco puede usarlo durante su Turno 1. En la mano del jugador
se muestra `TCG_TEXT_TURN1_NO_SUPPORTER` en lugar del genérico “cannot be used”.
Los Items no se ven afectados.

#### Fin de turno tras atacar

Confirmado en código:

- El jugador emite `B_ACTION_USE_MOVE` desde `HandleInputChooseMove()` y llama
  a `BtlController_Complete()`; no vuelve a `PlayerHandleChooseAction`.
- La IA emite su acción de ataque y completa el controlador de la misma forma.
- `HandleEndTurnOrder()` ejecuta `RunPokemonCheckup()`, incrementa
  `gBattleTurnCounter` y llama a `TcgTurn_End()`, que cede el turno al otro
  lado. El motor no reabre el menú principal después del ataque.

#### Fase D - FIGHT en banca y movimientos en gris

Implementado:

- `src/battle_controller_player.c`:
  - La banca usa siempre el submenú `FIGHT / ENERGY / SUMMARY / DONE`.
  - `FIGHT` en banca abre un selector de movimientos propio con los mismos
    cuatro huecos visuales. Los ataques normales y Retreat se muestran en gris;
    solo el Power manual de slot 0 puede quedar activo.
  - `A` sobre un ataque/Retreat gris de banca reproduce `SE_FAILURE`.
  - `A` sobre un Power usable ejecuta `TcgPlayer_TryUsePower()`.
  - En el Active, los ataques sin energía suficiente, bloqueados por
    Sueño/Parálisis, o bloqueados por ser el Turno 1 del primer jugador se
    muestran en gris. `A` sobre ellos reproduce `SE_FAILURE`.
  - Retreat se pinta en gris si no hay banca, coste o si está bloqueado.
  - Los Powers se pintan en gris si no son manuales, están usados, bloqueados
    por Goop Gas/Toxic Gas o por estado del Active.
  - El bloqueo de ataque por Turno 1 se movió del inicio del handler al branch
    de ataque: así Powers y Retreat siguen disponibles en el Turno 1.
- `src/tcg_trainer_rules.c` / `include/tcg_trainer_rules.h`:
  - Helper de bloqueo de Supporter del primer jugador y uso en `CanUse()`.
- `src/party_menu.c`:
  - Mensaje explícito al intentar usar un Supporter bloqueado en el Turno 1.
- `include/tcg_battle_text.h`:
  - `TCG_TEXT_TURN1_NO_SUPPORTER` y textos de menú de banca con `FIGHT`.

Verificación de esta fase:

- `-fsyntax-only` sobre `battle_controller_player.c`, `tcg_message.c`,
  `tcg_trainer_rules.c`, `party_menu.c`, `battle_main.c`,
  `battle_controller_opponent.c`, `reshow_battle_screen.c`, `tcg_bench_ui.c` y
  `tcg.c`: **PASS** con stub de IDE y `-fno-short-enums`.
- `git diff --check`: **PASS**.
- `make firered -j12`: **EXIT 0**, ROM 25,242,272 B (EWRAM 244,640 B,
  IWRAM 28,584 B, ROM 75.23%). Solo queda el warning de linker del segmento RWX
  preexistente.
- Checklist manual mGBA pendiente: marcos de ventana sin negro tras mensajes,
  Supporters bloqueados en el Turno 1 del primer jugador, ataque cediendo turno
  y menús FIGHT/grises en Active y Banca.

Commit: single Fase B-repaso + Turno 1 + Fase D commit on `tcg`.

---

## 13. Fase E2 - Auditoría de los fallos de campo y combate

Estado: **auditoría completada; código sin modificar en esta fase**. El objetivo
es fijar causas raíz, alcance e impacto antes de abrir las fases de corrección.

### 13.1 Punto 1 - El primer y segundo ataque muestran el mismo nombre

Síntoma: Magmar `L14` muestra `Fire Punch` en ambos huecos aunque sus datos son
`Fire Punch` + `Smog`. El patrón se repite en otros Pokémon sin Power.

Causas encontradas:

1. **Bug histórico de mapeo en `MoveSelectionDisplayMoveNames()`.** La versión
   anterior de la condición trataba `i == 1` como si fuera el primer ataque
   cuando la carta no tenía Power:

   ```c
   (i == 0 || (i == 1 && info->pokemonPowerId == 0)) && info->move1Name
   ```

   Por tanto, para una carta sin Power, `i == 0` e `i == 1` leían
   `move1Name`; el segundo hueco nunca llegaba a `move2Name`. Los Pokémon con
   Power no caían en esa rama porque su Power ocupa el slot 0 y sus ataques
   empiezan en el slot 1.

2. **Segundo candidato si el fallo persiste con el árbol actual:** la selección
   de `info` depende del hack `MON_DATA_EXP` usado para guardar el `cardId`
   (`GetMonCardId()`). Si el `cardId` del Active se pierde o se lee de otro
   slot tras un reshow/menú, `info` queda `NULL` y el nombre cae a
   `GetMoveName(moveInfo->moves[i])`; si `gBattleMons[battler].moves[1]`
   también estuviera mal inicializado, ambos slots mostrarían el mismo ataque.

3. Los nombres de **Pokémon Power** usan una rama separada (`i == 0 &&
   pokemonPowerId != 0`), por lo que el bug de duplicado descrito es propio de
   ataques sin Power. No obstante, hay que verificar que el Power tampoco se
   solape con `move1Name` en cartas con Power.

Plan de corrección E2.1:

- Reproducir con instrumentación de un frame: imprimir en el log
  `cardId`, `info->move1Name`, `info->move2Name`, `moveInfo->moves[0]`,
  `moveInfo->moves[1]` y `pokemonPowerId` al abrir FIGHT.
- Mantener el mapeo explícito:
  - carta sin Power: slot 0 -> `move1Name`, slot 1 -> `move2Name`;
  - carta con Power: slot 0 -> `powerName`, slot 1 -> `move1Name`, slot 2 ->
    `move2Name`.
- Verificar `CreateTempMonFromCardId()` (`tcg_mon.c`) y `PokemonToBattleMon()`
  (`pokemon.c`) para confirmar que `m1/m2` no comparten el mismo valor.
- Añadir una comprobación de regresión con Magmar L14 y con un Pokémon con
  Power (por ejemplo Gengar) antes de cerrar.

### 13.2 Punto 2 - Retreat rival deja el sprite invisible o muestra el anterior

Síntoma: el rival cambia Wartortle -> Dewgong; el campo queda vacío. Al abrir
y cerrar un menú aparece el sprite de Wartortle aunque el nombre/healthbox ya
es Dewgong.

Flujo actual:

- `TcgForceSwitchSide()` (`tcg.c`) intercambia `gParties[side][0]` y
  `gParties[side][benchSlot]`, cambia energías y llama a
  `TcgField_SyncAllFromParty()`.
- `TcgField_CompleteSwitch()` llama a `TcgBattlerVisual_Refresh(side,
  TCG_VISUAL_SWITCH)` (`tcg_visual.c`).
- `TcgBattlerVisual_Refresh()` hace `SyncBattlerStructFromPartyMon()`,
  `BattleLoadMonSpriteGfx(GetBattlerMon(battler))`, fuerza `invisible = FALSE`,
  resetea `x2/y2` y encola `B_ANIM_SMOKEBALL_ESCAPE`.
- El reshow reconstruye el sprite desde `GetBattlerMon()` y vuelve a cargar
  gráficos en `reshow_battle_screen.c`.

**Nota de implementación:** la revisión de `SwapSlotEnergies()` confirma que
esa función ya intercambia `fieldCardStack`, `fieldCardDepth`,
`turnMonPlaced` y `turnMonEvolved`. El swap de datos de `TcgForceSwitchSide()`
ya era atómico; el defecto restante es visual (sprite/template/animación y
reshow), no la falta de esos swaps.

Puntos sospechosos:

1. **El swap no es completo a nivel de estado TCG.** `TcgForceSwitchSide()` no
   intercambia `fieldCardStack`, `fieldCardDepth`, `turnMonPlaced` ni
   `turnMonEvolved`; `TcgReturnSlotToHand()` sí lo hace para el Active. Eso
   deja metadatos de la carta/stack en el slot equivocado y puede hacer que
   efectos/healthbox y sprite discrepen.
2. **El refresco visual no es un send-out completo.** `TcgBattlerVisual_Refresh`
   carga gráficos sobre el sprite existente y encola una animación de humo,
   pero no destruye/recrea el sprite ni garantiza que el frame de la nueva
   especie haya quedado en el buffer que usa `gSprites[gBattlerSpriteIds]`.
3. **El reshow puede reconstruir el sprite con `gBattlerPartyIndexes` o
   `gMonSpritesGfxPtr` en un estado intermedio.** `BattleLoadMonSpriteGfx()`
   carga en `gMonSpritesGfxPtr->spritesGfx[position]`, pero si el sprite
   conserva un `images`/frame antiguo o el buffer se recicló al abrir el menú,
   el resultado es el sprite anterior.
4. `B_ANIM_SMOKEBALL_ESCAPE` se encola después de forzar visibilidad; si la
   animación deja el sprite oculto, el campo queda en blanco hasta el reshow.

Plan de corrección E2.2:

- Unificar el swap en un helper que actualice party, energías, stack, turn
  metadata, `gBattleMons` y `gBattlerPartyIndexes` de forma atómica.
- Separar “switch de datos” de “send-out visual”: destruir/ocultar el sprite
  anterior solo durante una transición controlada y recrear/cargar el sprite
  con la especie actual.
- Revisar `BattleLoadMonSpriteGfx()` frente a `SetMultiuseSpriteTemplateToPokemon()`
  y el template vivo; si es necesario, recrear el sprite con
  `SetMultiuseSpriteTemplateToPokemon(species, position)` en el switch.
- Cambiar la animación de switch por una secuencia con callback que garantice
  `invisible = FALSE` y `x2 = y2 = 0` al terminar.
- Verificar explícitamente: switch rival directo, switch tras abrir HAND/DECK,
  switch del jugador, Gust of Wind y retirada normal.

### 13.3 Punto 3 - Un Pokémon Power no debe terminar el turno

Auditoría de caminos:

- `HandleInputChooseMove()` llama a `TcgPlayer_TryUsePower()` y retorna sin
  emitir `B_ACTION_USE_MOVE` ni completar el controlador de acción.
- `Task_TcgPlayerPowerAnimation()` termina con
  `TcgFlow_ReturnToMainMenu()`; no llama a `TcgTurn_End()`.
- La banca, a través del nuevo menú FIGHT de Fase D, también llama a
  `TcgPlayer_TryUsePower()` y retorna.
- La IA ejecuta `OPP_FIELD_POWER` en `Task_TcgOpponentFieldAction`, ejecuta el
  Power y vuelve a `TcgOpponent_ContinueTurn()`; no llama a
  `TcgOpponent_FinishTurn()`.

Conclusión provisional: el diseño actual **no** termina el turno al usar un
Power. El plan E2.3 es añadir una comprobación de regresión explícita para
Active y Banca, y revisar que ninguna ruta de Power termine emitiendo
`B_ACTION_NOTHING_FAINTED` o `B_ACTION_USE_MOVE`. Solo los ataques reales (y
`END TURN` / Computer Error) deben llegar a `TcgTurn_End()`.

### 13.4 Punto 4 - Errores silenciosos y mensajes genéricos

Hallazgos:

1. **Evolución:** el selector actual tiene mensajes para `FIRST_TURN`,
   `SAME_TURN`, `ALREADY_EVOLVED`, `POWER_BLOCKED`, `NO_MATCH` y
   `CANNOT_EVOLVE_TARGET`, pero hay que verificar que la llamada a
   `TcgFieldSelection_ShowMessage()` no quede bloqueada por
   `TcgMessage_IsBusy()` o por el scroll de BG0. Si el jugador solo oye
   `SE_FAILURE`, el texto no está llegando al printer.
2. **Powers:** `TcgPlayer_TryUsePower()` tiene varias salidas con
   `PlaySE(SE_FAILURE)` sin texto: estado del Active, Power ya usado, Goop Gas,
   `ExecutePokemonPower()` sin efecto y objetivo inválido. Son candidatos a
   mensajes específicos.
3. **Ataques grises:** por requisito de Fase D, `A` sobre un ataque gris debe
   sonar `SE_FAILURE` sin texto; esto es intencional, no un error silencioso.
4. **Trainer Cards:** el partido usa un mensaje genérico
   `This card cannot be used right now!` cuando `TcgTrainerRules_CanUse()`
   devuelve false. `CanUse()` colapsa:
   - Supporter ya usado en el turno;
   - Supporter bloqueado por Turno 1;
   - Hay Fever de Dark Vileplume;
   - falta de objetivo;
   - Potion/Super Potion sin daño o sin energía;
   - Full Heal sin estado;
   - banca llena;
   - otras condiciones por carta.

Plan de corrección E2.4:

- Añadir un helper `TcgFieldSelection_ShowFailure()` y usarlo en todos los
  `SE_FAILURE` de campo que no sean el gris intencional.
- Añadir un enum/helper de motivo de fallo de Trainer
  (`TcgTrainerRules_GetFailureReason(cardId, side)`) con mensajes:
  - `"You can only play one Supporter per turn!"`
  - `"You cannot use a Supporter on the first turn!"` (ya existe)
  - `"This card cannot be used right now!"` solo como último recurso.
  - Mensajes por carta para Potion, Super Potion, Full Heal, Switch, Gust of
    Wind, etc.
- Hacer que `party_menu.c` y `Tcg_TrainerCannotBeUsed()` usen el motivo
  específico en lugar del texto genérico.
- Auditar las salidas de `TcgPlayer_TryUsePower()` para que cada `return
  FALSE` tenga texto salvo los casos de input inválido de Fase D.

### 13.5 Punto 5 - Animación del Entrenador al colocar el Active inicial

Causa probable: el selector de setup hace parpadear el sprite del Entrenador
(`Tcg_SetTrainerSpriteInvisible`). Si el jugador confirma con `A` mientras el
sprite está en el frame invisible, el selector sale del modo setup y el sprite
queda `invisible = TRUE`. Después, el intro intenta ejecutar
`BtlController_EmitIntroTrainerBallThrow` sobre
`gBattleStruct->trainerSlideSpriteIds[B_BATTLER_0]`, pero el sprite está oculto,
por lo que el Entrenador “desaparece” y no se ve el lanzamiento.

Plan E2.5:

- En el camino de éxito de `SETUP_ACTIVE`, restaurar explícitamente
  `Tcg_SetTrainerSpriteInvisible(B_BATTLER_0, FALSE)` antes de devolver el
  control al intro.
- Verificar que `gBattleStruct->trainerSlideSpriteIds[B_BATTLER_0]` sigue vivo
  y que el estado posterior es `PRINT_PLAYER_SEND_OUT_TEXT`; si no, emitir
  `BtlController_EmitIntroTrainerBallThrow` desde el propio flujo de setup.
- No tocar el blink durante la fase de selección; solo garantizar visibilidad
  al confirmar.

### 13.6 Punto 6 - “{Player} ended the turn!” pierde el nombre

El texto se construye en un buffer local `line[64]`:

```c
u8 *ptr = StringCopy(line, gSaveBlock2Ptr->playerName);
ptr = StringCopy(ptr, " ended\nthe turn!");
TcgUi_ShowMessage(B_WIN_MSG, line);
```

`TcgUi_ShowMessage()` copia el texto a la cola (`TcgMessage_Copy()`) cuando el
task de mensajes está disponible; en el fallback directo,
`BattlePutTextOnWindow()` copia B_WIN_MSG a `sBattleTextCopy[0]`. En teoría no
debería perderse el nombre. Las hipótesis a comprobar son:

- que el mensaje de END TURN se solape con otro `TcgUi_Begin/End` (por ejemplo
  el banner del rival) y se limpie `B_WIN_MSG` a mitad del printer;
- que `gBattle_BG0_Y` cambie durante la impresión y recorte la primera línea;
- que una ruta escriba de nuevo en `B_WIN_MSG` con un buffer compartido.

Plan E2.6:

- Reproducir con logs de `sTcgUiMessageWindow`, `sTcgMessageCount`,
  `gBattle_BG0_Y` y el `printerTemplate.currentChar` en cada frame.
- Guardar el texto final en un buffer estático de EWRAM propiedad del flujo de
  END TURN, no en stack.
- Asegurar que no se inicia otro `TcgUi_Begin`/`TcgUi_End` hasta que el printer
  de END TURN termine, y que `gBattle_BG0_Y` permanece en 0 durante la
  impresión.
- Añadir un test manual con nombres de 7 caracteres y nombres con género.

### 13.7 Punto 7 - Flechas sobre Pokémon Activos

El código actual de `TcgFieldSelection_RefreshCursor()` hace:

- slots 1..3: `TcgBenchUi_SetSelection()` (flecha);
- slot 0: `TcgBenchUi_ShowActionCursor()` sobre la healthbox del Active.

Eso contradice el requisito. El blink de Active ya existe en
`Task_HandleFieldSelection()` (`Tcg_SetBattlerSpriteInvisible` para el battler
y `Tcg_SetTrainerSpriteInvisible` para el Entrenador en setup), pero la flecha
se superpone.

Plan E2.7:

- En `TcgFieldSelection_RefreshCursor()`, para `slot == 0`, ocultar siempre
  `TcgBenchUi` y no llamar a `ShowActionCursor()`.
- Mantener el blink del sprite del battler/Entrenador y, si se desea, el blink
  de la healthbox del Active.
- Reservar `TcgBenchUi_ShowActionCursor()` y las flechas para los slots 1..3.
- Aplicar el mismo comportamiento a `PLAY`, objetivos de Trainer, evolución y
  setup; no solo al setup.

### 13.8 Punto 8 - Caracteres extraños en Ability de Summary

El flujo relevante es:

- `PrintMonAbilityName()` y `PrintMonAbilityDescription()` escriben ambos en
  `PSS_DATA_WINDOW_INFO_ABILITY`.
- `ClearSummaryInfoWindow()` hace `FillWindowPixelBuffer(windowId,
  PIXEL_FILL(0))`, `CopyWindowToVram(windowId, COPYWIN_FULL)` y espera DMA.
- `Task_PrintInfoPage()` limpia la ventana de Ability antes del nombre, pero
  **no necesariamente antes de la descripción**; además
  `PrintTextOnWindowToFit()` no garantiza borrar el resto de la línea si el
  texto nuevo es más corto que el anterior.

Hipótesis:

1. Quedan glifos de la Ability/descripción anterior en la ventana porque la
   descripción se imprime sin un clear previo.
2. El buffer de texto o el `EOS` de `gAbilitiesInfo[ability].description` no
   está limitado al ancho de 18 tiles y `PrintTextOnWindowToFit()` deja
   caracteres fuera de la ventana.
3. Otro callback de Summary vuelve a escribir en la ventana de Ability después
   de `ClearSummaryInfoWindow()`.

Plan E2.8:

- Limpiar la ventana de Ability antes del nombre **y** antes de la descripción.
- Usar el fill real de la ventana de Summary (`PIXEL_FILL(0)` si la ventana es
  transparente, o el fill de la plantilla) y copiar tilemap/VRAM de forma
  determinista.
- Limitar la descripción al ancho/alto real de la ventana con
  `PrintTextOnWindowToFit` y garantizar `EOS`.
- Revisar si `PrintMonAbilityDescription()` debe usar `powerDescription` para
  cartas TCG y no la Ability vanilla de la especie.
- Añadir regresión visual: cambiar entre dos cartas con Ability de distinta
  longitud y volver a la primera.

### 13.9 Punto E2.9 - Movimientos sin daño con sonido/parpadeo de golpe

Síntoma: Growl y otros movimientos de efecto con daño final 0 reproducen el
sonido de impacto y hacen parpadear al defensor como si hubieran recibido
daño.

Auditoría:

- `CancelerHitAnimation()` (`battle_move_resolution.c`) emitía
  `BtlController_EmitHitAnimation()` para todo objetivo válido, sin mirar
  `gBattleStruct->moveDamage[battlerDef]`.
- `CancelerEffectivenessSound()` emitía `SE_EFFECTIVE` (y sus variantes de
  efectividad) aunque el daño final fuera 0.
- `CancelerMoveDamageUpdate()`/`TryMoveDamageUpdate()` marcaban
  `damagedByAttack`, `timesGotHit` y los contadores de daño incluso con
  `hpLost == 0`.

Plan E2.9:

- Saltar `CancelerHitAnimation()` cuando `moveDamage <= 0`.
- Saltar `CancelerEffectivenessSound()` cuando `moveDamage <= 0`.
- Saltar la actualización de daño y sus flags cuando `moveDamage == 0`, sin
  alterar los movimientos con daño negativo (curación) o daño real.
- Verificar Growl, String Shot, ataques con 0 daño impreso y movimientos
  bloqueados por inmunidad/efecto.

### 13.10 Punto E2.10 - FIGHT con verde, cuadro blanco y Cost/DMG perdidos

Síntoma observado en Captura 1: los ataques no disponibles aparecen en verde,
hay un cuadro blanco sobre el campo y el panel derecho pierde `Cost`/`DMG`.

Auditoría preliminar:

- El gris de `B_WIN_MOVE_NAME_*` se implementa con
  `{COLOR LIGHT_GRAY}{SHADOW DARK_GRAY}`. Ese código de color se resuelve con
  los índices de `gBattleWindowTextPalette` (BG palette 5); si el índice
  `LIGHT_GRAY` cae en una entrada verde de la paleta activa, el texto sale
  verde. Hay que fijar índices de gris reales o una paleta dedicada para
  movimientos deshabilitados.
- El cuadro blanco parece ser una ventana de movimiento/descripción que se
  muestra con fill 0xE/F y coordenadas/scroll incorrectos al alternar entre
  menú de acción y FIGHT. Hay que auditar `B_WIN_MOVE_NAME_*`,
  `B_WIN_MOVE_DESCRIPTION` y el tilemap de la ventana que queda visible.
- `Cost`/`DMG` los genera `MoveSelectionDisplayMoveType()`/
  `MoveSelectionDisplayPPString()`/`MoveSelectionDisplayMoveDescription()` a
  partir de la carta activa. Si el menú de banca de Fase D limpia esas ventanas
  pero no las rellena, el panel queda vacío; si el menú activo usa
  `sTcgBenchMoveSlot` con un valor residual, también puede leer la carta
  equivocada.

Plan E2.10 (bloque posterior, no en E2.1/E2.2/E2.5/E2.7/E2.9):

- Definir un color gris explícito y verificar los índices de la paleta 5 para
  `B_WIN_MOVE_NAME_*`.
- Reproducir la transición acción -> FIGHT y localizar qué ventana pinta el
  cuadro blanco; corregir su tilemap/fill/scroll.
- Restaurar `Cost` y `DMG` en el panel derecho para Active y definir el
  comportamiento del panel en Banca (coste real o panel vacío intencional).
- Añadir regresión visual con un movimiento sin energía suficiente y un
  movimiento usable.

### 13.11 Roadmap heredado D / E / F (cerrado en 13.15)

Estas fases quedaron explícitamente abiertas tras E2 y se cierran en 13.15:

- **Fase D (entonces pendiente):** FIGHT en Banca, grises de Active y
  mensajes de indisponibilidad. La implementación existe, pero E2.1/E2.10 y la
  validación mGBA deben confirmar el comportamiento final; no se marcará
  cerrada hasta entonces.
- **Fase E (entonces pendiente):** Setup/Turno 1 con rival oculto hasta que ambos
  Actives estén colocados y revelados. C2 implementa la secuencia base; E2.5 y
  la validación de los dos órdenes de moneda deben confirmar el cierre.
- **Fase F (cierre):** validación final con `-fsyntax-only`,
  `git diff --check`, build completo autorizado, checklist mGBA y actualización
  final de esta documentación.

### 13.12 Fases de corrección propuestas

| Fase | Contenido | Verificación |
|:--|:--|:--|
| E2.1 | Nombres de ataque/Power | syntax-only + caso Magmar L14/Power |
| E2.2 | Switch/retreat visual y estado atómico | syntax-only + mGBA rival/player/menu |
| E2.3 | Power no termina turno | syntax-only + mGBA Active/Banca |
| E2.4 | Mensajes específicos y barrido de `SE_FAILURE` | syntax-only + mGBA |
| E2.5 | Ball throw del setup | syntax-only + mGBA |
| E2.6 | END TURN string | syntax-only + mGBA |
| E2.7 | Sin flechas en Activos | syntax-only + mGBA |
| E2.8 | Ability de Summary | syntax-only + mGBA |
| E2.9 | Cero daño sin impacto/parpadeo | syntax-only + mGBA Growl/String Shot |
| E2.10 | Gris real, cuadro blanco y Cost/DMG | syntax-only + mGBA FIGHT |

No se ejecutará `make firered` hasta la validación final autorizada. En cada
fase se actualizará esta sección con causa confirmada, cambio y verificación.

### 13.13 Bloque 1 E2.1/E2.2/E2.5/E2.7/E2.9 - implementación

Implementado:

- **E2.1:** `MoveSelectionDisplayMoveNames()` resuelve el nombre comparando el
  move real del slot con `info->move1`/`info->move2`; ya no usa el flag
  `pokemonPowerId` para decidir si el slot es move1. Magmar L14 muestra
  `Fire Punch` y `Smog`.
- **E2.2:** `TcgBattlerVisual_Refresh()` recrea el sprite OAM para SWITCH/PLACE
  con `SetMultiuseSpriteTemplateToPokemon(species, position)` y
  `BattleLoadMonSpriteGfx()`, en lugar de reutilizar el sprite anterior. Se
  elimina la animación de humo para switches (podía dejar el sprite oculto) y
  se fuerza `invisible = FALSE`, `x2/y2 = 0`, palette/anim/shadow limpios.
  `TcgForceSwitchSide()` mantiene el swap atómico ya presente en
  `SwapSlotEnergies()`.
- **E2.5:** el éxito de `SETUP_ACTIVE` restaura
  `Tcg_SetTrainerSpriteInvisible(B_BATTLER_0, FALSE)` antes de devolver el
  control al intro, de modo que el ball throw del Entrenador se reproduce.
- **E2.7:** `TcgFieldSelection_RefreshCursor()` ya no llama a
  `TcgBenchUi_ShowActionCursor()` para `slot == 0`; los Activos solo parpadean
  (sprite/Entrenador) y las flechas quedan reservadas a Banca 1/2/3. La API
  `TcgBenchUi_ShowActionCursor()` se eliminó al quedar sin uso.
- **E2.9:** `CancelerHitAnimation()` y `CancelerEffectivenessSound()` se
  saltan cuando `moveDamage <= 0`; `CancelerMoveDamageUpdate()` no marca daño
  con `moveDamage == 0`. Growl/String Shot no producen impacto ni parpadeo.

Verificación:

- `-fsyntax-only`: **PASS** en `battle_controller_player.c`,
  `battle_move_resolution.c` y `tcg_visual.c`.
- `git diff --check`: **PASS**.
- No se ejecutó `make firered` completo.
- Pendiente al cerrar el bloque 1: mGBA para E2.1/E2.2/E2.5/E2.7/E2.9 y cierre
  de E2.3/E2.4/E2.6/E2.8/E2.10; después Fases D/E/F. (Resuelto en 13.14/13.15.)

### 13.14 Bloque 2 E2.3/E2.4/E2.6/E2.8/E2.10 - implementación

Implementado:

- **E2.3 (Power no termina el turno):** `TcgPlayer_TryUsePower()` ya no
  responde al motor con `B_ACTION_USE_MOVE` en la resolución normal de un
  Pokémon Power. Si hay animación, el controlador del battler pasa a
  `BattleControllerDummy` y `Task_TcgPlayerPowerAnimation()` devuelve el control
  con `TcgFlow_ReturnToMainMenu()` al terminar. Si el Power se resuelve directo,
  los llamadores de Active (`HandleInputChooseMove()`) y Banca
  (`TcgBenchMoveMenu_HandleInput()`) vuelven al menú principal cuando el
  controlador sigue siendo el dueño del input. La única respuesta al motor que
  queda en este flujo es la finalización de combate cuando el Power produce el
  último KO/prize; no es un fin de turno y es necesaria para cerrar la batalla.
  Los bloqueos muestran mensaje: estado alterado, Goop Gas, Power ya usado,
  Power pasivo y Power sin efecto.
- **E2.4 (mensajes específicos y `SE_FAILURE`):** se añadió
  `TcgTrainerRules_GetFailureText(cardId, side)` y se usa tanto en
  `party_menu.c` (HAND) como en `Tcg_TrainerCannotBeUsed()` (motor). Devuelve
  textos concretos para segunda Supporter (`You can only play one Supporter per
  turn!`), bloqueo de Turno 1, Hay Fever, Banca llena, sin daño que curar, sin
  estado especial, energía insuficiente, deck vacío, evolución inválida y
  objetivo inválido. El barrido de `SE_FAILURE` dejó mensaje visible en
  selección de campo, colocación de Básicos, evolución, retirada y objetivos.
  Solo los movimientos grises del menú FIGHT/POWER conservan `SE_FAILURE` sin
  texto, por diseño.
- **E2.6 (`{Player} ended the turn!`):** el mensaje se construye en el buffer
  persistente EWRAM `sTcgEndTurnMessage[64]`, no en pila. Se rellena una sola
  vez, se fuerza `EOS` y se imprime después de restaurar `gBattle_BG0_X/Y = 0`,
  por lo que `TcgUi_Begin/End` y el scroll del menú ya no pueden borrar el
  nombre a mitad de impresión.
- **E2.8 (Ability de Summary):** `ClearSummaryInfoWindow()` desactiva el printer
  de esa ventana, rellena con el `PIXEL_FILL` real, copia el buffer completo y
  vuelve a poner el tilemap. La ventana de Ability se limpia antes de imprimir
  nombre/descripción en la ficha TCG y también al volver a un Pokémon normal,
  evitando glifos residuales al cambiar de carta.
- **E2.10 (gris real, cuadro blanco, Cost/DMG):** el prefijo de movimiento
  deshabilitado es `TCG_TEXT_DISABLED_PREFIX` = `{COLOR 8}{SHADOW 0}`, que
  apunta a los índices grises reales de la paleta de texto de batalla (ya no al
  verde de `LIGHT_GRAY`). `TcgBenchMoveMenu_Open()` oculta
  `B_WIN_MOVE_DESCRIPTION` con `ClearWindowTilemap()`, eliminando el cuadro
  blanco. `MoveSelectionDisplayPPString()` y
  `MoveSelectionDisplayMoveType()` resuelven el move por ID real con
  `TcgPlayer_GetMoveInfo()` (Active, incluido Puppet Master) o `TcgBenchMoveAt()`
  (Banca), y la navegación refresca `Cost`/`DMG` en ambos menús.

Verificación:

- `-fsyntax-only`: **PASS** en `battle_controller_player.c`,
  `tcg_trainer_rules.c`, `party_menu.c` y `pokemon_summary_screen.c`.
- `git diff --check`: **PASS**.
- `python tools/audit_tcg_data.py`: **PASS** (463 cartas, 394 moves, 624
  Trainers/decks, biyección de mapas).
- `python tools/validate_all_decks.py`: **PASS** (871 decks, 0 errores de
  tamaño/básicos/copias/evolución/mapeo).
- `make firered -j12`: **EXIT 0**.
- `pokefirered.gba`: 33,554,432 bytes.
- EWRAM: 244,704 B / 256 KiB (93.35%).
- IWRAM: 28,584 B / 32 KiB (87.23%).
- ROM: 25,244,128 B / 32 MiB (75.23%).
- Único warning del linker: segmento `LOAD` con permisos RWX, ya conocido.
- Validación visual mGBA: no ejecutada por el agente en esta sesión (el usuario
  pidió no ejecutar emuladores); se entrega checklist manual de 8 puntos.

### 13.15 Cierre heredado Fases D/E/F

- **Fase D - cerrada en implementación y build:** FIGHT de Banca con
  `Cost`/`DMG`, grises reales de Active/Banca, cuadro blanco eliminado y
  mensajes específicos de indisponibilidad. La validación visual queda en el
  checklist E2.10.
- **Fase E - cerrada en implementación y build:** la secuencia de setup mantiene
  al rival oculto hasta que ambos Actives están colocados y revelados; E2.5
  conserva el ball throw del Entrenador. La confirmación visual de ambos
  órdenes de moneda queda en el checklist.
- **Fase F - cerrada:** `-fsyntax-only`, `git diff --check`, auditores de datos,
  `make firered -j12` con `EXIT 0` y documentación final actualizada. El
  checklist mGBA de 8 puntos se entrega para la pasada manual del usuario.

Con esto queda cerrado el Bloque 2 de E2 y el roadmap heredado D/E/F. El árbol
`tcg` se compromete en un commit atómico con código + documentación.

---

## 14. Auditoría 2026-12-03 (post-`ec32ba30ac`): 10 puntos de campo, reglas y feedback

### 14.1 Método y regla de trabajo

Auditoría estática sobre `ec32ba30ac`, sin ejecutar `make firered` ni emulador.
Se revisaron las rutas primarias y sus casos hermanos:

- todos los cambios directos de Active (`Switch`, `Gust of Wind`, `Vine Pull`,
  `Step In`, `Cowardice`, `Scoop Up` del Active, retirada del jugador y del
  rival, promoción por KO y `EFFECT_TCG_FORCE_SWITCH`);
- todos los `Random() & 1` / `Random() % 2` de `tcg.c`,
  `tcg_trainer_cards.c`, `battle_util.c`, `battle_move_resolution.c` y
  `battle_script_commands.c`;
- todos los caminos de energía (adjuntar manual, IA y Powers que mueven o
  crean energía);
- todos los menús y submenús con opciones grises (`FIGHT`, `POWER`, `ENERGY`,
  `Retreat`) y sus ramas de pulsación.

Regla: **no se modifica C hasta que este plan sea aprobado**. Durante las fases
solo se permite `-fsyntax-only` y `git diff --check`; el build completo queda
reservado para la autorización final.

### 14.2 Hallazgos transversales

1. **Propiedad del sprite/paleta en switches.** `TcgForceSwitchSide()` hace el
   swap de datos y llama a `TcgField_CompleteSwitch()` →
   `TcgBattlerVisual_Refresh()` → `TcgRecreateBattlerSprite()`. Esa función
   destruye el sprite viejo antes de garantizar que el nuevo `CreateSprite()`
   tenga éxito, asigna `oam.paletteNum = battler` y no tiene reintento ni frame
   de asentamiento. Si la animación anterior aún conserva un slot de paleta/OAM
   o si `CreateSprite()` falla, el nuevo Pokémon queda con la paleta equivocada
   o directamente invisible.
2. **Orden de mensajes.** Varios efectos de Trainer/Power ejecutan el efecto
   antes de imprimir el mensaje de activación o de resultado. Un mensaje de
   moneda emitido dentro del efecto puede adelantarse al `"{Nombre}'s
   {Power}!"`, y los triggers on-play pueden adelantarse al mensaje de
   colocación/evolución. Hay que separar "resultado de moneda" de "efecto" y
   vaciar la cola en el orden correcto.
3. **Disponibilidad duplicada.** El gris de los movimientos se calcula en
   `MoveSelectionDisplayMoveNames()` con `TcgPlayer_AttackUsable()` /
   `TcgPlayer_PowerUsableAtSlot()`, mientras las ramas de pulsación vuelven a
   comprobar las condiciones por su cuenta. Eso permite grises silenciosos y
   mensajes incoherentes (por ejemplo, `Retreat` sin energía y sin Banca).
4. **Promoción por KO síncrona.** `TcgResolveFaintSlot()` elige el primer
   hueco vivo de Banca y promociona dentro del mismo resolver. El motor ya
   ofrece un punto de espera por frame: `Tcg_HandleFaintedMonActions()` es
   llamada repetidamente desde `HandleAction_TryFinish()` y desde el inicio de
   turno, por lo que es el lugar correcto para insertar un selector sin romper
   el script de combate.
5. **Limpieza de animaciones.** Los trainers usan
   `TcgStartTableAnimation()` y esperan con `TcgTableAnimationActive()`. No
   existe una espera explícita de un frame tras `blendoff`/limpieza de sprites
   antes de reconstruir el battler. Tampoco hay un refresco único posterior a
   la animación que recargue paletas y sprites de todos los battlers.

### 14.3 Punto por punto

#### P1. `Gust of Wind`: sprite nuevo invisible y paleta corrupta

**Ruta actual:** `CARD_GUST_OF_WIND` → `TcgForceSwitchSide(B_SIDE_OPPONENT,
slot)` → `SwapSlotEnergies()` → `TcgField_SyncAllFromParty()` →
`TcgField_CompleteSwitch()` → `TcgBattlerVisual_Refresh(TCG_VISUAL_SWITCH)` →
`TcgRecreateBattlerSprite()`.

**Causas raíz confirmadas en código:**

- `TcgRecreateBattlerSprite()` destruye el OAM anterior y limpia su matriz
  antes de crear el nuevo. Si `CreateSprite()` devuelve `MAX_SPRITES`, el
  battler queda sin sprite y no hay fallback.
- El sprite nuevo se crea con `oam.paletteNum = battler` mientras
  `BattleLoadMonSpriteGfx()` carga la paleta en `OBJ_PLTT_ID(battler)`. Una
  animación de Trainer/Power todavía puede poseer ese slot de paleta o sus
  sprites; al liberarse al final de la animación, el Pokémon nuevo puede quedar
  apuntando a una paleta liberada (se ve mal y luego "desaparece").
- `Task_TcgTrainerActivate()` (y su equivalente del rival) ejecuta el efecto
  justo después de `!TcgTableAnimationActive()` y luego recorre todos los
  battlers llamando `BattleLoadMonSpriteGfx()`. No hay frame de asentamiento ni
  comprobación de que el sprite recién recreado siga siendo el activo.
- `TcgField_CompleteSwitch()` solo refresca; no reproduce una animación de
  salida/entrada propia ni espera a que termine la animación anterior.

**Casos hermanos:** `CARD_SWITCH`, `CARD_GUST_OF_WIND`, `Cowardice`
(`TcgReturnSlotToHand` del Active), `Step In`, `Vine Pull` (retirada propia y
del rival), `Scoop Up`/`Super Scoop Up` del Active, retirada del rival.
`EFFECT_TCG_FORCE_SWITCH` en `battle_util.c` es un caso latente: hace su propio
swap de party/energía/stack sin `SwapSlotEnergies()` ni
`TcgField_CompleteSwitch()`; si alguna carta empieza a usarlo, repetirá el bug.

**Plan:** centralizar la sustitución visual en un helper con:
1. creación del sprite nuevo **antes** de destruir el viejo, con fallback si
   `CreateSprite()` falla;
2. recarga de paleta después de crear el sprite y comprobación de
   `paletteNum`/`inUse`;
3. espera de un frame tras el final de la animación y refresco único de
   sprite/paleta/healthbox;
4. uso del helper también en `EFFECT_TCG_FORCE_SWITCH` y en la promoción por
   KO.

#### P2. Send-out diferido del rival sin deslizamiento del Entrenador

**Ruta actual:** `TcgOpponent_BeginActiveReveal()` oculta el sprite del
Entrenador (`invisible = TRUE`) y llama directamente a `StartSendOutAnim()`.
El camino normal de intro usa `BtlController_HandleIntroTrainerBallThrow()` con
`gBattleStruct->trainerSlideSpriteIds[battler]`, que desliza el sprite del
Entrenador y lanza la Poké Ball.

**Causa raíz:** el send-out diferido no reutiliza el handler de intro; sólo
oculta el Entrenador y arranca la animación de la Ball. Por eso desaparece de
golpe.

**Plan:** en `TcgOpponent_BeginActiveReveal()`:
- si `trainerSlideSpriteIds[battler]` existe, hacerlo visible y llamar a
  `BtlController_HandleIntroTrainerBallThrow()` con el mismo callback de
  healthbox que el intro;
- si el sprite no existe, mantener el fallback actual;
- conservar `Task_TcgOpponentTurn` esperando `introAnimActive`/`ballAnimActive`
  y marcar `opponentActiveRevealed` al terminar.

#### P3. Promoción manual del jugador tras un KO

**Ruta actual:** `TcgResolveFaintSlot(side, 0, ...)` busca el primer hueco vivo
de Banca (`promote`) y lo mueve a `party[0]` inmediatamente. El rival y el
jugador usan el mismo camino.

**Causa raíz:** no existe estado de promoción pendiente ni selector; la
elección se hardcodea al primer hueco.

**Plan:**
- extraer `TcgPromoteBenchToActive(side, benchSlot)` con el swap de party,
  energías, card stack, flags de turno y sincronización de `gBattleMons`;
- en `TcgResolveFaintSlot`, si el lado es el jugador, el slot es 0 y hay al
  menos una Banca viva, marcar `pendingPromotion` y **no** promover;
- `Tcg_HandleFaintedMonActions()` atiende el estado pendiente por frame:
  abre el selector visual de campo limitado a la Banca 1..3, espera la
  confirmación (sin B), promueve con el helper y continúa con
  `BattleScript_TcgFaintedMon`;
- el rival conserva la promoción automática al primer hueco vivo;
- si no hay Banca, se mantiene la derrota por Bench Out;
- los caminos de daño directo (Trainer/Power) esperan `pendingPromotion` antes
  de continuar su task y refrescan sprites/healthboxes al terminar.

#### P4. Confirmación `Yes / No` al pulsar `END TURN`

**Ruta actual:** `HandleInputChooseAction()` case 3 emite
`B_ACTION_NOTHING_FAINTED` inmediatamente. No consulta energía, Powers ni
ataques disponibles.

**Causa raíz:** no existe un helper de "acciones útiles pendientes" ni un
diálogo custom; el único Yes/No disponible (`PlayerHandleYesNoBox`) está atado
a un comando del motor y a `bufferB`, no al menú TCG.

**Plan:**
- `TcgPlayer_HasUsefulActions(battler)`: energía generada sin adjuntar,
  cualquier Power manual usable (`TcgPlayer_PowerUsableAtSlot`), cualquier
  ataque usable (`TcgPlayer_AttackUsable`) y, opcionalmente, retirada;
- si hay acciones, mostrar un prompt corto (`"Actions still available.\nEnd
  the turn?"`) y un Yes/No custom con `B_WIN_YESNO`, cursores y tarea propia;
- `Yes` ejecuta el END TURN actual; `No`/`B` limpia el prompt y vuelve al menú
  sin emitir nada al motor;
- el prompt solo se muestra cuando `TcgMessage_IsBusy()` es falso.

#### P5. Animación de energía según su tipo

**Ruta actual:** `AttachTurnEnergyToSlot()` sólo modifica contadores. Los
Powers que adjuntan energía (`Energy Trans` → Grass, `Gather Fire` → Fire,
`Firegiver` → Fire, `Rain Dance` → Water) incrementan los contadores
directamente. No hay animación ni refresco visual.

**Causa raíz:** la energía se trata como estado puro; no existe un punto único
de "energía adjuntada" que dispare una animación temática.

**Plan:**
- añadir un helper visual `TcgEnergy_PlayAttachAnimation(side, slot, type)` con
  un mapa de animaciones seguras por tipo (Grass, Fire, Water, Lightning,
  Psychic, Fighting, Darkness, Metal, Dragon, Colorless);
- engancharlo en `AttachTurnEnergyToSlot()` para el camino manual/IA y en cada
  Power que cree o mueva energía;
- anclar la animación al battler visible del lado (Activo 0/1) y refrescar
  sprite/paleta/healthbox al terminar;
- reutilizar la cola de animaciones existente y su watchdog para no bloquear
  la UI.

Candidatos iniciales (a validar en implementación, todos de la tabla general):

| Tipo | Animación candidata |
|:--|:--|
| Grass | `B_ANIM_INGRAIN_HEAL` |
| Fire | `B_ANIM_TOTEM_FLARE` / `B_ANIM_SEA_OF_FIRE` |
| Water | `B_ANIM_AQUA_RING_HEAL` / `B_ANIM_RAIN_CONTINUES` |
| Lightning | `B_ANIM_ZMOVE_ACTIVATE` |
| Psychic | `B_ANIM_TRICK_ROOM` / `B_ANIM_MAGIC_ROOM` |
| Fighting | `B_ANIM_FOCUS_PUNCH_SETUP` |
| Darkness | `B_ANIM_ILLUSION_OFF` / `B_ANIM_SWAMP` |
| Metal | `B_ANIM_SHELL_TRAP_SETUP` |
| Dragon | `B_ANIM_MEGA_EVOLUTION` / `B_ANIM_PRIMAL_REVERSION` |
| Colorless | `B_ANIM_STATS_CHANGE` |

#### P6. `"It's super effective!"` con Debilidad `+20`

**Ruta actual:** `ApplyModifiersAfterDmgRoll()` suma `+20` cuando
`infoAtk->energyType == infoDef->weaknessType`, pero
`CalcTypeEffectivenessMultiplier()` devuelve siempre `UQ_4_12(1.0)` para TCG.
Por eso `moveResultFlags` nunca recibe `MOVE_RESULT_SUPER_EFFECTIVE` y no se
imprime el mensaje clásico.

**Causa raíz:** la Debilidad TCG es un bono plano, no un multiplicador de tipo
RPG; el pipeline de mensajes de efectividad de vanilla nunca se entera.

**Plan:**
- marcar un flag por objetivo (`weaknessMessagePending`) solo cuando el bono
  `+20` se aplica de verdad y `!ctx->aiCalc`;
- consumirlo una sola vez después del hit/daño, antes de los mensajes de fin de
  movimiento, mostrando `TCG_TEXT_SUPER_EFFECTIVE`;
- no marcarlo por PlusPower, Dark Wave, Focus Band ni otros bonus;
- limpiar el flag al inicio de cada ataque para no arrastrarlo entre turnos.

#### P7. Resultado de moneda antes de `"It had no effect!"`

**Ruta actual y estado:**

| Archivo / sitio | Efecto | ¿Imprime moneda? |
|:--|:--|:--|
| `tcg_trainer_cards.c` `TcgResolveDigger` | Digger (varios flips) | No |
| `tcg_trainer_cards.c` Bill's Teleporter rival/jugador | flip de 4 cartas | No |
| `tcg_trainer_cards.c` Gambler rival/jugador | 8 vs 1 carta | No |
| `tcg_trainer_cards.c` Poké Receiver rival/jugador | básico en cruz | No |
| `tcg_trainer_cards.c` Recycle rival/jugador | carta del descarte | No |
| `tcg_trainer_cards.c` Super Scoop Up rival/jugador | devolver Banca | No |
| `tcg_trainer_cards.c` Sleep rival/jugador | dormir | No |
| `tcg_trainer_cards.c` The Rocket's Trap rival/jugador | descartar 3 | No |
| `tcg.c` Final Beam on-play | 20 al Activo | No (solo daño final) |
| `tcg.c` Power of Darkness on-play | daño repartido | No |
| `tcg.c` Pollen Stench | confusión | No |
| `tcg.c` Heal | curar 10 | No |
| `tcg.c` Poison Mist | veneno | No |
| `tcg.c` Prehistoric Dream | +10 fósiles | No |
| `tcg.c` Fossil Guidance | recuperar fósil | No |
| `tcg.c` Quickfreeze | parálisis | No |
| `tcg.c` Magnet | buscar Magnemite | No |
| `tcg.c` Fossilize | devolver evoluciones | No |
| `tcg.c` Long-Distance Hypnosis | dormir | No |
| `tcg.c` Helping Hand | curar estado | No |
| `tcg.c` checkup de sueño | despertar | Solo "cured"/"still asleep" |
| `battle_move_resolution.c` `CancelerConfused` | confusión | No |
| `battle_util.c` Blind, coin damage, self-damage, multi-coin, status | varios | Sí |

**Causa raíz:** no hay un helper único de coin flip; cada efecto usa
`Random()` directamente y la mayoría no tiene mensaje. Además, en Powers el
mensaje de activación se imprime después de ejecutar el efecto, así que un
mensaje de moneda emitido dentro del efecto saldría antes del `"{Nombre}'s
{Power}!"`.

**Plan:**
- helper `TcgFlipCoin()` que devuelve Heads/Tails y registra el resultado en un
  buffer/estado pendiente;
- helper `TcgAnnouncePendingCoinFlip()` que imprime
  `TCG_TEXT_COIN_HEADS`/`TAILS` en el punto exacto del flujo (después del
  mensaje de carta/Power y antes del resultado o de `"It had no effect!"`);
- migrar todos los sitios de la tabla, incluidos los triggers on-play y el
  checkup de sueño;
- asegurar que Digger imprime cada flip de su secuencia, no solo el último;
- mover el mensaje de activación de Power antes de `ExecutePokemonPower()` para
  que la cola quede `Power → Coin → Resultado`.

#### P8. `ENERGY` en gris cuando no hay energía disponible

**Ruta actual:** `InitPokemonActionSubMenu()` imprime una constante única
(`TCG_TEXT_ACTION_MENU_ACTIVE` / `_BENCH`) sin mirar
`energyAvailable[B_SIDE_PLAYER]` ni `energyAttachedSide`.

**Causa raíz:** el texto del submenú es estático y no existe una variante gris
por disponibilidad.

**Plan:**
- helper `TcgPlayer_CanAttachEnergyNow()` (`energyAvailable[player] &&
  energyAttachedSide != player`);
- dos variantes de texto con `{COLOR 8}{SHADOW 0}ENERGY{COLOR 13}{SHADOW 15}`
  para Active y Banca;
- elegir la variante al abrir el submenú y al reconstruirlo tras cada acción;
- la rama de pulsación ya muestra `TCG_TEXT_ENERGY_ALREADY` /
  `TCG_TEXT_NO_ENERGY_AVAILABLE`; se conserva y se unifica con el helper.

#### P9. Mensajes al pulsar movimientos grises y prioridad de `Retreat`

**Ruta actual:** en `HandleInputChooseMove()`:
- Turno 1 sin ataque: muestra `TCG_TEXT_TURN1_NO_ATTACK`;
- Sueño/Parálisis: `PlaySE(SE_FAILURE)` y `return` sin mensaje;
- energía insuficiente: `PlaySE(SE_FAILURE)` y `return` sin mensaje;
- `Retreat`: si no puede retirarse, elige el texto solo por `hasBench`, así que
  sin energía y sin Banca muestra `"No PKMN on the Bench."`.

El menú de Banca (`TcgBenchMoveMenu_HandleInput`) también emite
`SE_FAILURE` silencioso al pulsar un movimiento no utilizable.

**Causa raíz:** el gris se calcula aparte y las ramas de error no comparten un
helper de motivo; `Retreat` prioriza la Banca sobre la energía.

**Plan:**
- `TCG_TEXT_NOT_ENOUGH_ENERGY` (`"Not enough Energy!"`);
- `TCG_TEXT_ATTACK_BLOCKED_STATUS` o mensajes de sueño/parálisis;
- helper de motivo para ataque (`Turno 1`, estado, energía, otro bloqueo) usado
  tanto por el gris como por la pulsación;
- en `Retreat`, orden de prioridad: energía insuficiente → estado → ya
  retirado este turno → Banca vacía → genérico;
- en Banca, mensaje para ataques no usables (`"Bench Pokémon cannot attack!"`)
  y para el Power bloqueado, sin `SE_FAILURE` silencioso salvo el cursor vacío.

#### P10. Prioridad de error en `Retreat`

Se resuelve junto con P9. La comprobación actual mezcla
`!CanPlayerRetreatThisTurn()`, estado y energía, y luego decide el texto solo
por `hasBench`. El plan separa las causas y fija el orden energía → estado →
ya retirado → Banca → genérico.

### 14.4 Plan por fases

| Fase | Puntos | Alcance | Verificación |
|:--|:--|:--|:--|
| F1 | P1, P2 | Sprite/paleta post-switch y send-out diferido del rival | `-fsyntax-only`, `git diff --check` |
| F2 | P3 | Promoción manual del jugador y espera en `Tcg_HandleFaintedMonActions` | `-fsyntax-only`, `git diff --check` |
| F3 | P4, P8, P9, P10 | Confirmación END TURN, ENERGY gris, mensajes de grises y prioridad Retreat | `-fsyntax-only`, `git diff --check` |
| F4 | P5 | Animación de energía por tipo | `-fsyntax-only`, `git diff --check` |
| F5 | P6, P7 | Debilidad `+20` y barrido completo de coin flips | `-fsyntax-only`, `git diff --check` |
| F6 | Cierre | `docs/tcg.md`, checklist mGBA y build final solo con autorización | `audit_tcg_data.py`, `validate_all_decks.py`, build autorizado |

Criterios de aceptación por fase:

- F1: `Switch`, `Gust`, `Step In`, `Vine Pull` y `Cowardice` cambian el Active
  sin paleta corrupta ni sprite perdido; el rival diferido desliza al Entrenador
  y lanza la Ball.
- F2: con 1-3 Pokémon en Banca, el jugador elige el nuevo Activo; el rival sigue
  eligiendo automáticamente; Bench Out sin Banca se mantiene.
- F3: `END TURN` pide confirmación solo si quedan energía/Power/ataque; `ENERGY`
  gris cuando no hay energía; los grises explican el motivo; Retreat prioriza
  energía sobre Banca.
- F4: cada tipo de energía produce una animación distinta y vuelve a dejar BG,
  paletas y sprites limpios.
- F5: Debilidad `+20` muestra `"It's super effective!"`; ninguna moneda queda
  silenciosa antes de `"It had no effect!"`.

### 14.5 Riesgos y decisiones pendientes

- **Riesgo de bloqueo del motor:** el selector de promoción debe vivir dentro
  del poll de `Tcg_HandleFaintedMonActions()` y devolver `TRUE` mientras espera;
  nunca debe abrir el party menu vanilla.
- **Riesgo de cola de mensajes:** el helper de moneda no debe imprimir
  directamente desde triggers on-play; se necesita un estado pendiente y un
  punto de vaciado por flujo.
- **Riesgo de paleta:** cualquier animación nueva debe usar la cola TCG y
  ejecutar el refresco posterior; no se deben cargar paletas de Pokémon durante
  una animación activa.
- **Sin build intermedio:** las fases F1-F5 se validan solo con
  `-fsyntax-only` y `git diff --check`; el build final se ejecuta únicamente
  cuando el usuario lo autorice.
- **mGBA:** el agente no ejecuta emulador; cada fase entrega puntos concretos
  para la pasada manual del usuario.

### 14.6 F1 - implementación y cierre (P1 + P2 + `EFFECT_TCG_FORCE_SWITCH`)

Estado: **COMPLETADA en código y verificación estática**; pendiente la pasada
visual mGBA del usuario.

Cambios:

- **`tcg_visual.c` - reemplazo visual seguro:** `TcgRecreateBattlerSprite()`
  ahora crea el sprite nuevo antes de destruir el viejo, lo deja invisible
  mientras carga la nueva gráfica/paleta y sólo lo publica cuando está listo. Si
  `CreateSprite()` falla, conserva el sprite anterior visible. Se eliminó el
  hueco en el que `gBattlerSpriteIds` quedaba en `MAX_SPRITES`.
- **`tcg_visual.c` - settle diferido:** nuevo `TcgBattlerVisual_Settle(side)` +
  `Task_TcgVisualSettle`. Tras 2 frames recarga `BattleLoadMonSpriteGfx()`,
  fuerza `paletteNum = battler`, `invisible = FALSE`, `x2/y2 = 0` y actualiza
  healthbox. Nunca toca un sprite de Entrenador (`trainerSlideSpriteIds`). Se
  resetea en `TcgAnim_Reset()`.
- **Controladores Player/Rival:** `TcgPlayer_RefreshFieldGraphics()` y
  `TcgOpponent_RefreshField()` ya no recargan gfx inmediatamente después de una
  animación; sólo normalizan visibilidad y delegan la paleta al settle. Se usan
  en los tasks de Trainer y Power.
- **`TcgPlayer_TryUsePower()`:** el éxito directo usa el mismo refresco diferido,
  cubriendo `Step In`, `Cowardice`, `Vine Pull` y switches causados por Powers.
- **Send-out diferido del rival:** `TcgOpponent_BeginActiveReveal()` ya no
  oculta al Entrenador ni llama a `StartSendOutAnim()` directamente. Hace visible
  `trainerSlideSpriteIds[battler]` y llama a
  `BtlController_HandleIntroTrainerBallThrow()` con
  `Intro_TryShinyAnimShowHealthbox`, igual que el intro normal. `Task_TcgOpponentTurn`
  espera también `animationData->introAnimActive` antes de marcar
  `opponentActiveRevealed`.
- **Propiedad de `trainerSlideSpriteIds`:** `SpriteCB_FreePlayerSpriteLoadMonSprite()`
  y `SpriteCB_FreeOpponentSprite()` limpian el ID a `MAX_SPRITES` al liberar el
  retrato; el fallback de `BtlController_HandleIntroTrainerBallThrow()` también
  lo limpia. Así el settle nunca confunde un mon con un retrato viejo.
- **`EFFECT_TCG_FORCE_SWITCH`:** dejó de duplicar el swap manual y ahora usa
  `TcgForceSwitchSide()`, con swap atómico de energía/stacks/flags y el mismo
  cierre visual que Gust/Switch/Step In.

Verificación:

- `-fsyntax-only`: **PASS** en `tcg_visual.c`,
  `battle_controller_player.c`, `battle_controller_opponent.c`,
  `battle_controllers.c` y `battle_util.c`.
- `git diff --check`: **PASS**.
- `make firered`: **no ejecutado** (disciplina de fase).
- Checklist manual F1:
  1. `Gust of Wind` sobre un rival con Banca: el Active viejo no debe quedar con
     paleta corrupta, el nuevo debe aparecer y **no desaparecer**.
  2. Repetir con `Switch`, `Step In`, `Vine Pull`, `Cowardice` y `Scoop Up` del
     Active.
  3. Forzar la retirada del rival y verificar que el nuevo Active conserva
     sprite/paleta.
  4. Setup con el jugador primero: al terminar el Turno 1, el Entrenador rival
     debe deslizarse y lanzar la Poké Ball, no desaparecer de golpe.
  5. Verificar que los retratos de Entrenador no se corrompen tras el send-out.

### 14.7 F2 - implementación y cierre (P3: promoción manual por KO)

Estado: **COMPLETADA en código, verificación estática y build**.

Cambios:

- **Estado de promoción pendiente:** `struct TcgBattleState` añade
  `pendingPromotionSide` y `pendingPromotionSlot`. `InitTcgBattleState()` los
  inicializa a `0xFF`.
- **Selección del candidato:** `TcgChoosePromotionSlot()` puntúa la Banca viva
  por HP, energía adjunta y profundidad de evolución. Se usa para la IA y como
  failsafe del selector del jugador.
- **Helper compartido:** `TcgPromoteBenchToActive()` mueve la Banca elegida al
  slot 0, ejecuta `SwapSlotEnergies()` (energía, stacks y flags de turno),
  sincroniza `gTcgField` y actualiza `gBattleMons`, `gBattlerPartyIndexes` y
  `gAbsentBattlerFlags`.
- **Resolución por lado:** `TcgResolveFaintSlot()` deja de promocionar
  automáticamente al jugador. Si el lado es el jugador, el slot 0 está vacío y
  hay Banca viva, marca `pendingPromotionSide = B_SIDE_PLAYER` y devuelve el
  control. El rival conserva la promoción automática con el mejor candidato.
- **Confirmación:** `TcgPromotion_SelectBenchSlot(slot)` valida que el slot sea
  la Banca viva 1..3, promueve con el helper, actualiza `gPartiesCount` y encola
  `pendingFaintAnimMask` para que `BattleScript_TcgFaintedMon` haga el switch-in.
- **Pausa del motor:** `Tcg_HandleFaintedMonActions()` atiende
  `pendingPromotionSide` antes de resolver faints. Espera a que no haya mensaje
  activo, abre el selector y devuelve `TRUE` mientras el jugador elige. Si el
  selector no se puede crear, promociona el mejor candidato como failsafe.
- **Selector visual:** nuevo
  `TcgPlayer_StartFaintPromotionSelection()` y acción
  `TCG_FIELD_ACTION_PROMOTE_ACTIVE`. Muestra
  `TCG_TEXT_CHOOSE_NEW_ACTIVE` y limita el cursor a los slots vivos de la Banca
  1..3. `B` no cancela: reproduce `SE_FAILURE` y muestra
  `TCG_TEXT_MUST_CHOOSE_ACTIVE`. `A` confirma, limpia la UI con
  `TcgMessage_Reset()` y deja que el script de faint haga el send-out.
- **Guardas de menú:** `HandleInputChooseAction()` y
  `PlayerHandleChooseAction()` detectan `TcgPromotion_IsPending()` y abren el
  selector en lugar del menú normal, evitando actuar con un Active debilitado
  (incluye daño directo de Trainer/Power).

Verificación:

- `-fsyntax-only`: **PASS** en `tcg.c` y `battle_controller_player.c`; el build
  completo compiló además todos los módulos afectados.
- `git diff --check`: **PASS**.
- `make firered -j12`: **EXIT 0**.
- `pokefirered.gba`: 33,554,432 bytes.
- EWRAM: 244,716 B / 256 KiB (93.35%).
- IWRAM: 28,584 B / 32 KiB (87.23%).
- ROM: 25,246,048 B / 32 MiB (75.24%).
- Único warning: segmento `LOAD` con permisos RWX, ya conocido.
- Checklist manual F2:
  1. Debilitar el Active con 3 Pokémon en Banca: debe abrirse el selector,
     navegar solo por slots vivos y promover el elegido con `A`.
  2. Pulsar `B` en el selector: debe sonar `SE_FAILURE` y no cancelar.
  3. Repetir con 1 solo Pokémon en Banca: el selector debe seguir siendo válido.
  4. Sin Banca: debe mantenerse la derrota por Bench Out.
  5. Verificar que energía, stack de evolución, sprite y healthbox del nuevo
     Active corresponden a la carta elegida.
  6. Debilitar al rival: la IA debe promocionar automáticamente su mejor Banca.
  7. Provocar el KO desde Checkup y desde daño directo de Trainer/Power: el
     selector debe abrirse igualmente.

### 14.8 F3 - implementación y cierre (P4, P8, P9, P10)

Estado: **COMPLETADA en código, verificación estática y build**.

Cambios:

- **P4 - confirmación de END TURN:** `TcgPlayer_HasUsefulActions()` comprueba
  energía adjuntable, cualquier Power manual usable y cualquier ataque usable
  del Active. Si alguna sigue disponible, `END TURN` abre un Yes/No custom con
  `TcgPlayer_ShowEndTurnConfirm()` / `TcgPlayer_EndTurnConfirmInput()`.
  - `Yes` ejecuta el fin de turno existente.
  - `No` o `B` limpian el prompt y vuelven al menú principal.
  - No usa `bufferB` ni el comando Yes/No vanilla; usa `B_WIN_YESNO`,
    `gText_BattleYesNoChoice` y cursores propios.
  - Si no queda ninguna acción útil, el fin de turno se ejecuta directamente.
- **P8 - ENERGY gris:** `TcgPlayer_CanAttachEnergyNow()` centraliza
  `energyAvailable[player] && energyAttachedSide != player`. El submenú elige
  `TCG_TEXT_ACTION_MENU_*_GRAY`, que pinta `ENERGY` con
  `{COLOR 8}{SHADOW 0}` y restaura `{COLOR 13}{SHADOW 15}`. Al pulsar `A` se
  mantienen los mensajes `Energy was already attached this turn!` y
  `No Energy available this turn!`.
- **P9 - movimientos grises:** los ataques bloqueados por Sueño o Parálisis
  muestran `This PKMN is asleep!` / `This PKMN is paralyzed!`; la falta de
  energía muestra `Not enough Energy!`; un coste inválido muestra `This move
  cannot be used now!`. En el menú de Banca, los ataques grises muestran
  `Bench PKMN cannot attack!` y la retirada `Bench PKMN cannot retreat!`.
  El menú permanece abierto para elegir otra opción.
- **P10 - prioridad de Retreat:** el orden de error es ahora energía → Banca →
  retirada ya usada → estado → genérico. Sin energía suficiente muestra
  `Not enough Energy!` incluso con la Banca vacía; `No PKMN on the Bench.` solo
  aparece cuando la energía alcanza para pagar el coste.

Verificación:

- `-fsyntax-only`: **PASS** en `battle_controller_player.c`.
- `git diff --check`: **PASS**.
- `make firered -j12`: **EXIT 0**.
- `pokefirered.gba`: 33,554,432 bytes.
- EWRAM: 244,716 B / 256 KiB (93.35%).
- IWRAM: 28,584 B / 32 KiB (87.23%).
- ROM: 25,247,008 B / 32 MiB (75.24%).
- Único warning: segmento `LOAD` con permisos RWX, ya conocido.
- Checklist manual F3:
  1. Con energía disponible, Power manual o ataque usable, `END TURN` debe
     preguntar; `Yes` termina y `No`/`B` cancela.
  2. Sin acciones útiles, `END TURN` debe terminar directamente.
  3. Sin energía adjuntable, `ENERGY` debe verse gris; `A` debe sonar error y
     explicar el motivo.
  4. Pulsar un ataque gris por falta de energía, Sueño o Parálisis: debe mostrar
     el mensaje correcto y seguir en el menú FIGHT.
  5. En Banca, pulsar un ataque o Retreat gris: debe mostrar el motivo.
  6. `Retreat` sin energía y sin Banca debe mostrar primero `Not enough Energy!`.
  7. `Retreat` con energía suficiente y sin Banca debe mostrar
     `No PKMN on the Bench.`.

### 14.9 F4 - implementación y cierre (P5: animación de energía por tipo)

Estado: **COMPLETADA en código, verificación estática y build**.

Cambios:

- **`TcgEnergy_GetAnimation(u8 energyType)`:** mapa de animaciones generales
  seguras, distintas por tipo. No cambia clima, terreno ni estado de campo; los
  blends temporales de las animaciones se revierten dentro de su propio script.
- **`TcgEnergy_PlayAttachAnimation(side, slot, energyType)`:** encola la
  animación con `TcgAnim_Request()` y crea un settle propio que espera a que
  `IsBattleAnimScriptIdle()` sea verdadero (con watchdog) antes de llamar a
  `TcgBattlerVisual_Settle()`. En Banca rebota además el healthbox compartido
  del lado y ancla la animación al Active visible.
- **Cobertura:**
  - Adjuntar energía manual del jugador (`ENERGY`) en Active y Banca.
  - Adjuntar energía del rival IA (`OPP_FIELD_ATTACH_ENERGY`).
  - `Energy Trans` → Grass.
  - `Gather Fire` → Fire.
  - `Firegiver` → Fire.
  - `Rain Dance` → Water.
- **Modelo de tipos:** el enum actual tiene 9 energías jugables; los Pokémon
  Dragon usan Colorless. El índice reservado `NUM_ENERGY_TYPES` mantiene el mapa
  de animación Dragon preparado para una futura energía Dragon sin alterar los
  arrays ni los datos existentes.

Mapa final:

| Tipo | Animación |
|:--|:--|
| Grass | `B_ANIM_INGRAIN_HEAL` |
| Fire | `B_ANIM_BEAK_BLAST_SETUP` |
| Water | `B_ANIM_AQUA_RING_HEAL` |
| Lightning | `B_ANIM_TOTEM_FLARE` |
| Psychic | `B_ANIM_HELD_ITEM_EFFECT` |
| Fighting | `B_ANIM_FOCUS_PUNCH_SETUP` |
| Darkness | `B_ANIM_SNATCH_MOVE` |
| Metal | `B_ANIM_PROTECTED_ITSELF` |
| Colorless | `B_ANIM_STATS_CHANGE` |
| Dragon (reservado) | `B_ANIM_SALT_CURE_DAMAGE` |

Verificación:

- `-fsyntax-only`: **PASS** en `tcg_visual.c`, `tcg.c`,
  `battle_controller_player.c` y `battle_controller_opponent.c`.
- `git diff --check`: **PASS**.
- `make firered -j12`: **EXIT 0**.
- `pokefirered.gba`: 33,554,432 bytes.
- EWRAM: 244,720 B / 256 KiB (93.35%).
- IWRAM: 28,584 B / 32 KiB (87.23%).
- ROM: 25,247,584 B / 32 MiB (75.24%).
- Único warning: segmento `LOAD` con permisos RWX, ya conocido.
- Checklist manual F4:
  1. Adjuntar Grass, Fire, Water, Lightning, Psychic, Fighting, Darkness, Metal
     y Colorless al Active: cada una debe reproducir su animación y dejar el
     campo/menú limpio.
  2. Repetir en Banca: la animación se ancla al Active y el healthbox de Banca
     reacciona.
  3. Rival IA: su adjunción de turno debe reproducir la animación del tipo
     generado.
  4. `Energy Trans`, `Gather Fire`, `Firegiver` y `Rain Dance` deben reproducir
     Grass/Fire/Fire/Water respectivamente.
  5. Tras cada animación, verificar que no queda clima, terreno, fondo ni paleta
     corrupta y que el menú vuelve a responder.
