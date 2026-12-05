# TCG Music Replacement Plan

Status: research and documentation only. No source, audio, MIDI or ROM files were changed in this phase.

## 1. Scope and method

This document inventories every FireRed BGM entry used by the `pokefirered` build and proposes one Pokémon TCG track for each `MUS_*` constant. The mapping is strictly one FireRed song ID to one TCG track. A single TCG track may be reused by several FireRed IDs, but no FireRed ID has a context-dependent or conditional target.

The audit covers both local TCG decompilations:

- **TCG1** (`poketcg`): 31 song slots, 26 musical tracks plus a silence entry and four unused slots.
- **TCG2** (`poketcg2-en`): 60 song slots, 49 distinct musical compositions after collapsing duplicate aliases, plus a silence entry, an empty stub, two unused slots and seven alias slots.

The FireRed side was read from `include/constants/songs.h`, `sound/song_table.inc` and all tracked code, map and script references. References in the debug menu and character map were excluded from usage counting because they enumerate constants rather than play music. Sound effects (`SE_*`) are out of scope.

## 2. Counts

| Item | Count |
|:--|--:|
| FireRed BGM table entries (including `MUS_DUMMY`) | 210 |
| FireRed non-dummy BGM entries | 209 |
| FireRed BGM entries referenced by the build | **193** |
| FireRed table-only / unreferenced BGM entries | 16 |
| FireRed sound effects in scope | 0 |
| TCG1 distinct musical tracks | 26 |
| TCG2 distinct musical tracks | 49 |
| Shared TCG1/TCG2 compositions (exact or near-exact data) | 24 |
| TCG1-only compositions | 2 |
| TCG2-only compositions | 25 |
| Deduplicated TCG musical tracks (TCG1 + TCG2) | **51** |
| TCG tracks used by this 1:1 plan | 48 |
| TCG tracks left as alternates | 3 |

The 51 deduplicated tracks include the two short TCG2 stingers (`Boop`, `Sting`) and the two independently composed title and credits themes. It excludes silence and the empty `Stub12`. If silence is counted as a track, the catalogue has 52 entries; the mapping uses `MUSIC_STOP` only conceptually and does not assign it to a FireRed song.

## 3. Deduplication rules

Tracks were compared by parsed channel command streams, not by filename alone. Labels and branch addresses were normalised, channel order was allowed to differ, and channel sequences were matched with a similarity ratio. A second pass reduced the streams to note-and-timing skeletons: tie-split notes were merged, channel order was ignored, and mix-only commands such as volume, panning, cutoff and vibrato were removed. This separates "same composition with a later mix" from "different composition with a similar name".

The note-skeleton audit gives the following TCG1-to-TCG2 verdicts. A score of 1.000 means identical note/timing content after tie normalisation; 0.978 means the same jingle with added envelope/loop commands; scores below 0.10 mean a different composition.

| TCG1 constant | TCG2 counterpart | Note-skeleton score | Verdict |
|:--|:--|:--|:--|
| MUSIC_TITLE_SCREEN | TCG2 MUSIC_TITLE_SCREEN | 0.0646 | Different composition |
| MUSIC_DUEL_THEME_1 | MUSIC_DUEL_THEME_CLUB_MEMBER | 0.9980 | Shared |
| MUSIC_DUEL_THEME_2 | MUSIC_DUEL_THEME_CLUB_MASTER | 1.0000 | Shared |
| MUSIC_DUEL_THEME_3 | MUSIC_DUEL_THEME_GRAND_MASTER | 1.0000 | Shared |
| MUSIC_PAUSE_MENU | MUSIC_PAUSE_MENU | 1.0000 | Shared |
| MUSIC_PC_MAIN_MENU | MUSIC_PC_MAIN_MENU | 1.0000 | Shared |
| MUSIC_DECK_MACHINE | MUSIC_DECK_MACHINE | 1.0000 | Shared |
| MUSIC_CARD_POP | MUSIC_CARD_POP | 1.0000 | Shared |
| MUSIC_OVERWORLD | MUSIC_OVERWORLD | 1.0000 | Shared |
| MUSIC_POKEMON_DOME | MUSIC_POKEMON_DOME | 1.0000 | Shared |
| MUSIC_CHALLENGE_HALL | MUSIC_CHALLENGE_HALL | 1.0000 | Shared |
| MUSIC_CLUB_1 | MUSIC_CLUB_1 | 1.0000 | Shared |
| MUSIC_CLUB_2 | MUSIC_CLUB_2 | 1.0000 | Shared |
| MUSIC_CLUB_3 | MUSIC_CLUB_3 | 1.0000 | Shared |
| MUSIC_RONALD | MUSIC_RONALD | 1.0000 | Shared |
| MUSIC_IMAKUNI | MUSIC_IMAKUNI_BLACK | 1.0000 | Shared |
| MUSIC_HALL_OF_HONOR | MUSIC_HALL_OF_HONOR | 1.0000 | Shared |
| MUSIC_CREDITS | TCG2 MUSIC_CREDITS | 0.0732 | Different composition |
| MUSIC_MATCH_START_1 | MUSIC_MATCH_START_MEMBER | 0.9778 | Shared, same jingle |
| MUSIC_MATCH_START_2 | MUSIC_MATCH_START_CLUB_MASTER | 1.0000 | Shared |
| MUSIC_MATCH_START_3 | MUSIC_MATCH_START_GRAND_MASTER | 1.0000 | Shared |
| MUSIC_MATCH_VICTORY | MUSIC_MATCH_VICTORY | 1.0000 | Shared |
| MUSIC_MATCH_LOSS | MUSIC_MATCH_LOSS | 1.0000 | Shared |
| MUSIC_MATCH_DRAW | MUSIC_MATCH_DRAW | 1.0000 | Shared |
| MUSIC_BOOSTER_PACK | MUSIC_BOOSTER_PACK | 1.0000 | Shared |
| MUSIC_MEDAL | MUSIC_MEDAL | 1.0000 | Shared |

