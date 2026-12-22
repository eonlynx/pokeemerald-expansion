# TCG Icons and Animations Audit

This is the Phase 9C case-by-case audit. It is generated from the current card, item and rules tables; the prose records the design choices and the animation cleanup contract.

## 1. Item unification

The active FireRed pockets are `POCKET_POKE_BALLS`, `POCKET_KEY_ITEMS`, `POCKET_ITEMS_LEG` (`POCKET_ITEMS`), `POCKET_BERRIES` and `POCKET_TM_HM`. Poké Balls, Key Items and TMs/HMs are forbidden as Trainer-card icons. Normal items and legacy Items are allowed when they are the best thematic fit.

`AddBagItem()` converts any non-Poké Ball, non-Key Item, non-TM/HM item with a card `equivItemId` into the corresponding card. Therefore a shop/script/item pickup of that item yields the TCG card. The following normal items are newly unified in this phase:

| Normal item | Converted card |
|:--|:--|
| Black Belt | Challenge! |
| Awakening | Sleep! |
| Rare Candy | Pokémon Breeder |
| Dark Memory | The Boss's Way |
| Relic Vase | Nightly Garbage Run |

The existing 50-item TCG atlas (48 Trainers plus Clefairy Doll/Mysterious Fossil) was already outside the active FireRed pockets. `tools/audit_tcg_data.py` rejects Poké Ball, Key Item and TM/HM icons and checks 1:1 uniqueness.

## 2. Trainer card icons and animations

