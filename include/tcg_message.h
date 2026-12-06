#ifndef GUARD_TCG_MESSAGE_H
#define GUARD_TCG_MESSAGE_H

#include "global.h"

// Single source of truth for every TCG battle string and formatter.
// Player, rival-trainer and wild encounters use the same FireRed prefixes:
// the player is addressed by name, trainers by name, and wild Pokémon
// with "The wild" when a sentence needs a subject.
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
#define TCG_TEXT_PLAYED_PREFIX              COMPOUND_STRING(" used\n")
#define TCG_TEXT_OPPONENT_PLAYED_PREFIX     COMPOUND_STRING("The opposing player used\n")
#define TCG_TEXT_POWER_POSSESSIVE           COMPOUND_STRING("'s\n")
#define TCG_TEXT_POWER_SUFFIX               COMPOUND_STRING("!")
#define TCG_TEXT_EFFECT_RESOLVED            COMPOUND_STRING("'s\neffect resolved!")
#define TCG_TEXT_NO_EFFECT                  COMPOUND_STRING("It had no effect!")

// --- Draw / search / discard results ----------------------------------------
#define TCG_TEXT_DREW_CARDS                 COMPOUND_STRING(" drew\ncards!")
#define TCG_TEXT_OPPONENT_DREW_CARDS        COMPOUND_STRING("The opposing player drew\ncards!")
#define TCG_TEXT_SHUFFLES_DECK              COMPOUND_STRING(" shuffles the\ndeck.")
#define TCG_TEXT_OPPONENT_SHUFFLES_DECK     COMPOUND_STRING("The opposing player\nshuffles the deck.")
#define TCG_TEXT_RECYCLE_RESULT             COMPOUND_STRING("Put a card on top\nof the deck!")
#define TCG_TEXT_OPPONENT_RECYCLE_RESULT    COMPOUND_STRING("The opposing player\nput a card on its deck!")
#define TCG_TEXT_RECALL_RESULT              COMPOUND_STRING("Put an Evolution\ncard on top of deck!")
#define TCG_TEXT_OPPONENT_RECALL_RESULT     COMPOUND_STRING("The opposing player\nput an Evolution on deck!")
#define TCG_TEXT_POKEDEX_RESULT             COMPOUND_STRING("Top 5 cards\nreordered!")
#define TCG_TEXT_COMPUTER_ERROR_RESULT      COMPOUND_STRING("Both players drew\n5 cards; turn ends!")
#define TCG_TEXT_IMPOSTER_OAK_RESULT        COMPOUND_STRING("The opposing player\nshuffles hand; draws 5!")
#define TCG_TEXT_OPPONENT_IMPOSTER_OAK_RESULT COMPOUND_STRING("Your hand was\nshuffled; draw 5!")
#define TCG_TEXT_IMPOSTER_REVENGE_RESULT    COMPOUND_STRING("The opposing player\nshuffles hand; draws 4!")
#define TCG_TEXT_OPPONENT_IMPOSTER_REVENGE_RESULT COMPOUND_STRING("Your hand was\nshuffled; draw 4!")
#define TCG_TEXT_LASS_RESULT                COMPOUND_STRING("Both players shuffled\nTrainer cards!")
#define TCG_TEXT_ROCKET_SNEAK_RESULT        COMPOUND_STRING("A Trainer card was\nshuffled into deck!")
#define TCG_TEXT_OPPONENT_ROCKET_SNEAK_RESULT COMPOUND_STRING("Your Trainer card\nwas shuffled away!")
#define TCG_TEXT_ROCKETS_TRAP_RESULT        COMPOUND_STRING("Up to 3 hand cards\nwere shuffled away!")
#define TCG_TEXT_RECOVERED_CARD             COMPOUND_STRING(" recovered\na card!")
#define TCG_TEXT_OPPONENT_RECOVERED_CARD    COMPOUND_STRING("The opposing player\nrecovered a card!")
#define TCG_TEXT_SHUFFLED_HAND               COMPOUND_STRING(" shuffled their\nhand into the deck!")
#define TCG_TEXT_OPPONENT_SHUFFLED_HAND      COMPOUND_STRING("The opposing player\nshuffled its hand away!")