- **24 shared compositions** are counted once. The TCG2 copies are treated as the canonical source because they are the later revision; the TCG1 constants remain valid aliases.
- For scale, the TCG1 Title Screen has 348 note/timing events while the TCG2 Title Screen has 1,189; the TCG1 Credits has 1,516 while the TCG2 Credits has 3,342. The length and note content differ, not just the labels.
- **TCG2 Title Screen** and **TCG2 Credits** use the same names as TCG1 but are independently recomposed or greatly extended. The note-skeleton scores are 0.0646 and 0.0732, so they are counted as TCG2-only, not as duplicates. The TCG1 versions are counted as TCG1-only.
- **TCG2 alias groups** collapse to one composition each: `BOOP_13`, `BOOP_1B`, `BOOP_22`, `BOOP_26` and `BOOP_27` all point to `Music_Boop`; `STING_37`, `STING_38`, `STING_39` and `STING_3B` all point to `Music_Sting`.
- **`MUSIC_STUB_12`** has four channels that immediately execute `music_end`; it is an empty stub, not a musical track.
- **`MUSIC_UNUSED_2E`** and **`MUSIC_UNUSED_31`** have no header data and are excluded.

## 4. Deduplicated TCG catalogue

Canonical names below use the TCG2 constant when the composition is shared. TCG1 aliases are listed in the source column.

| ID | Canonical constant | Source | Original context | Dedupe note |
|:--|:--|:--|:--|:--|
| S01 | MUSIC_TITLE_SCREEN | TCG2 | Title and intro | TCG2-only recomposition |
| S02 | MUSIC_DUEL_THEME_CLUB_MEMBER | TCG1 `MUSIC_DUEL_THEME_1` / TCG2 | Club member duel | Shared, note skeleton 0.998 |
| S03 | MUSIC_DUEL_THEME_CLUB_MASTER | TCG1 `MUSIC_DUEL_THEME_2` / TCG2 | Club master duel | Shared, 1.000 |
| S04 | MUSIC_DUEL_THEME_GRAND_MASTER | TCG1 `MUSIC_DUEL_THEME_3` / TCG2 | Grand master duel | Shared, 1.000 |
| S05 | MUSIC_PAUSE_MENU | TCG1 / TCG2 | Pause menu | Shared, 1.000 |
| S06 | MUSIC_PC_MAIN_MENU | TCG1 / TCG2 | PC main menu | Shared, 1.000 |
| S07 | MUSIC_DECK_MACHINE | TCG1 / TCG2 | Deck machine | Shared, 1.000 |
| S08 | MUSIC_CARD_POP | TCG1 / TCG2 | Card pop / pack opening | Shared, 1.000 |
| S09 | MUSIC_OVERWORLD | TCG1 / TCG2 | Overworld map | Shared, note skeleton 1.000 |
| S10 | MUSIC_POKEMON_DOME | TCG1 / TCG2 | Pokemon Dome | Shared, note skeleton 1.000 |
| S11 | MUSIC_CHALLENGE_HALL | TCG1 / TCG2 | Challenge Hall | Shared, note skeleton 1.000 |
| S12 | MUSIC_CLUB_1 | TCG1 / TCG2 | Lightning/Grass Club | Shared, 1.000 |
| S13 | MUSIC_CLUB_2 | TCG1 / TCG2 | Rock/Water/Psychic Club | Shared, 1.000 |
| S14 | MUSIC_CLUB_3 | TCG1 / TCG2 | Fighting/Fire/Science Club | Shared, 1.000 |
| S15 | MUSIC_RONALD | TCG1 / TCG2 | Rival Ronald | Shared, 1.000 |
| S16 | MUSIC_IMAKUNI_BLACK | TCG1 `MUSIC_IMAKUNI` / TCG2 | Imakuni (Black) | Shared, 1.000 |
| S17 | MUSIC_HALL_OF_HONOR | TCG1 / TCG2 | Hall of Honor | Shared, 1.000 |
| S18 | MUSIC_CREDITS | TCG2 | Credits | TCG2-only recomposition |
| S19 | MUSIC_MATCH_START_MEMBER | TCG1 `MUSIC_MATCH_START_1` / TCG2 | Member duel start | Shared, note skeleton 0.978 |
| S20 | MUSIC_MATCH_START_CLUB_MASTER | TCG1 `MUSIC_MATCH_START_2` / TCG2 | Club master duel start | Shared, 1.000 |
| S21 | MUSIC_MATCH_START_GRAND_MASTER | TCG1 `MUSIC_MATCH_START_3` / TCG2 | Grand master duel start | Shared, 1.000 |
| S22 | MUSIC_MATCH_VICTORY | TCG1 / TCG2 | Duel victory | Shared, 1.000 |
| S23 | MUSIC_MATCH_LOSS | TCG1 / TCG2 | Duel loss | Shared, note skeleton 1.000 |
| S24 | MUSIC_MATCH_DRAW | TCG1 / TCG2 | Duel draw | Shared, 1.000 |
| S25 | MUSIC_BOOSTER_PACK | TCG1 / TCG2 | Booster pack | Shared, 1.000 |
| S26 | MUSIC_MEDAL | TCG1 / TCG2 | Medal earned | Shared, note skeleton 1.000 |
| T27 | MUSIC_HERE_COMES_GR | TCG2 | GR introduction | TCG2-only |
| T28 | MUSIC_GR_OVERWORLD | TCG2 | GR overworld | TCG2-only |
| T29 | MUSIC_FORT_1 | TCG2 | Grass Fort | TCG2-only |
| T30 | MUSIC_FORT_2 | TCG2 | Rock/Lightning Fort | TCG2-only |
| T31 | MUSIC_FORT_3 | TCG2 | Water/Fire Fort | TCG2-only |
| T32 | MUSIC_FORT_4 | TCG2 | Fighting/Psychic Fort | TCG2-only |
| T33 | MUSIC_GR_CASTLE | TCG2 | GR Castle | TCG2-only |
| T34 | MUSIC_GR_CHALLENGE_CUP | TCG2 | GR Challenge Cup | TCG2-only |
| T35 | MUSIC_GAME_CENTER | TCG2 | Game Center | TCG2-only |
| T36 | MUSIC_GR_BLIMP | TCG2 | GR Blimp | TCG2-only |
| T37 | MUSIC_DUEL_THEME_GR_MEMBER | TCG2 | GR member duel | TCG2-only |
| T38 | MUSIC_DUEL_THEME_GR_LEADER | TCG2 | GR leader duel | TCG2-only |
| T39 | MUSIC_DUEL_THEME_GR_KING | TCG2 | GR king duel | TCG2-only |
| T40 | MUSIC_ISHIHARA | TCG2 | Ishihara / collector | TCG2-only |
| T41 | MUSIC_IMAKUNI_RED | TCG2 | Imakuni Red | TCG2-only |
| T42 | MUSIC_MATCH_START_GR_LEADER | TCG2 | GR leader duel start | TCG2-only |
| T43 | MUSIC_MATCH_START_GR_EXECS | TCG2 | GR executive duel start | TCG2-only |
| T44 | MUSIC_GAME_CENTER_POWER_ON | TCG2 | Game Center power-on | TCG2-only |
| T45 | MUSIC_FANFARE_1 | TCG2 | Short fanfare 1 | TCG2-only |
| T46 | MUSIC_FANFARE_2 | TCG2 | Short fanfare 2 | TCG2-only |
| T47 | MUSIC_GRAND_MASTER_CUP_CHAMPION | TCG2 | Grand Master Cup victory | TCG2-only |
| T48 | MUSIC_BOOP | TCG2 | UI blip | TCG2-only; 5 aliases |
| T49 | MUSIC_STING | TCG2 | Dramatic sting | TCG2-only; 4 aliases |
| X1 | MUSIC_TITLE_SCREEN (TCG1) | TCG1 | Title screen | TCG1-only recomposition |
| X2 | MUSIC_CREDITS (TCG1) | TCG1 | Credits | TCG1-only recomposition |

