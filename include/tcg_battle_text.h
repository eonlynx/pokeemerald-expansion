#ifndef GUARD_TCG_BATTLE_TEXT_H
#define GUARD_TCG_BATTLE_TEXT_H

// Centralised TCG Pocket battle text.
//
// Every player-visible battle literal belongs in this file so translators and
// reviewers can audit the wording in one place. The text follows the GBC
// reference strings in poketcg/src/text/text1.asm where an equivalent exists,
// adapted to the battle windows used by this engine.
//
// Window conventions:
//   B_WIN_MSG            narration / result of an effect (2 lines)
//   B_WIN_ACTION_PROMPT  question or instruction (2 lines)
//   B_WIN_ACTION_MENU    4-way action menu (2 lines, 2 columns)

// --- Trainer card / Pokémon Power activation ---------------------------------
#define TCG_TEXT_PLAYED_PREFIX              COMPOUND_STRING(" played\n")
#define TCG_TEXT_OPPONENT_PLAYED_PREFIX     COMPOUND_STRING("The foe played\n")
#define TCG_TEXT_POWER_POSSESSIVE           COMPOUND_STRING("'s\n")
#define TCG_TEXT_POWER_SUFFIX               COMPOUND_STRING("!")
#define TCG_TEXT_EFFECT_RESOLVED            COMPOUND_STRING("'s\neffect resolved!")
#define TCG_TEXT_NO_EFFECT                  COMPOUND_STRING("It had no effect!")

// --- Draw / search / discard results ----------------------------------------
#define TCG_TEXT_DREW_CARDS                 COMPOUND_STRING(" drew\ncards!")
#define TCG_TEXT_OPPONENT_DREW_CARDS        COMPOUND_STRING("The foe drew\ncards!")
#define TCG_TEXT_SHUFFLES_DECK              COMPOUND_STRING(" shuffles the\ndeck.")
#define TCG_TEXT_OPPONENT_SHUFFLES_DECK     COMPOUND_STRING("The foe shuffles\nthe deck.")
#define TCG_TEXT_RECYCLE_RESULT             COMPOUND_STRING("Put a card on top\nof the deck!")
#define TCG_TEXT_OPPONENT_RECYCLE_RESULT    COMPOUND_STRING("The foe put a card\non top of its deck!")
#define TCG_TEXT_RECALL_RESULT              COMPOUND_STRING("Put an Evolution\ncard on top of deck!")
#define TCG_TEXT_OPPONENT_RECALL_RESULT     COMPOUND_STRING("The foe put an\nEvolution on deck!")
#define TCG_TEXT_POKEDEX_RESULT             COMPOUND_STRING("Top 5 cards\nreordered!")
#define TCG_TEXT_COMPUTER_ERROR_RESULT      COMPOUND_STRING("Both players drew\n5 cards; turn ends!")
#define TCG_TEXT_IMPOSTER_OAK_RESULT        COMPOUND_STRING("Foe shuffles hand\nand draws 5!")
#define TCG_TEXT_OPPONENT_IMPOSTER_OAK_RESULT COMPOUND_STRING("Your hand was\nshuffled; draw 5!")
#define TCG_TEXT_IMPOSTER_REVENGE_RESULT    COMPOUND_STRING("Foe shuffles hand\nand draws 4!")
#define TCG_TEXT_OPPONENT_IMPOSTER_REVENGE_RESULT COMPOUND_STRING("Your hand was\nshuffled; draw 4!")
#define TCG_TEXT_LASS_RESULT                COMPOUND_STRING("Both players shuffled\nTrainer cards!")
#define TCG_TEXT_ROCKET_SNEAK_RESULT        COMPOUND_STRING("A Trainer card was\nshuffled into deck!")
#define TCG_TEXT_OPPONENT_ROCKET_SNEAK_RESULT COMPOUND_STRING("Your Trainer card\nwas shuffled away!")
#define TCG_TEXT_ROCKETS_TRAP_RESULT        COMPOUND_STRING("Up to 3 hand cards\nwere shuffled away!")
#define TCG_TEXT_RECOVERED_CARD             COMPOUND_STRING(" recovered\na card!")
#define TCG_TEXT_OPPONENT_RECOVERED_CARD    COMPOUND_STRING("The foe recovered\na card!")
#define TCG_TEXT_SHUFFLED_HAND               COMPOUND_STRING(" shuffled their\nhand into the deck!")
#define TCG_TEXT_OPPONENT_SHUFFLED_HAND      COMPOUND_STRING("The foe shuffled its\nhand into the deck!")