// --- Healing / status --------------------------------------------------------
#define TCG_TEXT_RESTORED                   COMPOUND_STRING(" restored\n")
#define TCG_TEXT_RESTORED_HP                COMPOUND_STRING(" restored\nHP!")
#define TCG_TEXT_HP_SUFFIX                  COMPOUND_STRING("'s HP!")
#define TCG_TEXT_CURED                      COMPOUND_STRING(" cured\n")
#define TCG_TEXT_CURED_STATUS               COMPOUND_STRING(" cured\nstatus!")
#define TCG_TEXT_CURED_SUFFIX               COMPOUND_STRING("!")
#define TCG_TEXT_CURED_SLEEP                COMPOUND_STRING(" woke up!")
#define TCG_TEXT_STILL_ASLEEP               COMPOUND_STRING(" is fast\nasleep.")
#define TCG_TEXT_CURED_PARALYSIS            COMPOUND_STRING(" was cured of\nparalysis!")
#define TCG_TEXT_BETWEEN_TURNS              COMPOUND_STRING("Between Turns.")
#define TCG_TEXT_KNOCKED_OUT                COMPOUND_STRING(" was Knocked\nOut!")
#define TCG_TEXT_YOUR_MON_SUFFIX            COMPOUND_STRING("your POKéMON!")
#define TCG_TEXT_HEALED_ALL                 COMPOUND_STRING("Healed all\nof your POKéMON!")
#define TCG_TEXT_CONFUSED                   COMPOUND_STRING(" became\nconfused!")
#define TCG_TEXT_ASLEEP                     COMPOUND_STRING(" fell\nasleep!")
#define TCG_TEXT_PARALYZED                  COMPOUND_STRING(" is now\nparalyzed!")
#define TCG_TEXT_POISONED                   COMPOUND_STRING(" was\npoisoned!")
#define TCG_TEXT_BURNED                     COMPOUND_STRING(" was\nburned!")
#define TCG_TEXT_CURED_BURN                 COMPOUND_STRING(" was healed of\nits burn!")
#define TCG_TEXT_POWERS_BLOCKED             COMPOUND_STRING("POKéMON Powers\nare blocked!")
#define TCG_TEXT_PASSIVE_POWER              COMPOUND_STRING("This Power is\npassive.")

