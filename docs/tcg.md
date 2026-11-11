# Pokémon FireRed TCG Pocket Edition

This document defines the technical architecture, data structures, runtime execution flow, and conventions of the **Pokémon FireRed TCG Pocket Edition** engine implemented on top of `pokeemerald-expansion`.

---

## 1. Project Overview & Rules Engine

The project transforms Pokémon FireRed from a traditional turn-based creature RPG into a full fidelity implementation of the official **Pokémon TCG Pocket** rules:
- **20-Card Decks**: Teams consist of a 20-card deck instead of 6 traditional Pokémon.
- **Card Collection & Storage**: Cards are stored in dedicated Bag pockets and managed through the Pokémon PC Deck Storage System.
- **TCG Pocket Combat Mechanics**:
  - **No Bench Weakness & Flat +20 Weakness**: Bench Pokémon take unmodified damage; Active Pokémon take flat +20 damage if weak to the attacker's element.
  - **Turn Energy System**: Energy cards do not exist in the deck. An Energy Zone generates 1 elemental energy per turn based on the deck's elemental types. On Turn 1, the player going first generates 0 energy and cannot attack.
  - **Interactive Energy Attachment**: During the player's turn, the player can attach the generated energy to any Pokémon in play (Active or Bench). If not attached manually before attacking or ending turn, it safely defaults to the Active Pokémon.
  - **Checkup Phase**: Poison deals flat 10 HP damage; Burn deals flat 20 HP damage with a 50% coin flip to cure; Sleep requires a 50% coin flip to wake up; Paralysis lasts exactly 1 turn; Confusion has a 50% chance of failing the attack without self-damage.
  - **Hand Limit**: Hand holds up to 10 cards. No loss by deck-out.
  - **Prize Points**: 3 Prize Points to win (Standard Pokémon give 1 Prize Point; Shiny / EX / Legendary Pokémon give 2 Prize Points).
- **Kanto Integration**: Automatic HM abilities via badges and key items, direct card acquisition in `ScriptGiveMon`, and starter decks awarded by Prof. Oak.

---

## 2. Data Structures & Memory Layout

### 2.1. Card Definitions (`include/tcg.h`, `src/data/tcg_cards.h`)
Every card is defined in `struct TcgCardInfo`:
- `cardId`: Internal unique database key (`1` to `463`). IDs `1..431` are the TCG GB2 non-Energy cards; IDs `432..463` are permanent surrogates for post-game species used by FRLG trainers (same species/name/icon, donor HP/attacks).
- `setCode` / `setNumber`: Printed card number inside its own set. Bulbasaur is `B01` in Beginning Pokémon and `A01` in Team Rocket's Ambition. Surrogates use the `X` set (`X01..X32`).
- `name`: Card title string in English.
- `species`: Associated Gen 3 species (`SPECIES_NONE` for Trainer items and supporters). A trainer's vanilla Johto/Hoenn party species always has a card with the exact same `species`.
- `preEvoSpecies`: Direct pre-evolution required in play to evolve (`Stage 1` / `Stage 2`).
- `equivItemId`: 1-to-1 mapped vanilla item constant (`ITEM_*` aliased via `ITEM_TCG_*`).
- `cardType`: `CARD_TYPE_POKEMON_BASIC`, `STAGE1`, `STAGE2`, `TRAINER_ITEM`, `TRAINER_SUPPORTER`.
- `energyType`: Elemental energy type (`ENERGY_GRASS`, `FIRE`, `WATER`, `LIGHTNING`, `PSYCHIC`, `FIGHTING`, `DARKNESS`, `METAL`, `COLORLESS`).
- `weaknessType`: Energy type against which the card takes +20 damage.
- `retreatCost`: Retreat cost in colorless energy.
- `maxHp`: Fixed card hit points.
- `pokemonPowerId`: Associated Pokémon Power ID (0 if none).
- `powerName`, `powerDescription`: Pokémon Power metadata.
- `move1`, `move2`: Mapped Gen 1–3 moves with `struct TcgAttackCost`.
- `move1Damage`, `move2Damage`: Exact numeric card attack damages.
- `isRareShiny`: Boolean flag; reserved for explicit EX/Shiny cards. It is **not** assigned by rarity, so Stage 1/2 cards no longer become shiny or give 2 prizes automatically.
- `description`: two-line Bag summary (`Set Name\nRarity`, e.g. `Beginning Pokémon\nCommon Rarity`), ≤ 18 characters/line for WIN_DESCRIPTION. Stage information lives in the Summary screen (`Charmander/Basic {PKMN}`), not in the Bag description.

### 2.2. Save Block & Deck Storage (`struct SaveBlock1`)
In `include/global.h`, `SaveBlock1` stores:
```c
struct TcgDeck customDecks[MAX_CUSTOM_DECKS];   // 14 custom player decks of 20 cards
u8 currentDeckIndex;                           // Active deck index (0-13 or 0-31)
bool8 isCurrentDeckDefault;                     // TRUE if using a preset default deck
u32 unlockedDefaultDecksMask;                  // Bitmask of 32 unlocked default decks
```
To avoid GBA `SaveBlock1` size limits, unused features were liberated in `include/config/save.h`:
- `FREE_EXTRA_SEEN_FLAGS_SAVEBLOCK1`, `FREE_POKEMON_JUMP`, `FREE_RECORD_MIXING_HALL_RECORDS`, `FREE_EXTRA_SEEN_FLAGS_SAVEBLOCK2`.

