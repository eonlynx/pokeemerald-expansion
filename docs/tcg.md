# Pokémon FireRed TCG Pocket Edition — Technical Reference

This document describes the final architecture of the TCG Pocket overhaul on top
of `pokeemerald-expansion`. It is the implementation reference; the historical
audit and phase log live in `docs/tcg_overhaul.md`.

The project is 100% English in code, comments, identifiers, data and docs.

---

## 1. Rules Model

- **20-card decks.** A deck is always exactly 20 card IDs. Energy cards do not
  exist in the deck.
- **Two-battler singles.** Every TCG battle is normalized to one Active Pokémon
  per side. The Bench is TCG state (party slots 1..3), never extra engine
  battlers.
- **Supported battle types.** Wild and trainer battles are supported. Link and
  recorded-link battles are rejected in `CB2_InitBattle()` and fail closed back
  to the field.
- **Turn structure.** One engine round is one side's turn. The inactive side
  immediately returns `B_ACTION_NOTHING_FAINTED`. The player draws one card and
  rolls one Energy Zone energy at the start of each of their turns.
- **First turn.** The player going first cannot attack and receives no Energy.
  The player going second has a normal first turn with Energy and may attack.
- **Energy attachment.** The generated Energy may be attached to any Pokémon in
  play (Active or Bench) once per turn, and only through the manual ENERGY
  action. Attacking or retreating never consumes or auto-attaches the Energy
  Zone energy.
- **Retreat.** One retreat per turn. The retreat cost is paid when the switch
  actually executes, not when the party menu is opened. A zero-cost retreat
  still consumes the once-per-turn retreat. A manual retreat is forbidden while
  the Active is Asleep or Paralyzed or while the opponent's Active has Guard;
  Switch, Gust of Wind and attack-driven switches still work.
- **Evolution.** A Pokémon cannot evolve on the turn it was placed, cannot
  evolve on either player's first turn, and can evolve at most once per turn.
  Evolution preserves accumulated damage and Energy, clears Special Conditions
  and all attack residuals, and resets the card's once-per-turn Power flag.
- **Damage.** Card attacks use flat printed damage. Weakness is a flat +20 only
  for the Active Pokémon. Bench damage is never modified by weakness. TCG
  attacks never miss because of an RPG accuracy stat; failure comes only from
  the card's own coin flip/effect, a TCG blind/protection effect, or a Special
  Condition such as Sleep, Paralysis or Confusion.
- **Special Conditions.** Poison deals 10 HP during checkup; Burn deals 20 HP
  and has a 50% coin flip to cure; Sleep has a 50% coin flip to wake; Paralysis
  lasts through the owner's next turn; Confusion is a 50% attack failure with no
  recoil.