// --- Switching / retreating --------------------------------------------------
#define TCG_TEXT_RETURNED_TO_HAND           COMPOUND_STRING(" returned\nto your hand!")
#define TCG_TEXT_SHUFFLED_INTO_DECK         COMPOUND_STRING(" shuffled\ninto the deck!")
#define TCG_TEXT_CANNOT_RETREAT             COMPOUND_STRING("It can't retreat\nright now!")
#define TCG_TEXT_NO_BENCH                   COMPOUND_STRING("There's no one\non the Bench.")
#define TCG_TEXT_RETREAT_CHOOSE_BENCH       COMPOUND_STRING("Choose a Benched\nPOKéMON to switch with!")
#define TCG_TEXT_NOT_ENOUGH_ENERGY          COMPOUND_STRING("Not enough\nEnergy!")
#define TCG_TEXT_MOVE_BLOCKED               COMPOUND_STRING("This move can't\nbe used now!")
#define TCG_TEXT_ATTACK_ASLEEP              COMPOUND_STRING("It can't move because\nit's fast asleep!")
#define TCG_TEXT_ATTACK_PARALYZED           COMPOUND_STRING("It can't move because\nit's paralyzed!")
#define TCG_TEXT_BENCH_CANNOT_ATTACK        COMPOUND_STRING("This move can't be used\nfrom the Bench!")
#define TCG_TEXT_BENCH_CANNOT_RETREAT       COMPOUND_STRING("A Benched POKéMON\ncan't retreat!")
#define TCG_TEXT_RETREAT_ALREADY            COMPOUND_STRING("It already\nretreated!")
#define TCG_TEXT_END_TURN_CONFIRM           COMPOUND_STRING("Actions still available.\nEnd the turn?")
#define TCG_TEXT_WHERE_SHOULD_PREFIX        COMPOUND_STRING("Where should\n")
#define TCG_TEXT_WHERE_SHOULD_SUFFIX        COMPOUND_STRING(" go?")
#define TCG_TEXT_WHO_EVOLVE_PREFIX          COMPOUND_STRING("Who should evolve\ninto ")
#define TCG_TEXT_WHO_EVOLVE_SUFFIX          COMPOUND_STRING("?")
#define TCG_TEXT_NO_PKMN_EVOLVE             COMPOUND_STRING("There is no POKéMON\nhere to evolve!")
#define TCG_TEXT_CANNOT_EVOLVE_INTO_SUFFIX  COMPOUND_STRING(" can't evolve\ninto ")
#define TCG_TEXT_GOT_BASIC                  COMPOUND_STRING(" got a Basic\nPOKéMON!")
#define TCG_TEXT_OPPONENT_GOT_BASIC         COMPOUND_STRING("The opposing player\ngot a Basic POKéMON!")
#define TCG_TEXT_TRAINER_NO_SWITCH_BENCH    COMPOUND_STRING("No benched POKéMON\navailable to switch!")
#define TCG_TEXT_PLAYED_SUFFIX              COMPOUND_STRING(" used\n")
#define TCG_TEXT_CHOOSE_NEW_ACTIVE          COMPOUND_STRING("Choose your new\nActive POKéMON!")
#define TCG_TEXT_MUST_CHOOSE_ACTIVE         COMPOUND_STRING("You must choose a\nnew Active POKéMON!")
#define TCG_TEXT_PLACED_GENERIC             COMPOUND_STRING("A POKéMON was placed\non the Bench!")
#define TCG_TEXT_PLACED_FOE_BENCH           COMPOUND_STRING("The opposing POKéMON\nwas placed on its Bench!")
#define TCG_TEXT_SWITCHED_ACTIVE            COMPOUND_STRING(", go!")
#define TCG_TEXT_RETREATED                  COMPOUND_STRING(", come back!")
#define TCG_TEXT_DRAGGED_OUT                COMPOUND_STRING(" was dragged\nout!")
#define TCG_TEXT_DEVOLVED                   COMPOUND_STRING(" devolved!")
#define TCG_TEXT_EVOLVED                    COMPOUND_STRING(" evolved!")
#define TCG_TEXT_EVOLVED_INTO               COMPOUND_STRING(" evolved into\n")
#define TCG_TEXT_PLACED_ARENA_GENERIC       COMPOUND_STRING("A POKéMON was placed\nin the Arena!")
#define TCG_TEXT_ATTACK_ROSE                COMPOUND_STRING("'s Attack\nrose!")
#define TCG_TEXT_DEFENSE_ROSE               COMPOUND_STRING("'s Defense\nrose!")
#define TCG_TEXT_EXCLAMATION                COMPOUND_STRING("!")
#define TCG_TEXT_THE_CARD                   COMPOUND_STRING("The card")
#define TCG_TEXT_A_CARD                     COMPOUND_STRING("a card")
#define TCG_TEXT_OPPONENT_HEALED_ALL        COMPOUND_STRING("The opposing player\nhealed all its POKéMON!")
#define TCG_TEXT_OPPONENT_SWITCHED          COMPOUND_STRING("The opposing player\nsent out a POKéMON!")
#define TCG_TEXT_OPPONENT_DEVOLVED          COMPOUND_STRING("The opposing POKéMON\ndevolved!")
#define TCG_TEXT_OPPONENT_EVOLVED           COMPOUND_STRING("The opposing POKéMON\nevolved!")
#define TCG_TEXT_OPPONENT_RETURNED          COMPOUND_STRING("The opposing POKéMON\nreturned to hand!")
#define TCG_TEXT_OPPONENT_SHUFFLED          COMPOUND_STRING("The opposing POKéMON was\nshuffled into deck!")
#define TCG_TEXT_OPPONENT_ATTACK_ROSE       COMPOUND_STRING("The opposing POKéMON's\nAttack rose!")
#define TCG_TEXT_OPPONENT_DEFENSE_ROSE      COMPOUND_STRING("The opposing POKéMON's\nDefense rose!")
#define TCG_TEXT_YOUR_MON_ASLEEP            COMPOUND_STRING("Your POKéMON\nfell asleep!")
#define TCG_TEXT_OPPONENT_MON_CONFUSED      COMPOUND_STRING("The opposing POKéMON\nbecame confused!")
#define TCG_TEXT_DIGGER_RESULT              COMPOUND_STRING("10 HP damage was\ndealt by Digger!")
#define TCG_TEXT_PLACED_YOUR_BENCH          COMPOUND_STRING("A POKéMON was\nplaced on your Bench!")