### 2.3. Bag Pockets (`include/constants/item.h`)
The Bag is organized into 8 dedicated pockets:
1. `POCKET_TCG_POKEMON`: Pokémon cards (Capacity: 100). Opens by default.
2. `POCKET_TCG_ITEMS`: Trainer Item cards (Capacity: 50).
3. `POCKET_TCG_SUPPORTERS`: Trainer Supporter cards (Capacity: 50).
4. `POCKET_POKE_BALLS`: Standard capture balls.
5. `POCKET_KEY_ITEMS`: Story progression key items.
6. `POCKET_ITEMS_LEG`: Legacy RPG items. Rendered in gray (`COLORID_GRAY_CURSOR`), context menu restricted to `{ TOSS, CANCEL }`.
7. `POCKET_TM_HM`: Rendered in gray. Pressing A plays `SE_FAILURE` with no menu opened.
8. `POCKET_BERRIES`: Rendered in gray. Context menu restricted to `{ CHECK TAG, TOSS, CANCEL }`.

---

## 3. 1-to-1 Vanilla Mappings & Icon Uniqueness

### 3.1. 1-to-1 Move Effects Mappings (`include/tcg.h`)
To eliminate custom enum pollution and keep the codebase vanilla-compliant, all TCG battle effects map 1-to-1 to existing vanilla move effects in `include/tcg.h`:
```c
#define EFFECT_TCG_COIN_DAMAGE_BONUS     EFFECT_FUSION_COMBO
#define EFFECT_TCG_SELF_DAMAGE_COIN      EFFECT_RECOIL_IF_MISS
#define EFFECT_TCG_DISCARD_USER_ENERGY   EFFECT_PUNISHMENT
#define EFFECT_TCG_DISCARD_TARGET_ENERGY EFFECT_ACROBATICS
#define EFFECT_TCG_BENCH_SNIPER          EFFECT_SNIPE_SHOT
#define EFFECT_TCG_SHIELD_NEXT_TURN      EFFECT_BODY_PRESS
#define EFFECT_TCG_HEAL_USER             EFFECT_POPULATION_BOMB
#define EFFECT_TCG_DISABLE_MOVE          EFFECT_REVELATION_DANCE
#define EFFECT_TCG_BLIND_TARGET          EFFECT_TERRAIN_PULSE
#define EFFECT_TCG_DAMAGE_MULTI_COIN     EFFECT_RETALIATE
#define EFFECT_TCG_SELF_DAMAGE_FIXED     EFFECT_LASH_OUT
#define EFFECT_TCG_DRAW_CARD             EFFECT_GRASSY_GLIDE
#define EFFECT_TCG_SCALING_ENERGY        EFFECT_ROUND
#define EFFECT_TCG_SCALING_BENCH         EFFECT_ECHOED_VOICE
#define EFFECT_TCG_SCALING_DAMAGE_SELF   EFFECT_BOLT_BEAK
#define EFFECT_TCG_SCALING_DAMAGE_TARGET EFFECT_PSYSHOCK
#define EFFECT_TCG_PLUS_20_NEXT_TURN     EFFECT_HYDRO_STEAM
#define EFFECT_TCG_COIN_OR_NOTHING       EFFECT_TRUMP_CARD
#define EFFECT_TCG_DISCARD_ALL_ENERGY    EFFECT_STORED_POWER
#define EFFECT_TCG_SWITCH_OPPONENT       EFFECT_RAGE_FIST
#define MOVE_RETREAT                     MOVE_TELEPORT
```

### 3.2. 1-to-1 Trainer Items and Supporters (`include/tcg.h`, `src/data/items.h`)
All 48 Trainer cards map 1-to-1 to distinct vanilla `ITEM_*` constants with **48 strictly unique `.iconPic` and `.iconPalette` definitions** (0 shared icons, 0 question-mark icons):
- `ITEM_TCG_PROF_OAK`: `ITEM_LINKING_CORD` (`gItemIcon_LinkingCord`)
- `ITEM_TCG_BILL`: `ITEM_EXP_SHARE` (`gItemIcon_ExpShare`)
- `ITEM_TCG_SWITCH`: `ITEM_ESCAPE_ROPE` (`gItemIcon_EscapeRope`)
- `ITEM_TCG_PLUSPOWER`: `ITEM_X_ATTACK` (`gItemIcon_BattleStatItem` / `XAttack`)
- `ITEM_TCG_DEFENDER`: `ITEM_X_DEFENSE` (`gItemIcon_BattleStatItem` / `XDefend`)
- `ITEM_TCG_CLEFAIRY_DOLL`: `ITEM_POKE_DOLL` (`gItemIcon_PokeDoll`)
- `ITEM_TCG_MYSTERIOUS_FOSSIL`: `ITEM_ROOT_FOSSIL` (`gItemIcon_RootFossil`)
- `ITEM_TCG_COMPUTER_SEARCH`: `ITEM_UPGRADE` (`gItemIcon_Upgrade`)
- And so on for all 48 Trainer items and supporters.

---

## 4. UI Architecture & Formatting Limits

### 4.1. Text Boundaries
- **Bag Descriptions (`src/data/tcg_cards.h`, `src/data/items.h`)**:
  - `WIN_DESCRIPTION` width is 14 tiles (112 px).
  - Pokémon card descriptions are exactly 2 lines of $\le 18$ characters:
    - Line 1: full GB2 set name (short name only if the full name would overflow)
    - Line 2: `Common Rarity`, `Uncommon Rarity`, `Rare Rarity` or `No Rarity`
  - Trainer cards are strictly formatted to $\le 3$ lines and $\le 18$ characters per line.
  - The Summary screen shows the stage line (`Charmander/Basic {PKMN}`, `Charmander/Stage 1 {PKMN}`, `Charmander/Stage 2 {PKMN}`).
  - Card numbers are set-local: `{NO}B01`, `{NO}A01`, `{NO}S01`, etc. The first digit/letter is the set code and the last two digits are the 1-based position within that set. `cardId` stays as the internal database key.
  - Native glyphs `{NO}` (0xF9 0x08) and `{PKMN}` (0x53 0x54) are used across all screens.
  - All gender symbols are completely removed across Battle, Hand, Deck (PC), and Summary screens.

