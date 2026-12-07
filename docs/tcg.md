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
| `src/tcg.c` / `include/tcg.h` | Card database access, deck validation, `TcgBattleState`, turn/Energy flow, prizes, faints, Trainer/Power effects, battle setup. |
| `src/tcg_turn.c` / `include/tcg_turn.h` | `TcgTurn`: active side, busy lock, side toggle, end-of-turn Energy reset and turn banners. |
| `src/tcg_message.c` / `include/tcg_message.h` | `TcgMessage` / `TcgUi`: persistent per-window message queue, BG0 scroll save/restore, printer cancellation, input cooldown, watchdog and safe automatic advance. |
| `src/tcg_cursor.c` / `include/tcg_cursor.h` | `TcgCursor`: shared private BG palette for all TCG battle cursors. |
| `src/tcg_hand.c` / `include/tcg_hand.h` | `TcgHand`: the player's 10-card hand as card IDs. Independent from `struct Pokemon`. |
| `src/tcg_field.c` / `include/tcg_field.h` | `TcgField`: card identity, evolution stack and per-slot turn metadata for the four field slots per side. |
| `src/tcg_bench_ui.c` / `include/tcg_bench_ui.h` | `TcgBenchUi`: selection/arrow helper and battle-exit cleanup. The visible bench background is the original healthbox pair from `battle_interface.c`. |
| `src/party_menu.c` | TCG HAND browser: backs up the real field, projects the six visible `TcgHand` cards into the party screen, and resolves play/evolve/Trainer actions. |
| `src/tcg_hand_ui.c` / `include/tcg_hand_ui.h` | Removed in Phase 6. The legacy overlay was no longer opened anywhere; HAND and the opening Active use the party screen. |
| `src/tcg_mon.c` / `include/tcg_mon.h` | `TcgMon`: the single card ↔ `Pokemon` / `BoxPokemon` projection contract. |
| `src/tcg_card_icons.c` / `include/tcg_card_icons.h` | `TcgCardIcon`: shared 15-color item atlas, sprite creation and palette remapping. |
| `src/tcg_trainer_rules.c` / `include/tcg_trainer_rules.h` | Single 48-card rules table: target mode, `canUse`, consume policy, animation and player/opponent execution dispatch. |
| `src/tcg_trainer_cards.c` | All 48 Trainer card effects for both player and opponent. |
| `include/tcg_message.h` | Every player-visible TCG battle literal and the shared message formatters. |
| `src/pokemon_storage_system.c` | TCG PC deck storage. The legacy Move Items mode has been removed. |

---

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
- the evolution under-card stack;
- hand/deck/discard piles for both sides;
- pending Trainer card/target, pending switch damage and Bench Out state;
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
3. `ExecuteTrainerCardEffect(cardId, battler, targetSlot)`.
4. Show the result or `It had no effect!`.
5. Rebuild the action menu.

Opponent:

1. `"The foe played\n{Card}!"`.
2. `ExecuteOpponentTrainerCardEffect(cardId)` chooses legal targets
   automatically.
3. Show the result and continue the opponent turn.

### 4.5. Pokémon Powers

The Active Pokémon's Power is selected from the move list. Passive Powers show
`This Power is passive.`. Manually activatable Powers must satisfy status,
Goop Gas, Toxic Gas and once-per-turn checks. Bench-only Powers
(`Helping Hand`, `Step In`) and Active-only Powers (`Cowardice`) are enforced by
both the UI and the engine. On success the controller prints
`"{Name}'s\n{Power}!"` and runs the effect. A Power resolution never emits
`B_ACTION_USE_MOVE` nor a turn-ending `B_ACTION_NOTHING_FAINTED`: the animation
task and the direct path both return through `TcgFlow_ReturnToMainMenu()`, so the
rest of the turn stays available. The only controller completion in this flow is
the final battle-end response after the last KO/prize. Direct damage from a Power
calls `TcgHandleDirectFaints()` before the action menu returns.

Powers with an on-play trigger (`Sneak Attack`, `Firegiver`, `Rebirth`,
`Quickfreeze`, `Peal of Thunder`, `Reel In`, `Healing Wind`, `Summon Minions`,
`Power of Darkness`) are fired from `TcgTriggerOnPlayPower()` when the card is
placed or evolved. `Final Beam` is queued until the faint pass finishes;
`Vine Pull`, `Cowardice`, `Sinkhole` and `Step In` use the shared
`TcgForceSwitchSide()` / `TcgReturnSlotToHand()` primitives so Energy, card
stacks and turn metadata stay synchronized.