// --- Energy ------------------------------------------------------------------
#define TCG_TEXT_ATTACHED                   COMPOUND_STRING("Attached ")
#define TCG_TEXT_ENERGY_ALREADY             COMPOUND_STRING("You already attached\nEnergy this turn!")
#define TCG_TEXT_TURN1_NO_ATTACK            COMPOUND_STRING("You can't attack\non the first turn!")
#define TCG_TEXT_TURN1_NO_ENERGY            COMPOUND_STRING("No Energy is\navailable this turn!")
#define TCG_TEXT_ENERGY_REMOVED             COMPOUND_STRING("Energy was removed\nfrom ")
#define TCG_TEXT_ENERGY_GENERATED           COMPOUND_STRING("Generated a\n")
#define TCG_TEXT_ENERGY_GENERATED_SUFFIX    COMPOUND_STRING(" Energy!")
#define TCG_TEXT_TURN1_NO_ENERGY_MSG        COMPOUND_STRING("No Energy this turn.")
#define TCG_TEXT_TURN1_NO_SUPPORTER         COMPOUND_STRING("You can't use a Supporter\non the first turn!")
#define TCG_TEXT_SUPPORTER_ALREADY          COMPOUND_STRING("You can only use one\nSupporter per turn!")
#define TCG_TEXT_TRAINER_GENERIC            COMPOUND_STRING("This card can't be used\nright now!")
#define TCG_TEXT_TRAINER_HAY_FEVER          COMPOUND_STRING("Hay Fever prevents\nItem cards!")
#define TCG_TEXT_TRAINER_NO_TARGET          COMPOUND_STRING("No valid target for\nthis card!")
#define TCG_TEXT_TRAINER_BENCH_FULL         COMPOUND_STRING("The Bench is full!")
#define TCG_TEXT_TRAINER_NO_DAMAGE          COMPOUND_STRING("That POKéMON has no\ndamage to heal!")
#define TCG_TEXT_TRAINER_NO_STATUS          COMPOUND_STRING("That POKéMON has no\nSpecial Condition!")
#define TCG_TEXT_TRAINER_NO_ENERGY          COMPOUND_STRING("Not enough Energy to\ndiscard!")
#define TCG_TEXT_TRAINER_DECK_EMPTY         COMPOUND_STRING("Your deck is empty!")
#define TCG_TEXT_TRAINER_NO_EVOLUTION       COMPOUND_STRING("No valid evolution\ntarget!")
#define TCG_TEXT_NO_ACTIVE                  COMPOUND_STRING("There's no Active\nPOKéMON!")
#define TCG_TEXT_POWER_BLOCKED_STATUS       COMPOUND_STRING("This POKéMON can't\nuse its Power!")
#define TCG_TEXT_POWER_ALREADY              COMPOUND_STRING("This Power was already\nused this turn!")
#define TCG_TEXT_POWER_BLOCKED_GLOBAL       COMPOUND_STRING("POKéMON Powers are\nblocked this turn!")
#define TCG_TEXT_POWER_NO_EFFECT            COMPOUND_STRING("The Power had no\neffect!")
#define TCG_TEXT_NO_USABLE_POWER            COMPOUND_STRING("This POKéMON has no\nusable Power!")
#define TCG_TEXT_CARD_PLAY_FAILED           COMPOUND_STRING("That card can't be\nplayed here!")
#define TCG_TEXT_FOE_FIELD                  COMPOUND_STRING("You can't use\nthe opposing field!")
#define TCG_TEXT_DISABLED_PREFIX            COMPOUND_STRING("{COLOR 8}{SHADOW 0}")
#define TCG_TEXT_FOE_ATTACHED               COMPOUND_STRING("The opposing player\nattached ")
#define TCG_TEXT_ENERGY_TO                  COMPOUND_STRING(" Energy\nto ")