`MUSIC_STOP`, `MUSIC_STUB_12`, `MUSIC_UNUSED_2E` and `MUSIC_UNUSED_31` are not musical tracks and are excluded from the 51-track catalogue.

## 5. Master 1:1 mapping (193 used FireRed tracks)

The tables below cover every FireRed BGM constant that is referenced by the build. The target is the canonical TCG track; shared TCG1 aliases are equivalent and may be used instead.

### 5.1 Title, menus and UI (19 tracks)

| ID | FireRed constant | TCG target | Justification |
|:--|:--|:--|:--|
| 383 | `MUS_BIRCH_LAB` | `PCMainMenu` | PC and menu loop for labs, link rooms and new-game UI. |
| 392 | `MUS_ROULETTE` | `GameCenterPowerOn` | Game Center power-on for slots and roulette machines. |
| 404 | `MUS_POKE_MART` | `DeckMachine` | Deck-machine loop for shop and deck-selection screens. |
| 410 | `MUS_HELP` | `PauseMenu` | Neutral pause/menu loop. |
| 413 | `MUS_TITLE` | `TitleScreen` | Direct title-screen replacement; TCG2 has the fullest title theme. |
| 414 | `MUS_INTRO` | `TitleScreen` | Direct title-screen replacement; TCG2 has the fullest title theme. |
| 460 | `MUS_REGISTER_MATCH_CALL` | `Boop` | Boop for tiny UI confirmations. |
| 513 | `MUS_RG_OAK_LAB` | `PCMainMenu` | PC and menu loop for labs, link rooms and new-game UI. |
| 528 | `MUS_RG_RIVAL_EXIT` | `Boop` | Boop for tiny UI confirmations. |
| 532 | `MUS_RG_PHOTO` | `CardPop` | Card-pop jingle for photo and card-acquisition screens. |
| 533 | `MUS_RG_GAME_FREAK` | `PCMainMenu` | PC and menu loop for labs, link rooms and new-game UI. |
| 535 | `MUS_RG_NEW_GAME_INSTRUCT` | `PCMainMenu` | PC and menu loop for labs, link rooms and new-game UI. |
| 536 | `MUS_RG_NEW_GAME_INTRO` | `TitleScreen` | Direct title-screen replacement; TCG2 has the fullest title theme. |
| 537 | `MUS_RG_NEW_GAME_EXIT` | `PCMainMenu` | PC and menu loop for labs, link rooms and new-game UI. |
| 539 | `MUS_RG_UNION_ROOM` | `PCMainMenu` | PC and menu loop for labs, link rooms and new-game UI. |
| 540 | `MUS_RG_NET_CENTER` | `PCMainMenu` | PC and menu loop for labs, link rooms and new-game UI. |
| 541 | `MUS_RG_MYSTERY_GIFT` | `DeckMachine` | Deck-machine loop for shop and deck-selection screens. |
| 542 | `MUS_RG_BERRY_PICK` | `GameCenterPowerOn` | Game Center power-on for slots and roulette machines. |
| 550 | `MUS_RG_POKE_FLUTE` | `Boop` | Boop for tiny UI confirmations. |