### 4.6. Checkup, faints and prizes

- End-turn poison/burn use the vanilla healthbar and faint scripts so
  animations remain visible.
- `Tcg_ResolveFaints()` is the single TCG faint resolver. It discards the whole
  evolution stack, clears Energy, awards prizes and promotes the first living
  Bench Pokémon.
- Active faints use `BattleScript_TcgFaintedMon`, which never opens the vanilla
  party screen.
- When no Bench Pokémon remain, the side loses immediately and the Bench Out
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

- `TcgCardIcon` uses one shared 15-color item palette and remaps each 24×24
  item icon into it.
- The 48 Trainer cards use 48 distinct `equivItemId` icons. Poké Balls, Key
  Items and TMs/HMs remain forbidden because they are live FireRed UI items;
  normal Items (including legacy Items) are allowed when they are the best
  thematic match.
- Normal Items with a card equivalence are unified by `AddBagItem()`: a shop,
  script or item pickup gives the TCG card instead of a second copy of the
  item. Phase 9C unifies **Black Belt → Challenge!**, **Awakening → Sleep!**,
  **Rare Candy → Pokémon Breeder**, **Dark Memory → The Boss's Way** and
  **Relic Vase → Nightly Garbage Run**. The card atlas itself remains 1:1
  unique, and `audit_tcg_data.py` rejects any Poké Ball/Key Item/TM icon.
- **Animation policy:** Trainer cards, Pokémon Powers and move ids each use a
  representative general/move animation. After a Trainer/Power animation the
  controller restores BG scroll, textbox/background, battler graphics and
  healthboxes before resolving the effect. Form/weather/room frames are
  allowed as visuals precisely because that cleanup is now mandatory.
- Pokémon icons keep their species palettes.
- Trainer/Pokémon icon creation is fail-closed: palette, tile and sprite
  allocation failures return `MAX_SPRITES`/`NULL`; callers that store sprite IDs
  bounds-check before touching `gSprites`.
- `CreateMonIconSprite()` uses `CreateSpriteUnchecked()`. `gSprites` has a
  reserved slot at `MAX_SPRITES`, so a failed allocation can never write past
  the array.

---

## 7. Data, Decks and Trainers

- **Card database:** 431 TCG GB2 non-Energy cards plus 32 post-game species
  surrogates (463 total). Energy cards are intentionally absent.
- **Default/thematic decks:** 32 default aliases and 215 thematic decks.
- **Trainer decks:** `gTrainerVariantDecks[624]` gives every FireRed trainer a
  unique 20-card deck generated by the matching tool.
- **Species surrogates:** post-game species use a Kanto donor for HP/attacks and
  keep their own species/name/icon.
- **Validation:** `tools/validate_all_decks.py` checks size, Basic presence,
  2-copy limits, species limits and evolution orphans.
- **Data audit:** `tools/audit_tcg_data.py` checks card coverage, unique
  attack names/effects, surrogate consistency, the trainer map and 1:1 unique
  Trainer icon IDs.

### 7.1. Trainer approximations

The following behaviours are deliberately approximated and documented rather
than silently changed:

- Pokédex reorders the top five automatically (Basics, then Evolutions, then
  Trainers) instead of opening a manual five-card ordering UI. It never draws.
- Challenge keeps the AI-declines path and draws 2; the accepted-Bench-fill
  branch is not implemented.
- Computer Error draws a fixed 5 for both sides and ends the turn. The
  reference “up to 5” per-player choice UI is not implemented.
- Imposter Professor Oak draws 5, following the TCG Pocket contract rather than
  GB2's 7.
- Recycle and Pokémon Recall put the selected discard card on top of the deck.
- Digger alternates coin flips until a tail and damages that side's Active.
- The Boss's Way searches only Evolution cards with “Dark” in the name.
- Master Ball looks at the top 7 for both sides.
- A Trainer whose effect has no legal target returns to the hand.
- Manual selection for Recycle, Recall, Item Finder, Master Ball, Pokémon
  Trader and similar cards is automatic (first legal card).
- Opponent Trainer execution and Power targeting remain automatic, but the AI
  chooses *whether* to use each card/Power through its score and board state.
- Puppet Master resolves Hypno automatically.
- Trainer animations use the single `TcgTrainerRules` animation column; the
  table is the authoritative source and has a safe `ANIM_STAT` fallback.
- Some surrogate cards have no move description; their coin requirement falls
  back to the per-effect default.

### 7.2. Reference parity