// --- Main action menu --------------------------------------------------------
#define TCG_TEXT_WHAT_WILL                  COMPOUND_STRING("What will ")
#define TCG_TEXT_DO                          COMPOUND_STRING(" do?")
#define TCG_TEXT_FOE_IN_PLAY                COMPOUND_STRING("The opposing POKéMON\nin play.{B_BUTTON}BACK")
#define TCG_TEXT_DO_WHAT_WITH               COMPOUND_STRING("Do what with\nthis POKéMON?")
#define TCG_TEXT_SELECT_PKMN                COMPOUND_STRING("Select a POKéMON.\n{B_BUTTON}CANCEL")
#define TCG_TEXT_ACTION_MENU_MAIN           COMPOUND_STRING("PLAY{CLEAR_TO 56}DECK\nHAND{CLEAR_TO 56}END TURN")
#define TCG_TEXT_BENCH_EMPTY                COMPOUND_STRING("That Bench slot is\nempty!")
#define TCG_TEXT_BENCH_OCCUPIED             COMPOUND_STRING("That Bench slot is\nalready occupied!")
#define TCG_TEXT_BENCH_FULL                 COMPOUND_STRING("The Bench is full!")
#define TCG_TEXT_ACTION_MENU_ACTIVE         COMPOUND_STRING("FIGHT{CLEAR_TO 56}ENERGY\nSUMMARY{CLEAR_TO 56}DONE")
#define TCG_TEXT_ACTION_MENU_BENCH          COMPOUND_STRING("FIGHT{CLEAR_TO 56}ENERGY\nSUMMARY{CLEAR_TO 56}DONE")
#define TCG_TEXT_ACTION_MENU_ACTIVE_GRAY    COMPOUND_STRING("FIGHT{CLEAR_TO 56}{COLOR 8}{SHADOW 0}ENERGY{COLOR 13}{SHADOW 15}\nSUMMARY{CLEAR_TO 56}DONE")
#define TCG_TEXT_ACTION_MENU_BENCH_GRAY     COMPOUND_STRING("FIGHT{CLEAR_TO 56}{COLOR 8}{SHADOW 0}ENERGY{COLOR 13}{SHADOW 15}\nSUMMARY{CLEAR_TO 56}DONE")
#define TCG_TEXT_ACTION_MENU_ACTIVE_FIGHT_GRAY COMPOUND_STRING("{COLOR 8}{SHADOW 0}FIGHT{CLEAR_TO 56}ENERGY{COLOR 13}{SHADOW 15}\nSUMMARY{CLEAR_TO 56}DONE")
#define TCG_TEXT_ACTION_MENU_BENCH_FIGHT_GRAY  COMPOUND_STRING("{COLOR 8}{SHADOW 0}FIGHT{CLEAR_TO 56}ENERGY{COLOR 13}{SHADOW 15}\nSUMMARY{CLEAR_TO 56}DONE")
#define TCG_TEXT_ACTION_MENU_ACTIVE_BOTH_GRAY  COMPOUND_STRING("{COLOR 8}{SHADOW 0}FIGHT{CLEAR_TO 56}ENERGY{COLOR 13}{SHADOW 15}\nSUMMARY{CLEAR_TO 56}DONE")
#define TCG_TEXT_ACTION_MENU_BENCH_BOTH_GRAY   COMPOUND_STRING("{COLOR 8}{SHADOW 0}FIGHT{CLEAR_TO 56}ENERGY{COLOR 13}{SHADOW 15}\nSUMMARY{CLEAR_TO 56}DONE")
#define TCG_TEXT_ACTION_MENU_FOE            COMPOUND_STRING("-----{CLEAR_TO 56}-----\nSUMMARY{CLEAR_TO 56}DONE")
#define TCG_TEXT_RETREAT_LABEL              COMPOUND_STRING("Retreat")
#define TCG_TEXT_COST_PREFIX                COMPOUND_STRING("COST/")
#define TCG_TEXT_DAMAGE_SUFFIX              COMPOUND_STRING(" DMG")
#define TCG_TEXT_PARTNER_PREFIX             COMPOUND_STRING("Partner will use:\n")