| Card | Icon | Icon pocket | Animation | Why | Restoration |
|:--|:--|:--|:--|:--|:--|
| Super Potion | ITEM_SUPER_POTION | POCKET_TCG_ITEMS | B_ANIM_SIMPLE_HEAL | Healing item art | BG/textbox, battler gfx and bench refresh after animation |
| Imakuni? | ITEM_FOCUS_BAND | POCKET_TCG_SUPPORTERS | B_ANIM_MON_SCARED | Confusion/shudder art | BG/textbox, battler gfx and bench refresh after animation |
| Energy Removal | ITEM_REPEL | POCKET_TCG_ITEMS | B_ANIM_LEECH_SEED_DRAIN | Removal/repel art | BG/textbox, battler gfx and bench refresh after animation |
| Professor Oak | ITEM_CLEANSE_TAG | POCKET_TCG_SUPPORTERS | B_ANIM_RAINBOW | Draw/support art | BG/textbox, battler gfx and bench refresh after animation |
| Fossil Excavation | ITEM_CLAW_FOSSIL | POCKET_TCG_ITEMS | B_ANIM_ROCK_THROW | Effect-appropriate thematic icon | BG/textbox, battler gfx and bench refresh after animation |
| Potion | ITEM_POTION | POCKET_TCG_ITEMS | B_ANIM_WISH_HEAL | Healing item art | BG/textbox, battler gfx and bench refresh after animation |
| Gambler | ITEM_LUCKY_EGG | POCKET_TCG_SUPPORTERS | B_ANIM_RAINBOW | Effect-appropriate thematic icon | BG/textbox, battler gfx and bench refresh after animation |
| Revive | ITEM_REVIVE | POCKET_TCG_ITEMS | B_ANIM_AQUA_RING_HEAL | Growth/recovery art | BG/textbox, battler gfx and bench refresh after animation |
| Max Revive | ITEM_MAX_REVIVE | POCKET_TCG_ITEMS | B_ANIM_HELD_ITEM_BERRY | Growth/recovery art | BG/textbox, battler gfx and bench refresh after animation |
| Super Scoop Up | ITEM_AIR_BALLOON | POCKET_TCG_ITEMS | B_ANIM_SMOKEBALL_ESCAPE | Effect-appropriate thematic icon | BG/textbox, battler gfx and bench refresh after animation |
| Devolution Spray | ITEM_EVERSTONE | POCKET_TCG_ITEMS | B_ANIM_FORM_CHANGE | Effect-appropriate thematic icon | BG/textbox, battler gfx and bench refresh after animation |
| Item Finder | ITEM_SCOPE_LENS | POCKET_TCG_ITEMS | B_ANIM_ITEM_STEAL | Scan/find art | BG/textbox, battler gfx and bench refresh after animation |
| Challenge! | ITEM_BLACK_BELT | POCKET_ITEMS_LEG | B_ANIM_MEGA_EVOLUTION | Effect-appropriate thematic icon | BG/textbox, battler gfx and bench refresh after animation |
| Super Energy Rem. | ITEM_SUPER_REPEL | POCKET_TCG_ITEMS | B_ANIM_ITEM_KNOCKOFF | Effect-appropriate thematic icon | BG/textbox, battler gfx and bench refresh after animation |
| Moon Stone | ITEM_MOON_STONE | POCKET_TCG_ITEMS | B_ANIM_TOTEM_FLARE | Effect-appropriate thematic icon | BG/textbox, battler gfx and bench refresh after animation |
| Defender | ITEM_X_DEFENSE | POCKET_TCG_ITEMS | B_ANIM_PROTECTED_ITSELF | Effect-appropriate thematic icon | BG/textbox, battler gfx and bench refresh after animation |
| Gust of Wind | ITEM_EJECT_BUTTON | POCKET_TCG_ITEMS | B_ANIM_TAILWIND | Movement/switch art | BG/textbox, battler gfx and bench refresh after animation |
| Full Heal | ITEM_FULL_HEAL | POCKET_TCG_ITEMS | B_ANIM_INGRAIN_HEAL | Effect-appropriate thematic icon | BG/textbox, battler gfx and bench refresh after animation |
| Imposter Revenge | ITEM_SMOKE_BALL | POCKET_TCG_SUPPORTERS | B_ANIM_ILLUSION_OFF | Character/disguise token | BG/textbox, battler gfx and bench refresh after animation |
| Imposter Prof Oak | ITEM_ODD_INCENSE | POCKET_TCG_SUPPORTERS | B_ANIM_FORM_CHANGE_INSTANT | Character/disguise token | BG/textbox, battler gfx and bench refresh after animation |
| Sleep! | ITEM_AWAKENING | POCKET_ITEMS_LEG | B_ANIM_FOG_CONTINUES | Effect-appropriate thematic icon | BG/textbox, battler gfx and bench refresh after animation |
| Computer Error | ITEM_RED_CARD | POCKET_TCG_SUPPORTERS | B_ANIM_ZMOVE_ACTIVATE | Data/computer art | BG/textbox, battler gfx and bench refresh after animation |
| Computer Search | ITEM_UPGRADE | POCKET_TCG_ITEMS | B_ANIM_ITEM_STEAL | Data/computer search art | BG/textbox, battler gfx and bench refresh after animation |
| Digger | ITEM_SOFT_SAND | POCKET_TCG_ITEMS | B_ANIM_BEAK_BLAST_SETUP | Effect-appropriate thematic icon | BG/textbox, battler gfx and bench refresh after animation |
| Mr. Fuji | ITEM_SACRED_ASH | POCKET_TCG_SUPPORTERS | B_ANIM_SAFARI_REACTION | Effect-appropriate thematic icon | BG/textbox, battler gfx and bench refresh after animation |
| PlusPower | ITEM_X_ATTACK | POCKET_TCG_ITEMS | B_ANIM_STATS_CHANGE | Attack boost stat-up art | BG/textbox, battler gfx and bench refresh after animation |
| Switch | ITEM_ESCAPE_ROPE | POCKET_TCG_ITEMS | B_ANIM_SLIDE_OFFSCREEN | Movement/switch art | BG/textbox, battler gfx and bench refresh after animation |
| Scoop Up | ITEM_EJECT_PACK | POCKET_TCG_ITEMS | B_ANIM_MON_SCARED | Effect-appropriate thematic icon | BG/textbox, battler gfx and bench refresh after animation |
| Pokémon Trader | ITEM_LINKING_CORD | POCKET_TCG_SUPPORTERS | B_ANIM_HANGED_ON | Effect-appropriate thematic icon | BG/textbox, battler gfx and bench refresh after animation |
| Pokémon Retransfer | ITEM_METAL_COAT | POCKET_TCG_ITEMS | B_ANIM_RESTORE_BG | Effect-appropriate thematic icon | BG/textbox, battler gfx and bench refresh after animation |
| Pokédex | ITEM_DEEP_SEA_TOOTH | POCKET_TCG_ITEMS | B_ANIM_GHOST_GET_OUT | Effect-appropriate thematic icon | BG/textbox, battler gfx and bench refresh after animation |
| Pokémon Center | ITEM_FULL_RESTORE | POCKET_TCG_ITEMS | B_ANIM_POKEBLOCK_THROW | Effect-appropriate thematic icon | BG/textbox, battler gfx and bench refresh after animation |
| Pokémon Breeder | ITEM_RARE_CANDY | POCKET_ITEMS_LEG | B_ANIM_PRIMAL_REVERSION | Growth/recovery art | BG/textbox, battler gfx and bench refresh after animation |
| Pokémon Flute | ITEM_BLUE_FLUTE | POCKET_TCG_ITEMS | B_ANIM_AQUA_RING_HEAL | Revive/placement art | BG/textbox, battler gfx and bench refresh after animation |
| The Boss's Way | ITEM_DARK_MEMORY | POCKET_ITEMS_LEG | B_ANIM_SWAMP | Effect-appropriate thematic icon | BG/textbox, battler gfx and bench refresh after animation |
| Goop Gas Attack | ITEM_TOXIC_ORB | POCKET_TCG_ITEMS | B_ANIM_SEA_OF_FIRE | Effect-appropriate thematic icon | BG/textbox, battler gfx and bench refresh after animation |
| Bill | ITEM_EXP_SHARE | POCKET_TCG_SUPPORTERS | B_ANIM_HELD_ITEM_EFFECT | Draw/support art | BG/textbox, battler gfx and bench refresh after animation |
| Bill's Teleporter | ITEM_AMULET_COIN | POCKET_TCG_SUPPORTERS | B_ANIM_TURN_TRAP | Draw/support art | BG/textbox, battler gfx and bench refresh after animation |
| Bill's PC | ITEM_DUBIOUS_DISC | POCKET_TCG_ITEMS | B_ANIM_HELD_ITEM_EFFECT | Draw/support art | BG/textbox, battler gfx and bench refresh after animation |
| Master Receiver | ITEM_DEEP_SEA_SCALE | POCKET_TCG_ITEMS | B_ANIM_MON_HIT | Search/receiver art | BG/textbox, battler gfx and bench refresh after animation |
| Lass | ITEM_DESTINY_KNOT | POCKET_TCG_SUPPORTERS | B_ANIM_TRICK_ROOM | Effect-appropriate thematic icon | BG/textbox, battler gfx and bench refresh after animation |
| Maintenance | ITEM_LEFTOVERS | POCKET_TCG_ITEMS | B_ANIM_WONDER_ROOM | Effect-appropriate thematic icon | BG/textbox, battler gfx and bench refresh after animation |
| Poké Receiver | ITEM_LIGHT_BALL | POCKET_TCG_ITEMS | B_ANIM_ITEM_STEAL | Search/receiver art | BG/textbox, battler gfx and bench refresh after animation |
| Nightly Garbage Run | ITEM_RELIC_VASE | POCKET_ITEMS_LEG | B_ANIM_SALT_CURE_DAMAGE | Effect-appropriate thematic icon | BG/textbox, battler gfx and bench refresh after animation |
| Recycle | ITEM_ETHER | POCKET_TCG_ITEMS | B_ANIM_SYRUP_BOMB_SPEED_DROP | Effect-appropriate thematic icon | BG/textbox, battler gfx and bench refresh after animation |
| Rocket Sneak Atk | ITEM_BLACK_GLASSES | POCKET_TCG_SUPPORTERS | B_ANIM_GULP_MISSILE | Effect-appropriate thematic icon | BG/textbox, battler gfx and bench refresh after animation |
| Team Rocket! | ITEM_RAZOR_CLAW | POCKET_TCG_SUPPORTERS | B_ANIM_FOG_CONTINUES | Draw/support art | BG/textbox, battler gfx and bench refresh after animation |
| The Rocket's Trap | ITEM_IRON_BALL | POCKET_TCG_ITEMS | B_ANIM_ULTRA_BURST | Effect-appropriate thematic icon | BG/textbox, battler gfx and bench refresh after animation |