### 4.2. Bag Species Icons & Card Number Labels (`src/item_menu.c`, `src/item_menu_icons.c`)
- Bag defaults to `POCKET_TCG_POKEMON` on opening.
- When viewing `POCKET_TCG_POKEMON`, `AddBagItemIconSprite` dynamically allocates a 32x32 sprite using `GetMonIconTiles(species)` and `gMonIconPaletteTable`, displaying real Pokémon icons instead of generic item balls.
- In Bag pockets (`POKEMON`, `ITEMS`, `SUPPORTERS`), item names dynamically include their Card ID (`{Name} {NO}{cardId}`) for instant identification.

### 4.3. PC Deck Storage System (`src/pokemon_storage_system.c`)
- Removed `MOVE ITEMS` option. Menu options are: `DEFAULT DECKS`, `CUSTOM DECKS`, `CURRENT DECK`, `SEE YA!`.
- Bottom buttons lock strictly to `CLOSE BOX` (no switching to Party).
- Box 0 dynamically synchronizes to the active 20-card deck with custom wallpaper and titles.
- Trainer cards render their authentic 24x24 item icons in the storage preview window with isolated palette tags to avoid mon icon palette corruption.
- Displays `/SUPPORTER` (not `/SUPPORT`) and the set-local number (`{NO}B01`, `{NO}A01`, ...) for all cards.
- `summaryMaxPos` is constrained to `DECK_SIZE - 1` (19) preventing Summary screen crashes beyond deck bounds.
- Closing the box with `CLOSE BOX` or `B` validates the current custom deck; an invalid deck shows `Need 20 owned cards & Basic!` and keeps the PC open.

### 4.4. Summary Screen Overhaul (`src/pokemon_summary_screen.c`)
- Trainer cards are restricted to Page 1 only (`PSS_PAGE_INFO`).
- **Page 1 (`PSS_PAGE_INFO`)**: Displays OT, the set-local card number (`{NO}B01`), Ability / Pokémon Power info, and the same two-line memo description as the Bag view.
- **Portrait header**: Shows `{CardName}/Basic {PKMN}`, `{CardName}/Stage 1 {PKMN}` or `{CardName}/Stage 2 {PKMN}` for Pokémon cards; Trainer cards show `ITEM`/`SUPPORTER`.
- **Move type icons**: The icon for each attack uses that card's own Energy cost (dominant non-colorless cost), so the same attack name can display a different type on different cards.
- **Page 2 (`PSS_PAGE_SKILLS`)**: Displays `HP`, `MOVE 1` (damage), `MOVE 2` (damage), `RETRT` (retreat cost), `WEAK` (weakness type), `PRIZE` (prize value), `CARD ID`, and `BAG OWN` (count owned in Bag).

---

## 5. Battle Interface & Positioning (`src/battle_interface.c`, `src/battle_anim_mons.c`)

- **Singles Battler Positioning**: Pokémon sprites sit at single-battle coordinates `{72, 80}` (player) and `{176, 40}` (opponent) even though double-battle healthboxes are rendered.
- **Double-Battle-Style Healthboxes**:
  - Top healthboxes: Active Pokémon (Player battler 0, Opponent battler 1).
  - Bottom healthboxes: Bench Pokémon (Player bench battler 2 at `{171, 101}`, Opponent bench battler 3 at `{32, 44}`).
- **Card ID ({NO}123) in Place of Level**: `UpdateLvlInHealthbox` formats `CHAR_EXTRA_SYMBOL` + `CHAR_NO` (`№`) followed by the Card ID (`№123`) instead of RPG Level. Gender symbols are completely omitted.
- **Bench Pokémon Display**: `UpdateTcgBenchHealthboxes()` shows a Pokémon icon above each bench slot and the remaining HP inside the healthbox. `START` toggles the bench text to `HP/MaxHP`; the icon uses the same mon icon as the hand/deck views.
- **Wild Battle Bottom Shortcuts**: In wild battles, the bottom healthbox displays `[L] BAG` and `[R] RUN`. Handled at top priority in player input controller.
- **Battle Intro Sequence (`src/battle_main.c`)**:
  - Automatically announces 5 cards drawn: `"{Player} and {Opponent} drew 5 cards!"` (or `"{Player} drew 5 cards!"`).
  - Announces coin flip for 1st turn: `"Coin flip: HEADS! {Player} takes the 1st turn!"` / `"Coin flip: TAILS! {Opponent} takes the 1st turn!"`.
  - The player chooses the opening Active from the hand during the intro, after the opponent's send-out animation; the battle screen is then rebuilt safely before the player's send-out.
- **Hand View (`src/party_menu.c`)**:
  - Displays `{NO}{cardId}` where Level was, and `"ITEM"` or `"SUPPORTER"` where HP was.
  - Selecting an invalid card (Stage 1/2 without pre-evolution, item before active) provides clear error messages and returns gracefully without crashing.

---

## 6. Interactive PLAY Field Selection & Action Sub-Menu (`src/battle_controller_player.c`)

