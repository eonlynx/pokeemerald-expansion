# TCG Pocket Compliance Audit

Scope: squashed TCG implementation commit on top of `fef84146e1`, including the 624 trainer decks, post-game species surrogates and data audit.
Reference: `raw_instrucciones.txt`, `docs/tcg.md`, `poketcg/src/text/`, `poketcg2-en/src/text/`.

## Priority order

P0 (crash / softlock / corrupted state):
- Battle start, initial Active choice, turn order, Energy Zone, direct-damage faints.
- Battle Bag must never execute a TCG card ID as a vanilla item.
- PC / hand / summary must not read or write out of bounds.

P1 (core TCG Pocket rules and card flow):
- Trainer cards: target selection, visible activation, immediate resolution, return to `What will PLAYER do?`.
- Attack/retreat costs, Weakness (+20 Active only), Bench status immunity, prizes, no deck-out loss.
- Deck validation (20 cards, 1 real Basic, max 2 per card/species, evolution integrity).

P2 (content completeness and polish):
- Passive Pokémon Powers, evolution under-card stack, per-card animation authoring.
- PC palette/tile allocator, move-name fitting, custom-deck revalidation.
- Full move-effect fidelity for all 431 GB2 cards plus 32 post-game species surrogates.

## Raw instructions checklist

| Area | Status | Notes |
|:--|:--|:--|
| FireRed build, GEN 3 defaults | Done | `GEN_LATEST` is `GEN_3`; Gen 4-9 species config is still enabled but unused by TCG data. |
| Battle menu PLAY/DECK/HAND/END TURN | Done | Card menu strings in `gText_BattleMenu`; controller handles all four actions. |
| PLAY field selection own/foe, blinking | Done | Active sprite / bench healthbox blink; guard checks added. |
| FIGHT / ENERGY / SUMMARY / DONE | Done | Pokémon Power in slot 1, Retreat in last slot. |
| COST/ display | Done | `COST/1G+2C` format; no Type/PP. |
| Trainer target selection | Done | Potion, Super Potion, Full Heal, Switch, Scoop Up, Super Scoop Up, Mr. Fuji, Gust of Wind, Devolution Spray, Pokémon Breeder. |
| Immediate trainer resolution | Done | Card closes hand, shows field message + unique animation, resolves, returns to action menu (does not reopen HAND). |
| Icons 1:1 | Done | 48 Trainer cards use 48 distinct `equivItemId` icons, all from free `POCKET_TCG_ITEMS`/`POCKET_TCG_SUPPORTERS`; no active FireRed Poké Ball, Key Item or legacy item icon is reused. |
| Animation policy | Exception | Only the safe general-animation subset is used. Trainer animations are grouped by category (heal/stat/item/restore/switch/knock/protect/hit); weather/form animations are intentionally banned for battle-state safety. This exception is documented in `docs/tcg.md`. |
| Battle literals centralised | Done | `include/tcg_battle_text.h`; intro strings in `battle_message.c` use the same macros. |
| First player no Energy/attack | Done | `GenerateTurnEnergy` and both controllers check `firstTurnFirstPlayer`; second player has a normal first turn. |
| Weakness +20 Active only | Done | `ApplyModifiersAfterDmgRoll`; passive shields added. |
| Bench no Weakness/status | Done | Damage/status paths only apply to Active. |
| Prizes min 3 for player loss | Done | Player prize target = opponent party count; opponent target = max(3, N). Clefairy Doll gives 0. |
| Retreat 1/turn, cost on confirmed switch | Done | Cost moved to `HandleAction_Switch`, so cancelling does not consume it. |
| HAND view all cards + scroll | Done | 6 visible cards, scroll offset/arrows, card names no longer truncated by nickname. |
| Bag 8 pockets, card names/descriptions | Done | TCG pockets, unique icons, 2-line `Set Name` + rarity descriptions, `{NO}`/`{PKMN}`. Summary shows the stage line. Card numbers are set-local (`{NO}B01`, `{NO}A01`, ...). |
| Battle Bag must not use cards as items | Done | TCG pockets only expose SUMMARY/CANCEL in battle. |
| PC DECK view 5x4, 20 cards | Done | Current/default/custom decks, summary, no Party option. |
| Default deck ownership | Partial | Default decks are validated against bag quantity; starter deck grants its cards to keep a new save playable. |
| Pokedex checks card ownership | Done | `PlayerOwnsSpeciesCard()` is consulted by list building. |
| Trainer-to-deck mapping | Done | `tools/generate_trainer_variant_decks.py`; 2340 candidate decks, maximum-weight bipartite matching, max 8 trainers per base theme, 624 unique decks, bijective map. |
| Trainer deck rigged to vanilla team | Partial | Opponent Active/Bench is created from a card of the exact vanilla species (including post-game surrogates); the opening hand is a shuffled thematic deck, not rewritten to the party. |
| Wild card selection / rarity | Done | `GetRandomCardIdFromSpecies()` uses `encounterWeight`. Held item is preserved through conversion. |
| 20-card decks, max 2 copies, evolutions | Done | `tools/validate_all_decks.py` PASS; Stage 2 now requires a real Stage 1. |
| All English code/data | Done | No new Spanish strings. |
| Unused deck cards | Done | `tools/unused_deck_cards.txt` reports 0 unused cards. |