### 5.2 Overworld and travel (70 tracks)

| ID | FireRed constant | TCG target | Justification |
|:--|:--|:--|:--|
| 359 | `MUS_ROUTE101` | `Overworld` | General overworld loop for towns and routes. |
| 360 | `MUS_ROUTE110` | `Overworld` | General overworld loop for towns and routes. |
| 361 | `MUS_ROUTE120` | `Overworld` | General overworld loop for towns and routes. |
| 362 | `MUS_PETALBURG` | `Overworld` | General overworld loop for towns and routes. |
| 363 | `MUS_OLDALE` | `Overworld` | General overworld loop for towns and routes. |
| 365 | `MUS_SURF` | `GRBlimp` | GR Blimp for sailing, surfing and travel. |
| 366 | `MUS_PETALBURG_WOODS` | `Fort1` | Fort 1 for forests and grassy caves. |
| 374 | `MUS_ROUTE122` | `Overworld` | General overworld loop for towns and routes. |
| 377 | `MUS_EVOLUTION` | `Fort1` | Fort 1 for forests and grassy caves. |
| 381 | `MUS_ABANDONED_SHIP` | `Fort3` | Fort 3 for haunted and abandoned interiors. |
| 382 | `MUS_FORTREE` | `Overworld` | General overworld loop for towns and routes. |
| 386 | `MUS_CAVE_OF_ORIGIN` | `GRCastle` | GR Castle for legendary and endgame strongholds. |
| 388 | `MUS_AWAKEN_LEGEND` | `GRCastle` | GR Castle for legendary and endgame strongholds. |
| 398 | `MUS_VERDANTURF` | `Overworld` | General overworld loop for towns and routes. |
| 399 | `MUS_RUSTBORO` | `Overworld` | General overworld loop for towns and routes. |
| 401 | `MUS_ROUTE104` | `Overworld` | General overworld loop for towns and routes. |
| 402 | `MUS_ROUTE119` | `Overworld` | General overworld loop for towns and routes. |
| 403 | `MUS_CYCLING` | `Overworld` | General overworld loop for towns and routes. |
| 405 | `MUS_LITTLEROOT` | `Overworld` | General overworld loop for towns and routes. |
| 406 | `MUS_MT_CHIMNEY` | `Fort3` | Fort 3 for haunted and abandoned interiors. |
| 408 | `MUS_LILYCOVE` | `Overworld` | General overworld loop for towns and routes. |
| 409 | `MUS_DESERT` | `Fort2` | Fort 2 for rocky caves and deserts. |
| 411 | `MUS_UNDERWATER` | `Fort4` | Fort 4 for deep late-game caves and Victory Road. |
| 418 | `MUS_ROUTE113` | `Overworld` | General overworld loop for towns and routes. |
| 422 | `MUS_EVER_GRANDE` | `GRCastle` | GR Castle for legendary and endgame strongholds. |
| 425 | `MUS_CABLE_CAR` | `GRBlimp` | GR Blimp for sailing, surfing and travel. |
| 427 | `MUS_DEWFORD` | `Overworld` | General overworld loop for towns and routes. |
| 428 | `MUS_SAFARI_ZONE` | `Fort1` | Fort 1 for forests and grassy caves. |
| 429 | `MUS_VICTORY_ROAD` | `Fort4` | Fort 4 for deep late-game caves and Victory Road. |
| 430 | `MUS_AQUA_MAGMA_HIDEOUT` | `GROverworld` | GR overworld for villain bases and Sevii routes. |
| 431 | `MUS_SAILING` | `GRBlimp` | GR Blimp for sailing, surfing and travel. |
| 432 | `MUS_MT_PYRE` | `Fort3` | Fort 3 for haunted and abandoned interiors. |
| 433 | `MUS_SLATEPORT` | `Overworld` | General overworld loop for towns and routes. |
| 434 | `MUS_MT_PYRE_EXTERIOR` | `Fort4` | Fort 4 for deep late-game caves and Victory Road. |
| 437 | `MUS_FALLARBOR` | `Overworld` | General overworld loop for towns and routes. |
| 438 | `MUS_SEALED_CHAMBER` | `GRCastle` | GR Castle for legendary and endgame strongholds. |
| 443 | `MUS_ABNORMAL_WEATHER` | `GRCastle` | GR Castle for legendary and endgame strongholds. |
| 445 | `MUS_SOOTOPOLIS` | `GRCastle` | GR Castle for legendary and endgame strongholds. |
| 461 | `MUS_B_PYRAMID` | `Fort4` | Fort 4 for deep late-game caves and Victory Road. |
| 462 | `MUS_B_PYRAMID_TOP` | `GRCastle` | GR Castle for legendary and endgame strongholds. |
| 468 | `MUS_B_PIKE` | `Fort3` | Fort 3 for haunted and abandoned interiors. |
| 469 | `MUS_B_FACTORY` | `Fort2` | Fort 2 for rocky caves and deserts. |
| 486 | `MUS_RG_ROCKET_HIDEOUT` | `GROverworld` | GR overworld for villain bases and Sevii routes. |
| 491 | `MUS_RG_CINNABAR` | `Fort3` | Fort 3 for haunted and abandoned interiors. |
| 492 | `MUS_RG_LAVENDER` | `Fort3` | Fort 3 for haunted and abandoned interiors. |
| 494 | `MUS_RG_CYCLING` | `Overworld` | General overworld loop for towns and routes. |
| 499 | `MUS_RG_VIRIDIAN_FOREST` | `Fort1` | Fort 1 for forests and grassy caves. |
| 500 | `MUS_RG_MT_MOON` | `Fort2` | Fort 2 for rocky caves and deserts. |
| 501 | `MUS_RG_POKE_MANSION` | `GRCastle` | GR Castle for legendary and endgame strongholds. |
| 503 | `MUS_RG_ROUTE1` | `Overworld` | General overworld loop for towns and routes. |
| 504 | `MUS_RG_ROUTE24` | `Overworld` | General overworld loop for towns and routes. |
| 505 | `MUS_RG_ROUTE3` | `Overworld` | General overworld loop for towns and routes. |
| 506 | `MUS_RG_ROUTE11` | `Overworld` | General overworld loop for towns and routes. |
| 507 | `MUS_RG_VICTORY_ROAD` | `Fort4` | Fort 4 for deep late-game caves and Victory Road. |
| 512 | `MUS_RG_PALLET` | `Overworld` | General overworld loop for towns and routes. |
| 516 | `MUS_RG_SS_ANNE` | `GRBlimp` | GR Blimp for sailing, surfing and travel. |
| 517 | `MUS_RG_SURF` | `GRBlimp` | GR Blimp for sailing, surfing and travel. |
| 518 | `MUS_RG_POKE_TOWER` | `Fort3` | Fort 3 for haunted and abandoned interiors. |
| 519 | `MUS_RG_SILPH` | `GROverworld` | GR overworld for villain bases and Sevii routes. |
| 520 | `MUS_RG_FUCHSIA` | `Overworld` | General overworld loop for towns and routes. |
| 521 | `MUS_RG_CELADON` | `Overworld` | General overworld loop for towns and routes. |
| 525 | `MUS_RG_VERMILLION` | `Overworld` | General overworld loop for towns and routes. |
| 526 | `MUS_RG_PEWTER` | `Overworld` | General overworld loop for towns and routes. |
| 543 | `MUS_RG_SEVII_CAVE` | `Fort1` | Fort 1 for forests and grassy caves. |
| 545 | `MUS_RG_SEVII_ROUTE` | `GROverworld` | GR overworld for villain bases and Sevii routes. |
| 546 | `MUS_RG_SEVII_DUNGEON` | `Fort2` | Fort 2 for rocky caves and deserts. |
| 547 | `MUS_RG_SEVII_123` | `GROverworld` | GR overworld for villain bases and Sevii routes. |
| 548 | `MUS_RG_SEVII_45` | `GROverworld` | GR overworld for villain bases and Sevii routes. |
| 549 | `MUS_RG_SEVII_67` | `GROverworld` | GR overworld for villain bases and Sevii routes. |
| 557 | `MUS_RG_SLOW_PALLET` | `Overworld` | General overworld loop for towns and routes. |