The exhaustive `poketcg` / `poketcg2-en` comparison matrix (systems, move
effects, all 60 Pokémon Powers, the 48 Trainer Cards, AI, UI, decks/prizes and
battle flow) is maintained in `docs/tcg_overhaul.md` section 10.11. The matrix
uses explicit `Yes`/`No` rows; only deliberate UI/information simplifications
remain as `No` with Low/Medium priority.

### 7.3. Phase 9 content audit

The last audit corrected these concrete content issues:

- Trainer icons now use 48 distinct values. Poké Balls, Key Items and TMs/HMs
  are forbidden; normal Items are allowed and are unified with their card by
  `AddBagItem()` (Black Belt/Challenge!, Awakening/Sleep!, Rare Candy/Pokémon
  Breeder, Dark Memory/The Boss's Way, Relic Vase/Nightly Garbage Run).
  `audit_tcg_data.py` enforces the forbidden pockets and 1:1 uniqueness.
- Every Trainer card has its own general battle animation id. The
  post-animation path restores BG scroll, textbox/background, battler graphics,
  healthboxes and `TcgBenchUi`, so weather/form/room visuals cannot leave the
  field dirty. The full case-by-case table is in
  `docs/tcg_icons_and_animations.md`.
- Computer Search now searches for a chosen/first legal card and shuffles;
  Poké Receiver no longer falls back to a random draw; Master Ball fails
  cleanly when its top 7 contain no Pokémon.
- Opponent Pokémon Trader now performs a real trade, Fossil Excavation checks
  both deck and discard, and Mr. Fuji/Nightly Garbage Run/Gambler/Maintenance/
  Lass/Rocket Sneak Attack/The Rocket's Trap shuffle the affected deck.
- Pokémon Breeder now marks the evolution turn and fires on-play Powers.
- Dark Wave and Darkness Veil are team-wide Dark passives; Firegiver attaches
  to the entering Pokémon; Rain Dance targets a Water Pokémon; Rebirth requires
  Energy; Damage Swap/Curse can move damage between any two eligible targets.
- Selfdestruct deals its printed damage to both Active Pokémon; Blind Target
  now uses a one-shot coin flip instead of a single accuracy stage.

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

- **H3.20 clean build:** `make firered -j12` without elevation (the
  in-tree `scaninc`, `preproc` and `gbafix` binaries were rebuilt from source
  with the MinGW64 toolchain as self-contained static executables). Result:
  `EXIT 0`, `pokefirered.gba` = 33,554,432 bytes (the image is padded by
  `gbafix -p`), timestamp **2026-12-04 20:18:06**; EWRAM 93.65%
  (245,508 B / 256 KiB), IWRAM 87.23% (28,584 B / 32 KiB), used ROM 75.27%
  (25,255,392 B / 32 MiB). Only the standard linker RWX-segment warning
  remains.
- H3.19 fixes the move pipeline without changing any animation:
  every TCG card move selects `BattleScript_EffectHit` through
  `TcgMove_GetBattleScript()`, vanilla additional effects are suppressed for
  card moves, and Poison/Sleep/Paralysis/Confusion/Burn riders resolve in the
  post-animation canceler via `TcgCoinFlip()` before the condition is applied
  once. This covers all 394 moves and removes the String Shot/Bind/Stun Spore
  softlock and the Sing double-sleep/coin-order bug.
- H3.20 centralizes all five status conditions in `TcgStatus_Set/Clear/
  ClearAll/SyncFromParty`, so moves, Trainer cards, Powers, switch/retreat,
  evolution and checkup all update `gBattleMons`, `gParties` and the healthbox
  icon. Burn now deals 20 HP before its cure coin (heads cures), paralysis
  lasts exactly one owner turn, confusion does not cure on checkup and is
  removed by switch/evolve, and Poison has no automatic cure. The opponent AI
  cannot retreat while Asleep or Paralyzed.
- H3.21 adds `TcgClearBattlerEffects()` as the single switch/retreat/forced
  switch/promotion/evolution cleanup: status, confusion, Disable Move, blind,
  Defender and PlusPower never follow a Pokémon across a zone change. The same
  pass makes per-Pokémon Power usage travel with the card, resets it for a new
  or evolved card, marks Revive/Pokémon Flute/Summon Minions placements, fixes
  Breeder's special-card target bug, gives Mysterious Fossil 0 prizes, makes
  Bench Out take priority over prizes, reports local draws as draws, lets the
  AI respect Snorlax Guard, and runs Sinkhole/Vine Pull for both sides after
  every manual retreat. See `docs/tcg_overhaul.md` section 29.
- H3.22 restores healthbox visibility after Bag/PC/hand teardown, keeps the
  trainer target at `max(3, N)` and wild targets at 1/3, removes the custom
  wild L/R shortcuts in favor of two rival-bench icons (Berry Pouch and Escape
  Rope), adds the wild Yes/No encounter confirmation, separates Default/Custom
  PC box indices, clamps the zero-party healing machine to six Poké Balls, and
  restores Repel/Super Repel/Max Repel/Escape Rope while remapping the affected
  Trainer cards to unique non-field items. Poké Mart entries now append the
  printed card code, e.g. `Potion NoB53`. See `docs/tcg_overhaul.md` section 30.
- H3.23 unifies the Bench action menu with `FIGHT`, `ENERGY`, `SUMMARY` and
  `DONE`. `FIGHT` opens the four-slot selector; only a usable Pokémon Power is
  enabled, disabled attacks show `This move can't be used from the Bench!`,
  and disabled Powers keep their specific block messages. Move Info now maps
  each cursor slot to the card layout, fixing the second attack repeating the
  first description. See `docs/tcg_overhaul.md` section 31.
- H3.24 removes silent move, Power, Trainer and passive results. Attack effects
  queue their text and flush after the damage update, so coin flips and
  multi-effect messages appear in order; `Sprout` now reports
  `<owner> drew 1 card!` for the player, rival and wild Pokémon. See
  `docs/tcg_overhaul.md` section 32.
- H3.25 makes the wild encounter `Yes / No` prompt wild-only. TCG Trainer
  battles now jump directly from the intro text to the draw intro; no Trainer
  type can show or reject the wild prompt. See `docs/tcg_overhaul.md`
  section 33.
- H3.26 synchronizes `include/config/` with EonEmerald: 123 macros across 12
  files. Gen 4-9 species are disabled, but the TCG card set uses only Gen 1-2
  species; all move and Trainer item IDs still resolve. `P_GBA_STYLE_SPECIES_GFX`
  stays `TRUE` and the `FREE_*` SaveBlock controls stay enabled to protect TCG
  graphics and save capacity. See `docs/tcg_overhaul.md` section 34.
- H3.27 sets `P_GBA_STYLE_SPECIES_ICONS` and
  `P_GBA_STYLE_SPECIES_FOOTPRINTS` to `FALSE` so TcgBenchUi, the party menu
  (`HAND`), the Pok�dex and Summary use the updated 32x32 icons and footprints,
  while `P_GBA_STYLE_SPECIES_GFX` remains `TRUE`. It also persists the starter
  species in `SaveBlock1` (`tcgFollowerSpecies`) and uses it for the overworld
  follower when the TCG party is empty, surviving save/load, map changes,
  buildings, warps and TCG battles. See `docs/tcg_overhaul.md` section 35.
- H3.28 fixes follower interaction with an empty TCG party.
  `bufferlivemonnickname` and `playfirstmoncry` now fall back to
  `GetTcgFollowerSpecies()` (species name and real cry), and
  `GetFollowerAction()` uses a temporary follower monster instead of the forced
  adoration script. `bufferpartymonnick`, `bufferleadmonspeciesname`, the
  follower transform effect and the Pok? Ball graphic were audited too. See
  `docs/tcg_overhaul.md` section 36.
- H3.29 synchronizes TCG card ownership with the Pok?dex SEEN/OWNED flags and
  counters. `AddCardToBag()` marks every obtained Pok?mon card, while
  `SyncTcgPokedexFlags()` refreshes the collection, current deck and custom
  decks on Pok?dex open, save load and collection refresh. Battle SEEN is set
  only when a card enters the field (`TcgSetFieldCardStack`/`TcgPushFieldCard`),
  never for the opponent's 20-card deck. The Viridian Old Man no longer starts
  the capture tutorial battle; he restores the Pok?dex introduction and then
  explains the TCG catching flow, shows an adapted closing and gives the
  Teachy TV, and Oak's lab early-rival battle no longer uses
  `BATTLE_TYPE_FIRST_BATTLE`. See `docs/tcg_overhaul.md` section 37.
- H3.30 synchronizes the battle Party Status Balls with the TCG prize counters:
  the player's bar shows `max(3, N)` (or 3 in wild battles) and the rival's bar
  shows N (or 1 in wild battles), using the remaining prize points for
  healthy/fainted balls. The drawing is centralized in
  `CreatePartyStatusSummarySprites()`, so the intro and switch summaries never
  read the empty `gPlayerPartyCount`. See `docs/tcg_overhaul.md` section 38.
- H3.31 removes the rival Bench Pokémon that appeared before the first turn.
  The trainer setup now builds/shuffles the assigned 20-card deck, draws five,
  places exactly one Basic as the Active, removes it from the hand and leaves
  the Bench empty. Bench plays happen only through the AI during its turn.
  The vanilla team is used only for the N prize target, not to pre-populate
  the field. The assigned decks remain the validated, unique 20-card variants.
  See `docs/tcg_overhaul.md` section 39.
- H3.32 gives Default Decks a 16-character visible name budget through a
  dedicated `struct TcgDefaultDeck` (`name[17]`), while `struct TcgDeck`,
  Custom Decks and the `SaveBlock1` layout remain unchanged. The names were
  expanded or mapped to the closest `poketcg`/`poketcg2-en` deck names, and the
  PC Storage box title/Choose Box panel use font fitting so the full 16
  characters fit inside the 64-pixel title area. See
  `docs/tcg_overhaul.md` section 40.
- The final ROM contains **no** `MGBA_LOG_ERROR` instrumentation and no
  `TCGINTRO`/`TCGBG`/`TCGCTRL`/`TCGMSG`/`TCGOPP`/`TCGVIS` strings. The H3.15-
  H3.17 logs, counters and helpers were removed in H3.18/H3.18b.
- The H3.18b manual mGBA pass confirmed the first-turn generated-Energy
  animation, rival turns without the `The foe attached Energy.` softlock, the
  clean rival-first intro textbox, and the Switch/Retreat/Gust smoke transition
  with clean incoming sprites. H3.19 changes only move-script selection and
  status timing; the animation tables are untouched.
- All Phase 9C animations remain restored (Grass `B_ANIM_INGRAIN_HEAL`,
  Darkness `B_ANIM_SMOKEBALL_ESCAPE`, Power 37/52 and Full Heal
  `B_ANIM_INGRAIN_HEAL`).
- Data validators for the final build: `audit_tcg_data.py` **PASS** (463 cards,
  394 moves, 624 Trainers/decks, map bijection true) and
  `validate_all_decks.py` **PASS** (871 decks, 0 errors).
- Static verification used for the final build:
  `arm-none-eabi-gcc -fsyntax-only` with the project include flags, plus
  `git diff --check`.
- Data regeneration order:
  1. `python tools/generate_tcg_data.py`
  2. `python tools/update_moves_and_items.py`
  3. `python tools/generate_trainer_variant_decks.py`
  4. `python tools/validate_all_decks.py`
  5. `python tools/audit_tcg_data.py`
- Both validators must print PASS.

---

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
- `TcgTrainerRules_CanUse()` only preflights living targets for selector cards;
  use `TcgTrainerRules_GetTargetFailureText()` on the confirmed slot.
- Bench-targeted Energy/Trainer/Power effects use bench healthbox feedback only;
  do not anchor a full animation on the Active.
- Active changes go through `TcgBattlerVisual_SwitchTransition()` so the sprite
  is rebuilt while covered, never in front of the player.
- Restore the full textbox palette with `TcgMessage_PrepareWindow()` before any
  shared-controller print.
- After direct damage from a Trainer/Power call `TcgHandleDirectFaints()`.
- Use `TcgForceSwitchSide()` / `TcgReturnSlotToHand()` for switches/returns;
  they keep card stacks, Energy and per-side turn metadata aligned.
- Every Active change (switch, forced switch, promotion, evolution,
  devolution) must go through `TcgClearBattlerEffects()` so status, confusion,
  Disable Move, blind, Defender and PlusPower cannot leak into the next card.
- Use `CanSideRetreatThisTurn()` for both the player and the AI; it owns the
  once-per-turn flag, Guard and the living-Bench check.
- Remove a played card from HAND before resolving an on-play Power.
- Delay `Final Beam` damage until the current faint pass finishes.
- Always bounds-check bench healthbox and sprite IDs against `MAX_SPRITES`.
- Use `lastGeneratedEnergyType[] = NUM_ENERGY_TYPES` as the “no energy yet”
  sentinel; 0 would look like Grass.
- Never allocate all six mon-icon palettes for a hand full of Trainer cards.
- PC task creation must fail closed; never write through task 0.
- Link and recorded-link battles are unsupported and must fail closed in
  `CB2_InitBattle()`.

---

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