- **Prizes.** Standard Pokémon award 1 prize point; explicitly flagged rare
  shiny cards award 2; Clefairy Doll and Mysterious Fossil award 0.
  - Trainer battles: the player needs `N` prizes (the trainer's fielded cards),
    while the trainer needs `max(3, N)`.
  - Wild battles: the player needs 1 prize (KO the wild Pokémon); the wild
    Pokémon needs 3.
- **Bench Out.** If the Active Pokémon is Knocked Out and there is no living
  Bench Pokémon, that side loses immediately. The battle text system reports it
  as a Bench Out. A simultaneous double Bench Out is a draw, and Bench Out takes
  priority over prize completion in the same faint pass.
- **Hand and deck limits.** The hand holds up to 10 cards. There is no
  deck-out loss; a draw from an empty deck simply does nothing. Effects that
  return a card to hand or deck refuse to remove the source card when the
  destination is full, so no card can disappear.
- **Deck construction.** Maximum 2 copies per card and per species, at least
  one real Basic Pokémon, and no evolution orphans. This is intentionally
  stricter than a raw per-card-name reading.

---

## 2. Module Ownership

| Module | Responsibility |
|:--|:--|
| `src/tcg.c` / `include/tcg.h` | Card database access, deck validation, `TcgBattleState`, turn/Energy flow, prizes, faints, Trainer/Power effects, battle setup, field/Power selectors. |
| `src/tcg_attack_rules.c` / `include/tcg_attack_rules.h` | Data-driven `TcgAttackRule` table (195 entries) and damage/post resolvers for the 21 Bench/switch families, the 32 reference discrepancies and the H4.5 redesigns. |
| `src/tcg_turn.c` / `include/tcg_turn.h` | `TcgTurn`: active side, busy lock, side toggle, end-of-turn Energy reset and turn banners. |
| `src/tcg_flow.c` / `include/tcg_flow.h` | `TcgFlowGuard`: pure progress-aware watchdog deadlines used by the player controller (`TCG_FLOW_PLAYER_HANG_FRAMES`, `TCG_FLOW_PLAYER_RECOVER_FRAMES`, `TCG_FLOW_PLAYER_UI_RETURN_FRAMES`, `TCG_FLOW_DIGGER_MAX_FLIPS`). |
| `src/tcg_message.c` / `include/tcg_message.h` | `TcgMessage` / `TcgUi`: persistent per-window message queue, BG0 scroll save/restore, printer cancellation, input cooldown, watchdog and safe automatic advance; central battle palette restore (`TcgUi_RestoreBattlePalettes`). |
| `src/tcg_cursor.c` / `include/tcg_cursor.h` | `TcgCursor`: shared private BG palette 6 for all TCG battle cursors. |
| `src/tcg_hand.c` / `include/tcg_hand.h` | `TcgHand`: the player's 10-card hand as card IDs. Independent from `struct Pokemon`. |
| `src/tcg_field.c` / `include/tcg_field.h` | `TcgField`: card identity, evolution stack and per-slot turn metadata for the four field slots per side. |
| `src/tcg_bench_ui.c` / `include/tcg_bench_ui.h` | `TcgBenchUi`: selection/arrow helper with fail-closed OBJ palette loading and battle-exit cleanup. The visible bench background is the original healthbox pair from `battle_interface.c`. |
| `src/party_menu.c` | TCG HAND browser: backs up the real field, projects the six visible `TcgHand` cards into the party screen, and resolves play/evolve/Trainer actions. |
| `src/tcg_mon.c` / `include/tcg_mon.h` | `TcgMon`: the single card <-> `Pokemon` / `BoxPokemon` projection contract. |
| `src/tcg_card_icons.c` / `include/tcg_card_icons.h` | `TcgCardIcon`: one shared 15-color item atlas (single OBJ palette), pixel remap, fail-closed sprite creation and per-species mon icon palette checks. |
| `src/tcg_visual.c` / `include/tcg_visual.h` | Battle presentation helpers: Active/Bench sprite restoration, switch transitions, animation table playback and cleanup (BG scroll/textbox/battler/healthbox/palette restoration). |
| `src/tcg_trainer_rules.c` / `include/tcg_trainer_rules.h` | Single 48-card rules table: target mode, `canUse`, consume policy, animation and player/opponent execution dispatch, plus 15 selector-list filters. |
| `src/tcg_trainer_cards.c` | All 48 Trainer card effects for both player and opponent, including 15 interactive selectors and stack/card conservation. |
| `include/tcg_message.h` | Every player-visible TCG battle literal and the shared message formatters. |
| `src/pokemon_storage_system.c` | TCG PC deck storage. The legacy Move Items mode has been removed. |

## 3. Data Contracts

### 3.1. `struct TcgCardInfo`

Defined in `include/tcg.h` and generated into `src/data/tcg_cards.h`.

- `cardId`: internal database key.
- `setCode` / `setNumber`: printed set-local card number.
- `name`, `description`: English card text.
- `species`, `preEvoSpecies`: species projection and evolution requirement.
- `cardType`: Basic, Stage 1, Stage 2, Trainer Item, Trainer Supporter.
- `energyType`, `weaknessType`, `retreatCost`, `maxHp`.
- `pokemonPowerId`, `powerName`, `powerDescription`.
- `move1` / `move2`, their costs, flat damage and card-specific effects.
- `equivItemId`: vanilla item used for the card icon/summary.
- `isRareShiny`: explicit 2-prize flag; rarity alone never sets it.

### 3.2. `TcgMon` projection

`TcgMon` is the only place allowed to translate a card into a `Pokemon` or
`BoxPokemon`.

- `TcgMon_GetCardMaxHp(cardId)` returns the card HP (default 50).
- `TcgMon_InitBoxMonFromCard()` writes species, card ID, HP, level and the
  minimum stats needed by the engine.
- `TcgMon_ProjectBoxMon()` reconstructs the battle `Pokemon` from the box data.
- `BoxPokemon` has no current HP field. Current HP is derived from
  `maxHp - hpLost`, and status is always 0 for a card projection.
- Card projections explicitly clear RPG abilities and held items. Pokémon
  Powers are card metadata, not engine abilities.
- `GetBattlerAbility()` and `GetBattlerHoldEffect()` return
  `ABILITY_NONE` / `HOLD_EFFECT_NONE` globally in TCG.

### 3.3. `struct TcgBattleState`

Lives in EWRAM. It owns:

- prize points/targets and pending prize notices;
- Energy Zone types, generated/attached Energy and per-slot Energy counts;
- evolution/placement turn tracking;
- the evolution under-card stack (`fieldCardStack`/`fieldCardDepth`);
- hand/deck/discard piles for both sides;
- pending Trainer card/target and the interactive selections
  (`pendingTrainerSelections[3]`, `pendingTrainerSelectionCount`);
- pending Power id/source/target and the interactive Power selections
  (`pendingPowerSelections[3]`, `pendingPowerSelectionCount`);
- pending switch damage, pending Final Beam damage and Bench Out state;
- attack residuals: `plusPowerBonus`, `defenderBonus`, `attackShield`,
  `nextAttackBoost`/`nextAttackBoostTurn`, `halveNextDamage`, `blindTarget`,
  `fossilBonus`, per-slot `slotTypeOverride`, `attackLockedSide`,
  `trainerLockedSide`, `powerBlockedSide`, `skipDrawSide`;
- the pending Bench-sniper side/damage/target/confirmation pair used by the
  pre-attack selector;
- the explicit battle phase: `TCG_PHASE_INTRO`, `TCG_PHASE_CHOOSE_ACTIVE`,
  `TCG_PHASE_BATTLE`.

The saved overworld party remains in `gParties`; `TcgField` synchronizes card
metadata while `gBattleMons` receives the engine projection.

### 3.4. `struct TcgDeck`

`SaveBlock1` stores up to 14 custom decks plus the active deck selector:

```c
struct TcgDeck customDecks[MAX_CUSTOM_DECKS];
u8 currentDeckIndex;
bool8 isCurrentDeckDefault;
u32 unlockedDefaultDecksMask;
```

Each deck has a 16-byte name, a wallpaper ID and 20 card IDs (0 = empty slot).

---

## 4. Battle Lifecycle

### 4.1. Setup and intro

1. `CB2_InitBattle()` rejects link and recorded-link battles for TCG.
2. `TcgBattle_NormalizeFormat()` forces a two-battler singles battle.
3. `InitTcgBattleState()` builds the player's opening hand, remaining deck,
   opponent hand/deck, Energy Zone types and prize targets.
4. Trainer parties are converted to card projections; wild Pokémon receive a
   random card for their species.
5. `battle_main.c` prints the 5-card draw and the first-turn coin flip.
6. The player chooses the opening Basic through the party-screen HAND in
   `TCG_PHASE_CHOOSE_ACTIVE`. The chosen card is placed in field slot 0, then
   the phase advances to `TCG_PHASE_BATTLE`.

### 4.2. Turn loop

`BeginTcgTurn(side)` runs once per side:

- draws one card;
- advances the Energy Zone and stores the generated type;
- leaves the generated Energy available for the side to attach;
- resets once-per-turn flags (retreat, Supporter, Power, Energy attachment).

The player attaches Energy manually from the field submenu. The opponent's
tactical AI chooses the target in `TcgOpponent_ChooseEnergySlot()`; it no longer
dumps Energy onto the Active automatically. Wild Pokémon still receive their
scripted opening Energy so their first attack is usable.

`Task_TcgTurnStartMessage()` shows pending prize notices, the generated Energy
and the opponent's attachment before the player action menu is built.

### 4.3. Action menu and field selection

The root menu is `PLAY / DECK / HAND / END TURN`. `PLAY` opens field
selection, starting on the player Active. The Active submenu is
`FIGHT / ENERGY / SUMMARY / DONE`; a Bench slot with a manually activatable
Power uses `POWER / ENERGY / SUMMARY / DONE` (otherwise
`----- / ENERGY / SUMMARY / DONE`). Selecting `FIGHT` opens the move/retreat
list. Selecting `POWER` activates the Bench card's Power after the same status,
Goop Gas and once-per-turn checks used by the Active. Selecting `ENERGY`
attaches the turn Energy to the chosen slot. `SUMMARY` opens the card summary
and returns to battle. `HAND` opens the party-screen hand; `DECK` opens deck
storage; `END TURN` shows the end-turn message and passes the turn.

Trainer and Supporter cards are played from the party-screen HAND. The hand
view removes the card and stores it in `pendingTrainerCard`. Targeted cards
enter the battlefield target-selection task; B cancels and returns the card to
hand. Non-targeted cards go directly to activation.

### 4.4. Trainer activation

Player:

1. `"{Player} played\n{Card}!"` in `B_WIN_MSG`.
2. Play the card's animation.
3. Resolve the target or the interactive selector (15 selector cards:
   Item Finder, Computer Search, Pokemon Trader, Master Ball, Recycle, Pokemon
   Retransfer/Recall, Bill's PC, Moon Stone, The Boss's Way, Poke Receiver,
   Fossil Excavation, Revive, Max Revive, Pokemon Flute and Nightly Garbage
   Run).
4. `ExecuteTrainerCardEffect(cardId, battler, targetSlot)`.
5. Show the result or `It had no effect!`.
6. Rebuild the action menu.

The selector uses the shared message-window list (`Card x/y`, `A:OK
B:CANCEL`, D-pad cycle); `A` stores the card ID and advances the stage, `B`
calls `TcgTrainerCards_CancelPendingUse()` and returns the unplayed card intact
to hand. The flow watchdog is disarmed while a human is choosing. Any card that
fails to resolve is returned to hand; only consumed cards are recorded in the
discard pile, so 20-card conservation holds across both sides.

Opponent:

1. `"The foe played\n{Card}!"`.
2. `ExecuteOpponentTrainerCardEffect(cardId)` chooses legal targets
   automatically (AI scoring chooses whether to use each card and enforces one
   Supporter per turn, Hay Fever, preconditions and `TcgTrainerRules_CanUse`).
3. Show the result and continue the opponent turn.

### 4.5. Pokemon Powers

All 60 Power ids are classified by `audit_tcg_powers.py`: **26 manually
activatable**, **8 on-play** and **26 passive/continuous**. The Active's
manual Power is selected from its action submenu (the Bench slot with a manual
Power uses the `POWER` label); passive Powers show `This Power is passive.`.

Manual activation checks, in order: actual manual classification and slot
rules (`Helping Hand`/`Step In` Bench-only, `Cowardice` Active-only), Active
Sleep/Paralysis/Confusion, Goop Gas Attack, Toxic Gas, once-per-turn use,
`TcgPower_CanActivate()`, then any target/selection UI. A Power resolution never
emits `B_ACTION_USE_MOVE` or a turn-ending `B_ACTION_NOTHING_FAINTED`: the
animation task and direct path return through `TcgFlow_ReturnToMainMenu()`.
Direct damage calls `TcgHandleDirectFaints()` before returning to the menu.

Selectors and interactive UI:

- **Field target selector:** `Heal` (own damaged Pokemon), `Shift` (another
  living non-Colorless Pokemon, with an opponent fallback) and `Rain Dance`
  (own Water Pokemon) store the confirmed slot in `pendingPowerTargetSlot`.
- **Power picker:** `Matter Exchange` (1 stage, hand card), `Reel In` (up to 3
  stages, Pokemon in discard) and `Special Delivery` (1 stage, hand card) open
  the same message-list picker as Trainers from
  `Task_TcgPlayerPowerAnimation` state 3. Selected card IDs live in
  `pendingPowerSelections[]`; `B` cancels via `TcgPower_CancelPendingUse()`.
  Empty selections (AI/fallback) keep deterministic last-card/newest-first
  behavior.
- **Minimal viewer/notification:** `Peek` is not a card-browser UI; H4.5
  redesigned it to reveal the top deck card, put a Basic onto the Bench if
  there is room, otherwise send that card to the bottom of the deck.

H4.5 original redesigns for the limited port model (no Energy cards in the
20-card deck and Prizes as abstract points):

- `Firegiver` (on play): flip a coin; heads Burns the opponent's Active and
  always attaches 1 Fire Energy to Moltres.
- `Trickery`: reveal the top 2 cards; take a Trainer into hand and put the
  other revealed card on the bottom; otherwise leave the deck unchanged.
- `Matter Exchange`: discard 1 hand card; draw 2 if it was a Pokemon card,
  otherwise draw 1.
- `Special Delivery`: put 1 chosen hand card on top of the deck, then draw 2.
- `Clairvoyance` (passive): at the start of the turn, draw 1 extra card if the
  opponent holds 5 or more cards in hand.
- `Reel In` (on play): recovers up to 3 chosen Pokemon from the discard pile.

Other Power contracts: `Go Underground` blocks attack damage only (Power
damage/counter movement still reaches a Benched Dugtrio); `Energy Burn` is a
continuous query, not a manual activation; `Final Beam` scales 20 damage per
attached Water Energy and is queued until the faint pass finishes; `Dark Wave`
and `Darkness Veil` roll 0/10/20; `Dampening Shield`/`Green Shield` use
field-wide Powers and effective types; `Rebirth` replaces Dark Starmie with a
Basic Staryu from the deck. On-play triggers run from
`TcgTriggerOnPlayPower()`: `Sneak Attack`, `Firegiver`, `Quickfreeze`, `Peal
of Thunder`, `Reel In`, `Healing Wind`, `Summon Minions` and `Power of
Darkness` (Rebirth remains a manual Power).

### 4.6. Checkup, faints and prizes

- End-turn poison/burn use the vanilla healthbar and faint scripts so
  animations remain visible.
- `Tcg_ResolveFaints()` is the single TCG faint resolver. It discards the whole
  evolution stack, clears Energy, awards prizes and promotes the first living
  Bench Pokemon.
- End-of-turn cleanup expires Defender/attack shields, Light Screen halving,
  attack/trainer/Power locks, skip-draw flags and in-turn PlusPower/Blind, and
  keeps a next-attack boost until the owner's following turn.
- Active faints use `BattleScript_TcgFaintedMon`, which never opens the vanilla
  party screen.
- When no Bench Pokemon remain, the side loses immediately and the Bench Out
  text is displayed.
- Prize notices are queued and shown at the start of the next player turn
  (`drew a Prize!`, `drew N Prizes!`, `took all the Prizes!`).

### 4.7. Tactical opponent AI

The reference behaviour was taken from `poketcg/src/engine/duel/ai/` and from
`poketcg2-en/src/engine/bank05.asm` + `bank12.asm` (`AIMainTurnLogic`,
`AIDecidePlayPokemonCard`, `AIDecideEvolution`, `AIProcessEnergyCards`,
`AIDecideWhetherToRetreat`, `AIDecideBenchPokemonToSwitchTo`,
`AIProcessAttacks`, `AIPlayInitialBasicCards`).

`TcgOpponent_ContinueTurn()` is an ordered tactical loop:

1. evolve the best available Pokémon;
2. place a useful Basic, capped at two per turn and never filling the Bench
   just to dump cards;
3. use a Power only when it advances the board;
4. score every Trainer and use the best one above the threshold;
5. attach Energy to the slot that enables the next attack or a key evolution;
6. retreat when the Active is in KO range or cannot attack and the Bench is
   better;
7. attack with the best affordable move.

`TcgOpponent_ScoreTrainer()` scores all 48 Trainers using HP, damage, hand
size, Bench state and attack range. The AI never uses a Trainer whose score is
zero, still enforces one Supporter per turn through
`TcgTrainerRules_CanUse()`, and schedules field actions through a task that
waits for the message and refreshes sprites/healthboxes before continuing.

---

## 5. Battle Text

All player-visible battle strings are centralized in
`include/tcg_message.h`. Controllers and effect code must use `TCG_TEXT_*`
macros and the `TcgMessage_Build*` formatters instead of inline literals.

### 5.1. Routing

| Message class | Source | Window |
|:--|:--|:--|
| Intro draw, first-turn coin flip, opening Active prompt | `STRINGID_TCG_*` in `battle_message.c` | `B_WIN_MSG` |
| Turn Energy, prize notices, opponent attachment | `Task_TcgTurnStartMessage` | `B_WIN_MSG` |
| Trainer play/result, Power activation and coin flips | `Task_TcgTrainerActivate`, `Task_OpponentTrainerCard`, `TcgCoinFlip()` | `B_WIN_MSG` |
| Main menu prompt and action sub-menu | `TcgPlayer_ShowMainPrompt()`, `InitPokemonActionSubMenu()` | `B_WIN_ACTION_PROMPT` / `B_WIN_ACTION_MENU` |
| Field-selection prompts and errors | `TcgFieldSelection_StartPending()`, `TcgFieldSelection_ShowErrorAndPrompt()` | `B_WIN_MSG` |
| Informative/error notices from a menu | `TcgPlayer_ShowFullScreenMessage()` | `B_WIN_MSG` |

`TcgMessage_PrepareWindow()` restores the full textbox palette before every
shared-controller print. `TcgPlayer_ShowMainPrompt()` owns
`What will {PLAYER} do?` and rebuilds it after every message drain, submenu
return and field-selection cancel. Full-screen notices temporarily clear the
action menu and restore the main menu when they close.

### 5.2. Audited events

- Coin flips use `TcgCoinFlip()` and `TCG_TEXT_COIN_HEADS`/`TCG_TEXT_COIN_TAILS`;
  multi-coin attacks keep `Coin flip: N/3 heads!`. Heads/Tails is always queued
  before the effect or `It had no effect!`.
- Prizes use singular, multi-prize and “all prizes” variants for both sides.
- Bench Out has separate player and opponent messages.
- Poison, Burn, Paralysis, Sleep and Confusion each print
  `"{Name} is now ..."`; checkup also prints sleep wake/still asleep,
  paralysis cure, `Between Turns.` and Knock Out.
- A failed retreat prints `Unable to Retreat.` or the exact no-Bench reason;
  a successful retreat prints `"{Name} retreated to the Bench."`
- Evolution prints `Evolved into {Card}!`; playing a Basic prints the
  Bench/Arena placement message.
- Trainer play/result and Power activation use card and Power names. Search
  cards report the obtained card or the deck shuffle. Unplayable Trainers
  explain the exact reason through `TcgTrainerRules_GetFailureText()`;
  a valid card whose selected field target fails shows
  `TcgTrainerRules_GetTargetFailureText()` and repeats the selector prompt.
- Field placement/evolution prompts name the card: `Where should {Card} go?`
  and `Who should evolve into {Card}?`. Empty or incompatible targets repeat
  the same prompt after the error.
- Energy generation, manual attachment and opponent attachment are separate
  messages; generation uses a neutral charge sparkle, attachment uses the
  type-themed animation.
- Pokémon Power announcements are queued before the effect, so the order is
  `Power -> coin flip -> result`.
- A gray `FIGHT`/`POWER` entry always plays `SE_FAILURE` and shows a
  full-screen reason before restoring the main menu.
- All macro lines stay within the two-line battle windows (≤ 26 characters per
  line after format tokens); no `{B_*}` or `{STR_VAR_*}` placeholder is used in a
  direct `BattlePutTextOnWindow` call.

---

## 6. UI Architecture

### 6.1. Hand (party screen)

- Battle HAND and the opening Active choice call
  `OpenHandPartyMenuInBattle()`. The menu is the normal party screen
  (`PARTY_LAYOUT_SINGLE`), not a custom card overlay.
- `SyncTcgHandToPartyMenu()` backs up the real field party and projects the six
  visible `TcgHand` cards into `gParties` with `CreateTempMonFromCardId()`. The
  projection is restored when the menu closes or after a card is played.
- Party boxes show the card name, the printed set-local card number in the old
  Level slot, and HP/max HP plus the HP bar for Pokémon cards. Trainer Item and
  Supporter cards hide the HP area and display `ITEM` or `SUPPORTER` there.
- Trainer card art uses the `TcgCardIcon` shared item atlas; the Unown
  placeholder is never shown.
- Up/Down at the first/last visible slot scrolls the hand when it has more than
  six cards. The scroll-arrow task is tracked separately from task 0 and is only
  created when a task slot is actually free.
- During `TCG_PHASE_CHOOSE_ACTIVE`, Cancel is rejected and only a legal Basic
  Pokémon can be placed as the opening Active.
- Summary opened from HAND uses the projected hand count as its navigation
  bound; it cannot walk into empty or out-of-range party slots.
- A played Pokémon is removed from HAND before its on-play Power resolves, so
  effects that draw/return cards cannot make the menu delete the wrong card.

### 6.2. PC deck storage

The PC menu is `DEFAULT DECKS`, `CUSTOM DECKS`, `CURRENT DECK`, `SEE YA!`.
The legacy `MOVE ITEMS` mode and its item-icon sprites, palettes and tasks have
been removed. Deck selection, custom deck editing and card adding remain:

- Box 0 mirrors the active 20-card deck.
- Trainer cards render their vanilla item icon through the shared
  `TcgCardIcon` atlas.
- Closing with an invalid custom deck shows `Need 20 owned cards & Basic!` and
  keeps the PC open.
- Every task creation in the PC is checked; allocation failures free their
  resources and return to the previous menu/field callback.

### 6.3. Bench panel

The bench uses the original wide healthbox pair per side (the same healthbox
graphics as before the TcgBenchUi experiment). Three Pokémon icons are drawn
over that background and the three HP values are printed below/next to them.
The existing healthbox visibility and fade paths show/hide the whole bar after
the Poké Ball and during faints. The temporary yellow custom panels are gone.
`TcgBenchUi` remains only as the selection/arrow helper; `TcgBenchUi_Reset()`
still runs at battle end before the overworld callback.

### 6.4. Summary and Bag

- Trainer cards are restricted to the info page.
- The Ability window is cleared with its real fill and its tilemap is rewritten
  before the name/description are printed, including when switching from a TCG
  card back to a regular Pokémon; no glyph from the previous card survives.
- Pokémon cards show stage, HP, attacks, retreat, weakness, prize value and
  card number.
- Bag pockets are `TCG_POKEMON`, `TCG_ITEMS`, `TCG_SUPPORTERS` plus the gray
  legacy RPG pockets.
- Card names include their set-local number in the TCG pockets.

### 6.5. Icons and palettes

- `TcgCardIcon` builds one shared 15-color item atlas (median-cut quantizer)
  and remaps every Trainer item icon into it at copy time. It loads exactly
  one OBJ palette (`TAG_TCG_ITEM_PAL`), so a 20-card deck cannot exhaust the
  GBA's 16 OBJ palette banks. A failed `LoadSpritePalette` returns `0xFF`,
  destroys the sprite and returns `MAX_SPRITES` (fail closed); the hidden
  Unown donor is never shown.
- The 48 Trainer cards use 48 distinct `equivItemId` icons. Poké Balls, Key
  Items and TMs/HMs remain forbidden because they are live FireRed UI items;
  normal Items (including legacy Items) are allowed when they are the best
  thematic match.
- Normal Items with a card equivalence are unified by `AddBagItem()`: a shop,
  script or item pickup gives the TCG card instead of a second copy of the
  item. Phase 9C unifies **Black Belt -> Challenge!**, **Awakening -> Sleep!**,
  **Rare Candy -> Pokémon Breeder**, **Dark Memory -> The Boss's Way** and
  **Relic Vase -> Nightly Garbage Run**. The card atlas itself remains 1:1
  unique, and `audit_tcg_data.py` rejects any Poké Ball/Key Item/TM icon.
- `TcgUi_RestoreBattlePalettes()` is the single restore owner for BG palettes
  0 (textbox), 1 (frame), 5 (menu text) and the private cursor palette; it runs
  before every shared-controller print and after animation/interface closes.
  `TcgAnim_Reset()` and `TcgAnim_RestoreBattleVisuals()` restore sprites,
  healthboxes and palettes; `Controller_DoMoveAnimation` guarantees Active
  visibility at completion.
- Mon icon palettes are loaded on demand; `TcgCardIcon` and
  `UpdateTcgBenchIcon()` check `IndexOfSpritePaletteTag()` before binding and
  never write `0xFF` to `oam.paletteNum`. `TcgBenchUi` loads its arrow palette
  fail-closed and frees tiles on palette-bank exhaustion. Hidden gimmick
  indicators reserve no palettes in TCG.
- `CreateMonIconSprite()` uses `CreateSpriteUnchecked()`; `gSprites` has a
  reserved slot at `MAX_SPRITES`, so a failed allocation can never write past
  the array.

### 6.6. Animations and attack-rule architecture

- **Rule table:** `TcgAttackRule` carries card id, move slot, damage-phase kind
  (`TCG_DMG_*`), four damage parameters, post-phase kind (`TCG_POST_*`) and
  four post parameters. Damage rules run in `ApplyModifiersAfterDmgRoll()`
  before Weakness/PlusPower/passive modifiers; post rules run through
  `TcgAttackRules_ApplyPost()` in `TcgMove_ApplyPostAnimationEffect()` before
  the legacy single-target Bench sniper fallback. `TcgAttackRules_CanUse()`
  enforces energy/discard/bench preconditions through `TcgMove_CanUse()`.
- **Coverage:** 195 rule rows match 195 catalog card slots: the 21 Bench/switch
  families, the 32 v2 discrepancies, 137 H4.5 redesigns (including surrogates)
  and the 6 Phase-4 surrogate/Jigglypuff rows. Only Pikachu `Spark` and
  Gengar/Hypno `Dark Mind` keep the legacy interactive `EFFECT_TCG_BENCH_SNIPER`
  path (choose a Bench target before the attack).
- **Retired effects:** `EFFECT_TCG_SHIELD_NEXT_TURN`, `EFFECT_TCG_DRAW_CARD`,
  `EFFECT_TCG_SWITCH_OPPONENT`/`FORCE_SWITCH`, `EFFECT_TCG_INFLICT_BURN` and
  the unused `PLUS_20_NEXT_TURN`/`COIN_OR_NOTHING`/`DISCARD_ALL_ENERGY`/
  `SCALING_BENCH`/`SCALING_DAMAGE_TARGET` enums were removed in H4.5.
- **Bench selector:** `HandleInputChooseMove` opens the rival-Bench selector
  for both `EFFECT_TCG_BENCH_SNIPER` and rule post effects with
  `TCG_POST_BENCH_CHOOSE`; `B` returns to FIGHT without spending the attack.
  Bench-only zero-damage rules skip the Active animation via
  `TcgAttackRules_IsBenchOnly()`.
- **Power animations:** `TcgPowerAnimation()` maps 60 Power ids to a thematic
  table of 40 general `B_ANIM_*` visuals (`B_ANIM_STATS_CHANGE` only for
  Frenzy/31); the player path passes the mapped animation id directly once.
- **Trainer animations:** `TcgTrainerRules` assigns one safe general animation
  per Trainer (48 distinct ids, no Safari-only scripts); post-animation paths
  restore BG scroll, textbox/background, battler graphics, healthboxes and
  palettes before resolving effects.
- **Attack move remaps:** Sonicboom -> `MOVE_TEARFUL_LOOK`
  (`gBattleAnimMove_TearfulLook`), Double Kick -> `MOVE_THUNDEROUS_KICK`
  (`gBattleAnimMove_LowSweep`), Sharp Sickle -> repurposed `MOVE_MEMENTO` with
  `gBattleAnimMove_TearfulLook`, Dark Machamp Fling -> `MOVE_NIGHT_SLASH`;
  Teleport and Mega Punch keep their matching native scripts.
- **Text:** every card/Power/Trainer description is bounded by the FireRed
  window budgets in `audit_tcg_card_text.py`; `POKéMON` is the UI convention.

## 7. Data, Decks and Trainers

- **Card database:** 431 TCG GB2 non-Energy cards plus 32 post-game species
  surrogates (463 total). Energy cards are intentionally absent.
- **Rule data:** `src/tcg_attack_rules.c` holds 195 `TcgAttackRule` rows
  covering every card slot whose effect is `EFFECT_TCG_RULE_DAMAGE` or
  `EFFECT_TCG_RULE_POST`. The reference cross-check baseline is v3
  (`test/tcg/reference_crosscheck_baseline.json`), and
  `test/tcg/bench_attack_allowlist.json` v2 has 0 pending entries.
- **Default/thematic decks:** 32 default aliases and 215 thematic decks.
- **Trainer decks:** `gTrainerVariantDecks[624]` gives every FireRed trainer a
  unique 20-card deck generated by the matching tool.
- **Species surrogates:** post-game species use a Kanto donor for HP/attacks and
  keep their own species/name/icon; inherited descriptions stay valid for the
  surrogate species (H4.5 uses generic wording where needed).
- **Validation:** `tools/validate_all_decks.py` checks size, Basic presence,
  2-copy limits, species limits and evolution orphans.
- **Data audit:** `tools/audit_tcg_data.py` checks card coverage, unique
  attack names/effects, surrogate consistency, the trainer map, 1:1 unique
  Trainer icon IDs and card/Power/Trainer text widths.
- **Generator note:** H4.4/H4.5 card, move and description fixes are applied
  directly to `src/data/tcg_cards.h`/`src/data/moves_info.h` because a full
  regeneration re-emits unrelated description/deck-name churn; the static
  audits and ROM catalog test validate the shipped data directly.

### 7.1. Trainer approximations and H4.3/H4.5 redesigns

The 48 Trainer cards have interactive selectors for 15 search/recovery cards
(Item Finder, Computer Search, Pokemon Trader [2 stages], Master Ball, Recycle,
Pokemon Retransfer/Recall, Bill's PC, Moon Stone, The Boss's Way, Poke
Receiver, Fossil Excavation, Revive, Max Revive, Pokemon Flute and Nightly
Garbage Run [up to 3 picks]). H4.5 original redesigns for the limited port
model:

- `Challenge!`: discard 1 Energy from the foe's Active; if it has none, draw 2.
- `Team Rocket!`: draw 1 per living Dark Pokemon you have in play (minimum 1,
  maximum 4).
- `Pokedex`: look at the top 4 cards, take the first Basic into hand and put
  the remaining revealed cards on the bottom.
- `Pokemon Retransfer`: shuffle the chosen Evolution from discard into your
  deck, then draw 1.

Remaining documented approximations:

- `Computer Error` draws a fixed 5 for both sides and ends the turn; the
  reference "up to 5" per-player choice UI is not implemented.
- `Imposter Professor Oak` draws 5, following the TCG Pocket contract rather
  than GB2's 7.
- `Recycle` and `Pokemon Retransfer` put their chosen discard card into the
  deck (Recycle on top on heads; Retransfer shuffled + draw 1); the older
  manual ordering UI is not present.
- `Digger` alternates coin flips until a tail and damages that side's Active
  (bounded to `TCG_FLOW_DIGGER_MAX_FLIPS`).
- `The Boss's Way` searches only Evolution cards in the authoritative Dark
  evolution card-ID table.
- `Master Ball` looks at the top 7 and takes the first legal Pokemon.
- A Trainer whose effect has no legal target returns to the hand.
- Opponent Trainer execution and Power targeting remain automatic, but the AI
  chooses *whether* to use each card/Power through its score and board state.
- `Puppet Master` resolves Hypno automatically.
- Trainer animations use the single `TcgTrainerRules` animation column; the
  table is the authoritative source and has a safe `ANIM_STAT` fallback.
- Card/Power descriptions use the FireRed two-line pixel-width contract and
  the documented design exceptions (TCG 2 default; no runtime TCG 1 switch;
  12 frozen UI names; Energy/Prize abstractions represented by the H4.5
  redesigns above).

### 7.2. Reference parity

The exhaustive `poketcg` / `poketcg2-en` comparison matrix (systems, move
effects, all 60 Pokemon Powers, the 48 Trainer Cards, AI, UI, decks/prizes and
battle flow) is maintained in `docs/tcg_overhaul.md` section 10.11. The
cross-check inventory is baseline v3 (`resolved_effect_discrepancies` keeps all
32 original rows with their `resolved_effect`; `catalog_effect_slot_counts`
reflects the H4.5 rule migration; `variant_policy` records the chosen
variants). `tools/audit_tcg_reference_baseline.py` verifies both.

Design exceptions, all explicit: the catalog follows TCG 2 with no runtime TCG 1
variant switch; 12 card names are preserved as FireRed UI labels (section 3 of
`docs/tcg_phase4_checklist.md`); `Firegiver`, `Trickery`, `Peek`, `Matter
Exchange`, `Special Delivery`, `Clairvoyance`, `Challenge!`, `Team Rocket!`,
`Pokedex` and `Pokemon Retransfer` use the original H4.5 mechanics above because
the port has no Energy cards in the 20-card deck and Prizes are abstract points;
`Peek` uses a rule-driven reveal instead of a card-browser panel.

### 7.3. Content audit and H4.5 limited-card redesigns

H4.4 resolved all 21 frozen Bench/switch attacks and the 32 confirmed effect
discrepancies, and H4.5 retired the former generic approximations:

- **Power fixes/redesigns:** `Go Underground` blocks only attack damage;
  `Shift` uses the field selector and effective-type override; `Peek` reveals
  top deck and benches a Basic or bottoms it; `Trickery` filters top 2 for a
  Trainer; `Firegiver` rolls a coin for Burn + Fire Energy; `Matter Exchange`
  is a conditional discard/draw; `Special Delivery` delivers a hand card to the
  deck top then draws 2; `Clairvoyance` adds an extra turn-start draw against a
  5+ card foe hand; `Peal of Thunder` hits any other living Pokemon; `Final
  Beam` scales 20 per Water Energy; `Dark Wave`/`Darkness Veil` roll 0/10/20;
  `Dampening Shield`/`Green Shield` use field Powers and effective types;
  `TcgReturnSlotToHand` returns the whole evolution stack with capacity checks.
- **Trainer fixes/redesigns:** `Sleep!` and `Imakuni?` respect status immunity
  in both effects and preconditions; `TcgStatus_Set`/`SetConfusion` refuse
  immune targets; `Thick Skinned` respects Goop Gas/Toxic Gas; `Challenge!`,
  `Team Rocket!`, `Pokedex` and `Pokemon Retransfer` use the H4.5 effects in
  section 7.1.
- **Attack redesigns:** 137 former shield/draw/bench approximation slots
  (125 base + 12 surrogate slots) now have distinct rule data and updated card
  descriptions: guards (`Stiffen`, `Withdraw`, `Agility`, `Fly`, `Harden`,
  `Minimize`, ...), next-attack boosts (`Swords Dance`, `Focus Energy`, `Water
  Power`, `Fly High`), self-switch/forced-switch (`Teleport`, `Lure`, `Follow
  Me`, `Fling`, `Fascinate`, `Drag Off`), random/chosen Bench or any-target
  damage (`Flitter`, `Fury Strikes`, `Ice Breath`, `Cat Punch`/`Slicing Wind`,
  `Stretch Kick`, `Coin Hurl`, `Bone Toss`, `Rock Blast`), deck/hand
  disruption (`Mix-Up`, `Mischief`, `Push Aside`, `Prophecy`, `Perplex`,
  `Vanish`), locks/status (`Headache`, `Spookify`, `Tail Wag`, `Bone Attack`,
  `Stare`), Energy manipulation (`Wildfire`, `Dry Up`, `Short Circuit`,
  `Microwave`, `Recharge`, `Salt Water`, `Afternoon Nap`, `Energy Spike`,
  `Energy Absorption`, `Third Eye`, `Energy Conversion`), deck search/draw
  (`Call for Family`, `Call for Friend`, `Sprout`, `Scatter Spores`,
  `Friendship Song`, `Rapid Evolution`, `Errand-Running`, `Dizziness`,
  `Fetch`, `Pay Day`, `Clear Profit`) and copy/misc (`Super Fang`, `Metronome`,
  `Mini-Metronome`, `Mirror Move`, `Mystery Attack`, `Eat`, `Wail`,
  `Devolution Beam`, `Conversion 1/2`, `Texture Magic`).
- **Legacy cleanup:** removed the retired TCG effect enums/handlers and the
  dead `Default utility` Power fallback, `TcgReorderPriority` helper and unused
  `canSelectTarget` variable; production builds emit no TCG code warnings.
- **Icon/animation invariants:** 48 unique Trainer icons, one shared 15-color
  item palette, fail-closed mon/bench palettes and central battle palette
  restore remain enforced by the audits and render baseline.
- **Tests:** 20 static audits/validators, native host harness (957 checks) and
  8 ROM suites (53 tests) cover the rule table, all 60 Powers, all 48 Trainers,
  the catalog, flow/watchdog, trainers selectors, effects baselines and render
  invariants. See section 8.

### 7.4. G2 UX and rendering closure

The G2 audit and eight correction phases closed the post-F4 usability and
rendering round:

- **Flow:** opponent Bill/Bill's Teleporter-style Trainer chains no longer
  leave the AI turn busy (24-action watchdog); KO promotion has one faint-script
  consumer and executes immediately after the player confirms a Bench slot.
- **Text rendering:** the full 32-color textbox palette is restored before every
  TCG or shared-controller print, the queue entry is 192 bytes, and all
  8-character nickname caps are gone. `Charmeleon` and long result lines no
  longer truncate.
- **Prompts:** `What will {PLAYER} do?` is rebuilt after every menu/message path.
  Informative/error notices use the full message box and restore the main menu.
  Basic placement and evolution use `Where should {Card} go?` and
  `Who should evolve into {Card}?`, repeating the prompt after an invalid target.
- **Natural text:** Poké Receiver reports the obtained Basic Pokémon, Switch
  reports the missing Bench, and rival play text uses the real trainer name.
- **Rules/UI:** multi-target Trainer cards open the field selector and validate
  only the confirmed target; Turn 1 `FIGHT` is gray unless a manual Power is
  usable; the Bench action is labelled `POWER`.
- **Presentation:** Energy generation plays a neutral charge sparkle; Summary
  forces page 1 for Item/Supporter/egg cards; TCG Weakness prints
  `It's super effective!`; every Trainer/Power/checkup coin flip shows
  Heads/Tails before its result; Power text is queued before the flip.
- **Switches and animation routing:** Active changes are covered by a smoke
  transition before the sprite is rebuilt; Trainer/Power animations use the real
  user and target side; Bench-targeted effects use only bench-slot feedback.

Reference parity, dead-code cleanup and the state-machine bug hunt are
documented in `docs/tcg_overhaul.md` section 15.11 (G2.7).

---

## 8. Build and Verification

### 8.1 Current H4 test layers

- **Unified runner:** `py -3 tools/run_tcg_tests.py` builds the native host
  harness, runs all static audits/deck validation, then runs every default ROM
  suite through `tools/mgba/mgba-rom-test.exe` (or a supplied ELF with `--rom`).
  `--skip-native`, `--skip-audits`, `--skip-rom`, `--rebuild-rom` and
  `--rom-test <file>` are supported. Exit code 0 requires every layer green.
- **Native host harness** (`build/tcg_host_test/`, ignored by git): compiles the
  real pure TCG modules (`tcg_hand.c`, `tcg_turn.c`, `tcg_field.c`,
  `tcg_trainer_rules.c`, `tcg_trainer_cards.c`, `tcg_flow.c`,
  `tcg_attack_rules.c`) with minimal stubs; **957 checks / 0 failures** cover
  hand/turn/field invariants, Trainers, selectors/cancel, status immunity,
  Digger, flow guard, the 195-row attack table, damage scaling, catalog counts
  and Power source invariants.
- **Static audits:** `py -3 tools/run_tcg_audits.py` runs **20 scripts**:
  `audit_config.py`, `audit_tcg_card_text.py`, `audit_tcg_data.py`,
  `audit_tcg_dead_code.py`, `audit_tcg_effect_parity.py`,
  `audit_tcg_effect_phase.py`, `audit_tcg_flow_invariants.py`,
  `audit_tcg_hand_anim.py`, `audit_tcg_move_flow.py`,
  `audit_tcg_non_regression.py` (NR-01..NR-32), `audit_tcg_powers.py`,
  `audit_tcg_reference_baseline.py`, `audit_tcg_render_lifecycle.py`,
  `audit_tcg_rules_parity.py`, `audit_tcg_single_source.py`,
  `audit_tcg_slots.py`, `audit_tcg_trainer_animations.py`,
  `audit_tcg_turn_messages.py`, `audit_tcg_h4_invariants.py` and
  `validate_all_decks.py`.
- **ROM suites (53 tests total):**
  - `test/tcg/tcg_render_baseline.c` (5): palettes, render priorities and
    Active/Bench restoration.
  - `test/tcg/tcg_invariants.c` (2): message owners and Bench visibility.
  - `test/tcg/tcg_flow.c` (13): watchdog recovery, task cleanup, Final Beam
    chained KO, Bench Out, Digger bound.
  - `test/tcg/tcg_trainers.c` (11): all 48 Trainers on both sides and coins
    with 20-card conservation, target/precondition/cancel coverage, evolved
    stacks, interactive selectors and H4.5 redesigns.
  - `test/tcg/tcg_effects_baseline.c` (4): H4.3 failed-Trainer conservation and
    H4.4 Go Underground/status-immunity baselines.
  - `test/tcg/tcg_effects_attacks.c` (7): 21 Bench/switch families, 32
    discrepancies, damage scaling, status/shield/self-damage riders, Omastar/
    Rhydon/Poltergeist/Mountain Breaker and H4.5 rule redesigns.
  - `test/tcg/tcg_powers.c` (5): 60-id classification and animations, Shift/
    Peek/Trickery/Matter Exchange/Reel In/Special Delivery, manual/on-play/
    passive Powers, Go Underground/Aurora Veil/Thick Skinned/Goop Gas/Energy
    Burn/status blocks and Clairvoyance.
  - `test/tcg/tcg_catalog.c` (6): 463 cards, 48 Trainers, 60 Power ids, TCG 2
    data differences, 21 Bench + 32 discrepancy rows, v3 effect counts and
    animation remaps.

### 8.2 Build and closure

- Production build: `make firered -j12` with `TCG_DEBUG_LOGS=0`; the build
  emits no TCG code warnings (only the linker RWX segment warning). The final
  H4.6 clean build sizes are recorded in `docs/tcg_overhaul.md` section 105:
  EWRAM 250,988 B / 256 KB, IWRAM 28,784 B / 32 KB, ROM 15,624,856 B / 32 MB.
- Data validation: `audit_tcg_data.py` PASS (463 cards, 395 used moves, 624
  Trainer decks/map bijection) and `validate_all_decks.py` PASS (871 decks, 0
  errors).
- `git diff --check` PASS.
- Historical build records and the per-H3 phase log remain in
  `docs/tcg_overhaul.md`; generator order for future full regeneration is
  `generate_tcg_data.py` -> `update_moves_and_items.py` ->
  `generate_trainer_variant_decks.py` -> `validate_all_decks.py` ->
  `audit_tcg_data.py` (H4.4/H4.5 data was patched directly to avoid unrelated
  churn; see section 7).

## 9. Stability Notes

- Keep `gTcgBattleState` and the saved party in EWRAM; IWRAM headroom is small.
- Keep the summary screen buffer static; it is too large for the fragmented heap.
- Do not open the vanilla party screen for a TCG faint; use
  `BattleScript_TcgFaintedMon`.
- `TcgPromotion_ContinueFaint()` is the only consumer of
  `pendingFaintAnimMask`; call it directly after a confirmed promotion slot.
- Use `TcgPlayer_ShowMainPrompt()` for `What will {PLAYER} do?` and
  `TcgPlayer_ShowFullScreenMessage()` for menu-level notices; never print those
  directly to `B_WIN_ACTION_PROMPT`.
- All coin flips must go through `TcgCoinFlip()` so Heads/Tails is queued before
  the effect or `It had no effect!`. Queue Power activation before executing
  the Power.
- `TcgTrainerRules_CanUse()` preflights living targets for selector cards; use
  `TcgTrainerRules_GetTargetFailureText()` on the confirmed slot. The 15
  selector cards honour `pendingTrainerSelections[]`; `B` cancels and returns
  the card intact.
- `TcgAttackRule` rows are required 1:1 for every `EFFECT_TCG_RULE_*` card slot;
  `audit_tcg_h4_invariants.py` also checks phase handlers and retired effects.
  Use `TcgAttackRules_CanUse()`/`TcgMove_CanUse()` for preconditions; damage
  hooks run before Weakness, post hooks run after animation and never skip
  faints silently.
- Bench-targeted Energy/Trainer/Power effects use bench healthbox feedback only;
  do not anchor a full animation on the Active. Bench-only rule attacks skip
  the Active animation through `TcgAttackRules_IsBenchOnly()`, and the
  pre-attack Bench selector uses `TcgBenchSniper_Begin/SetTarget` with `B`
  cancelling back to FIGHT.
- Active changes go through `TcgBattlerVisual_SwitchTransition()` so the sprite
  is rebuilt while covered, never in front of the player.
- Restore the full textbox palette with `TcgMessage_PrepareWindow()` before any
  shared-controller print; `TcgUi_RestoreBattlePalettes()` owns BG palettes
  0/1/5 and cursor palette 6. `TcgAnim_Reset()`/`RestoreBattleVisuals()` must
  restore sprites, healthboxes and palettes; animation timeout exits use
  `BattleAnim_AbortAll()`.
- Never bind `oam.paletteNum = 0xFF`: `TcgCardIcon` uses one shared item palette
  and mon/bench icon loads fail closed. `UpdateTcgBenchIcon()` keeps the last
  valid bank and hides the icon on exhaustion; `TcgBenchUi` releases arrow
  tiles on palette failure.
- `TcgFlowGuard` owns player flow deadlines; `TcgPlayerFlow_TickWatchdog()`
  recovers stuck fades/tasks, while interactive selectors and the Power picker
  disarm the watchdog until the player acts. `TcgFlowGuard_Update()` only
  counts frames with no state progress and no live message/animation owner.
- After direct damage from a Trainer/Power call `TcgHandleDirectFaints()`.
- Use `TcgForceSwitchSide()` / `TcgReturnSlotToHand()` for switches/returns;
  they keep card stacks, Energy, type overrides and per-side turn metadata
  aligned. Scoop Up/Super Scoop Up/Mr. Fuji/Reel In return every card in an
  evolution stack and refuse when the destination cannot hold it.
- Every Active change (switch, forced switch, promotion, evolution,
  devolution) must go through `TcgClearBattlerEffects()` so status, confusion,
  Disable Move, blind, Defender/PlusPower, next-attack boosts, halve flags and
  attack shields cannot leak into the next card.
- Use `CanSideRetreatThisTurn()` for both the player and the AI; it owns the
  once-per-turn flag, Guard and the living-Bench check.
- Remove a played card from HAND before resolving an on-play Power; pending
  Trainer/Power selections are cleared on cancel and recovery.
- Delay `Final Beam` damage until the current faint pass finishes; it scales 20
  per attached Water Energy.
- Always bounds-check bench healthbox and sprite IDs against `MAX_SPRITES`.
- Use `lastGeneratedEnergyType[] = NUM_ENERGY_TYPES` as the "no energy yet"
  sentinel; 0 would look like Grass.
- Never allocate all six mon-icon palettes for a hand full of Trainer cards.
- PC task creation must fail closed; never write through task 0.
- Link and recorded-link battles are unsupported and must fail closed in
  `CB2_InitBattle()`.

## 10. Emulator smoke-test checklist

1. Boot, open START → `DECK`, browse default/custom decks; `MOVE ITEMS` must
   not exist.
2. Enter a wild and a trainer battle: 5-card intro, first-turn coin flip,
   opening Basic through the party-screen HAND, send-out.
3. Attach Energy to Active and Bench; attack without attaching and verify that
   no Energy is auto-attached and the attack fails if the cost is not paid;
   verify the once-per-turn restriction.
4. Play target and non-target Trainers from the party-screen HAND; B cancels
   and returns the card; verify play/result messages.
5. Activate a manual Pokémon Power once; verify passive/toxic/Goop Gas blocks
   and the `{Name}'s {Power}!` message.
6. Checkup: Poison 10, Burn 20 + cure flip, Sleep wake/still asleep, Paralysis
   cure, Confusion 50% fail, `Between Turns.` and Knock Out messages.
7. Evolution: no first-turn/same-turn evolution, one per turn, damage
   preservation, status cure, `Evolved into ...` message.
8. Retreat: one per turn, zero-cost retreat consumes the turn, cost paid on
   confirmation, `retreated to the Bench` or `Unable to Retreat`/`No Pokémon on
   the Bench`.
9. Faints: prize notices for 1/2/all prizes, shiny 2, Clefairy Doll/Mysterious Fossil 0, Bench
   Out, no vanilla party screen.
10. Phase H cards: Recycle and Recall put the card on top of the deck;
    Imposter Oak draws 5; Computer Error draws 5 and ends the turn; Digger
    alternates flips; The Boss's Way finds only Dark Evolutions; Master Ball
    uses top 7 for both sides; Rocket's Sneak Attack/Trap affect the opposing
    hand; Pokédex reorders without drawing.
11. Hand/Summary/PC: 10-card hand with 6 visible and scroll, Summary return,
    custom deck add/validation failure; open Summary from HAND while in battle
    and from DECK/PC in battle.
12. Icons: Trainer icons, mon icons, bench healthboxes, no Unown placeholder or
    palette flicker; link/recorded battle rejection if reachable.
13. **Bill/Bill's Teleporter:** rival plays Bill/Bill's Teleporter; confirm the
    turn continues, the AI acts again and the player regains input.
14. **KO promotion:** KO the Active, select a Bench slot, press A; confirm the
    new Active rises, the faint/switch script finishes and the turn resumes.
15. **Palette/truncation:** verify `Choose a Basic PKMN…`,
    `Choose a Benched PKMN…` and `It had no effect!` use normal text colors;
    verify `Charmeleon` and long Trainer result lines are complete.
16. **Prompts:** open PLAY/DECK/HAND/END TURN and confirm
    `What will {PLAYER} do?`; trigger Energy-already, Turn 1 and field errors
    and confirm they are full-screen, then the main menu returns.
17. **Placement/evolution:** play a Basic and confirm
    `Where should {Card} go?`; evolve and confirm
    `Who should evolve into {Card}?`, the empty/wrong-target error and repeated
    prompt.
18. **Multi-target and Turn 1:** use Potion with every Pokémon at full HP;
    confirm the field selector opens, the selected target shows
    `That PKMN has no damage to heal!` and B returns the card. On Turn 1 verify
    gray `FIGHT`/`POWER`, full-screen reason, and that a manual Power still
    opens FIGHT.
19. **Generation/Summary:** verify the Energy Zone generation sparkle at turn
    start; open a Pokémon on page 2/3 and navigate to an Item/Supporter; confirm
    it shows page 1 and page changes are blocked.
20. **Combat visuals:** trigger TCG Weakness and confirm
    `It's super effective!`; trigger Trainer/Power/checkup flips and confirm
    `Coin flip: HEADS!`/`TAILS!` precedes the result; use Gust of Wind, Switch,
    rival Retreat, Step In, Vine Pull and Cowardice and confirm the smoke-covered
    Active change; use rival Potion and confirm the animation is on the rival
    side; apply an Item/Power/Energy to the Bench and confirm only the bench slot
    reacts.
21. **H2 rival energy:** let the rival attach Energy; confirm the attachment
    message appears, the turn continues and input returns. The H2 build must be
    the elevated one (check the ROM timestamp).
22. **H2 static prompts:** while the field selector is open, move the cursor
    across Active/Bench and confirm `Where should {Card} go?` stays visible;
    cancel with B and confirm the main menu shows `What will {PLAYER} do?`.
23. **H2 opening prompt:** win the coin flip as the rival, let the rival play
    its opening turn, then choose your opening Basic; the whole
    `Choose a Basic PKMN to place in the Arena.` line must be white/readable.
24. **H2 text/menus:** use Poké Receiver and confirm there is no dark flash
    between the play message and the coin flip; open END TURN and confirm the
    Yes/No box and cursor have normal colors; verify `{PLAYER} ended the turn!`
    keeps the name fully visible; verify the main menu has no black frame bands.
25. **H2 stat/generation animations:** trigger a stat up/down and confirm the
    FireRed stat sparkle plays on the affected Pokémon; start a turn with
    generated Energy and confirm a visible generation animation.
26. **H3 text colors:** verify `Foe TERRY played Bill!`, the opening Basic
    prompt, `Actions still available. End the turn?` and a Trainer result during
    an active Yes/No prompt all use the original consistent white-on-teal
    message colors (no blue/red/brown glyph bleed).
27. **H3 field prompt box:** while `Where should Oddish go?` or a Trainer
    target prompt is open, the message must use the normal full-width textbox
    at the bottom, with no side window or empty box; returning to the main menu
    must restore PLAY/DECK/HAND/END TURN.
28. **H3 submenu return:** choose a Pokémon from the PLAY full-width selector;
    the left `Do what with this PKMN?` prompt and the
    `FIGHT / ENERGY / SUMMARY / DONE` menu must appear on the normal bottom bar.
29. **H3.16/H3.18 intro black-row:** rival-first only. Before
    `Choose a Basic {PKMN} to place in the Arena.` there must be no black row.
    The H3.18 ROM intentionally has no TCG error logs; verify the prompt
    visually and confirm it appears immediately after the rival send-out.
30. **H3.18 rival turn and Active reveal:** let the rival use a draw card, a
    played card and Grass/Fire/Water Energy, including the first rival turn
    after a player-first opening. The old `The foe attached Energy.` freeze is
    fixed by routing the Active-reveal intro delay through
    `TcgOpponent_RevealDelayAndEnd()`; the reveal must finish, the turn must
    continue, and control must return to the player. The 900-frame global
    watchdog remains removed. The Phase 9C Grass (`B_ANIM_INGRAIN_HEAL`) and
    Darkness (`B_ANIM_SMOKEBALL_ESCAPE`) animations are intentionally
    restored.
31. **H3.14 Switch / Retreat / forced switch (do not change):** use Switch,
    Retreat, Gust of Wind, Step In, Vine Pull, Cowardice and Scoop Up of the
    Active on both sides. The smoke must play **first**, covering the outgoing
    sprite; only after it ends may the new tiles/palette appear, and the
    incoming Pokémon must remain visible (`invisible = FALSE`). This part is
    accepted and must be preserved.
32. **H3.11 Retreat field selector:** choose Retreat and verify no party menu
    opens. The TCG field selector must show only living Bench slots; `B` must
    cancel without cost, and `A` must perform one swap, keep each Pokémon's
    own Energy, cure the switching Pokémon's Special Conditions, and return to
    the main menu without ending the turn.
13. Bench Powers: select a Benched card with `Helping Hand` and use
    `PLAY → Bench → POWER`; verify the Active status is cured and the Bench
    Power is consumed once per turn. Repeat with `Step In`.
14. Active-only Bench rejection: verify `Cowardice` appears as `POWER` only for
    the Active and is unavailable from a Bench slot.
15. Deferred Powers: trigger `Vine Pull` on retreat, `Sinkhole` tails damage,
    `Final Beam` KO damage, `Power of Darkness` on-play, and `Step In` switch.
16. Interactions: `Goop Gas` + Power, `Hay Fever` + Item, `Prehistoric Power`
    + normal evolution and `Pokémon Breeder`, `Thick Skinned` status immunity,
    and a double-KO `Strikes Back` exchange.
17. Long battle: play 15-20 turns with evolutions, retreats, KOs, Bench
    Powers, Summary and HAND/DECK; verify no sprite/tile/palette/task leak or
    stale bench selection.
18. Exit: win, loss and Bench Out to the overworld; verify party/deck/flags are
    restored, `TcgBenchUi` tiles/palettes are released, and saving/reloading
    the current deck still works.
19. Phase 9 icons: inspect all 48 Trainer cards in HAND, DECK and Summary;
    each must show its distinct updated icon (Dowsing Machine, Town Map, Rare
    Candy, Master Ball, etc.) and no two Trainer cards may share one.
20. Phase 9 Trainer effects: Computer Search searches rather than draws;
    Poké Receiver fails without a Basic; Master Ball fails cleanly; opponent
    Pokémon Trader performs a real trade; Mr. Fuji/Nightly Garbage Run/Gambler/
    Maintenance/Lass/Rocket Sneak Attack/Rocket's Trap shuffle correctly.
21. Phase 9 combat content: Selfdestruct damages both Active Pokémon; Sandslash
    blind coin blocks the next attack on tails; Dark Wave/Darkness Veil affect
    all Dark Pokémon; Firegiver/Rain Dance/Rebirth/Damage Swap/Curse behave as
    their updated descriptions say.
22. E2 block 2 (manual mGBA pass):
    1. Active Power: use a manual Power (`{Name}'s {Power}!`) and verify the
       action menu returns with Energy attachment/attack still available; the
       turn must not pass to the opponent.
    2. Bench Power: repeat `PLAY → Bench → POWER`; same non-ending behaviour and
       the Power is consumed once per turn.
    3. Supporter limit: play one Supporter, then a second one; verify
       `You can only play one Supporter per turn!` and that the card stays in
       HAND.
    4. Specific failures: verify Hay Fever vs Item, full Bench, no damage/status,
       missing Energy, invalid target and invalid evolution each print their own
       message.
    5. END TURN: verify `{Player} ended the turn!` always contains the full
       player name, including after opening/closing Summary or scrolling BG0.
    6. Summary Ability: switch between several TCG cards and a regular Pokémon;
       no leftover glyphs in the Ability window.
    7. FIGHT colors/white box: disabled moves are real gray, and no white
       rectangle appears over the field in Active or Bench move menus.
    8. Cost/DMG: navigate every move in Active and Bench; `Cost` and `DMG`
       update for the highlighted move (bench moves that are unusable stay gray).
23. **H3.18 generated Energy:** start a turn with generated Energy and confirm
    the type-themed animation plays on the Active before the turn banner and
    action menu appear. This must also happen on the player's **first** turn
    after a rival-first opening, where the engine turn counter is still 0. The
    animation must not hide the Active or leave it invisible afterwards.
24. **H3.18 clean build:** confirm the ROM no longer emits `TCGINTRO`,
    `TCGBG`, `TCGCTRL`, `TCGMSG`, `TCGOPP` or `TCGVIS` ERROR lines. The final
    build is the clean, untagged one described in sections 25/26 of
    `docs/tcg_overhaul.md`.
25. **H3.18b final acceptance (completed 2026-12-04):** generated Energy
    animates on the first player turn, rival turns complete without the
    attached-Energy softlock, the rival-first intro has no black row, and
    Switch/Retreat/Gust keep the smoke-first transition and clean sprites.
26. **H3.19 move pipeline:** use String Shot (Caterpie), Bind (Tangela) and
    Stun Spore (Oddish) and confirm the attack animation plays, damage resolves
    and the turn continues without a softlock. Use Sing (Lapras) and confirm the
    order is `used move` -> animation -> `Coin flip: HEADS!`/`TAILS!` ->
    `fell asleep!` at most once; no vanilla "already asleep" line. Check a
    damage-bonus coin move and a self-damage coin move for the same
    coin-before-result order. Animations must remain the existing ones.
27. **H3.20 five Special Conditions:** verify that Sleep, Burn, Paralysis,
    Confusion and Poison all show the correct healthbox icon after application
    from a move, a Trainer card and a Pokémon Power. Confirm Sleep flips at each
    checkup, Burn deals 20 then flips (heads cures), Paralysis blocks attacks
    and retreat for exactly the owner's next turn, Confusion flips on attack but
    does not cure at checkup and clears on switch/evolve, and Poison deals 10
    with no automatic cure. Verify the opponent cannot retreat while Asleep or
    Paralyzed.
28. **H3.21 zone/state transitions:** apply Disable Move, Sandslash blind,
    Defender and PlusPower to the Active, then switch it out, force it out with
    Gust of Wind, return it with Scoop Up/Cowardice, evolve it and promote it
    after a KO. In every case the incoming/evolved Pokémon must keep its HP and
    Energy, while the outgoing effects disappear. Confirm a Pokémon revived or
    placed by Pokémon Flute/Summon Minions cannot evolve that turn, and that
    Pokémon Breeder cannot use a Mysterious Fossil or Clefairy Doll as an
    unrelated evolution base. Check a full Bench with Basics, Revive, Pokémon
    Flute and Mysterious Fossil. Check a double KO with one empty Bench (loss),
    both empty (draw) and both prize targets reached (draw). Confirm Mysterious
    Fossil and Clefairy Doll award 0 prizes, the AI cannot retreat through
    Snorlax Guard, a player retreat still triggers Dark Dugtrio's Sinkhole and
    Dark Ivysaur's Vine Pull, and Scoop Up/Devolution Spray/Mr. Fuji do not
    remove a card when the hand or deck is full.
29. **H3.21 final build (2026-12-04):** `make firered -j12` **EXIT 0**, ROM
    timestamp **2026-12-04 22:48:45**, EWRAM 93.65% (245,508 B / 256 KiB),
    IWRAM 87.23% (28,584 B / 32 KiB), used ROM 75.27% (25,257,152 B / 32 MiB).
    `audit_tcg_data.py` PASS (463 cards, 394 moves, 624 trainers/decks) and
    `validate_all_decks.py` PASS (871 decks, 0 errors). ROM SHA-256
    `DEF5076DD1D29D2B859FFFC2A8DEAA6DD5BE903130E165F6F0BC0CF48CAD0B46`.
30. **H3.22 UI/wild/mapping acceptance:** use Potion and a status Trainer Item
    in battle; after the animation and message the player and rival healthboxes
    and the Bench icons must be visible again. Verify trainer prize targets
    (`N` for the player, `max(3, N)` for the rival) and wild targets (1 for the
    player, 3 for the wild Pokémon). In a wild battle, confirm the Yes/No
    question after `You encountered a wild ...!`; No must print
    `You got away safely!` and exit without menus. Confirm L/R behave as
    vanilla. Select the rival Active in the PLAY field cursor, press Left, and
    verify the two centered icons: Berry Pouch opens the Poké Balls pocket and
    Escape Rope runs. Check Default/Custom PC boxes independently, Nurse Joy's
    six-ball heal, Repel/Super Repel/Max Repel/Escape Rope in the overworld, all
    48 Trainer icons, and `Potion NoB53` formatting in shops.
31. **H3.22 final build (2026-12-05):** `make firered -j12` **EXIT 0**, ROM
    timestamp **2026-12-05 00:39:30**, EWRAM 93.68% (245,580 B / 256 KiB),
    IWRAM 87.23% (28,584 B / 32 KiB), used ROM 75.28% (25,259,168 B / 32 MiB).
    `audit_tcg_data.py` PASS (463 cards, 394 moves, 624 trainers/decks) and
    `validate_all_decks.py` PASS (871 decks, 0 errors). ROM SHA-256
    `CF97DC9C4722584CB9B5E74A2A40031D55C89785E12191CECB7CB3E20293FB80`.
32. **H3.23 bench selector acceptance:** select a Bench Pokémon and confirm the
    menu shows `FIGHT`, `ENERGY`, `SUMMARY`, `DONE`. `FIGHT` must open the
    four-slot selector, with only a usable Power white and every attack,
    Retreat or blocked Power gray. Press A on a gray attack to see
    `This move can't be used from the Bench!` and remain in the selector; press
    A on a blocked Power to see its specific block message. Open Move Info on
    the Active and from the Bench: each of the four slots (Power, move 1,
    move 2, Retreat) and both attack descriptions must be correct. Cards with
    one attack, two attacks, and a Power plus attacks must all resolve.
33. **H3.23 final build (2026-12-05):** `make firered -j12` **EXIT 0**, ROM
    timestamp **2026-12-05 00:59:20**, EWRAM 93.68% (245,580 B / 256 KiB),
    IWRAM 87.23% (28,584 B / 32 KiB), used ROM 75.28% (25,259,200 B / 32 MiB).
    `audit_tcg_data.py` PASS (463 cards, 394 moves, 624 trainers/decks) and
    `validate_all_decks.py` PASS (871 decks, 0 errors). ROM SHA-256
    `FD10F1DD744BDFC09F8C86DB9296985A70383B6713226C6933B5B69704773C32`.
34. **H3.24 silent-effect acceptance:** use Oddish's Sprout as the player and
    confirm `RED drew 1 card!` after the attack and HP update. Repeat as the
    rival and in a wild battle (`RIVAL` / `Wild <name>`). Check heal, energy
    discard/attach, Bench sniper, shield, draw, self-damage, disable, blind and
    multi-coin moves: every result must print once, in order, without the next
    message erasing the previous one. Trigger a manual and an on-play Power;
    each must announce its name and a concrete result. Use a Trainer search
    card and confirm the concrete search/recovery line.
35. **H3.24 final build (2026-12-05):** `make firered -j12` **EXIT 0**, ROM
    timestamp **2026-12-05 01:23:19**, EWRAM 93.97% (246,348 B / 256 KiB),
    IWRAM 87.23% (28,584 B / 32 KiB), used ROM 75.30% (25,265,600 B / 32 MiB).
    `audit_tcg_data.py` PASS (463 cards, 394 moves, 624 trainers/decks) and
    `validate_all_decks.py` PASS (871 decks, 0 errors). ROM SHA-256
    `8C2C3643D8C386069C2C63D0D2C2F286F0A645E5F5D3C4357CC4E98E78A8B861`.
36. **H3.25 wild-prompt acceptance:** start a wild battle; the `Yes / No`
    prompt must appear after `You encountered a wild ...!`. Choose No and
    verify `You got away safely!` with no menus or resources spent. Start
    Trainer battles through a route Trainer, the Rival, a Gym Leader, the
    Elite Four, the Champion, a rematch/Vs. Seeker encounter and a scripted
    battle; each must begin directly after the Trainer intro with no `Yes / No`
    prompt and no way to reject the battle.
37. **H3.25 final build (2026-12-05):** `make firered -j12` **EXIT 0**, ROM
    timestamp **2026-12-05 01:33:30**, EWRAM 93.97% (246,348 B / 256 KiB),
    IWRAM 87.23% (28,584 B / 32 KiB), used ROM 75.30% (25,265,632 B / 32 MiB).
    `audit_tcg_data.py` PASS (463 cards, 394 moves, 624 trainers/decks) and
    `validate_all_decks.py` PASS (871 decks, 0 errors). ROM SHA-256
    `2F6FB51648437CC8E5CD1A118F26C613A09F3B44BCF55F56F7CEBC03E54FD028`.
38. **H3.26 config-sync acceptance:** verify `GEN_LATEST` is `GEN_9`, Gen 4-9
    species are disabled, the HGSS Pokédex/followers and latest battle/PC
    settings are active, and `P_GBA_STYLE_SPECIES_*` remains `TRUE`. Build and
    run the card/deck audits; confirm no TCG move, Trainer item or animation
    ID was removed. Trainer icons must remain unique and free of Poké Ball,
    FireRed key-item and Repel/Escape Rope collisions.
39. **H3.26 final build (2026-12-05):** `make firered -j12` **EXIT 0**, ROM
    timestamp **2026-12-05 01:57:34**, EWRAM 93.91% (246,188 B / 256 KiB),
    IWRAM 87.23% (28,584 B / 32 KiB), used ROM 46.20% (15,501,592 B / 32 MiB).
    `audit_tcg_data.py` PASS (463 cards, 394 moves, 624 trainers/decks) and
    `validate_all_decks.py` PASS (871 decks, 0 errors). ROM SHA-256
    `6DE2D750341B0DB937AB964C8BD865D0084CC0001D23DA5435F185076A0E8032`.
40. **H3.27 icon/footprint acceptance:** confirm `P_GBA_STYLE_SPECIES_GFX` is
    `TRUE` while `P_GBA_STYLE_SPECIES_ICONS` and
    `P_GBA_STYLE_SPECIES_FOOTPRINTS` are `FALSE`. Open TcgBenchUi during a TCG
    battle, the party menu (`HAND`), the Pok�dex and the Summary screen; each
    must show the updated 32x32 species icons, and the Pok�dex must show the
    updated footprint. Verify no icon is blank or uses the old GBA art.
41. **H3.27 follower acceptance:** choose Bulbasaur, Charmander and Squirtle in
    Professor Oak's lab (separately or with fresh saves) and confirm the chosen
    species follows the player. Save, reset and load; change maps; enter and
    leave buildings; Fly/Teleport/warp; finish a TCG battle and heal at Nurse
    Joy. The follower must not duplicate, must hide during scripted movement and
    must reappear on the next field load.
42. **H3.27 final build (2026-12-05):** `make firered -j12` **EXIT 0**, ROM
    timestamp **2026-12-05 02:13:44**, EWRAM 93.91% (246,192 B / 256 KiB),
    IWRAM 87.23% (28,584 B / 32 KiB), used ROM 46.20% (15,501,816 B / 32 MiB).
    `audit_tcg_data.py` PASS (463 cards, 394 moves, 624 trainers/decks) and
    `validate_all_decks.py` PASS (871 decks, 0 errors). ROM SHA-256
    `4FB517872F815F7A675B9471C29995438EC8D06FCCBD73C2285D53DC4205D5E9`.
43. **H3.28 follower-interaction acceptance:** talk to the TCG follower with
    Bulbasaur, Charmander and Squirtle. The message must use the species name
    (never `Bad Egg`), play the matching cry, and show normal ambient/emotion
    text instead of always `is regarding you with adoration!`. Repeat in
    different maps and weather, after save/load, and with each starter. Trigger
    a field move and confirm its nickname message also uses the follower
    species.
44. **H3.28 final build (2026-12-05):** `make firered -j12` **EXIT 0**, ROM
    timestamp **2026-12-05 02:26:20**, EWRAM 93.91% (246,192 B / 256 KiB),
    IWRAM 87.23% (28,584 B / 32 KiB), used ROM 46.20% (15,502,040 B / 32 MiB).
    `audit_tcg_data.py` PASS (463 cards, 394 moves, 624 trainers/decks) and
    `validate_all_decks.py` PASS (871 decks, 0 errors). ROM SHA-256
    `43F8F1E84D015E3319040E143DBB9BA44CC09A0BAA808B66DCA997E98768181D`.
45. **H3.29 Pokédex/tutorial acceptance:** obtain a Pokémon card and confirm
    both SEEN and OWNED increase in the Pokédex counters and the list. Open the
    Pokédex after save/load and after editing a deck; cards already in the
    collection must be reflected. In a Trainer battle, verify that only cards
    placed as Active, Bench or evolution become SEEN; cards left in the rival's
    deck or hand must remain unseen. Talk to the Viridian Old Man with and
    without coffee: he must notice the Pokédex, explain that catching updates
    it, then explain FIGHT, the BAG on the wild Pokémon's Bench, Poké Balls and
    the Escape Rope, show the adapted closing, give the Teachy TV and never
    start the vanilla capture tutorial. Enter Oak's lab rival battle and confirm
    it starts as a normal TCG trainer battle without the vanilla first-battle
    party tutorial.
46. **H3.29 final build (2026-12-05):** `make firered -j12` **EXIT 0**, ROM
    timestamp **2026-12-05 03:03:25**, EWRAM 93.91% (246,192 B / 256 KiB),
    IWRAM 87.23% (28,584 B / 32 KiB), used ROM 46.20% (15,503,000 B / 32 MiB).
    `audit_tcg_data.py` PASS (463 cards, 394 moves, 624 trainers/decks) and
    `validate_all_decks.py` PASS (871 decks, 0 errors). ROM SHA-256
    `D0146C765D27E6ECE6A00BF2DD4800A885D6D3EE2E057B09BB3E60F74797D34B`.
47. **H3.30 party-status acceptance:** start trainer battles with N = 1..6 and
    verify the rival bar shows N and the player bar shows `max(3, N)` healthy
    balls. Start a wild battle and verify the player bar shows 3 and the rival
    bar shows 1 whenever the summary is drawn. KO cards on both sides and
    confirm the corresponding balls become fainted when the summary is redrawn
    on a switch or faint. Confirm no bar is empty because of
    `gPlayerPartyCount == 0`.
48. **H3.30 final build (2026-12-05):** `make firered -j12` **EXIT 0**, ROM
    timestamp **2026-12-05 03:15:01**, EWRAM 93.91% (246,192 B / 256 KiB),
    IWRAM 87.23% (28,584 B / 32 KiB), used ROM 46.20% (15,503,256 B / 32 MiB).
    `audit_tcg_data.py` PASS (463 cards, 394 moves, 624 trainers/decks) and
    `validate_all_decks.py` PASS (871 decks, 0 errors). ROM SHA-256
    `A0D419411C9F78B5C1C95A8718C376E99106410B968D2AD82CBF4C0F22486038`.
49. **H3.31 opening-setup acceptance:** start trainer battles with several
    trainers and confirm the rival sends out exactly one Active Pokémon while
    the Bench starts empty. Verify that any later rival Bench Pokémon is played
    only during the rival's turn with a visible message. Confirm the assigned
    deck remains 20 cards before and after the opening draw, and that the
    player and rival prize targets still follow N and `max(3, N)`.
50. **H3.31 final build (2026-12-05):** `make firered -j12` **EXIT 0**, ROM
    timestamp **2026-12-05 03:41:56**, EWRAM 93.91% (246,192 B / 256 KiB),
    IWRAM 87.23% (28,584 B / 32 KiB), used ROM 46.20% (15,503,032 B / 32 MiB).
    `audit_tcg_data.py` PASS (463 cards, 394 moves, 624 trainers/decks) and
    `validate_all_decks.py` PASS (871 decks, 0 errors). ROM SHA-256
    `1003F61E13BFA40D8D8B7D567907E2920359955B5A9AECF6D03C48957EFA734C`.
51. **H3.32 default-deck name acceptance:** open PC Storage → DEFAULT DECKS and
    verify every name renders completely up to 16 characters without clipping
    or overlapping the scroll arrows. Check the box title, the Choose Box panel
    and box 0 in Current Deck/View Only mode. Confirm Custom Decks still use
    the 8-character box names and that save/load still works. Confirm the 5x4
    card grid uses 29-pixel horizontal and 30-pixel vertical spacing, that the
    first icon is centered at base 102/47 inside the old 6x5 span, and that the
    cursor and multi-move overlay stay aligned.
52. **H3.32 final build (2026-12-05):** `make firered -j12` **EXIT 0**, ROM
    timestamp **2026-12-05 04:21:43**, EWRAM 93.91% (246,192 B / 256 KiB),
    IWRAM 87.23% (28,584 B / 32 KiB), used ROM 46.20% (15,503,352 B / 32 MiB).
    `audit_tcg_data.py` PASS (463 cards, 394 moves, 624 trainers/decks) and
    `validate_all_decks.py` PASS (871 decks, 0 errors, 0 name errors). ROM
    SHA-256
    `ACEB049887EBF94E9A0D5DB395A168125709F6372808A2A36AAB722F1BA8B34E`.
53. **H3.33 icon-alignment acceptance:** in the bag, verify Pokémon icons sit
    centered in the preview cell relative to item icons. In PC Storage decks,
    verify item icons are centered in their 32x32 slots and stay aligned while
    scrolling; do not change the deck cursor. In the party hand, verify item
    icons moved down only (4-pixel base plus a 2-pixel extra nudge), with no
    horizontal change. Check the PC Storage preview and the summary portrait:
    item icons must be centered like the Pokémon portrait. Check the battle
    bench item icons as well. Confirm bag item icons themselves did not move.
54. **H3.33 final build (2026-12-05):** `make firered -j12` **EXIT 0**, ROM
    timestamp **2026-12-05 04:45:58**, EWRAM 93.91% (246,192 B / 256 KiB),
    IWRAM 87.23% (28,584 B / 32 KiB), used ROM 46.20% (15,503,480 B / 32 MiB).
    `audit_tcg_data.py` PASS (463 cards, 394 moves, 624 trainers/decks) and
    `validate_all_decks.py` PASS (871 decks, 0 errors, 0 name errors). ROM
    SHA-256
    `7EDBFAA7B3EF0F6ED851B7E1C27A3261C3E9A7FD4564B7E7D4D956C368575F1F`.
55. **H3.34 signature-Active acceptance:** start battles against several
    trainers and confirm the opening Active is the first vanilla party species
    when the assigned 20-card deck contains a matching Basic. Check that the
    Oak's Lab rival leads with the chosen starter again, the Bench is still
    empty, and the deck remains the same 20-card assigned deck. Trainers whose
    first species has no Basic in the deck must still fall back to another
    Basic.
56. **H3.34 final build (2026-12-05):** `make firered -j12` **EXIT 0**, ROM
    timestamp **2026-12-05 05:17:59**, EWRAM 93.91% (246,192 B / 256 KiB),
    IWRAM 87.23% (28,584 B / 32 KiB), used ROM 46.20% (15,503,544 B / 32 MiB).
    `audit_tcg_data.py` PASS (463 cards, 394 moves, 624 trainers/decks) and
    `validate_all_decks.py` PASS (871 decks, 0 errors, 0 name errors). ROM
    SHA-256
    `C203A7C153358C31AC2F473B37C5AD0BB7DEDBD0889F479F30F25063F5FAC0DF`.
57. **H3.36 exact opening-Active acceptance:** verify that only the rival's
    first vanilla party slot drives the preference, including Stage 1/2
    species resolving back to their Basic. If that Basic is already in the
    five-card hand, confirm there is no exchange and other Basics remain in
    hand. If it is in the deck, confirm exactly one Basic from the hand is
    exchanged and returned to the deck; when the hand has only one Basic, that
    is the one replaced. If the hand has no Basic, confirm the preferred (or
    default) Basic is exchanged in using the same opening-hand guarantee as
    the player. If the preferred Basic is absent from the deck, confirm no
    external card is injected and a default Basic is used. In all cases verify
    1 Active, 0 Bench, 4 hand cards, 15 deck cards and the same 20 assigned
    cards.
58. **H3.36 final build (2026-12-05):** `make firered -j12` **EXIT 0**, ROM
    timestamp **2026-12-05 16:56:10**, EWRAM 93.91% (246,192 B / 256 KiB),
    IWRAM 87.23% (28,584 B / 32 KiB), used ROM 46.21% (15,504,120 B / 32 MiB).
    `audit_tcg_data.py` PASS (463 cards, 394 moves, 624 trainers/decks) and
    `validate_all_decks.py` PASS (871 decks, 0 errors, 0 name errors). ROM
    SHA-256
    `D8343AA7770111810BEC901A50F6FAB91075E3E78A433DCA1683414458B4D280`.
59. **H3.40 clean ten-slot HAND acceptance:** open HAND with 1 to 10 cards and
    verify all ten 14-tile cards are visible in a 2x5 grid. Each card must
    keep the vanilla left Poké Ball socket and right rounded border in normal,
    selected and empty states, with an animated Poké Ball. Confirm Pokémon
    cards show the complete vanilla HP prefix/frame and fill on the upper row
    and no name, with `NoXXX` on the lower-left and clean numeric HP on the
    lower-right, with the lower text row at y=13 so nothing is clipped by the
    bottom border. Trainer cards must show code plus `ITEM`/`SUPPORTER`.
    Confirm no page arrows appear and D-Pad navigation follows the 2x5 grid.
    Verify CANCEL uses the vanilla window at baseBlock 0x1C7, palette 3 and
    the 23,17,7,2 BG1 palette area, with no overlap from slot or message
    windows and no white/orange overlay.
    Confirm the left column (slots 0,2,4,6,8) is one tile higher than the right
    column, with its windows, icons and Poké Balls shifted together by 8 px.
    Verify Pokémon icons start at `x2=0, y2=0` and only bounce vertically when
    selected; they must not move down or sideways. Trainer icons keep their
    existing bounce.
    Open `SEND OUT / SUMMARY / CANCEL` and `USE / SUMMARY / CANCEL` on several
    cards and confirm no slot tiles are overwritten. The hand map must be:
    CANCEL 0x40, confirm 0x4C, slots 0x63-0x206, `WIN_MSG` 0x207, default
    message 0x257, vanilla dynamic templates from 0x279.
    Verify Pokémon HP shows one combined `HP/ MAX` string (`50/ 50`,
    `100/ 100`) with no gap before the slash, ITEM and SUPPORTER end on the
    same right edge as numeric HP, and Trainer cards show their name on the
    upper row while Pokémon cards keep the HP bar there.
60. **H3.46 final build (2026-12-05):** `make firered -j12` **EXIT 0**, ROM
    timestamp **2026-12-05 19:01:41**, EWRAM 94.30% (247,192 B / 256 KiB),
    IWRAM 87.23% (28,584 B / 32 KiB), used ROM 46.21% (15,505,432 B / 32 MiB).
    `audit_tcg_data.py` PASS (463 cards, 394 moves, 624 trainers/decks) and
    `validate_all_decks.py` PASS (871 decks, 0 errors, 0 name errors). ROM
    SHA-256
    `530B2FEACC9B3B13F9F3A4C623F9C9436E08BA7508218029C637D4D42F2970AA`.
61. **Music replacement implementation:** the FireRed-only audit, explicit
    kept-original list and final mapping are in
    [`docs/tcg_music_plan.md`](tcg_music_plan.md). Of 98 FireRed BGM
    candidates, 81 are replaced with TCG tracks and 17 keep their original
    FireRed music; Hoenn/Emerald tracks are never mapped. Playback uses the
    same GBS interpreter architecture as `PokemonHnS-Development/master`:
    `src/gbs.c`, `include/gbs.h`, `src/data/gbs.h` and `asm/macros/gbs.inc`
    execute the original Game Boy command stream directly on the GBA CGB
    channels. `tools/port_tcg_music.py` emits GBS assembly under
    `sound/songs/tcg/`, and `sound/song_table.inc` registers 81 entries in
    `gGBSSongTable` while leaving `gSongTable` and every `SE_*` entry untouched.
    The deduplicated TCG catalogue contains 51 musical tracks. The broken
    `sound/voicegroups/tcg_gbc.inc` m4a/CGB experiment was removed. H3.37
    final build: `make firered -j12` **EXIT 0**, EWRAM 94.30% (247,192 B /
    256 KiB), IWRAM 87.24% (28,588 B / 32 KiB), used ROM 46.44% (15,581,944 B /
    32 MiB), SHA-256
    `E9F446CA988AF4F29DDAB7DCB81620CA5641098550A39540CF1790EFE6A99363`.
62. **Metallic timbre fix (H3.38):** the GBS noise channel was using
    Crystal/HnS drum groups, several of which set bit 3 of `NR43` (7-bit LFSR)
    and produced a robotic/metallic tone. The engine now carries a noise group
    generated from the TCG `noise_instruments.asm`: every TCG instrument is
    decoded into GBS triplets with the hardware envelope decay applied, a
    silent triplet stops the noise at the end of the TCG sequence, and all
    emitted `NR43` values are 15-bit. The wave channel volume was also wrong:
    `LoadWavePattern` used `velocity << 5` (Crystal convention) instead of the
    TCG `volume << 4` written to `NR32`. Wave table order/packing, `duty`
    mapping, absent vibrato, cleared `NR10` and the HnS mix settings were
    verified and left unchanged. H3.38 final build: `make firered -j12`
    **EXIT 0**, EWRAM 94.30% (247,192 B / 256 KiB), IWRAM 87.24% (28,588 B /
    32 KiB), used ROM 46.44% (15,582,072 B / 32 MiB), SHA-256
    `4814296A4488880B8A89D5DAA6E7512ED65408AB768A3FD44FCDD5D55F2723F9`.
63. **Battle message style audit (H3.39):** every player-visible TCG battle
    string was compared with the vanilla FireRed strings in
    `src/battle_message.c`, including the inline text in the battle
    controllers, `tcg.c`, `tcg_field.c` and `battle_util.c`. Status lines now
    use FireRed verbs (`fell asleep`, `woke up`, `is fast asleep`,
    `became confused`, `was poisoned`, `was burned`, `was cured of
    paralysis`, `was healed of its burn`); Trainer Cards use `used` instead of
    `played`; switches say `, go!` and `, come back!`; coin flips use
    `Heads`/`Tails`; and in-battle evolution now prints
    `<Old> evolved into\n<New>!` using the pre-evolution name. All
    placeholders and card names are preserved, every previous message path
    still prints, and FireRed's two-line battle-textbox limits were respected.
    The detailed before/reference/after table and style rules are in
    [`docs/tcg_overhaul.md`](tcg_overhaul.md) section 46. H3.39 final build:
    `make firered -j12` **EXIT 0**, EWRAM 94.30% (247,192 B / 256 KiB), IWRAM
    87.24% (28,588 B / 32 KiB), used ROM 46.44% (15,582,040 B / 32 MiB),
    SHA-256
    `F9996132B14FB5F3462DB223A01D5C6A6D46A11374D81040100837609B8953A5`.
64. **FireRed prefixes, retreat flow and message centralisation (H3.39h):**
    player/rival/wild text is now asymmetric in the FireRed way: player by
    name, rival trainer by **`<CLASE> <NOMBRE>`** (for example
    `LEADER BROCK` or `ELITE FOUR LORELEI`), opponent Pokémon as
    `Foe <name>`, wild Pokémon as `Wild <name>`. Battle dialogue
    uses `POKéMON`; `{PKMN}` is kept only for compressed menu/class contexts.
    The intro draw and first-turn lines use `{B_TRAINER1_NAME_WITH_CLASS}`,
    so they print `Jack and LEADER BROCK drew 5 cards!` and
    `ELITE FOUR LORELEI takes the 1st turn!` instead of a bare trainer name.
    Manual Retreat now prints
    `<POKéMON>, that's enough!\nCome back!` then `Go! <NEW_POKéMON>!` for the
    player and `<CLASE> <NOMBRE>\nwithdrew <POKéMON>!` then
    `<CLASE> <NOMBRE> sent\nout <NEW_POKéMON>!` for the rival, with the vanilla
    `B_ANIM_SWITCH_OUT_*` ball-return and `B_ANIM_BALL_THROW` send-out
    animations; Trainer Card/effect switches keep their own effect text. All
    TCG battle strings now live in `include/tcg_message.h`, and the shared
    name, retreat and card formatters live in `src/tcg_message.c`;
    `include/tcg_battle_text.h` was removed. Damage-swap Powers now print
    `Moved 10 damage from\n<SOURCE> to <TARGET>!`; Summon Minions prints the
    placed Pokémon names; Rebirth, Prehistoric Dream, Energy Burn and the
    unknown-Power fallback use the acting Pokémon or Power name. Moon Stone
    prints `<PLAYER> drew an Evolution card!` because its implemented effect
    searches the deck for a Colorless Evolution card instead of evolving
    directly. Every Trainer-card result now starts with its actor instead of
    being painted as a bare fragment: `<PLAYER> took a POKéMON!`,
    `<PLAYER> reordered the top 5 cards!`, `<PLAYER> searched for a card!`,
    and the rival uses `<CLASE> <NOMBRE> took a POKéMON!`,
    `<CLASE> <NOMBRE> dragged out a POKéMON!`, and
    `<CLASE> <NOMBRE> removed an Energy card!`. Perspective is now explicit:
    when the rival plays Imposter Oak or its Revenge, the result reads
    `LEADER BROCK shuffled your hand; draw 4!`; when the player plays it, the
    result reads `LEADER BROCK shuffled its hand; drew 4!`. Rocket's Sneak
    Attack and The Rocket's Trap likewise name the rival as the actor. H3.39h
    final build:
    `make firered -j12` **EXIT 0**, EWRAM 94.30% (247,192 B / 256 KiB), IWRAM
    87.51% (28,676 B / 32 KiB), used ROM 46.44% (15,582,328 B / 32 MiB),
    SHA-256
    `8F8BB5526A44508E32111ED10088C8CDF7EE9C0138968C7CF6806042E08E6AEE`.

## 11. Historical change log

The detailed H1-H3.60 history, root-cause taxonomy, risk register and
per-phase validation records live in `docs/tcg_overhaul.md`. This
reference manual keeps only the architecture, data contracts and current
invariants; consult the overhaul log for the chronology and commit
evidence.

## 12. H3.61-H3.68 flow invariants

The full analysis is in `docs/tcg_overhaul.md` section 69. The current
contracts are:

- **Turn ownership (H3.61):** opponent tasks abort when
  `currentTurnSide != B_SIDE_OPPONENT`; `TcgTurn_End()` cancels pending
  opponent tasks; `AttachTurnEnergyToSlot()` rejects the non-active side.
- **Draw feedback (H3.62):** every turn draw announces
  `"<side> drew 1 card!"` and the next menu/AI step waits for the message.
- **One effectiveness message (H3.63):** TCG Weakness/Resistance text replaces
  the vanilla `"super effective"`/`"not very effective"` strings.
- **Printer completion (H3.64):** result/critical/print battle-script commands
  wait for the TCG message queue to finish printing before advancing.
- **Checkup gating (H3.65):** `"Between Turns."` is printed only when a real
  status, disabled move or timed modifier will resolve.
- **Outcome before promotion (H3.66):** prize victory/defeat is evaluated
  before any Bench Pok�mon is promoted.
- **Permanent Bench frame (H3.67):** both TCG bench containers and prize
  displays stay visible; only the vanilla party-ball indicator is hidden.
- **Unused Energy prompt (H3.68):** FIGHT asks
  `"Energy unused! Attach to Active first?"` when the turn Energy is still
  unspent.

`tools/audit_tcg_flow_invariants.py` gates these source contracts; it is part
of `tools/run_tcg_audits.py`.

### 12.1 Refactor phases D-F

- **D:** `gTcgField` field-slot projection/assert, `TcgCard_SetHp/Heal/Damage`,
  removal of `activeEnergyCount`, and the unified move-slot resolver.
- **E:** `TcgTurn_StartSide/EndSide/AssertOwnership/Supervise`, `busyOwner`,
  owner-tagged message records and `TcgMessage_Cancel(owner)`.
- **F:** single `TcgBench_IsVisible()` predicate, `TcgAnim_Acquire/Release`,
  and the `test/tcg/` contract tests.

`tools/run_tcg_audits.py` now runs the single-source, turn/message and render
lifecycle gates in addition to the earlier audits.

### 12.2 H3.69 party indicators and Retreat presentation

- **No vanilla party balls in TCG:** `CreateIndicatorSprite()` starts the
  indicator hidden under `BATTLE_TYPE_TCG`, and
  `UpdateIndicatorVisibilityAndType()` forces it hidden on every refresh.
  Prizes and both Bench containers remain visible.
- **Two-phase Retreat:** `TcgBattlerVisual_HoldSwitchAfterReturn()` stops the
  switch transition after the outgoing return-to-ball half.
  `Task_TcgPlayerRetreatPresentation()` shows
  `"<old>, that's enough! Come back!"`, releases the send-out when that line
  drains, prints `"Go! <new>!"`, and only then runs the retreat triggers and
  returns to the action menu. Other switch paths do not set the hold and keep
  the original single-shot transition.

### 12.3 H3.71 message order and ownership

- **Opening order:** the intro prints the five-card hand, then the Turn 1
  `+1` draw and `"<player> drew 1 card!"`, waits for the queue to drain, then
  prints `"Choose a Basic Pok�mon!"` and starts the hand fade.
- **Turn order:** every side queues `"<side>'s turn!"` before
  `TcgTurn_Begin()`; `BeginTcgTurn()` queues the draw immediately afterwards,
  so the banner always precedes `"<side> drew 1 card!"`.
- **No cross-turn rival text:** the player turn-start task no longer replays
  the rival's previous attachment. The rival announces its attachment only in
  its own field action.
- **Printer-safe clears:** the opponent attachment line waits for
  `TcgMessage_IsBusy()` before the reading hold and
  `TcgUi_ClearWindowWithBattleFill(B_WIN_MSG)`.
- **Silent Prize draws:** no `"drew ... Prize"` lines are emitted; the pending
  counters and the prize victory check remain intact.

`tools/audit_tcg_turn_messages.py` and `tools/audit_tcg_flow_invariants.py`
gate these contracts.

### 12.4 H3.72 send-out and battle-close presentation

- **Rival send-out:** `TcgMessage_BuildOpponentSentOut()` prints
  `"<class + name> sent out <Pok�mon>!"` once per duel before the rival's turn
  banner and draw. The intro's vanilla opponent send-out text is skipped for
  TCG, and the shared promotion string uses the same wording.
- **Player send-out:** the vanilla `sText_GoPkmn` now reads
  `"Go! <Pok�mon>!"`.
- **Rival field gating:** `TcgOpponentFieldIsSelectable()` requires a revealed,
  living rival Active; the Play cursor cannot enter the rival side before that.
- **Bench placement:** both sides use
  `"<trainer> placed <Pok�mon> on the bench!"`.
- **Battle close:** no TCG Prize text is emitted. The vanilla trainer-win script
  expands `STRINGID_PLAYERDEFEATEDTRAINER1` as
  `"Player defeated <rival class + name>!"`.

### 12.5 H3.73/H3.74 hand bounds and bench ordering

- **Hand summary bounds:** the TCG hand caller clamps the starting slot and
  uses `maxIndex = 0` for an empty hand; the summary screen clamps the selected
  index and `AdvanceMonIndex()` skips empty slots. The Summary action refuses
  an empty hand slot.
- **Rival-first turn start:** `TcgTurn_Begin()` skips status/icon sync for
  battlers without an Active. The opening asserts are debug-only.
- **Bench ordering:** `TcgBench_IsVisible()` stays false while
  `PartyStatusSummary_IsActive()` reports a live party-ball tray. The hide-task
  completion calls `UpdateTcgBenchHealthboxes()` after the last tray clears, so
  the Bench never overlaps a tray fragment.

### 12.6 H3.75/H3.76/H3.77 message and tray fixes

- **Attach-then-FIGHT:** the YES path waits for the Energy animation and
  `IsBattleAnimScriptIdle()`, restores the BG layer, reloads the textbox and
  calls `FillAroundBattleWindows()` before opening the move menu. The engine's
  normal `PlayerHandleChooseMove()` then prints `B_WIN_MOVE_NAME_1..4` on a
  clean BG0 layer.
- **Rival-first trays:** `TcgOpponent_StartOpeningTurn()` calls
  `BtlController_HideAllPartyStatusSummaries()` so the player's tray retires
  even though the player has not sent out an Active. The Bench appears when the
  last tray clears.
- **Intro order:** `BATTLE_INTRO_STATE_TRAINER_SEND_OUT_TEXT` always prints the
  shared `STRINGID_INTROSENDOUT`; the opening AI task reuses that announcement
  and prints only its banner. `TcgTurn_Begin()` tolerates a player side with no
  Active.

### 12.7 H3.78 cancelled-wild battle cleanup

`CB2_InitBattle()` releases `gMonSpritesGfxPtr`, battle sprite data and battle
resources **before** `MoveSaveBlocks_ResetHeap()`. A wild encounter cancelled at
the TCG confirmation step can therefore no longer leave a stale non-NULL
monster-gfx pointer that `AllocateMonSpritesGfx()` reuses after the heap reset;
the first rival send-out loads valid gfx instead of DMA-copying from `0`. The
diagnostic `[TCG-BOOT]` / `[TCG-INTRO]` traces remain available under
`TCG_DEBUG_LOGS=1`.

### 12.8 H3.78b healthbox/bench runtime reset between battles

`TcgBattle_ResetAllRuntimeState()` is the single owner for invalidating every
TCG/global healthbox and Bench sprite id. It sets `gHealthboxSpriteIds[]`,
`gBattlerSpriteIds[]`, `sTcgBenchRightSpriteIds[]`, `sTcgBenchIconSpriteIds[][]`,
`sTcgBenchHpSpriteIds[][]` and `sTcgWildShortcutSpriteIds[]` to `MAX_SPRITES`,
clears the icon species/personality and sheet/initialization flags, and resets
the Bench OAM-priority override. It runs:

- from `CB2_InitBattle()`, before `CB2_InitBattleInternal()` and therefore
  before `BattleInitAllSprites()` creates the Active healthboxes, so a new
  battle cannot inherit ids from the previous one;
- from `FreeResetData_ReturnToOvOrDoEvolutions()` (before `ResetSpriteData()`)
  and `FreeRestoreBattleData()` on battle exit/escape, so the overworld and the
  next encounter never observe stale slots.

It must never run from `InitTcgBattleState()`: that function executes after
`BattleInitAllSprites()` has already created the Active healthboxes, so
invalidating the ids there orphans the rival's name/HP box and can stall the
rival intro. `TcgBattle_ResetAllRuntimeState()` also destroys both linked OAM
halves of each healthbox (`gHealthboxSpriteIds[]` plus `oam.affineParam`) before
invalidating the ids.

`ResetTcgBenchIcons()` still preserves the Bench pair while a menu temporarily
closes the battle screen; the new function is the battle-boundary reset.

Stale ids are also guarded at their use sites: `SetHealthboxSpriteInvisible()`
/ `SetHealthboxSpriteVisible()` validate `affineParam` and the healthbar,
`UpdateIndicator*()` validate the healthbox and indicator sprite,
`BattleLoadMonSpriteGfx()` skips a null gfx slot or palette, and Pokéball
task/sprite creation plus `CreateInvisibleSpriteWithCallback()` refuse
out-of-range ids. The `[TCG-INTRO] sendout-*` traces remain under
`TCG_DEBUG_LOGS=1`.

### 12.9 H3.80 Active-healthbox placement and rival intro handshake

`InitTcgBattleState()` runs from `BeginBattleIntro()`, after
`BattleInitAllSprites()` has already created the Active healthboxes. The
H3.78b reset must therefore not live there: invalidating `gHealthboxSpriteIds[]`
at that point orphans the rival name/HP box and leaves the intro waiting on an
id that is `MAX_SPRITES`, which softlocks a rival-first trainer battle after the
send-out text.

The reset now runs from `CB2_InitBattle()` before sprite init, and at battle exit
before `ResetSpriteData()`. `DestroyTcgHealthboxPair()` tears down both linked
OAM halves (`gHealthboxSpriteIds[]` and `oam.affineParam`) before setting the id
to `MAX_SPRITES`. Entry guards in `SetHealthboxSpriteInvisible()` /
`SetHealthboxSpriteVisible()`, `StartHealthboxSlideIn()` and
`Intro_WaitForShinyAnimAndHealthbox()` keep an invalid id from being indexed and
treat a missing box as finished so the rival intro always hands back to
`OpponentBufferExecCompleted()`.

### 12.10 H3.81 Bench-sniper damage phase

`EFFECT_TCG_BENCH_SNIPER` (Pidgeotto's `Whirlwind` and 57 other card attack
slots) used to run inside `ApplyModifiersAfterDmgRoll()`, during the damage roll.
It mutated the Benched party and called `Tcg_ResolveFaints(FALSE)` before the
Active's damage was applied, so the faint resolver could award prizes, set
`gBattleOutcome` and discard the Bench slot while the move handshake was still
mid-roll: the duel softlocked after the attack.

The effect now runs in `TcgMove_ApplyPostAnimationEffect()` through
`TcgApplyBenchSniper()`, after the move animation and before the Active damage
update. It applies the 10 HP damage to the first legal Bench target, queues the
message, and leaves the KO to the normal `Tcg_HandleFaintedMonActions()` pass.
With no legal Bench target it queues the no-effect line and closes; the attack
path never opens an interactive Bench selector. `EFFECT_TCG_FORCE_SWITCH` moved
to the same phase even though no card currently assigns it.

### 12.11 H3.82 FireRed battle prefixes

`src/battle_message.c` is the single authority for the prefix table. FireRed
opens a sentence with `Foe ` / `Wild ` and uses `foe ` / `wild ` inside a
sentence. The table is restored to those values, so the vanilla attack string
now prints `Foe Wartortle used Bite!` instead of `The opposing Wartortle used
Bite!`, and the `..._WITH_PREFIX2` placeholders use the lowercase form.

The TCG helpers expose both forms: `TcgMessage_GetSlotName()` for a
sentence-start name and `TcgMessage_GetSlotNameMid()` for a name inside a
sentence. `TcgMessage_LowercaseSidePrefix()` lets an already-built nickname be
reused in a Trainer result. Potion, Super Potion and Full Heal therefore print
`Potion restored foe Charmander's HP!`, and the Pokémon Power damage-transfer
line prints `Moved 10 damage from foe X to foe Y!`. Sentence-start uses such as
`Foe Wartortle is asleep!` and `Wild Caterpie was switched out!` keep the
capital form. `audit_tcg_turn_messages.py` enforces the table and the lowercase
mid-sentence form.

`STRINGID_USEDMOVE` uses `TcgMove_GetCardMoveName()` so card names are printed
in full (`Metapod used Mysterious Powder!`), and `TcgEffect_ShowNoEffect()`
builds `It had no effect on foe <name>!` instead of `<name>: no effect!`.

### 12.12 H3.83 rival Retreat halves

The rival field-action task now sets
`TcgBattlerVisual_HoldSwitchAfterReturn(B_SIDE_OPPONENT)` before
`TcgForceSwitchSide()`, prints the withdrawal line while the incoming side is
held, and releases the hold when the sent-out line starts. The incoming sprite,
healthbox, HP and Energy commit with the second line, matching the player
Retreat. `TcgAnim_Reset()` still clears the hold mask and commits any pending
switch.

### 12.13 H3.84 Active sprite restore

Every animation exit runs `TcgRestoreActiveSprite()` for each living battler
that is not held by a switch. It clears `invisible`, `x2`, `y2`, re-applies the
idle affine transform with `ResetSpriteRotScale()`, restores the healthbox and
sets OAM priority 1. This covers Whirlwind and every other vanilla animation
used by a TCG card.

### 12.14 H3.85 Rain Dance target and move-command cleanup

`TcgPower_NeedsFieldTarget()` marks Rain Dance, the player flow opens the field
selector with `TCG_FIELD_ACTION_POWER_TARGET`, and the choice is stored in
`pendingPowerTargetSlot` for `ExecutePokemonPower()`. The AI keeps its
deterministic fallback. `TcgPlayer_ClearPendingMoveCommand()` runs on every
return to the action menu and clears `gChosenMoveByBattler`, `gCurrentMove`,
`gMoveSelectionCursor`, `chosenMovePositions` and the stale `bufferB` action/
move bytes, so no Power, item or Trainer can replay a move on the next FIGHT
press.

### 12.15 H3.86 YES/NO priority

`TcgBattle_EnsureHealthboxPriority()` forces every healthbox, healthbar,
indicator and Bench sprite to `oam.priority = 1`. It is called from
`TcgAnim_RestoreBattleVisuals()`, `TcgAnim_Reset()`,
`UpdateOamPriorityInAllHealthboxes()` on restore,
`SetHealthboxSpriteVisible()` and `HandleBattleWindow()` whenever a window
opens. Every YES/NO prompt therefore stays above the box group.

### 12.16 H3.87 critical-hit message

`IsCriticalHit()` returns `FALSE` in TCG battles and `Cmd_critmessage()` skips
`STRINGID_CRITICALHIT`. Only the TCG damage-bonus, Weakness, resistance and
protection lines remain.

### 12.17 H3.88 sent-out uses the bare Pokemon name

`TcgMessage_BuildOpponentSentOut()` used `TcgMessage_GetSlotName()` and printed
`"<Trainer> sent out Foe Charmander!"`. Vanilla FireRed uses the bare
`{B_OPPONENT_MON1_NAME}` in `STRINGID_INTROSENDOUT`, because the Trainer name
already identifies the side. The helper now reads the opponent nickname
directly and prints `"<Trainer> sent out Charmander!"`. The KO replacement
script and `TcgMessage_BuildOpponentRetreat()` already use the bare name.

| Category | FireRed vanilla | TCG after H3.88 |
|:--|:--|:--|
| Trainer send-out | `{B_TRAINER1_NAME_WITH_CLASS} sent out {B_OPPONENT_MON1_NAME}!` | `"<Trainer> sent out <Pokemon>!"` |
| Rival/wild sentence start | `Foe ` / `Wild ` | `Foe <name>` / `Wild <name>` |
| Rival/wild mid-sentence | `foe ` / `wild ` | `foe <name>` / `wild <name>` |
| Player Pokemon | bare nickname | bare nickname |

### 12.18 H3.89 KO promotion commit

A failed `TcgPromotion_SelectBenchSlot()` used to reprint
`"Choose your new Active Pokemon!"` without committing a replacement. The
confirm branch now restores a cleared `pendingPromotionSide`, stores the
selected slot, retries the first legal Bench slot, and calls
`TcgPromotion_SelectBenchSlot()`; success clears
`pendingPromotionSide`/`pendingPromotionSlot` and queues the faint animation
mask before `TcgPromotion_ContinueFaint()` runs the switch-in script.

### 12.19 H3.89b promotion cleanup regression

The H3.85 cleanup was initially called from `TcgFlow_ReturnToMainMenu()`, the
shared path that runs before `PlayerHandleChooseAction()` opens the KO
promotion selector, and it rewrote `bufferB`. That corrupted the pending
faint/switch-in handshake, so the promotion confirm could not commit. The
cleanup now runs from `PlayerHandleChooseAction()` only after the
`TcgPromotion_IsPending()` check, and it no longer touches `bufferB`; the H3.89
pending-side restore and legal-Bench fallback remain.

### 12.20 H3.89c promotion diagnostics and window scope

`HandleBattleWindow()` is also used by the faint/switch-in presentation, so
running the H3.86 healthbox priority sweep for every window could disturb the
KO promotion handshake. The sweep is now limited to the YES/NO box
coordinates. `[TCG-PROMO]` traces were added at selector open, A confirm,
`TcgPromotion_SelectBenchSlot()` and `TcgPromotion_ContinueFaint()`; they are
visible only with `TCG_DEBUG_LOGS=1`.

### 12.21 H3.89d field-action id collision

The real promotion loop was an id collision: `8da46fc2a6` defined
`TCG_FIELD_ACTION_POWER_TARGET` as `5`, the same value as
`TCG_FIELD_ACTION_PROMOTE_ACTIVE`. The confirm branch checks POWER_TARGET first,
so the promotion A press entered the Power-target path, reset the action to
NONE and never promoted. The ids are now PROMOTE `5`, RETREAT `6`,
POWER_TARGET `7`, and the flow audit rejects duplicate
`TCG_FIELD_ACTION_*` values.

### 12.22 H3.91 HAND seven-card bounds

`sTcgTrainerIconSpriteIds` was sized `PARTY_SIZE` (6) but indexed by the party
menu window id. Hand slots 6..9 map to windows 7..10, so the seventh card wrote
past the array into `sTcgHandMons`, corrupting the projected card and the menu
state. The table is now `TCG_HAND_WINDOW_COUNT` (`TCG_HAND_MAX + 1`) and its
reset/lookup loops use the same count. HAND projection, boxes, slot count and
window count already use `TCG_HAND_MAX`.

### 12.23 H3.90 architecture hygiene

The H3.79-H3.91 audit removed the write-only `pendingPromotionSlot` state and
consolidated three duplicate paths:

- `TcgMessage_GetBattlerName()`, the wild `TcgMessage_GetSideName()` path and
  the wild `TcgMessage_BuildOpponentRetreat()` branch now use
  `TcgMessage_GetSlotNameEx()`; only that function owns the prefix literals.
- `SetHealthboxSpriteVisible()` now calls
  `TcgBattle_EnsureHealthboxPriority()` instead of writing per-sprite
  priorities, keeping one owner for the BG0-relative group priority.
- `pendingPromotionSide` is the only KO promotion state.

`tools/audit_tcg_dead_code.py` was added to the audit runner. It rejects
unreferenced `Tcg*` helpers, the orphaned promotion flag and any `[TCG-PROMO]`
trace outside `TCG_LOG()`.

### 12.24 H3.92a Energy Burn

`poketcg`/`poketcg2-en` call `HandleEnergyBurn` automatically from
`CheckIfEnoughEnergiesToAttack`: if the Active is Charizard and
`CheckIsIncapableOfUsingPkmnPower` is false, all colored attached Energy is
counted as Fire. It is not a manual Power and never reports an energy error.
`TcgSlotHasEnergyBurn()` is the single query used by
`HasEnoughEnergyForAttack()`, `TcgMove_CanUse()` and the
`EFFECT_TCG_DISCARD_USER_ENERGY` execution. Energy Burn was removed from the
manual Power list, so selecting it shows the standard passive-Power message.

### 12.25 H3.92b interactive Bench sniper

`EFFECT_TCG_BENCH_SNIPER` queues `pendingBenchSniperSide`/`Damage` after the
attack. For the player, the action/faint poll opens
`TCG_FIELD_ACTION_BENCH_SNIPER` over the rival Bench, skips Go Underground and
Aurora Veil targets, applies the chosen damage on A and lets the normal faint
pass resolve the KO/Prize. The AI keeps its automatic first-legal-target rule.
With no legal Bench target the effect prints `It had no effect!` and does not
open a selector.

### 12.26 H3.93 catalog audit

The 463-card catalog was audited against `poketcg2-en` (with `poketcg` as the
fallback) at the data, resolution and UI levels. Seven Powers were in the wrong
behaviour class and are now split correctly: Sneak Attack, Firegiver,
Quickfreeze, Peal of Thunder, Reel In and Summon Minions are on-play only, while
Rebirth is manual only. The resulting classes are 24 manual, 8 on-play and 28
passive Powers.

Concrete effect fixes: Poison Mist now raises Poison to 20 HP for two checkups
instead of poisoning the foe; Magnet puts a Basic Magnemite from the deck onto
the Bench; Heal opens an own-field selector; Gather Fire attaches to
Charmander's slot; Solar Power no longer clears Burn; Pollen Stench respects
status immunity; Curse and Damage Swap no longer skip Go Underground targets;
Strange Behavior accepts any other own Pokémon as the source; Cowardice cannot
be used the turn Tentacool was played; Rebirth replaces Dark Starmie with a
Basic Staryu from the deck.

Six attacks were generated as a damage shield despite printed coin-to-hit or
attack-disable text: Magmar/Horsea Smokescreen, Dark Jolteon Lightning Flash,
Sandshrew/Eevee Sand-attack and Slowpoke Amnesia. They now use
`EFFECT_TCG_BLIND_TARGET` or `EFFECT_TCG_DISABLE_MOVE`, with the matching
`moves_info.h` entries.

The attack-parity audit also reports 21 Bench attacks whose ASM text is
multi-target, own-Bench or switch-based while the port still uses the
single-target `EFFECT_TCG_BENCH_SNIPER` model: the Whirlwind/Fling/Gale switch
family, the all-opposing-Bench family (Blizzard, Gigashock, Surprise Thunder,
Chain Lightning, Dark Song, ...), and the own-Bench Earthquake family. Whirlwind
keeps the H3.94 requested Active+Bench behaviour even though the ASM says
switch. The other 20 remain documented work for a dedicated switch/multi-Bench
effect block.

The only remaining Power exceptions are documented: Shift and Peek have no
type/hidden-card viewer, Trickery has no per-card Prize pile, and Matter
Exchange, Reel In and Special Delivery use deterministic picks instead of a
hand/discard cursor.

FireRed's UI convention is `POKéMON` (all caps plus é), not mixed-case
`Pokémon`; the decomp's own strings use `POKéMON INFO`, `POKéMON SKILLS` and
`RENTAL POKéMON`. The TCG strings already used that form. Only the GBC `PKMN`
abbreviation was expanded: with the FireRed normal font `POKéMON` is 34 px and
`PKMN` is 22 px, so the party-menu and retreat messages fit at 88/123 px. The
9-tile stage label keeps `{PKMN}` because `Stage 1 POKéMON` is 66 px against a
63 px budget. The Power header becomes `(POKéMON POWER)` at 69 px against 72 px.
Macro identifiers keep `PKMN` because they are not rendered.

### 12.27 H3.94 Bench-target ordering and visibility

`gBattleAnimMove_Whirlwind` ends with `AnimTask_SlideOffScreen` on the target.
Restoring the Active before that task finished (or while `gMain.callback2` was
not `BattleMainCB2`) let the slide move it off-screen again. The restore now
runs from `Controller_DoMoveAnimation` case 3, after `!gAnimScriptActive` and
before `BtlController_Complete`, through `TcgAnim_EnsureActiveVisible()`. It
clears the sprite and engine invisibility flags, `x2`, `y2`, the affine matrix,
and rebuilds the Bench healthboxes and priority.

A player Bench-sniper attack now chooses its rival Bench target in FIGHT,
before `"<Mon> used <Move>!"` and the animation. `B` cancels back to FIGHT
without spending the attack, Energy or turn. Group A attacks (34 slots with
Active damage, including Pidgeotto Whirlwind at 20) keep the normal Active
animation and then apply the chosen Bench damage. Group B attacks (24 slots with
zero Active damage, such as Stretch Kick and Telekinesis) skip the Active
animation and only show the Bench impact. With no legal Bench target, Group A
still hits the Active and prints `It had no effect!`; Group B is blocked in
FIGHT.

## 13. Post-hotfix invariants and regression checklist

### 13.1 Invariants I20-I24

- **I20 render restore:** `TcgAnim_RestoreBattleLayer()` is the only owner for
  BG0/textbox/window-palette restore before an interactive menu. It runs only
  when the message and animation owners are idle.
- **I21 battle entry reset:** `CB2_InitBattle()` frees monster gfx, battle
  sprite data and battle resources before `MoveSaveBlocks_ResetHeap()`.
- **I22 intro/turn order:** five-card draw -> `+1` draw message -> Choose a
  Basic -> send-out text -> turn banner -> turn draw. Both party trays must be
  hidden before any Bench container appears.
- **I23 hand/summary bounds:** no `count - 1` without an empty-hand check, no
  start index above the last real slot, and no navigation into `SPECIES_NONE`.
- **I24 shared popup palette:** `EnsureAbilityPopUpPalette()` owns
  `TAG_ABILITY_POP_UP`; it is never freed while Move Info or Last Ball exists,
  and TCG never loads the hidden gimmick-indicator palettes.
- **I25 battle-boundary sprite ids:** `TcgBattle_ResetAllRuntimeState()` sets
  every TCG/global healthbox, battler, Bench icon, Bench HP and wild-shortcut
  sprite id to `MAX_SPRITES` on battle start and on battle exit; no path may
  index `gSprites[]` with an unvalidated id.
- **I26 reset ordering:** the reset runs from `CB2_InitBattle()` before
  `BattleInitAllSprites()` creates the Active healthboxes, or at battle exit
  before `ResetSpriteData()`, and destroys both OAM halves of every
  healthbox/bench pair before invalidating the ids. It never runs from
  `InitTcgBattleState()`.
- **I27 damage-roll purity:** the damage roll never mutates the Benched party or
  resolves faints. Bench-damage and forced-switch attack effects run in
  `TcgMove_ApplyPostAnimationEffect()` and leave KOs to the normal faint pass;
  an empty Bench closes with the no-effect line and no input wait.
- **I28 prefix convention:** `src/battle_message.c` owns `Foe `/`Wild ` and
  `foe `/`wild `. TCG strings never embed `The opposing`/`The wild`, and a name
  placed inside a sentence uses the lowercase prefix unless it starts the
  sentence or line. Card attack names are printed in full, and no-effect lines
  use `It had no effect on ...`.
- **I29 rival switch halves:** every rival retreat/switch uses
  `HoldSwitchAfterReturn(B_SIDE_OPPONENT)` before the swap and releases it only
  when the sent-out line starts.
- **I30 animation idle restore:** every animation exit restores each living
  Active sprite's visibility, `x2`/`y2`, affine transform, healthbox and OAM
  priority.
- **I31 power targeting and command cleanup:** a Power with a field target
  opens the selector before its animation; every return to the action menu
  clears the pending move command so no stale attack can execute.
- **I32 dialogue priority:** every TCG healthbox, healthbar and Bench sprite
  stays at OAM priority 1, and every opened battle window reasserts it.
- **I33 no vanilla criticals:** TCG battles never roll or print a vanilla
  critical hit; only card effect lines describe damage bonuses.
- **I34 bare send-out name:** `"<Trainer> sent out <Pokemon>!"` uses the bare
  nickname; `Foe `/`Wild ` belong only to standalone rival/wild mentions.
- **I35 promotion commit:** a confirmed KO promotion always commits a living
  Bench card to `party[0]`, clears the pending promotion state and queues the
  faint animation mask; a rejected slot falls back to the first legal Bench
  card instead of reopening the prompt.
- **I36 promotion-safe cleanup:** pending move cleanup never runs while a KO
  promotion is pending and never rewrites `bufferB`; it runs only after the
  promotion check, when the normal action menu is built.
- **I37 YES/NO-only priority sweep:** only the YES/NO battle window may force
  the healthbox/bench OAM group priority; faint, promotion and other script
  windows never run the sweep.
- **I38 unique field actions:** every `TCG_FIELD_ACTION_*` id is unique; a
  selector branch may never alias another selector action.
- **I39 hand bounds:** every HAND per-slot or per-window table covers
  `TCG_HAND_MAX` cards and `TCG_HAND_MAX + 1` windows; no `PARTY_SIZE`-sized
  table is indexed by a hand slot or hand window id.
- **I40 no dead TCG state:** TCG modules contain no unreferenced `Tcg*` helper
  and no write-only state flag. Prefix formatting, healthbox priority and KO
  promotion each have one owner.
- **I41 Energy Burn:** Energy Burn is continuous, never manually activated and
  never reports an energy error; all attached Energy counts as Fire for cost,
  FIGHT usability and Fire Spin's discard while Charizard is not status/Power
  locked.
- **I42 Bench sniper selection:** a player Bench-sniper attack queues its
  target request, opens the selector only with a legal rival Bench target,
  applies damage after confirmation and leaves the faint/Prize pass to the
  normal resolver; the AI keeps the automatic first-legal-target rule.
- **I43 Power classification:** every `pokemonPowerId` is exactly one of
  manual, on-play or passive; every manual Power has an execution and a
  `CanActivate` case, and no on-play Power is in the manual list.
- **I44 TCG text width:** every TCG display line fits its FireRed window
  budget, and no TCG UI string renders `POKéMON` or `{PKMN}`.
- **I45 Trainer Bench selector:** a Trainer whose text moves a Benched Pokémon
  uses a Bench/any/discard selector, never the no-target path.
- **I46 Bench target before the attack:** the player chooses the rival Bench
  slot in FIGHT before the move line and animation; `B` cancels to FIGHT
  without spending the attack, Energy or turn.
- **I47 Group A/B animation split:** Group A (Active damage + Bench) keeps the
  Active animation; Group B (Bench only) never runs an Active animation.
- **I48 Active visibility at animation end:** every living Active without a
  held switch ends the move animation visible, centered and with a normal
  affine matrix and healthbox.

### 13.2 Mandatory regression matrix

| Scenario | Minimum checks before closing |
|:--|:--|
| Player starts, trainer battle | 5-card draw, +1 draw, send-out text, banner, draw, first menu |
| Rival starts, trainer battle | sent-out text, banner, draw, rival Turn 1 actions, Bench visible, player hand opens |
| Wild encounter declined | no stale gfx/resources; next trainer battle reaches rival send-out without reset |
| Two consecutive wild encounters | both healthboxes intact; no orphan half-healthbox over the player Bench |
| Active healthbox layout | rival name/HP box at top-left in wild and trainer battles; no box over the enemy sprite |
| Rival-first after declined wild | send-out text, slide-in and `OpponentBufferExecCompleted()`, then banner/draw/Turn 1 without softlock |
| Bench sniper (Whirlwind) | Active damage + 10 HP to the first legal Bench target; no softlock with an empty or non-empty Bench |
| Bench sniper KO | Bench slot is discarded by the normal faint pass; turn returns to the menu |
| Rival attack text | `Foe <name> used <move>!`, never `The opposing ...` |
| Trainer items | `Potion restored foe <name>'s HP!` / `Full Heal cured foe <name>!` mid-sentence |
| Long card attack | `Metapod used Mysterious Powder!` is not truncated |
| Rival Retreat | withdrawal line shows only the outgoing half; sent-out line commits the incoming sprite/healthbox |
| Whirlwind | rival Active sprite returns visible and centered after the animation |
| Rain Dance | selector lists only Water Pokemon; next FIGHT opens the move menu |
| YES/NO prompt | healthbox group never covers the box in any prompt |
| Damage bonus | no vanilla `A critical hit!` line after the TCG bonus message |
| Rival send-out | `"<Trainer> sent out Charmander!"`, never `sent out Foe Charmander!` |
| KO promotion | selecting a Bench card promotes it once and returns to the turn |
| KO promotion after a Power/item | cleanup does not intercept the selector; promotion still commits once |
| Promotion diagnostics | `[TCG-PROMO] open -> confirm -> select -> continue` appears once and the selector closes |
| Field-action ids | PROMOTE, RETREAT and POWER_TARGET are distinct values |
| HAND 7-10 cards | every slot highlights and A confirms without reset |
| Hygiene | `audit_tcg_dead_code.py` passes; no orphaned promotion flag or unreferenced Tcg helper |
| Charizard Energy Burn | Fire Spin selectable with mixed Energy; Energy Burn shows the passive message |
| Whirlwind / Bench sniper | player chooses the rival Bench target; AI auto-picks; empty Bench shows no effect |
| Wild encounter accepted | intro, hand, draw, Bench/trays, first menu |
| Energy prompt YES | attach animation completes, message completes, move names visible, cursor/Move Info/COST panel correct |
| Energy prompt NO | move menu opens without animation residue |
| Pokemon KO | outcome first, promotion, Hand summary up/down after KO does not reset |
| Retreat | withdrawal only during "Come back!", incoming sprite/healthbox at "Go!" |
| Victory | no Prize text, vanilla "Player defeated <trainer>!" line |
| Trainer/Power animation | printer waits, BG0/palette restored, next menu readable |
| Power classes | on-play Powers never open the manual menu; Rebirth stays manual |
| Poison Mist | heads makes the next two Poison checkups deal 20 HP |
| Magnet | heads puts a Basic Magnemite from the deck onto the Bench |
| Heal | opens the own-field selector and heals the chosen Pokémon |
| Rebirth | Dark Starmie is discarded and replaced by a Basic Staryu |
| TCG text | no rendered `PKMN`; `POKéMON` matches FireRed; every line fits its window |
| Blind/Disable attacks | Smokescreen, Lightning Flash, Sand-attack and Amnesia use their printed handlers |
| Attack parity audit | the 21 remaining multi-target/switch Bench cards are reported, not silent |
| Whirlwind ordering | rival Bench chosen first; `B` returns to FIGHT without attacking |
| Whirlwind visibility | rival Active visible and centered after the animation |
| Bench-only attack | Stretch Kick/Telekinesis never animate the Active |

### 13.3 Phase 0 baseline references

- `docs/tcg_phase0_baseline.md`: host/ROM harness, frozen 21-attack allowlist,
  NR-01..NR-32 checklist and Phase 1 animation/layer follow-ups.
- `docs/tcg_phase4_checklist.md`: TCG 1 (`poketcg`) vs TCG 2 (`poketcg2-en`)
  catalog, text, effect, condition/target and animation discrepancies resolved
  in H4.4, including the justified H4.5 design exceptions.
- `test/tcg/reference_crosscheck_baseline.json` v3 and
  `test/tcg/bench_attack_allowlist.json` v2 (0 pending entries).
- `tools/run_tcg_tests.py`: unified native + static (20 scripts) + mGBA ROM
  runner.

### 13.4 Phase 1 render/palette invariants (H4.1)

- **Active restore:** `TcgAnim_Reset()` and `TcgAnim_RestoreBattleVisuals()`
  always restore every living Active's visibility, `x2`/`y2`, affine state,
  OAM priority/subpriority, healthbox and `battlerData.invisible`, even during
  callback transitions.
- **Animation closure:** animation acquire ownership is independent from the
  request queue; timeout exits use `BattleAnim_AbortAll()` to release temporary
  animation tiles/palettes and lost task counters before restoring visuals.
- **Safe OBJ palettes:** Bench icon creation/refresh and card icon creation
  never assign `0xFF` to `oam.paletteNum`; failed palette loads hide or skip
  the sprite. `TcgUi_RestoreBattlePalettes()` owns BG palettes 0/1/5 and cursor
  palette 6 after messages, animations and interface closes.
- **Layer priority:** Active/Bench healthboxes and sprites stay at priority 1
  behind BG0 windows and in front of BG2/BG3; Bench frames use subpriority 1,
  icons/HP use 0, and the selection arrow uses priority 1/subpriority 2. All
  healthbox sprite ids are validated before priority writes.

### 13.5 Phase 2-5 flow, conservation and attack-rule invariants (H4.2-H4.5)

- **Flow watchdog (H4.2):** `TcgFlowGuard` records a state signature, stall
  budget and owner progress; `TcgPlayerFlow_TickWatchdog()` recovers stuck
  fades/tasks, clears busy state and restores the controller. Digger flips are
  capped by `TCG_FLOW_DIGGER_MAX_FLIPS`; the ROM flow tests and native harness
  drive stall/recovery paths deterministically.
- **Trainer conservation and selectors (H4.3):** failed consumed Trainers stay
  in hand/discard; 15 selectors honour picked cards (including multi-stage
  Trader and up-to-3 Nightly Garbage Run), exclude duplicate occurrences, and
  cancel via B without losing the card. Scoop Up/Super Scoop Up/Mr. Fuji/
  Reel In preserve the full evolution stack and refuse full destinations.
- **Power selector/status rules (H4.4):** `pendingPowerSelections[]` backs the
  Power picker; Power target selector covers Heal/Shift/Rain Dance; active
  Power queries fail while Asleep/Paralyzed/Confused; Goop Gas/Toxic Gas and
  Thick Skinned interact through `TcgSideCanReceiveStatus()`.
- **Rule attacks (H4.4/H4.5):** 195 `TcgAttackRule` rows match 195 catalog
  `EFFECT_TCG_RULE_*` slots; `audit_tcg_h4_invariants.py` enforces exact 1:1
  coverage, unique rows, implemented damage/post phases, retired generic
  effects absent, `EFFECT_TCG_BENCH_SNIPER` restricted to Spark/Dark Mind, and
  the bounded palette/watchdog/conservation markers.
- **Validation:** `py -3 tools/run_tcg_tests.py` must exit 0 with 20/20 audit
  scripts, native harness 957 checks / 0 failures, and 8 ROM suites (53 tests).