### 5.3 Towns, clubs, gyms and facilities (26 tracks)

| ID | FireRed constant | TCG target | Justification |
|:--|:--|:--|:--|
| 357 | `MUS_GSC_PEWTER` | `ChallengeHall` | Challenge Hall theme for contests and challenge events. |
| 364 | `MUS_GYM` | `Club2` | Club 2 theme for gym-like indoor areas. |
| 373 | `MUS_LILYCOVE_MUSEUM` | `PokemonDome` | Pokemon Dome theme for tournament and facility lobbies. |
| 375 | `MUS_OCEANIC_MUSEUM` | `PokemonDome` | Pokemon Dome theme for tournament and facility lobbies. |
| 384 | `MUS_B_TOWER_RS` | `PokemonDome` | Pokemon Dome theme for tournament and facility lobbies. |
| 393 | `MUS_LINK_CONTEST_P1` | `Club1` | Club 1 theme for friendly indoor hubs and minigames. |
| 394 | `MUS_LINK_CONTEST_P2` | `Club2` | Club 2 theme for gym-like indoor areas. |
| 395 | `MUS_LINK_CONTEST_P3` | `Club3` | Club 3 theme for puzzle and odd indoor areas. |
| 396 | `MUS_LINK_CONTEST_P4` | `ChallengeHall` | Challenge Hall theme for contests and challenge events. |
| 400 | `MUS_POKE_CENTER` | `Club1` | Club 1 theme for friendly indoor hubs and minigames. |
| 426 | `MUS_GAME_CORNER` | `GameCenter` | Game Center for casino floors. |
| 435 | `MUS_SCHOOL` | `Club1` | Club 1 theme for friendly indoor hubs and minigames. |
| 440 | `MUS_CONTEST` | `ChallengeHall` | Challenge Hall theme for contests and challenge events. |
| 448 | `MUS_TRICK_HOUSE` | `Club3` | Club 3 theme for puzzle and odd indoor areas. |
| 452 | `MUS_CONTEST_LOBBY` | `ChallengeHall` | Challenge Hall theme for contests and challenge events. |
| 457 | `MUS_B_FRONTIER` | `PokemonDome` | Pokemon Dome theme for tournament and facility lobbies. |
| 458 | `MUS_B_ARENA` | `PokemonDome` | Pokemon Dome theme for tournament and facility lobbies. |
| 463 | `MUS_B_PALACE` | `PokemonDome` | Pokemon Dome theme for tournament and facility lobbies. |
| 465 | `MUS_B_TOWER` | `PokemonDome` | Pokemon Dome theme for tournament and facility lobbies. |
| 467 | `MUS_B_DOME` | `PokemonDome` | Pokemon Dome theme for tournament and facility lobbies. |
| 473 | `MUS_B_DOME_LOBBY` | `PokemonDome` | Pokemon Dome theme for tournament and facility lobbies. |
| 485 | `MUS_RG_GAME_CORNER` | `GameCenter` | Game Center for casino floors. |
| 487 | `MUS_RG_GYM` | `Club2` | Club 2 theme for gym-like indoor areas. |
| 515 | `MUS_RG_POKE_CENTER` | `Club1` | Club 1 theme for friendly indoor hubs and minigames. |
| 538 | `MUS_RG_POKE_JUMP` | `Club1` | Club 1 theme for friendly indoor hubs and minigames. |
| 556 | `MUS_RG_TRAINER_TOWER` | `PokemonDome` | Pokemon Dome theme for tournament and facility lobbies. |