When the player selects `PLAY` from the main battle action menu (`PLAY`, `DECK`, `HAND`, `END TURN`):
1. **Field Selection (`InitFieldSelection`, `Task_HandleFieldSelection`)**:
   - D-Pad Left/Right: Toggles between Player Side (`B_SIDE_PLAYER`) and Opponent Side (`B_SIDE_OPPONENT`).
   - D-Pad Up/Down: Cycles between Active mon (slot 0) and alive Bench mons (slots 1..3).
   - Blinking: If slot 0 is targeted, the Active battler sprite blinks every 16 frames. If bench slots 1..3 are targeted, the bench Pokémon's text in the bottom healthbox blinks.
   - B Button: Cancels targeting, restores visibility, and returns to main action menu.
   - A Button: Confirms selection and opens the action sub-menu for that Pokémon.
2. **Pokémon Action Sub-Menu (`InitPokemonActionSubMenu`, `Task_HandlePokemonActionSubMenu`)**:
   - **Opponent Pokémon**: Prompts `"Foe PKMN in play."` with options `SUMMARY` and `DONE`.
   - **Player Pokémon**: Prompts `"Do what with this PKMN?"`:
     - **Active Pokémon (Slot 0)**: `FIGHT`, `ENERGY`, `SUMMARY`, `DONE`.
     - **Bench Pokémon (Slots 1..3)**: `-----`, `ENERGY`, `SUMMARY`, `DONE`.
   - **Action Behaviors**:
     - `FIGHT`: Emits `B_ACTION_USE_MOVE` to choose an attack or retreat. (Blocked on Turn 1 for the first player).
     - `ENERGY`: If energy was already attached this turn, plays `SE_FAILURE` and prints `"Energy was already attached this turn!"`. Otherwise, calls `AttachTurnEnergyToSlot`, plays `SE_M_STAT_INCREASE`, bounces the target, and prints `"Attached {Energy} Energy to {Mon}!"` in `B_WIN_MSG`.
     - `SUMMARY`: Smoothly fades to the Summary Screen for that specific Pokémon using `CB2_SetUpReshowBattleScreenAfterMenu2`.
     - `DONE`: Returns to main action menu.
3. **Safety Fallback**: If the player directly selects `FIGHT` or `END TURN` without manually attaching energy, the turn energy is automatically attached to the Active Pokémon (slot 0), preventing accidental energy loss.

### 6.4. Trainer Card Activation Sequence (`src/battle_controller_player.c`, `src/battle_controller_opponent.c`)

Trainer cards are no longer resolved inside the party menu. Selecting one from `HAND` closes the menu and starts a visible battle-screen sequence:

1. The card is removed from the hand into `gTcgBattleState.pendingTrainerCard`.
2. `CompleteWhenUsedHand()` starts either target selection or activation.
3. Target selection uses the battlefield for every card with more than one legal Pokémon: Potion / Super Potion / Full Heal (own Active or Bench), Switch / Scoop Up / Super Scoop Up / Mr. Fuji (own Bench), Gust of Wind (opponent Bench), Devolution Spray (own evolved Pokémon), and Pokémon Breeder (own Basic Pokémon). The Active sprite or the bench-healthbox name blinks, D-Pad cycles valid targets, A confirms, B cancels and returns the card to the hand.
4. Activation shows `"{PLAYER} played {CARD}!"` in `B_WIN_MSG`, then plays the card's animation from `src/data/tcg_trainer_anims.h` (one unique `B_ANIM_*` per Trainer card), executes `ExecuteTrainerCardEffect(cardId, battler, targetSlot)`, and shows the result in `B_WIN_MSG`.
5. The action menu is only rebuilt after the result message is acknowledged. The card is resolved immediately; the hand is not reopened.

The opponent uses `ExecuteOpponentTrainerCardEffect()` plus `Task_OpponentTrainerCard()` for all 48 Trainer cards. It selects legal targets automatically (best heal target, highest-HP Bench Pokémon for Switch/Gust, lowest-HP Bench Pokémon for Scoop Up/Mr. Fuji), shows the same activation/result messages and animations, consumes the card from `opponentHand`, and then continues its turn (it may play another Item before attacking).

Energy feedback is separate from the action menu:
- `Task_TcgTurnStartMessage()` shows `"Generated a {Type} Energy!"` and `"Foe attached {Type} Energy to {Mon}!"` in `B_WIN_MSG` before the `What will {PLAYER} do?` menu is drawn.
- Manual attachment shows `"Attached {Type} Energy to {Mon}!"` in `B_WIN_MSG`, not in the prompt window.

---

## 7. Battle Literals & Messages

All player-visible battle strings live in **`include/tcg_battle_text.h`**. Controllers must use the `TCG_TEXT_*` macros instead of inline `COMPOUND_STRING` literals. This is the single review point for wording, line lengths and GBC reference parity.

Canonical string IDs kept in `include/constants/battle_string_ids.h` and defined in `src/battle_message.c` via the header macros:
- `STRINGID_TCG_DREW_CARDS_TRAINER`: `"{B_PLAYER_NAME} and {B_TRAINER1_NAME}\ndrew 5 cards!\p"`
- `STRINGID_TCG_DREW_CARDS_WILD`: `"{B_PLAYER_NAME} drew 5 cards!\p"`
- `STRINGID_TCG_FIRST_TURN_PLAYER`: `"Coin flip: HEADS!\n{B_PLAYER_NAME} takes the 1st turn!\p"`
- `STRINGID_TCG_FIRST_TURN_OPPONENT`: `"Coin flip: TAILS!\n{B_TRAINER1_NAME} takes the 1st turn!\p"`
- `STRINGID_TCG_FIRST_TURN_WILD`: `"Coin flip: TAILS!\nThe wild {B_OPPONENT_MON1_NAME}\ntakes the 1st turn!\p"`
- `STRINGID_TCG_CHOOSE_INITIAL`: `"Choose a Basic {PKMN}\nto place in the Arena.\p"`
- `STRINGID_TCG_FOUND_HELD_ITEM`: `"Also obtained a {STR_VAR_1}!\p"`