// --- Healing / status --------------------------------------------------------
#define TCG_TEXT_RESTORED                   COMPOUND_STRING(" restored\n")
#define TCG_TEXT_RESTORED_HP                COMPOUND_STRING(" restored\nHP!")
#define TCG_TEXT_HP_SUFFIX                  COMPOUND_STRING("'s HP!")
#define TCG_TEXT_CURED                      COMPOUND_STRING(" cured\n")
#define TCG_TEXT_CURED_STATUS               COMPOUND_STRING(" cured\nstatus!")
#define TCG_TEXT_CURED_SUFFIX               COMPOUND_STRING("!")
#define TCG_TEXT_CURED_SLEEP                COMPOUND_STRING(" is cured\nof Sleep.")
#define TCG_TEXT_STILL_ASLEEP               COMPOUND_STRING(" is still\nAsleep.")
#define TCG_TEXT_CURED_PARALYSIS            COMPOUND_STRING(" is cured\nof Paralysis.")
#define TCG_TEXT_BETWEEN_TURNS              COMPOUND_STRING("Between Turns.")
#define TCG_TEXT_KNOCKED_OUT                COMPOUND_STRING(" was Knocked\nOut!")
#define TCG_TEXT_YOUR_MON_SUFFIX            COMPOUND_STRING("your {PKMN}!")
#define TCG_TEXT_HEALED_ALL                 COMPOUND_STRING("Healed all\nof your {PKMN}!")
#define TCG_TEXT_CONFUSED                   COMPOUND_STRING(" is now\nConfused!")
#define TCG_TEXT_ASLEEP                     COMPOUND_STRING(" is now\nAsleep!")
#define TCG_TEXT_PARALYZED                  COMPOUND_STRING(" is now\nParalyzed!")
#define TCG_TEXT_POISONED                   COMPOUND_STRING(" is now\nPoisoned!")
#define TCG_TEXT_BURNED                     COMPOUND_STRING(" is now\nBurned!")
#define TCG_TEXT_POWERS_BLOCKED             COMPOUND_STRING("{PKMN} Powers\nare blocked!")
#define TCG_TEXT_PASSIVE_POWER              COMPOUND_STRING("This Power is\npassive.")

// --- Switching / retreating --------------------------------------------------
#define TCG_TEXT_RETURNED_TO_HAND           COMPOUND_STRING(" returned\nto your hand!")
#define TCG_TEXT_SHUFFLED_INTO_DECK         COMPOUND_STRING(" shuffled\ninto the deck!")
#define TCG_TEXT_CANNOT_RETREAT             COMPOUND_STRING("Unable to Retreat.")
#define TCG_TEXT_NO_BENCH                   COMPOUND_STRING("No {PKMN} on\nthe Bench.")
#define TCG_TEXT_PLACED_GENERIC             COMPOUND_STRING("A {PKMN} was placed\non the Bench!")
#define TCG_TEXT_PLACED_FOE_BENCH           COMPOUND_STRING("A foe {PKMN} was\nplaced on its Bench!")
#define TCG_TEXT_SWITCHED_ACTIVE            COMPOUND_STRING(" switched to\nthe Active spot!")
#define TCG_TEXT_RETREATED                  COMPOUND_STRING(" retreated to\nthe Bench!")
#define TCG_TEXT_DRAGGED_OUT                COMPOUND_STRING(" was dragged\nout!")
#define TCG_TEXT_DEVOLVED                   COMPOUND_STRING(" devolved!")
#define TCG_TEXT_EVOLVED                    COMPOUND_STRING(" evolved!")
#define TCG_TEXT_EVOLVED_INTO_PREFIX        COMPOUND_STRING("Evolved into\n")
#define TCG_TEXT_PLACED_ARENA_GENERIC       COMPOUND_STRING("A {PKMN} was placed\nin the Arena!")
#define TCG_TEXT_ATTACK_ROSE                COMPOUND_STRING("'s attack\nrose!")
#define TCG_TEXT_DEFENSE_ROSE               COMPOUND_STRING("'s defense\nrose!")
#define TCG_TEXT_EXCLAMATION                COMPOUND_STRING("!")
#define TCG_TEXT_THE_CARD                   COMPOUND_STRING("The card")
#define TCG_TEXT_A_CARD                     COMPOUND_STRING("a card")
#define TCG_TEXT_OPPONENT_HEALED_ALL        COMPOUND_STRING("The foe healed\nall its {PKMN}!")
#define TCG_TEXT_OPPONENT_SWITCHED          COMPOUND_STRING("The foe switched\nPokemon!")
#define TCG_TEXT_OPPONENT_DEVOLVED          COMPOUND_STRING("A foe {PKMN}\ndevolved!")
#define TCG_TEXT_OPPONENT_EVOLVED           COMPOUND_STRING("A foe {PKMN}\nevolved!")
#define TCG_TEXT_OPPONENT_RETURNED          COMPOUND_STRING("A foe {PKMN}\nreturned to hand!")
#define TCG_TEXT_OPPONENT_SHUFFLED          COMPOUND_STRING("A foe {PKMN} was\nshuffled into deck!")
#define TCG_TEXT_OPPONENT_ATTACK_ROSE       COMPOUND_STRING("The foe's attack\nrose!")
#define TCG_TEXT_OPPONENT_DEFENSE_ROSE      COMPOUND_STRING("The foe's defense\nrose!")
#define TCG_TEXT_YOUR_MON_ASLEEP            COMPOUND_STRING("Your {PKMN} is\nnow Asleep!")
#define TCG_TEXT_OPPONENT_MON_CONFUSED      COMPOUND_STRING("The foe's {PKMN}\nis Confused!")
#define TCG_TEXT_DIGGER_RESULT              COMPOUND_STRING("10 HP damage was\ndealt by Digger!")
#define TCG_TEXT_PLACED_YOUR_BENCH          COMPOUND_STRING("A {PKMN} was\nplaced on your Bench!")

