# TCG Pocket Compliance Audit

Scope: current working tree on top of commit `5d85f66dbf` plus the follow-up fixes.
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
- Full move-effect fidelity for all 431 cards.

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
| Animations 1:1 | Done | 48 unique `B_ANIM_*` entries in `src/data/tcg_trainer_anims.h`. |
| Battle literals centralised | Done | `include/tcg_battle_text.h`; intro strings in `battle_message.c` use the same macros. |
| First player no Energy/attack | Done | `GenerateTurnEnergy` and both controllers check `firstTurnFirstPlayer`; second player has a normal first turn. |
| Weakness +20 Active only | Done | `ApplyModifiersAfterDmgRoll`; passive shields added. |
| Bench no Weakness/status | Done | Damage/status paths only apply to Active. |
| Prizes min 3 for player loss | Done | Player prize target = opponent party count; opponent target = max(3, N). Clefairy Doll gives 0. |
| Retreat 1/turn, cost on confirmed switch | Done | Cost moved to `HandleAction_Switch`, so cancelling does not consume it. |
| HAND view all cards + scroll | Done | 6 visible cards, scroll offset/arrows, card names no longer truncated by nickname. |
| Bag 8 pockets, card names/descriptions | Done | TCG pockets, unique icons, 3-line descriptions, `{NO}`/`{PKMN}`. |
| Battle Bag must not use cards as items | Done | TCG pockets only expose SUMMARY/CANCEL in battle. |
| PC DECK view 5x4, 20 cards | Done | Current/default/custom decks, summary, no Party option. |
| Default deck ownership | Partial | Default decks are validated against bag quantity; starter deck grants its cards to keep a new save playable. |
| Pokedex checks card ownership | Done | `PlayerOwnsSpeciesCard()` is consulted by list building. |
| Trainer-to-deck mapping | Done | `tools/generate_trainer_deck_map.py`; species hits 151 -> 1142, zero-hit trainers 560 -> 21. |
| Trainer deck rigged to vanilla team | Partial | Opponent Active/Bench uses vanilla party species; opening hand is shuffled thematic deck, not rewritten. |
| Wild card selection / rarity | Done | `GetRandomCardIdFromSpecies()` uses `encounterWeight`. Held item is preserved through conversion. |
| 20-card decks, max 2 copies, evolutions | Done | `tools/validate_all_decks.py` PASS; Stage 2 now requires a real Stage 1. |
| All English code/data | Done | No new Spanish strings. |
| Unused deck cards | Done | `tools/unused_deck_cards.txt` reports 0 unused cards. |

## Verification run in this audit

- `python tools/validate_all_decks.py` -> PASS, 246 decks, 0 errors.
- `arm-none-eabi-gcc -fsyntax-only` on battle/TCG `.c` files -> no errors (data/incbin-heavy files can only be fully checked by the normal preproc build).
- Animation mapping: 48 entries, 48 unique animations.
- Card descriptions: 0 lines longer than 18 characters.
- Trainer species affinity: 1142 total species hits, 21 zero-hit trainers (down from 151 / 560).

## Remaining known gaps

See `docs/tcg.md` section 12.3 for the maintained list. The highest-value remaining work is:

1. Compile and play-test on hardware/emulator (no build was run in this audit).
2. PC trainer-icon tile/palette allocation for decks with many distinct Trainer cards.
3. Revalidate custom decks when the editor closes and when the current deck is edited.
4. Move-name fitting in the narrow battle move windows.
5. Remaining passive Pokémon Powers and exact move-effect scripts.