### 5.4 Battle themes (27 tracks)

| ID | FireRed constant | TCG target | Justification |
|:--|:--|:--|:--|
| 415 | `MUS_ENCOUNTER_MAY` | `Ronald` | Ronald theme for rival encounters and rival battles. |
| 417 | `MUS_ENCOUNTER_COOL` | `ImakuniRed` | Imakuni Red for playful and rival encounters. |
| 420 | `MUS_FOLLOW_ME` | `ImakuniRed` | Imakuni Red for playful and rival encounters. |
| 421 | `MUS_ENCOUNTER_BRENDAN` | `Ronald` | Ronald theme for rival encounters and rival battles. |
| 423 | `MUS_ENCOUNTER_SUSPICIOUS` | `Ishihara` | Ishihara for professor and collector NPCs. |
| 470 | `MUS_VS_RAYQUAZA` | `DuelThemeGRKing` | GR King battle for champions and legendary battles. |
| 471 | `MUS_VS_FRONTIER_BRAIN` | `DuelThemeGRLeader` | GR Leader battle for evil-team leaders and frontier brains. |
| 472 | `MUS_VS_MEW` | `DuelThemeGRKing` | GR King battle for champions and legendary battles. |
| 474 | `MUS_VS_WILD` | `DuelThemeClubMember` | Standard low-stakes duel loop for ordinary wild and trainer battles. |
| 475 | `MUS_VS_AQUA_MAGMA` | `DuelThemeGRMember` | GR Member battle for evil-team grunts. |
| 476 | `MUS_VS_TRAINER` | `DuelThemeClubMember` | Standard low-stakes duel loop for ordinary wild and trainer battles. |
| 477 | `MUS_VS_GYM_LEADER` | `DuelThemeClubMaster` | Mid-tier duel loop for gym leaders and club masters. |
| 478 | `MUS_VS_CHAMPION` | `DuelThemeGRKing` | GR King battle for champions and legendary battles. |
| 479 | `MUS_VS_REGI` | `DuelThemeGRKing` | GR King battle for champions and legendary battles. |
| 480 | `MUS_VS_KYOGRE_GROUDON` | `DuelThemeGRKing` | GR King battle for champions and legendary battles. |
| 481 | `MUS_VS_RIVAL` | `Ronald` | Ronald theme for rival encounters and rival battles. |
| 482 | `MUS_VS_ELITE_FOUR` | `DuelThemeGrandMaster` | High-tier duel loop for Elite Four-level battles. |
| 483 | `MUS_VS_AQUA_MAGMA_LEADER` | `DuelThemeGRLeader` | GR Leader battle for evil-team leaders and frontier brains. |
| 489 | `MUS_RG_INTRO_FIGHT` | `DuelThemeGRKing` | GR King battle for champions and legendary battles. |
| 508 | `MUS_RG_VS_GYM_LEADER` | `DuelThemeClubMaster` | Mid-tier duel loop for gym leaders and club masters. |
| 509 | `MUS_RG_VS_TRAINER` | `DuelThemeClubMember` | Standard low-stakes duel loop for ordinary wild and trainer battles. |
| 510 | `MUS_RG_VS_WILD` | `DuelThemeClubMember` | Standard low-stakes duel loop for ordinary wild and trainer battles. |
| 511 | `MUS_RG_VS_CHAMPION` | `DuelThemeGRKing` | GR King battle for champions and legendary battles. |
| 514 | `MUS_RG_OAK` | `Ishihara` | Ishihara for professor and collector NPCs. |
| 527 | `MUS_RG_ENCOUNTER_RIVAL` | `Ronald` | Ronald theme for rival encounters and rival battles. |
| 551 | `MUS_RG_VS_DEOXYS` | `DuelThemeGRKing` | GR King battle for champions and legendary battles. |
| 553 | `MUS_RG_VS_LEGEND` | `DuelThemeGRKing` | GR King battle for champions and legendary battles. |