## Verification run in this audit

- `python tools/validate_all_decks.py` -> PASS, 871 decks (247 base + 624 unique trainer variants), 463 cards, 0 errors.
- `python tools/audit_tcg_data.py` -> PASS: 463 cards, 394 distinct attack move IDs, 0 move IDs shared by different names/effects, surrogate donor consistency, every trainer party species covered, 624 unique decks and bijective map.
- `make firered -j12` (elevated) -> **EXIT 0**; `pokefirered.gba` generated (33,554,432 bytes). The non-elevated MSYS2 error was `NtCreateDirectoryObject(...): 0xC0000022`.
- `arm-none-eabi-gcc -fsyntax-only` on battle/TCG/UI `.c` files -> no errors.
- Icon mapping: 48 Trainer entries, 48 unique item icons. Animation mapping uses the documented safe-category exception (8 safe animation families; no weather/form animations).
- Card descriptions: 2 lines (`Set Name`, `Rarity`), 0 lines longer than 18 characters.
- Card numbers: set-local `setCode` + `setNumber`; e.g. Bulbasaur is `B01` in Beginning Pokémon and `A01` in Team Rocket's Ambition. All set number ranges are contiguous.
- 624 unique trainer decks; 0 duplicate deck signatures; first 468 trainers 100% monotype; 605/624 (97.0%) monotype, 19 dual; 98 base themes used, max 8 trainers per theme; no deck with more than two types.
- 431 GB2 non-Energy cards + 32 species surrogates regenerated; 0 `Base Set` strings.
- Bench healthboxes show mon icons + remaining HP; START toggles `HP/MaxHP`.
- Passive Powers are grey in the move list and reject manual activation. All 60 power IDs have an implementation: Go Underground, Healing Wind, Sinkhole, Fossilize, Play Tricks and Puppet Master were the last additions.
- 394 distinct attack move IDs; 0 move IDs shared by different effects; canonical move type matches dominant non-colorless cost.
- `isRareShiny` is FALSE on every card (no rarity-based shiny/2-prize).
- Retreat uses U-turn animation; Teleport remains unique to the card that uses it.
- Wild opening Energy fills the cheapest attack cost once; card-type icons use `energyType`, attack icons use the attack's own cost.

## Remaining known gaps

See `docs/tcg.md` section 12.3 for the maintained list. The highest-value remaining work is:

1. Play-test the generated ROM on hardware/emulator. The compile itself now passes with `make firered -j12` elevated.
2. Add a per-card set field and set-aware PC/deck provenance UI. The 431 GB2 cards, 32 surrogates and 215 thematic decks are regenerated; Energy cards remain intentionally omitted.
3. Hand-curate animation/name fit for the 394 TCG attacks. Move-effect collisions are gone and types are canonical, but automated pool selection is not a substitute for a full manual pass.
4. Trainer icons were re-audited for uniqueness and representativeness in Phase 9; animation reuse is the documented safe-category exception, not an unrecorded shortcut.
5. Paginate/lazy-load Bag and PC lists; this reduces UI buffers but storage capacity still needs a separate decision.
6. PC trainer-icon tile/palette allocation for decks with many distinct Trainer cards.
7. Move-name fitting in the narrow battle move windows.
8. Pokémon Powers are all implemented, but Puppet Master is currently player-side only and a few powers choose targets automatically instead of asking the player.