// --- Energy ------------------------------------------------------------------
#define TCG_TEXT_ATTACHED                   COMPOUND_STRING("Attached ")
#define TCG_TEXT_ENERGY_ALREADY             COMPOUND_STRING("Energy was already\nattached this turn!")
#define TCG_TEXT_TURN1_NO_ATTACK            COMPOUND_STRING("Turn 1: Cannot attack!")
#define TCG_TEXT_TURN1_NO_ENERGY            COMPOUND_STRING("Turn 1: No energy\navailable!")
#define TCG_TEXT_ENERGY_REMOVED             COMPOUND_STRING("Energy was removed\nfrom ")
#define TCG_TEXT_ENERGY_GENERATED           COMPOUND_STRING("Generated a\n")
#define TCG_TEXT_ENERGY_GENERATED_SUFFIX    COMPOUND_STRING(" Energy!")
#define TCG_TEXT_TURN1_NO_ENERGY_MSG        COMPOUND_STRING("Turn 1: no Energy.")
#define TCG_TEXT_FOE_ATTACHED               COMPOUND_STRING("Foe: ")
#define TCG_TEXT_ENERGY_TO                  COMPOUND_STRING(" Energy\nto ")

// --- Main action menu --------------------------------------------------------
#define TCG_TEXT_WHAT_WILL                  COMPOUND_STRING("What will ")
#define TCG_TEXT_DO                          COMPOUND_STRING(" do?")
#define TCG_TEXT_FOE_IN_PLAY                COMPOUND_STRING("Foe {PKMN} in play.\n{B_BUTTON}BACK")
#define TCG_TEXT_DO_WHAT_WITH               COMPOUND_STRING("Do what with\nthis {PKMN}?")
#define TCG_TEXT_SELECT_PKMN                COMPOUND_STRING("Select a {PKMN}.\n{B_BUTTON}CANCEL")
#define TCG_TEXT_ACTION_MENU_MAIN           COMPOUND_STRING("PLAY{CLEAR_TO 28}DECK\nHAND{CLEAR_TO 28}END TURN")
#define TCG_TEXT_BENCH_EMPTY                COMPOUND_STRING("That Bench slot is\nempty!")
#define TCG_TEXT_BENCH_FULL                 COMPOUND_STRING("The Bench is full!")
#define TCG_TEXT_ACTION_MENU_ACTIVE         COMPOUND_STRING("FIGHT{CLEAR_TO 56}ENERGY\nSUMMARY{CLEAR_TO 56}DONE")
#define TCG_TEXT_ACTION_MENU_BENCH          COMPOUND_STRING("-----{CLEAR_TO 56}ENERGY\nSUMMARY{CLEAR_TO 56}DONE")
#define TCG_TEXT_ACTION_MENU_BENCH_POWER    COMPOUND_STRING("POWER{CLEAR_TO 56}ENERGY\nSUMMARY{CLEAR_TO 56}DONE")
#define TCG_TEXT_ACTION_MENU_FOE            COMPOUND_STRING("-----{CLEAR_TO 56}-----\nSUMMARY{CLEAR_TO 56}DONE")
#define TCG_TEXT_RETREAT_LABEL              COMPOUND_STRING("Retreat")
#define TCG_TEXT_COST_PREFIX                COMPOUND_STRING("COST/")
#define TCG_TEXT_DAMAGE_SUFFIX              COMPOUND_STRING(" DMG")
#define TCG_TEXT_PARTNER_PREFIX             COMPOUND_STRING("Partner will use:\n")
#define TCG_TEXT_HAND_FOOTER                COMPOUND_STRING("A: SELECT  B: BACK")