### 5.5 Encounter and event cues (21 tracks)

| ID | FireRed constant | TCG target | Justification |
|:--|:--|:--|:--|
| 379 | `MUS_ENCOUNTER_GIRL` | `ImakuniBlack` | Imakuni Black theme for quirky named encounters. |
| 380 | `MUS_ENCOUNTER_MALE` | `MatchStartMember` | Member duel-start jingle for ordinary trainer encounters. |
| 385 | `MUS_ENCOUNTER_SWIMMER` | `MatchStartMember` | Member duel-start jingle for ordinary trainer encounters. |
| 397 | `MUS_ENCOUNTER_RICH` | `MatchStartClubMaster` | Club Master duel-start jingle for stronger trainer encounters. |
| 407 | `MUS_ENCOUNTER_FEMALE` | `MatchStartMember` | Member duel-start jingle for ordinary trainer encounters. |
| 416 | `MUS_ENCOUNTER_INTENSE` | `HereComesGR` | Here Comes GR for villain and legendary reveals. |
| 419 | `MUS_ENCOUNTER_AQUA` | `HereComesGR` | Here Comes GR for villain and legendary reveals. |
| 441 | `MUS_ENCOUNTER_MAGMA` | `HereComesGR` | Here Comes GR for villain and legendary reveals. |
| 442 | `MUS_INTRO_BATTLE` | `HereComesGR` | Here Comes GR for villain and legendary reveals. |
| 449 | `MUS_ENCOUNTER_TWINS` | `MatchStartMember` | Member duel-start jingle for ordinary trainer encounters. |
| 450 | `MUS_ENCOUNTER_ELITE_FOUR` | `MatchStartGRLeader` | GR Leader start jingle for elite encounters. |
| 451 | `MUS_ENCOUNTER_HIKER` | `MatchStartClubMaster` | Club Master duel-start jingle for stronger trainer encounters. |
| 453 | `MUS_ENCOUNTER_INTERVIEWER` | `ImakuniBlack` | Imakuni Black theme for quirky named encounters. |
| 454 | `MUS_ENCOUNTER_CHAMPION` | `MatchStartGrandMaster` | Grand Master duel-start jingle for champion encounters. |
| 464 | `MUS_RAYQUAZA_APPEARS` | `HereComesGR` | Here Comes GR for villain and legendary reveals. |
| 488 | `MUS_RG_JIGGLYPUFF` | `ImakuniBlack` | Imakuni Black theme for quirky named encounters. |
| 495 | `MUS_RG_ENCOUNTER_ROCKET` | `HereComesGR` | Here Comes GR for villain and legendary reveals. |
| 496 | `MUS_RG_ENCOUNTER_GIRL` | `ImakuniBlack` | Imakuni Black theme for quirky named encounters. |
| 497 | `MUS_RG_ENCOUNTER_BOY` | `MatchStartMember` | Member duel-start jingle for ordinary trainer encounters. |
| 554 | `MUS_RG_ENCOUNTER_GYM_LEADER` | `MatchStartGRLeader` | GR Leader start jingle for elite encounters. |
| 555 | `MUS_RG_ENCOUNTER_DEOXYS` | `MatchStartGRExecs` | GR Exec start jingle for dramatic reveals. |

### 5.6 Results, fanfares and rewards (26 tracks)

| ID | FireRed constant | TCG target | Justification |
|:--|:--|:--|:--|
| 352 | `MUS_CAUGHT` | `Fanfare2` | Fanfare 2 for caught and evolution jingles. |
| 353 | `MUS_VICTORY_WILD` | `MatchVictory` | Match victory fanfare for battle wins. |
| 354 | `MUS_VICTORY_GYM_LEADER` | `MatchVictory` | Match victory fanfare for battle wins. |
| 355 | `MUS_VICTORY_LEAGUE` | `GRChallengeCup` | GR Challenge Cup for league and tournament victory. |
| 367 | `MUS_LEVEL_UP` | `Fanfare1` | Fanfare 1 for short positive jingles. |
| 368 | `MUS_HEAL` | `Fanfare1` | Fanfare 1 for short positive jingles. |
| 369 | `MUS_OBTAIN_BADGE` | `Medal` | Medal fanfare for badges, symbols and ratings. |
| 370 | `MUS_OBTAIN_ITEM` | `BoosterPack` | Booster Pack fanfare for item, TM and berry acquisition. |
| 371 | `MUS_EVOLVED` | `Fanfare2` | Fanfare 2 for caught and evolution jingles. |
| 372 | `MUS_OBTAIN_TMHM` | `BoosterPack` | Booster Pack fanfare for item, TM and berry acquisition. |
| 376 | `MUS_EVOLUTION_INTRO` | `Fanfare1` | Fanfare 1 for short positive jingles. |
| 378 | `MUS_MOVE_DELETED` | `Sting` | Sting for dramatic one-shot cues. |
| 387 | `MUS_OBTAIN_BERRY` | `BoosterPack` | Booster Pack fanfare for item, TM and berry acquisition. |
| 389 | `MUS_SLOTS_JACKPOT` | `GrandMasterCupChampion` | Grand Master Cup Champion for major wins. |
| 390 | `MUS_SLOTS_WIN` | `Fanfare1` | Fanfare 1 for short positive jingles. |
| 391 | `MUS_TOO_BAD` | `MatchLoss` | Match loss sting for failure results. |
| 412 | `MUS_VICTORY_TRAINER` | `MatchVictory` | Match victory fanfare for battle wins. |
| 424 | `MUS_VICTORY_AQUA_MAGMA` | `MatchVictory` | Match victory fanfare for battle wins. |
| 439 | `MUS_CONTEST_WINNER` | `MatchVictory` | Match victory fanfare for battle wins. |
| 446 | `MUS_CONTEST_RESULTS` | `Medal` | Medal fanfare for badges, symbols and ratings. |
| 459 | `MUS_OBTAIN_B_POINTS` | `BoosterPack` | Booster Pack fanfare for item, TM and berry acquisition. |
| 466 | `MUS_OBTAIN_SYMBOL` | `Medal` | Medal fanfare for badges, symbols and ratings. |
| 523 | `MUS_RG_VICTORY_WILD` | `MatchVictory` | Match victory fanfare for battle wins. |
| 529 | `MUS_RG_DEX_RATING` | `Medal` | Medal fanfare for badges, symbols and ratings. |
| 530 | `MUS_RG_OBTAIN_KEY_ITEM` | `BoosterPack` | Booster Pack fanfare for item, TM and berry acquisition. |
| 531 | `MUS_RG_CAUGHT_INTRO` | `Fanfare2` | Fanfare 2 for caught and evolution jingles. |