// --- Trainer target selection ------------------------------------------------
#define TCG_TEXT_CHOOSE_PKMN                COMPOUND_STRING("Choose a POKéMON\nfor ")
#define TCG_TEXT_CHOOSE_FOE_PKMN            COMPOUND_STRING("Choose the opposing\nPOKéMON for ")

// --- Coin flips --------------------------------------------------------------
#define TCG_TEXT_COIN_HEADS                 COMPOUND_STRING("Coin flip: Heads!")
#define TCG_TEXT_COIN_TAILS                 COMPOUND_STRING("Coin flip: Tails!")
#define TCG_TEXT_COIN_FLIP_PREFIX           COMPOUND_STRING("Coin flip: ")
#define TCG_TEXT_COIN_MULTI_SUFFIX          COMPOUND_STRING("/3 heads!")

// --- Prizes / Bench Out ------------------------------------------------------
#define TCG_TEXT_PRIZE_DREW                 COMPOUND_STRING(" drew a Prize!")
#define TCG_TEXT_PRIZE_DREW_MULTI_PREFIX    COMPOUND_STRING(" drew\n")
#define TCG_TEXT_PRIZES_SUFFIX              COMPOUND_STRING(" Prizes!")
#define TCG_TEXT_ALL_PRIZES                 COMPOUND_STRING(" took all\nthe Prizes!")
#define TCG_TEXT_OPPONENT_PRIZE_DREW        COMPOUND_STRING("The opposing player\ndrew a Prize!")
#define TCG_TEXT_OPPONENT_PRIZE_MULTI       COMPOUND_STRING("The opposing player drew\n")
#define TCG_TEXT_OPPONENT_ALL_PRIZES        COMPOUND_STRING("The opposing player\ntook all the Prizes!")
#define TCG_TEXT_SINKHOLE                   COMPOUND_STRING("Sinkhole: 20 damage!")
#define TCG_TEXT_PLAYER_BENCH_OUT           COMPOUND_STRING("No Benched POKéMON!\nYou lose!")
#define TCG_TEXT_OPPONENT_BENCH_OUT         COMPOUND_STRING("The opposing player\nhas no Benched POKéMON!")
#define TCG_TEXT_BATTLE_DRAW                COMPOUND_STRING("The battle ended\nin a draw!")

// --- Intro strings (expanded by PrepareStringBattle) -------------------------
#define TCG_TEXT_TURN_PLAYER_SUFFIX          COMPOUND_STRING("'s turn!")
#define TCG_TEXT_TURN_OPPONENT               COMPOUND_STRING("The opposing side's turn!")
#define TCG_TEXT_NO_ENERGY_AVAILABLE         COMPOUND_STRING("No Energy is available\nthis turn!")