Coin flips, Energy attachment feedback, trainer activation/results and already-attached warnings are rendered directly on the battle windows (`BattlePutTextOnWindow`), because damage resolution cannot safely call `PrepareStringBattle`.

At the start of each player turn the system messages are shown separately from the action menu:
- `"Generated a {Type} Energy!"` / `"Foe attached {Type} Energy to {Mon}!"` in `B_WIN_MSG`.
- The action prompt is only `"What will {Player} do?"`; it never shares its window with Energy text.

### 7.1. Message routing and GBC reference text

| Message class | Source | Window |
|:--|:--|:--|
| Intro "drew 5 cards", coin flip, opening Active prompt | `STRINGID_TCG_*` in `battle_message.c` via `PrepareStringBattle` | `B_WIN_MSG` |
| Turn Energy / Energy attachment / trainer activation / result | `Task_TcgTurnStartMessage`, `Task_TcgTrainerActivate`, `Task_OpponentTrainerCard` | `B_WIN_MSG` |
| Root menu, PLAY prompt, action sub-menu | `PlayerHandleChooseAction`, `InitFieldSelection`, `InitPokemonActionSubMenu` | `B_WIN_ACTION_PROMPT` / `B_WIN_ACTION_MENU` |
| Coin/damage feedback inside damage calc | `ApplyModifiersAfterDmgRoll` | `B_WIN_ACTION_PROMPT` |

All strings are defined in `include/tcg_battle_text.h`. The reference decompilation text is in `poketcg/src/text/text1.asm` and `poketcg2-en/src/text/` (not committed). Key strings reviewed there:
- `UsedText` (`"Used <RAMTEXT>."`) -> represented by `"{PLAYER} played {CARD}!"`.
- `MayOnlyAttachOneEnergyCardText` -> represented by `"Energy was already attached this turn!"`.
- `AttachedEnergyToPokemonText` -> `"Attached {Type} Energy to {Mon}!"`.
- `RetreatedToTheBenchText` -> `"{Mon} retreated to the Bench!"`.
- `PlacedOnTheBenchText` -> `"A {PKMN} was placed on the Bench!"`.
- `ChooseBasicPkmnToPlaceInArenaText` -> `"Choose a Basic {PKMN} to place in the Arena."`.
- `DrewNPrizesText` -> not displayed yet; prize totals are tracked silently.
- `ChooseEnergyCardToDiscardText` -> not displayed yet; energy removal picks the first valid energy.
- `DamageToSelfDueToConfusionText` -> replaced by the TCG Pocket 50% fail/no-recoil rule.

---

## 8. Hand Management & Scroll Indicators (`src/party_menu.c`)

- In battle `HAND` view, up to 10 cards can be held.
- When holding > 6 cards, `AddScrollIndicatorArrowPairParameterized` renders animated red up/down scroll arrows at `{230, 8}` (top) and `{230, 148}` (bottom).
- D-Pad navigation seamlessly scrolls through the hand when navigating UP past slot 0 or DOWN past the last visible slot.
- Exiting the party menu cleanly frees the arrow task via `RemoveScrollIndicatorArrowPair`.

---

## 9. Decks & Trainer Map

- **Deduplication Threshold**: Decks sharing $\ge 15/20$ cards were deduplicated.
- **Coverage**: 431 TCG GB2 non-Energy cards plus 32 species surrogates = **463 cards**. The 247 base deck entries (32 default aliases + **215 thematic decks**) still cover the 431 GB2 cards with **0 unused cards**. The 10 TCG GB2 Energy cards are intentionally omitted because TCG Pocket has no Energy cards.
- **Unique Trainer Decks**: `gTrainerVariantDecks[624]` gives every FireRed trainer a **unique** 20-card deck. `tools/generate_trainer_variant_decks.py` builds a **2340-deck candidate pool** (12 Trainer-slot variations of every monotype/dual-type base deck) and solves a **maximum-weight bipartite matching** (min-cost flow) between the 624 trainers and those candidates. A base theme can be selected by **at most 8 trainers**; after that, its remaining variants lose priority/capacity, so the matching cannot fill the roster with 12 near-identical variants of one base. The first 468 trainers are restricted to monotype decks; the final 156 may use a dual-type deck. Result: 624 unique decks, 100% unique signatures, 98 themes used, 605 monotype (97.0%) and 19 dual-type.
- **Post-game Species**: `tools/tcg_species_fallback.py` maps every Johto/Hoenn species used by FRLG trainers to a Kanto donor. `tools/generate_species_surrogates.py` appends permanent cards with the post-game species/name/icon and the donor's HP/type/attacks (IDs 432..463, `encounterWeight = 0`). Trainer party replacement therefore always creates a card of the exact same species. Matched trainer decks also swap Kanto cards for these surrogates when the evolution line remains valid.
- **Formal Validation (`tools/validate_all_decks.py`)**:
  - Exactly 20 cards per deck.
  - At least 1 real Basic Pokémon.
  - Maximum 2 copies per card and per Pokémon species.
  - 0 evolution orphans (all Stage 1 and Stage 2 cards have their pre-evolutions).
  - Validation Result: **[PASS] All 871 decks validated with 0 errors** (247 base + 624 unique trainer variants).