All 48 Trainer rules map to a defined general animation id; related draw/search/support effects may share one, while `B_ANIM_STATS_CHANGE` is reserved for PlusPower. The post-animation path resets BG0 scroll, reloads the textbox/background, reloads battler graphics and healthboxes, and refreshes `TcgBenchUi`.

## 3. Pokémon Power animations

| ID | Power | Card | Animation | Trigger |
|:--|:--|:--|:--|:--|
| 1 | Vine Pull | Dark Ivysaur | B_ANIM_SLIDE_OFFSCREEN | Passive |
| 2 | Solar Power | Venusaur | B_ANIM_SIMPLE_HEAL | Manual |
| 3 | Energy Trans | Venusaur, Venusaur | B_ANIM_AQUA_RING_HEAL | Manual |
| 4 | Green Shield | Metapod, Pineco | B_ANIM_PROTECTED_ITSELF | Passive |
| 5 | Poison Fluid | Kakuna | B_ANIM_LEECH_SEED_DRAIN | Passive |
| 6 | Sneak Attack | Dark Golbat | B_ANIM_MON_HIT | On play + manual |
| 7 | Pollen Stench | Dark Gloom | B_ANIM_FOG_CONTINUES | Manual |
| 8 | Heal | Vileplume, Bellossom | B_ANIM_WISH_HEAL | Manual |
| 9 | Hay Fever | Dark Vileplume | B_ANIM_MAGIC_ROOM | Passive |
| 10 | Shift | Venomoth | B_ANIM_FORM_CHANGE | Passive |
| 11 | Toxic Gas | Muk | B_ANIM_SEA_OF_FIRE | Passive |
| 12 | Sticky Goo | Dark Muk | B_ANIM_SYRUP_BOMB_SPEED_DROP | Passive |
| 13 | Poison Mist | Weezing | B_ANIM_SALT_CURE_DAMAGE | Manual |
| 14 | Gather Fire | Charmander | B_ANIM_TOTEM_FLARE | Manual |
| 15 | Energy Burn | Charizard, Charizard | B_ANIM_MEGA_EVOLUTION | Manual |
| 16 | Firegiver | Moltres | B_ANIM_POKEBLOCK_THROW | On play + manual |
| 17 | Rain Dance | Blastoise, Blastoise | B_ANIM_RAIN_CONTINUES | Manual |
| 18 | Cowardice | Tentacool, Qwilfish | B_ANIM_SMOKEBALL_ESCAPE | Manual |
| 19 | Rebirth | Dark Starmie | B_ANIM_HELD_ITEM_BERRY | On play + manual |
| 20 | Final Beam | Dark Gyarados | B_ANIM_ULTRA_BURST | Passive |
| 21 | Clairvoyance | Omanyte | B_ANIM_SILPH_SCOPED | Passive |
| 22 | Prehistoric Dream | Omanyte | B_ANIM_PRIMAL_REVERSION | Manual |
| 23 | Fossil Guidance | Omanyte | B_ANIM_ROCK_THROW | Manual |
| 24 | Aurora Veil | Articuno | B_ANIM_AFFECTION_HANGED_ON | Passive |
| 25 | Quickfreeze | Articuno | B_ANIM_SNOW_CONTINUES | On play + manual |
| 26 | Magnet | Magnemite | B_ANIM_ITEM_STEAL | Manual |
| 27 | Peal of Thunder | Zapdos | B_ANIM_ZMOVE_ACTIVATE | On play + manual |
| 28 | Go Underground | Dugtrio | B_ANIM_SUBSTITUTE_APPEAR | Passive |
| 29 | Sinkhole | Dark Dugtrio | B_ANIM_TURN_TRAP | Passive |
| 30 | Peek | Mankey, Mankey | B_ANIM_GHOST_GET_OUT | Passive |
| 31 | Frenzy | Dark Primeape | B_ANIM_STATS_CHANGE | Passive |
| 32 | Strikes Back | Machamp | B_ANIM_SHELL_TRAP_SETUP | Passive |
| 33 | Kabuto Armor | Kabuto | B_ANIM_HANGED_ON | Passive |
| 34 | Fossilize | Kabuto | B_ANIM_FORM_CHANGE_INSTANT | Manual |
| 35 | Prehistoric Power | Aerodactyl | B_ANIM_STRONG_WINDS | Passive |
| 36 | Matter Exchange | Dark Kadabra | B_ANIM_ITEM_KNOCKOFF | Manual |
| 37 | Damage Swap | Alakazam | B_ANIM_INGRAIN_HEAL | Manual |
| 38 | Strange Behavior | Slowbro | B_ANIM_SWAP_TO_SUBSTITUTE | Manual |
| 39 | Reel In | Dark Slowbro | B_ANIM_SNATCH_MOVE | On play + manual |
| 40 | Transparency | Haunter, Misdreavus | B_ANIM_ILLUSION_OFF | Passive |
| 41 | Curse | Gengar | B_ANIM_SALT_CURE_DAMAGE | Manual |
| 42 | Power of Darkness | Gengar | B_ANIM_ULTRA_BURST | On play |
| 43 | Play Tricks | Dark Gengar | B_ANIM_SYRUP_BOMB_SPEED_DROP | Manual |
| 44 | Long-Distance Hypnosis | Drowzee, Girafarig | B_ANIM_FOG_CONTINUES | Manual |
| 45 | Puppet Master | Hypno | B_ANIM_FORM_CHANGE_DISGUISE | Passive |
| 46 | Dampening Shield | Mr. Mime | B_ANIM_PROTECTED_ITSELF | Passive |
| 47 | Invisible Wall | Mr. Mime | B_ANIM_HANGED_ON | Passive |
| 48 | Dark Wave | Team GR's Mewtwo | B_ANIM_SEA_OF_FIRE | Passive |
| 49 | Neutralizing Shield | Mew | B_ANIM_PROTECTED_ITSELF | Passive |
| 50 | Trickery | Rattata | B_ANIM_HELD_ITEM_EFFECT | Manual |
| 51 | Darkness Veil | Dark Clefable | B_ANIM_PROTECTED_ITSELF | Passive |
| 52 | Helping Hand | Wigglytuff | B_ANIM_INGRAIN_HEAL | Manual |
| 53 | Retreat Aid | Dodrio | B_ANIM_TAILWIND | Passive |
| 54 | Thick Skinned | Snorlax, Ursaring | B_ANIM_PROTECTED_ITSELF | Passive |
| 55 | Guard | Snorlax | B_ANIM_PROTECTED_ITSELF | Passive |
| 56 | Evolutionary Light | Dark Dragonair | B_ANIM_FOCUS_PUNCH_SETUP | Manual |
| 57 | Healing Wind | Dragonite | B_ANIM_HELD_ITEM_BERRY | On play |
| 58 | Special Delivery | Dragonite | B_ANIM_ITEM_KNOCKOFF | Manual |
| 59 | Step In | Dragonite | B_ANIM_SLIDE_OFFSCREEN | Manual |
| 60 | Summon Minions | Dark Dragonite | B_ANIM_SUBSTITUTE_APPEAR | On play + manual |

The 60 power ids use distinct general-animation ids. Manual player/AI activation plays the animation through a battle task; on-play powers are fired by the card placement path and use the same field-refresh cleanup when their effect resolves.

## 4. Move animation review

All 394 attack move ids are card-owned `moves_info.h` entries. The TCG effect is authoritative; vanilla weather/room names such as `MOVE_SUNNY_DAY`, `MOVE_RAIN_DANCE`, `MOVE_TRICK_ROOM`, `MOVE_WONDER_ROOM`, `MOVE_MAGIC_ROOM`, `MOVE_TELEPORT`, `MOVE_FLY`, `MOVE_DIG` and `MOVE_DIVE` are reused only as animation ids, while their effects are TCG effects. The data audit verifies that no move id is shared by different card attack names/effects.

| Reviewed family | Result |
|:--|:--|
| Damage families | 394 moves checked; flat printed damage + TCG modifiers |
| Coin/status families | Description-driven coin flip vs guaranteed effect |
| Bench/switch/energy families | TCG effects and stack/field sync verified |
| Recoil/selfdestruct | Printed damage to both Active Pokémon; normal faint resolver |
| Powers | Side-aware effects and field refresh; no standalone stale animation state |