#define TCG_TEXT_WILD_CONFIRM_PREFIX         COMPOUND_STRING("Do you want to battle\nwild ")
#define TCG_TEXT_WILD_CONFIRM_SUFFIX         COMPOUND_STRING("?")
#define TCG_TEXT_INTRO_DRAW_TRAINER          COMPOUND_STRING("{B_PLAYER_NAME} and {B_TRAINER1_NAME}\ndrew 5 cards!\p")
#define TCG_TEXT_INTRO_DRAW_WILD             COMPOUND_STRING("{B_PLAYER_NAME} drew 5 cards!\p")
#define TCG_TEXT_INTRO_FIRST_PLAYER          COMPOUND_STRING("Coin flip: Heads!\n{B_PLAYER_NAME} takes the 1st turn!\p")
#define TCG_TEXT_INTRO_FIRST_OPPONENT        COMPOUND_STRING("Coin flip: Tails!\n{B_TRAINER1_NAME} takes the 1st turn!\p")
#define TCG_TEXT_INTRO_FIRST_WILD            COMPOUND_STRING("Coin flip: Tails!\pThe wild {B_OPPONENT_MON1_NAME}\ntakes the 1st turn!\p")
#define TCG_TEXT_INTRO_CHOOSE_BASIC          COMPOUND_STRING("Choose a Basic POKéMON\nto place in the Arena.\p")
#define TCG_TEXT_MUST_PLACE_ACTIVE           COMPOUND_STRING("You must place an\nActive POKéMON first!")
#define TCG_TEXT_CANNOT_EVOLVE_TARGET        COMPOUND_STRING("That POKéMON can't\nevolve!")
#define TCG_TEXT_EVOLVE_FIRST_TURN           COMPOUND_STRING("You can't evolve\non the first turn!")
#define TCG_TEXT_EVOLVE_SAME_TURN            COMPOUND_STRING("This POKéMON can't evolve\non the turn it was placed!")
#define TCG_TEXT_EVOLVE_ALREADY              COMPOUND_STRING("This POKéMON already\nevolved this turn!")
#define TCG_TEXT_EVOLVE_POWER_BLOCKED        COMPOUND_STRING("Prehistoric Power\nprevents evolution!")

// --- Shared formatters -------------------------------------------------------
// These are the single source for name/prefix formatting across the battle
// controllers, tcg.c and the TCG effect helpers.
void TcgMessage_GetSideName(u8 side, u8 *out);
void TcgMessage_GetSlotName(u8 side, u8 slot, u8 *out);
void TcgMessage_GetBattlerName(u8 battler, u8 *out);
void TcgMessage_BuildPlayerRetreat(u8 benchSlot, u8 *comeBack, u8 *go);
void TcgMessage_BuildOpponentRetreat(u8 benchSlot, u8 *withdrew, u8 *sentOut);
void TcgMessage_BuildPlayerTrainerResult(u16 cardId, u8 target, const u8 *targetNick, u8 *line);
void TcgMessage_BuildOpponentTrainerResult(u16 cardId, u8 *line);
void TcgMessage_BuildOpponentPlay(u16 cardId, u8 *line);
void TcgMessage_BuildPlayerPlay(u16 cardId, u8 *line);
void TcgMessage_BuildPlayerPlace(u16 cardId, u8 slot, u8 *line);

// --- Sequential message owner -----------------------------------------------
void TcgMessage_Reset(void);
void TcgMessage_Show(u8 windowId, const u8 *text);
bool32 TcgMessage_Queue(u8 windowId, const u8 *text, u16 autoDelay);
bool32 TcgMessage_IsBusy(void);
bool32 TcgMessage_IsPrinting(u8 windowId);
void TcgMessage_PrepareWindow(u8 windowId);
void TcgMessage_Print(u8 windowId, const u8 *text);

void TcgEffect_ResetMessages(void);
void TcgEffect_QueueMessage(const u8 *text);
void TcgEffect_FlushMessages(void);

void TcgUi_ShowMessage(u8 windowId, const u8 *text);
void TcgUi_ShowMessageEx(u8 windowId, const u8 *text, u16 autoDelay);
bool32 TcgUi_IsSuspended(void);
void TcgUi_ClearWindowWithBattleFill(u8 windowId);

#endif // GUARD_TCG_MESSAGE_H