- **Data Audit (`tools/audit_tcg_data.py`)**: **PASS**. Checks 463 cards, 394 distinct attack move IDs, 0 move IDs shared by different names/effects, Surrogate donor consistency, every trainer party species covered, 624 unique decks and a bijective trainer map.

---

## 10. Developer Guidelines

- **Compilation**: Use `make firered -j12` from an **elevated** command prompt in this environment. MSYS2 `preproc.exe`/`scaninc.exe` need `SeCreateGlobalPrivilege`; a non-elevated shell fails with `NtCreateDirectoryObject(...): 0xC0000022`. The successful build produces `pokefirered.gba` (32 MB).
- **Data regeneration order**: `python tools/generate_tcg_data.py` (this also appends the 32 species surrogate cards), then `python tools/update_moves_and_items.py`, then `python tools/generate_trainer_variant_decks.py`. The last step writes the 624 matched trainer decks and the bijective trainer map.
- **Data validation**: after regeneration run `python tools/validate_all_decks.py` and `python tools/audit_tcg_data.py`; both must print PASS.
- **100% English Code & Data**: All C code, identifiers, comments, descriptions, and reports must be in English.
- **Preserve Clean Struct Boundaries**: Do not introduce custom enums or bloated arrays into global save blocks.
- **All Maintenance Tools in `tools/`**: Keep extraction, generation, and validation scripts inside `tools/`.

---

## 11. Runtime Stability Notes

- **Battle State Location**: `gTcgBattleState` and the saved overworld party live in EWRAM. They must never be moved back to IWRAM: the IWRAM stack gap is only ~3.7 KiB and the extra battle state caused stack corruption/resets.
- **Summary Screen Buffer**: `sSummaryScreenData` is a static EWRAM buffer. Its four BG tilemap buffers alone are 8 KiB; allocating it from the heap caused `out of memory` when opened from the PC or Bag.
- **Turn Model**: One engine round is one side's turn. `gTcgBattleState.currentTurnSide` is flipped at the end of each round; the inactive controller immediately returns `B_ACTION_NOTHING_FAINTED`. `BeginTcgTurn` performs the draw and Energy Zone generation once per side turn. `GenerateTurnEnergy` suppresses Energy only for the side that takes the first turn; the player going second has a normal first turn with Energy and can attack.
- **Initial Active**: The player starts with an empty field. `BATTLE_INTRO_STATE_PRINT_PLAYER_SEND_OUT_TEXT` waits for every battler controller to finish the opponent's send-out animation, prints `STRINGID_TCG_CHOOSE_INITIAL` ("Choose a Basic {PKMN}..."), and only then opens the opening hand in the party menu. The chosen Basic is copied to `gBattleMons` in `BATTLE_INTRO_STATE_WAIT_FOR_INITIAL_MON`. Do not open the party menu from `DoBattleIntro` earlier than that.
- **Direct Faints**: Trainer cards and Pokémon Powers can deal damage outside a move script. After any such effect call `TcgHandleDirectFaints()`; it awards prizes (0 for Clefairy Doll), discards the card, promotes the first living Bench Pokémon, and sets the battle outcome when no Bench remains. Do not leave a 0-HP Active behind the action menu.
- **Starter Mapping**: FireRed `PLAYER_STARTER_NUM`/`VAR_STARTER_MON` is 0 = Bulbasaur, 1 = Squirtle, 2 = Charmander. `GiveStarterDeck()` must follow that mapping.
- **Opponent Deck**: The opponent's 20-card deck is Fisher–Yates shuffled and guaranteed to contain a real Basic in the opening five, exactly like the player's deck.
- **Battle Bag Safety**: TCG pockets store card IDs, not item IDs. `OpenContextMenu()` must never call `GetItemBattleUsage()` for `POCKET_TCG_POKEMON`, `POCKET_TCG_ITEMS` or `POCKET_TCG_SUPPORTERS`; in battle those pockets only offer SUMMARY/CANCEL.
- **Battle Graphics Lifetime**: `CloseMainBattleScreen()` frees windows but keeps `gBattleAnimBgTileBuffer`/`gBattleAnimBgTilemapBuffer` allocated while the hand, Summary or PC replaces the battle screen. `FreeBattleResources()` releases them once when the battle ends. Re-allocating the 8 KiB tile buffer from a fragmented heap was the PC "out of memory" crash.
- **Wild Bag Shortcut**: `L` in a wild battle sets `gBagPosition.pocket = POCKET_POKE_BALLS`; `CB2_BagMenuFromBattle()` must pass that explicit pocket and `GoToBagMenu()` must not reset it to the Pokémon pocket.
- **Confusion**: TCG Pocket confusion is a 50% attack failure with **no recoil**. `CancelerConfused()` must not call `BattleScript_MoveUsedIsConfused` (that script performs vanilla self-damage and ends with `return`).
- **Energy Sentinel**: `lastGeneratedEnergyType[]` is initialised to `NUM_ENERGY_TYPES`; zero would look like a valid Grass Energy on Turn 1.
- **Prize Target**: Trainer battles use `playerPrizeTarget = N` and `opponentPrizeTarget = max(3, N)`. Fainted Actives are replaced only from the existing Bench; never play a Basic from hand during promotion.
- **Bag Buffers**: `MAX_POCKET_ITEMS` in `src/item_menu.c` must include `BAG_TCG_POKEMON_COUNT`, `BAG_TCG_ITEMS_COUNT` and `BAG_TCG_SUPPORTERS_COUNT`; otherwise the list buffers overflow into the heap.
- **PC Healthboxes**: Bench healthbox IDs 2/3 are `MAX_SPRITES` until `CreateTcgBenchHealthboxPair` succeeds. Always bounds-check them before use.
- **Hand Icon Palettes**: The hand contains both Pokémon and Trainer cards. `LoadTcgHandIconPalettes()` loads mon-icon palettes only for actual Pokémon cards; Trainer cards use their item-icon palettes. `FreePartyPointers()` frees the per-slot `TAG_PARTY_ITEM_ICON` tiles/palettes and `FreeMonIconPalettes()`; `ResetTcgBenchIcons()` also frees the battle mon-icon palettes. Do not load all six mon-icon palettes for a hand full of Trainer cards: that exhausted OBJ palette slots, made item icons flicker and could reset the game.
- **Deck Summary HP/Status**: `BoxPokemon` has no current HP or status. `CopyMonToSummaryStruct()` must force TCG deck cards to `cardInfo->maxHp` and status 0; otherwise the Summary shows full HP from the override but still renders the fainted status icon.
- **Heap**: `HEAP_SIZE` is kept at the vanilla `0x1C500`; the TCG data that caused the previous OOM is now static or freed before the allocation.