### 5.7 Hall of Fame and credits (4 tracks)

| ID | FireRed constant | TCG target | Justification |
|:--|:--|:--|:--|
| 436 | `MUS_HALL_OF_FAME` | `HallOfHonor` | Hall of Honor theme for hall-of-fame scenes. |
| 447 | `MUS_HALL_OF_FAME_ROOM` | `HallOfHonor` | Hall of Honor theme for hall-of-fame scenes. |
| 455 | `MUS_CREDITS` | `Credits` | Credits theme for ending sequences. |
| 456 | `MUS_END` | `Credits` | Credits theme for ending sequences. |

Coverage check: 193 FireRed constants mapped, 0 missing, 0 duplicated FireRed IDs.

## 6. Table-only FireRed entries

These 16 music-table entries are not referenced by code, maps or scripts in the current build. They are listed for completeness and are not part of the 193-track replacement scope. If the full table is replaced later, use the reserve target shown.

| ID | FireRed constant | Reserve TCG target |
|:--|:--|:--|
| 350 | `MUS_LITTLEROOT_TEST` | `Overworld` |
| 351 | `MUS_GSC_ROUTE38` | `Overworld` |
| 356 | `MUS_C_COMM_CENTER` | `PCMainMenu` |
| 358 | `MUS_C_VS_LEGEND_BEAST` | `DuelThemeGRKing` |
| 444 | `MUS_WEATHER_GROUDON` | `GRCastle` |
| 484 | `MUS_RG_FOLLOW_ME` | `ImakuniRed` |
| 490 | `MUS_RG_TITLE` | `TitleScreen` |
| 493 | `MUS_RG_HEAL` | `Fanfare1` |
| 498 | `MUS_RG_HALL_OF_FAME` | `HallOfHonor` |
| 502 | `MUS_RG_CREDITS` | `Credits` |
| 522 | `MUS_RG_VICTORY_TRAINER` | `MatchVictory` |
| 524 | `MUS_RG_VICTORY_GYM_LEADER` | `MatchVictory` |
| 534 | `MUS_RG_CAUGHT` | `Fanfare2` |
| 544 | `MUS_RG_TEACHY_TV_SHOW` | `PCMainMenu` |
| 552 | `MUS_RG_VS_MEWTWO` | `DuelThemeGRKing` |
| 558 | `MUS_RG_TEACHY_TV_MENU` | `PCMainMenu` |

## 7. Implementation notes for the next phase

1. The TCG tracks are RGBDS Game Boy assembly, not m4a songs. Porting requires converting channel commands, instruments, wave data and loops into the GBA m4a format or into a compatibility playback layer.
2. The shared TCG2 revisions should be the source of truth for the 24 shared compositions. Keep the TCG1 constants as aliases in the catalogue, but do not duplicate their audio data.
3. The mapping deliberately keeps one target per FireRed song ID. If a later phase wants context-sensitive music, that is a separate design change and would break the strict 1:1 rule used here.
4. `MUSIC_MATCH_DRAW` is the only catalogue track with no FireRed target because FireRed has no draw result state. It remains available if a draw state is added later.
5. The TCG1-only Title Screen and Credits themes are catalogued as distinct compositions but are not selected; the TCG2 versions are used because they are the fuller revisions.

## 8. Validation summary

| Check | Result |
|:--|:--|
| FireRed non-dummy BGM entries | 209 |
| Referenced FireRed BGM entries | 193 |
| Unreferenced FireRed BGM entries | 16 |
| FireRed IDs mapped | 193 |
| Missing FireRed IDs | 0 |
| Duplicate FireRed IDs | 0 |
| Deduplicated TCG musical tracks | 51 |
| TCG tracks used | 48 |
| TCG tracks left as alternates | 3 (`MatchDraw`, TCG1 Title Screen, TCG1 Credits) |

No source, header, assembly, MIDI, audio asset or ROM file was modified for this plan.