// --- Trainer target selection ------------------------------------------------
#define TCG_TEXT_CHOOSE_PKMN                COMPOUND_STRING("Choose a {PKMN}\nfor ")
#define TCG_TEXT_CHOOSE_FOE_PKMN            COMPOUND_STRING("Choose a foe {PKMN}\nfor ")

// --- Coin flips --------------------------------------------------------------
#define TCG_TEXT_COIN_HEADS                 COMPOUND_STRING("Coin flip: HEADS!")
#define TCG_TEXT_COIN_TAILS                 COMPOUND_STRING("Coin flip: TAILS!")
#define TCG_TEXT_COIN_FLIP_PREFIX           COMPOUND_STRING("Coin flip: ")
#define TCG_TEXT_COIN_MULTI_SUFFIX          COMPOUND_STRING("/3 heads!")

// --- Prizes / Bench Out ------------------------------------------------------
#define TCG_TEXT_PRIZE_DREW                 COMPOUND_STRING(" drew a Prize!")
#define TCG_TEXT_PRIZE_DREW_MULTI_PREFIX    COMPOUND_STRING(" drew\n")
#define TCG_TEXT_PRIZES_SUFFIX              COMPOUND_STRING(" Prizes!")
#define TCG_TEXT_ALL_PRIZES                 COMPOUND_STRING(" took all\nthe Prizes!")
#define TCG_TEXT_OPPONENT_PRIZE_DREW        COMPOUND_STRING("The foe drew\na Prize!")
#define TCG_TEXT_OPPONENT_PRIZE_MULTI       COMPOUND_STRING("The foe drew\n")
#define TCG_TEXT_OPPONENT_ALL_PRIZES        COMPOUND_STRING("The foe took all\nthe Prizes!")
#define TCG_TEXT_SINKHOLE                   COMPOUND_STRING("Sinkhole: 20 damage!")
#define TCG_TEXT_PLAYER_BENCH_OUT           COMPOUND_STRING("No Benched {PKMN}!\nYou lose!")
#define TCG_TEXT_OPPONENT_BENCH_OUT         COMPOUND_STRING("The foe has no\nBenched {PKMN}!")

// --- Intro strings (expanded by PrepareStringBattle) -------------------------
#define TCG_TEXT_TURN_PLAYER_SUFFIX          COMPOUND_STRING("'s turn!")
#define TCG_TEXT_TURN_OPPONENT               COMPOUND_STRING("The foe's turn!")
#define TCG_TEXT_NO_ENERGY_AVAILABLE         COMPOUND_STRING("No Energy is available\nthis turn!")

#define TCG_TEXT_INTRO_DRAW_TRAINER          COMPOUND_STRING("{B_PLAYER_NAME} and {B_TRAINER1_NAME}\ndrew 5 cards!\p")
#define TCG_TEXT_INTRO_DRAW_WILD             COMPOUND_STRING("{B_PLAYER_NAME} drew 5 cards!\p")
#define TCG_TEXT_INTRO_FIRST_PLAYER          COMPOUND_STRING("Coin flip: HEADS!\n{B_PLAYER_NAME} takes the 1st turn!\p")
#define TCG_TEXT_INTRO_FIRST_OPPONENT        COMPOUND_STRING("Coin flip: TAILS!\n{B_TRAINER1_NAME} takes the 1st turn!\p")
#define TCG_TEXT_INTRO_FIRST_WILD            COMPOUND_STRING("Coin flip: TAILS!\pThe wild {B_OPPONENT_MON1_NAME}\ntakes the 1st turn!\p")
#define TCG_TEXT_INTRO_CHOOSE_BASIC          COMPOUND_STRING("Choose a Basic {PKMN}\nto place in the Arena.\p")

#endif // GUARD_TCG_BATTLE_TEXT_H