---

## 12. Consolidated Requirements, Verification & Known Gaps

The old prompt/error/report `.txt` files in `tools/` were consolidated into this document and removed so the repository has one source of truth. The generation scripts in `tools/` remain.

### 12.1. Rules that must stay true

- One engine round is one side's turn. The active side draws 1, generates Energy from its deck's type pool (except the first player's first turn), and may attach that Energy to any Pokémon in play once.
- The first player's first turn has 0 Energy and cannot attack. The second player's first turn can attack.
- Hand limit 10; empty deck does not lose. Confusion is a 50% attack failure with no recoil. Poison 10, Burn 20 + 50% cure, Sleep 50% wake, Paralysis one turn. Bench has no Weakness and cannot hold Special Conditions.
- A fainted Active is replaced only from the existing Bench; if the Bench is empty the side loses. Trainer battles use `playerPrizeTarget = N`, `opponentPrizeTarget = max(3, N)`.
- Evolution only from hand, one stage at a time, not on either player's first turn, and not on the turn the Basic was placed. Evolving and retreating cure Special Conditions.
- Deck validation: exactly 20 cards, at least 1 real Basic (fossils do not count), max 2 copies per card and per species, no evolution orphans. All 871 decks (247 base + 624 trainer variants) pass `tools/validate_all_decks.py`.
- Every species in a trainer's vanilla party has a TCG card with the exact same species. Trainer Actives/Bench are created from that card, so their attacks/HP are the card's, not the vanilla RPG moveset.

### 12.2. Static verification performed

- `make firered -j12` (elevated): **EXIT 0**, `pokefirered.gba` generated (33,554,432 bytes).
- `arm-none-eabi-gcc -fsyntax-only` on all modified `.c` files: no errors.
- `git diff --check`: clean.
- `tools/validate_all_decks.py`: **PASS**, 871 decks (247 base + 624 trainer variants), 0 size/basic/copy/orphan/mapping errors. The validator requires an actual Stage 1 card for each Stage 2, excludes card ID 0, and rejects card ID/name false positives for Basics.
- `tools/generate_tcg_data.py` + `tools/update_moves_and_items.py`: 431 GB2 non-Energy cards + 32 species surrogates = 463 cards; **394 distinct attack move IDs**; 0 move IDs shared by different attack names or effects; canonical move type from the most common non-colorless Energy cost; 0 rarity-based shiny cards.
- `tools/generate_trainer_variant_decks.py`: 2340 candidate decks, maximum-weight bipartite matching with a **max 8 trainers per base theme**, 624 unique trainer decks; all 624 signatures differ; the first 468 trainers are 100% monotype; overall 605 monotype (97.0%) and 19 dual across 98 base themes; `gTrainerToDeckMap` is a bijection. `tools/validate_all_decks.py` validates the full 871-deck set.
- `tools/audit_tcg_data.py`: **PASS** for cards, moves, surrogate donor consistency, trainer-party species coverage, deck uniqueness and map bijection.
- 463 card descriptions: two lines (`Set Name`, `Rarity`), no line longer than 18 characters.
- 48 Trainer cards: 48 distinct `equivItemId` values, 0 `ITEM_NONE`.
- 48 Trainer cards: 48 unique `B_ANIM_*` values in `src/data/tcg_trainer_anims.h` (0 duplicates).
- 48 Trainer cards: all have both a player dispatcher case and an opponent dispatcher case; target-requiring cards are listed in `Tcg_TrainerNeedsTarget()`.
- 27 Pokémon Power IDs have explicit active implementations (Energy Trans, Solar Power, Sneak Attack, Pollen Stench, Heal, Poison Mist, Gather Fire, Energy Burn, Firegiver, Rain Dance, Rebirth, Prehistoric Dream, Fossil Guidance, Quickfreeze, Magnet, Peal of Thunder, Matter Exchange, Damage Swap, Strange Behavior, Reel In, Curse, Long-Distance Hypnosis, Trickery, Helping Hand, Evolutionary Light, Special Delivery, Summon Minions).
- Passive damage powers wired into `ApplyModifiersAfterDmgRoll`: Green Shield, Dark Wave, Frenzy, Kabuto Armor, Dampening Shield, Invisible Wall, Neutralizing Shield, Darkness Veil, Transparency, Poison Fluid.
- Passive rule powers wired into play/retreat/bench damage: Hay Fever (blocks foe Trainer Items), Sticky Goo (foe retreat +2), Prehistoric Power (blocks foe evolution), Retreat Aid (own retreat -1), Guard (foe cannot retreat), Go Underground (bench card ignores attack damage), Healing Wind (heals 20 from each own Pokémon when played).
- Field slots keep an evolution stack (`fieldCardStack`/`fieldCardDepth`). Devolution Spray restores the actual under-card instead of fabricating one, and faints discard the whole stack.
- Direct-damage trainer/power effects call `TcgHandleDirectFaints()` so a 0-HP Active cannot leave the action menu stuck; prizes, Bench promotion and battle outcome are resolved immediately.
- Opponent decks are shuffled and guaranteed a Basic; FireRed starter mapping is 0 = Bulbasaur, 1 = Squirtle, 2 = Charmander.
- Pokedex ownership is derived from card quantities in the Bag, not from `FLAG_GET_CAUGHT`.
- `isRareShiny` is no longer assigned by rarity; all card entries are `FALSE`. Prize points therefore stay at 1 unless a future explicit EX/Shiny flag is added.
- Retreat uses a dedicated `MOVE_RETREAT` alias to `MOVE_U_TURN`, so Teleport remains unique to cards that actually use Teleport.
- Wild Pokémon receive enough Energy on their first attachable turn to use their cheapest attack; trainers still receive one Energy per turn.
- Summary type icons: the card-type icon uses the card's `energyType` (Trainer cards show `TYPE_MYSTERY`), while each attack icon uses that attack's dominant non-colorless Energy cost, not the species type.

### 12.3. Honest known gaps

These are the parts that are structurally present but not yet guaranteed to be a faithful 1:1 copy of every GBC card:

1. Individual move effects are still synthesized from the GB2 attack text for some of the 431 cards. Every distinct `(attack name, effect)` pair now has its own move ID (394 total), so no move ID is shared by different effects, but a few scripts may add vanilla behavior the TCG card does not have.
2. Pokémon Powers: all 60 power IDs now have an implementation. Active powers: 27 explicit cases plus `Fossilize` and `Play Tricks`; passive damage: 10; passive rule: `Hay Fever`, `Sticky Goo`, `Prehistoric Power`, `Retreat Aid`, `Guard`, `Go Underground`, `Healing Wind`; `Sinkhole` is a post-switch coin-flip effect and `Puppet Master` lets a player Clefairy Doll use the in-play Hypno's attacks/energy. Remaining fidelity gaps: the opponent AI does not use Puppet Master, and a few power targets are chosen automatically instead of by the player.
3. Trainer cards: all 48 have player and opponent dispatcher cases. Remaining approximations are Pokédex (top-5 reorder is simplified to a draw), Master Ball (top-7 look is simplified to a Pokémon search), Pokémon Trader (search instead of swapping a Pokémon from hand), Challenge (draw 2 instead of the optional Bench fill), and Computer Error's simultaneous draw animation.
4. The opponent AI uses every Trainer card with automatic target selection, but does not yet activate Pokémon Powers, retreat strategically, or choose Bench placement with a long-term plan. Its opening hand is not rewritten to the trainer's vanilla species, although its Active/Bench party is.
5. Each Trainer card has a unique `B_ANIM_*` entry in `src/data/tcg_trainer_anims.h`, but the animations are existing generic battle animations chosen for visual fit, not bespoke animations authored for each card.
6. PC/DECK rendering can still exhaust GBA OBJ palettes in a 20-card deck with many distinct Trainer icons, and trainer icons can share Unown tile slots after cross-box moves. The current code mitigates this by palette reuse and position-derived species, but a full per-card tile/palette allocator is still needed.
7. Closing the PC (CLOSE BOX or B) now blocks when the current custom deck is invalid, and `SET CURRENT` validates the selected box. A non-current edited box is still saved if it is invalid, but it cannot become current without passing validation.
8. Default deck selection requires owning the cards, but the starter deck still grants its 20 cards on first acquisition to keep a new save playable. This is a deliberate deviation from the "empty gifted deck" wording.
9. Some battle move names exceed the narrow right-column move-name windows; the text is drawn but may clip. A fitting/short-name pass is still needed.
10. The 431 GB2 non-Energy cards plus 32 species surrogates are generated from TCG GB2 donor data. A per-card `set` field and set-aware PC/deck provenance UI are still missing. The 10 Energy cards are intentionally omitted (TCG Pocket has no Energy cards).
11. The move-to-vanilla assignment gives every distinct `(attack name, effect)` pair a distinct move ID (394 total, 0 effect collisions) and a canonical type from its dominant non-colorless cost. Subjective animation/name fit still needs a manual pass; type-aware pool selection is automated, not hand-curated.
12. Item/Supporter-to-vanilla-item icon/animation assignment still needs a subjective audit. The 48 assignments are unique and icon-safe, but not every icon is the perfect thematic match.
13. Trainer-to-deck assignment is a real maximum-weight bipartite matching over 2340 candidate decks, but each trainer only contributes its top-24 scored candidates to the flow graph for performance; a dense 624×2340 assignment could theoretically find a slightly better global optimum.
14. Bag and PC list rendering are not paginated/lazy-loaded. Storage capacities are unchanged; pagination would reduce UI buffers but does not remove the need for enough save slots for the full collection.
15. Passive Pokémon Powers are shown in grey in the move list and reject manual activation with `This Power is passive.` All 60 power IDs now have an implementation; Puppet Master is player-side only and some powers auto-select a target instead of opening a target menu.
16. The starter deck is the deliberate exception that grants its Pokémon cards; other gifted/default decks are ownership-gated.

