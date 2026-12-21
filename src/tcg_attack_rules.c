#include "global.h"
#include "tcg.h"
#include "tcg_attack_rules.h"
#include "tcg_hand.h"
#include "tcg_message.h"
#include "tcg_trainer_rules.h"
#include "tcg_field.h"
#include "battle.h"
#include "pokemon.h"
#include "random.h"
#include "string_util.h"
#include "constants/battle.h"
#include "constants/species.h"
#include "constants/tcg_cards.h"

#define RULE(card, slot, dkind, da, db, dc, dd, pkind, pa, pb, pc, pd) \
    { (card), (slot), (dkind), (pkind), \
      { (da), (db), (dc), (dd) }, { (pa), (pb), (pc), (pd) } }

// H4.4: data-driven attack rules for the frozen 21 Bench/switch families and
// the 32 reference discrepancy slots. The generated card row selects the
// handler phase (EFFECT_TCG_RULE_DAMAGE / EFFECT_TCG_RULE_POST); this table
// carries the printed values that the legacy generic effects could not.
static const struct TcgAttackRule sTcgAttackRules[] = {
    // 21 Bench / switch families.
    RULE(CARD_BUTTERFREE, 0, TCG_DMG_NONE, 0, 0, 0, 0,
         TCG_POST_SWITCH_OPP, TCG_COND_ALWAYS, 0, 0, 0),
    RULE(CARD_ARBOK_LV27, 0, TCG_DMG_NONE, 0, 0, 0, 0,
         TCG_POST_SWITCH_OPP, TCG_COND_HEADS, 0, 0, 0),
    RULE(CARD_DARK_ARBOK, 1, TCG_DMG_NONE, 0, 0, 0, 0,
         TCG_POST_BENCH_ALL_OPP, 10, TCG_COND_ALWAYS, TCG_ATTACK_STATUS_POISON, TCG_COND_ALWAYS),
    RULE(CARD_VENOMOTH_LV22, 0, TCG_DMG_NONE, 0, 0, 0, 0,
         TCG_POST_SWITCH_OPP, TCG_COND_ALWAYS, 1, 0, 0),
    RULE(CARD_RAPIDASH_LV30, 1, TCG_DMG_NONE, 0, 0, 0, 0,
         TCG_POST_SWITCH_OPP, TCG_COND_ALWAYS, 0, 0, 0),
    RULE(CARD_DARK_STARMIE, 0, TCG_DMG_NONE, 0, 0, 0, 0,
         TCG_POST_DARK_STARMIE, 20, 0, 0, 0),
    RULE(CARD_ARTICUNO_LV35, 1, TCG_DMG_NONE, 0, 0, 0, 0,
         TCG_POST_BLIZZARD, 10, 0, 0, 0),
    RULE(CARD_RAICHU_LV45, 0, TCG_DMG_NONE, 0, 0, 0, 0,
         TCG_POST_BENCH_CHOOSE, 10, 3, TCG_BENCH_CHOICE_FIXED, 0),
    RULE(CARD_DARK_RAICHU, 0, TCG_DMG_NONE, 0, 0, 0, 0,
         TCG_POST_BENCH_RANDOM_EACH, 10, 3, 0, 0),
    RULE(CARD_ELECTRODE_LV42, 1, TCG_DMG_NONE, 0, 0, 0, 0,
         TCG_POST_CHAIN_LIGHTNING, 10, 0, 0, 0),
    RULE(CARD_DUGTRIO_LV36, 1, TCG_DMG_NONE, 0, 0, 0, 0,
         TCG_POST_BENCH_ALL_OWN, 10, TCG_COND_ALWAYS, 0, 0),
    RULE(CARD_DUGTRIO_LV40, 0, TCG_DMG_NONE, 0, 0, 0, 0,
         TCG_POST_BENCH_CHOOSE, 10, 2, TCG_BENCH_CHOICE_FIXED, 0),
    RULE(CARD_DARK_MACHOKE, 1, TCG_DMG_NONE, 0, 0, 0, 0,
         TCG_POST_SWITCH_OPP, TCG_COND_ALWAYS, 0, 0, 0),
    RULE(CARD_MACHAMP_LV54, 1, TCG_DMG_NONE, 0, 0, 0, 0,
         TCG_POST_SWITCH_OPP, TCG_COND_ALWAYS, 0, 0, 0),
    RULE(CARD_GRAVELER_LV27, 0, TCG_DMG_NONE, 0, 0, 0, 0,
         TCG_POST_BENCH_CHOOSE, 10, 2, TCG_BENCH_CHOICE_TWO_COINS, 0),
    RULE(CARD_GRAVELER_LV28, 1, TCG_DMG_NONE, 0, 0, 0, 0,
         TCG_POST_BENCH_ALL_OWN, 10, TCG_COND_ALWAYS, 0, 0),
    RULE(CARD_DARK_MAROWAK, 0, TCG_DMG_NONE, 0, 0, 0, 0,
         TCG_POST_BENCH_RANDOM_EACH, 10, 3, 1, 0),
    RULE(CARD_PIDGEY_LV8, 0, TCG_DMG_NONE, 0, 0, 0, 0,
         TCG_POST_SWITCH_OPP, TCG_COND_ALWAYS, 0, 0, 0),
    RULE(CARD_PIDGEOTTO_LV36, 0, TCG_DMG_NONE, 0, 0, 0, 0,
         TCG_POST_SWITCH_OPP, TCG_COND_ALWAYS, 0, 0, 0),
    RULE(CARD_PIDGEOT_LV38, 1, TCG_DMG_NONE, 0, 0, 0, 0,
         TCG_POST_SWITCH_OPP, TCG_COND_ALWAYS, 2, 0, 0),
    RULE(CARD_DARK_CLEFABLE, 0, TCG_DMG_NONE, 0, 0, 0, 0,
         TCG_POST_BENCH_ALL_OPP, 10, TCG_COND_HEADS, TCG_ATTACK_STATUS_SLEEP, TCG_COND_HEADS),

    // 32 confirmed reference discrepancies (Poison Vapor and Water Bomb are
    // shared with the Bench list above).
    RULE(CARD_BEEDRILL, 0, TCG_DMG_MULTI_COIN, TCG_COINS_FIXED, 2, 30, 1,
         TCG_POST_NONE, 0, 0, 0, 0),
    RULE(CARD_ARBOK_LV30, 1, TCG_DMG_POISON_BONUS, 10, 0, 0, 0,
         TCG_POST_STATUS_DUAL, TCG_ATTACK_STATUS_POISON, TCG_COND_ALWAYS, TCG_ATTACK_STATUS_NONE, TCG_COND_ALWAYS),
    RULE(CARD_VENOMOTH_LV22, 1, TCG_DMG_NONE, 0, 0, 0, 0,
         TCG_POST_STATUS_DUAL, TCG_ATTACK_STATUS_PARALYSIS, TCG_COND_HEADS, TCG_ATTACK_STATUS_POISON, TCG_COND_TAILS),
    RULE(CARD_VENOMOTH_LV28, 0, TCG_DMG_NONE, 0, 0, 0, 0,
         TCG_POST_STATUS_DUAL, TCG_ATTACK_STATUS_CONFUSION, TCG_COND_HEADS, TCG_ATTACK_STATUS_POISON, TCG_COND_HEADS),
    RULE(CARD_GRIMER_LV10, 1, TCG_DMG_MULTI_COIN, TCG_COINS_FIXED, 1, 20, 0,
         TCG_POST_STATUS_DUAL, TCG_ATTACK_STATUS_PARALYSIS, TCG_COND_SAVED_HEADS, TCG_ATTACK_STATUS_NONE, TCG_COND_ALWAYS),
    RULE(CARD_EXEGGUTOR, 1, TCG_DMG_MULTI_COIN, TCG_COINS_ATTACHED_ENERGY, 0, 20, 1,
         TCG_POST_NONE, 0, 0, 0, 0),
    RULE(CARD_KOFFING_LV13, 0, TCG_DMG_NONE, 0, 0, 0, 0,
         TCG_POST_STATUS_DUAL, TCG_ATTACK_STATUS_POISON, TCG_COND_HEADS, TCG_ATTACK_STATUS_CONFUSION, TCG_COND_TAILS),
    RULE(CARD_DARK_WEEZING, 0, TCG_DMG_MASS_EXPLOSION, 20, 0, 0, 0,
         TCG_POST_MASS_EXPLOSION, 20, 0, 0, 0),
    RULE(CARD_DARK_WEEZING, 1, TCG_DMG_NONE, 0, 0, 0, 0,
         TCG_POST_STATUS_DUAL, TCG_ATTACK_STATUS_POISON, TCG_COND_HEADS, TCG_ATTACK_STATUS_PARALYSIS, TCG_COND_TAILS),
    RULE(CARD_ARCANINE_LV34, 1, TCG_DMG_DAMAGE_COUNTERS, 10, 0, 0, 0,
         TCG_POST_DISCARD_FIRE, 2, TCG_COND_ALWAYS, 0, 0),
    RULE(CARD_DARK_FLAREON, 1, TCG_DMG_MULTI_COIN, TCG_COINS_FIXED, 1, 20, 0,
         TCG_POST_DISCARD_FIRE, 1, TCG_COND_SAVED_HEADS, 0, 0),
    RULE(CARD_DARK_BLASTOISE, 1, TCG_DMG_NONE, 0, 0, 0, 0,
         TCG_POST_ROCKET_TACKLE, 10, 0, 0, 0),
    RULE(CARD_POLIWHIRL_LV30, 0, TCG_DMG_NONE, 0, 0, 0, 0,
         TCG_POST_STATUS_DUAL, TCG_ATTACK_STATUS_CONFUSION, TCG_COND_HEADS, TCG_ATTACK_STATUS_SLEEP, TCG_COND_TAILS),
    RULE(CARD_SEADRA_LV26, 0, TCG_DMG_NONE, 0, 0, 0, 0,
         TCG_POST_BENCH_CHOOSE, 10, 2, TCG_BENCH_CHOICE_EXTRA_WATER, 0),
    RULE(CARD_MAGIKARP_LV10, 1, TCG_DMG_ALL_OR_NOTHING, 2, 0, 0, 0,
         TCG_POST_NONE, 0, 0, 0, 0),
    RULE(CARD_OMASTAR_LV36, 0, TCG_DMG_NONE, 0, 0, 0, 0,
         TCG_POST_OMASTAR_GRIP, 0, 0, 0, 0),
    RULE(CARD_ZAPDOS_LV40, 0, TCG_DMG_NONE, 0, 0, 0, 0,
         TCG_POST_ZAPDOS_THUNDERSTORM, 20, 10, 0, 0),
    RULE(CARD_SANDSLASH_LV35, 0, TCG_DMG_NONE, 0, 0, 0, 0,
         TCG_POST_SAND_VEIL, 0, 0, 0, 0),
    RULE(CARD_SANDSLASH_LV35, 1, TCG_DMG_MULTI_COIN, TCG_COINS_FIXED, 3, 10, 0,
         TCG_POST_SELF_DAMAGE, 10, 1, 0, 0),
    RULE(CARD_MACHAMP_LV54, 0, TCG_DMG_MULTI_COIN, TCG_COINS_DAMAGE_COUNTERS, 0, 10, 0,
         TCG_POST_NONE, 0, 0, 0, 0),
    RULE(CARD_RHYDON_LV37, 0, TCG_DMG_NONE, 0, 0, 0, 0,
         TCG_POST_MOUNTAIN_BREAKER, 0, 0, 0, 0),
    RULE(CARD_RHYDON_LV48, 1, TCG_DMG_NONE, 0, 0, 0, 0,
         TCG_POST_SWITCH_OPP, TCG_COND_ALWAYS, 0, 20, 0),
    RULE(CARD_HAUNTER_LV26, 0, TCG_DMG_POLTERGEIST, 10, 0, 0, 0,
         TCG_POST_NONE, 0, 0, 0, 0),
    RULE(CARD_HAUNTER_LV26, 1, TCG_DMG_NONE, 0, 0, 0, 0,
         TCG_POST_STATUS_DUAL, TCG_ATTACK_STATUS_SLEEP, TCG_COND_HEADS, TCG_ATTACK_STATUS_CONFUSION, TCG_COND_TAILS),
    RULE(CARD_GENGAR_LV40, 0, TCG_DMG_NONE, 0, 0, 0, 0,
         TCG_POST_STATUS_DUAL, TCG_ATTACK_STATUS_SLEEP, TCG_COND_HEADS, TCG_ATTACK_STATUS_CONFUSION, TCG_COND_TAILS),
    RULE(CARD_MEWTWO_LV53, 1, TCG_DMG_NONE, 0, 0, 0, 0,
         TCG_POST_BARRIER, 0, 0, 0, 0),
    RULE(CARD_G_RS_MEWTWO, 0, TCG_DMG_MULTI_COIN, TCG_COINS_DARK_BENCH, 0, 20, 0,
         TCG_POST_NONE, 0, 0, 0, 0),
    RULE(CARD_CHANSEY_LV55, 1, TCG_DMG_NONE, 0, 0, 0, 0,
         TCG_POST_SELF_DAMAGE, 80, 0, 0, 0),
    RULE(CARD_KANGASKHAN_LV36, 1, TCG_DMG_ALL_OR_NOTHING, 2, 0, 0, 0,
         TCG_POST_NONE, 0, 0, 0, 0),
    RULE(CARD_TAUROS_LV35, 0, TCG_DMG_MULTI_COIN, TCG_COINS_FIXED, 1, 10, 0,
         TCG_POST_SWITCH_OPP, TCG_COND_SAVED_TAILS, 0, 0, 0),
    RULE(CARD_LUGIA, 0, TCG_DMG_MULTI_COIN, TCG_COINS_FIXED, 2, 20, 0,
         TCG_POST_NONE, 0, 0, 0, 0),

    // Species-surrogate cards that inherit a Phase 4 attack rule from their
    // donor (and Jigglypuff's shared Double-edge move row).
    RULE(CARD_GYARADOS, 0, TCG_DMG_ALL_OR_NOTHING, 2, 0, 0, 0,
         TCG_POST_NONE, 0, 0, 0, 0),
    RULE(CARD_JIGGLYPUFF_LV12, 1, TCG_DMG_NONE, 0, 0, 0, 0,
         TCG_POST_SELF_DAMAGE, 40, 0, 0, 0),
    RULE(CARD_HOOTHOOT, 0, TCG_DMG_NONE, 0, 0, 0, 0,
         TCG_POST_SWITCH_OPP, TCG_COND_ALWAYS, 0, 0, 0),
    RULE(CARD_HOUNDOOM, 1, TCG_DMG_DAMAGE_COUNTERS, 10, 0, 0, 0,
         TCG_POST_DISCARD_FIRE, 2, TCG_COND_ALWAYS, 0, 0),
    RULE(CARD_NOCTOWL, 1, TCG_DMG_NONE, 0, 0, 0, 0,
         TCG_POST_SWITCH_OPP, TCG_COND_ALWAYS, 2, 0, 0),
    RULE(CARD_TYRANITAR, 0, TCG_DMG_NONE, 0, 0, 0, 0,
         TCG_POST_MOUNTAIN_BREAKER, 0, 0, 0, 0),

    // H4.5 rule-driven redesigns of former generic shield/draw/bench rows.
    RULE(6, 0, TCG_DMG_NONE, 0, 0, 0, 0, TCG_POST_SNIPE_RANDOM, 10, 3, 0, TCG_COND_ALWAYS), // H4.5 Fury Strikes
    RULE(13, 0, TCG_DMG_NONE, 0, 0, 0, 0, TCG_POST_GUARD, 1, 0, TCG_COND_HEADS, 0), // H4.5 Stiffen
    RULE(18, 0, TCG_DMG_NONE, 0, 0, 0, 0, TCG_POST_GUARD, 1, 0, TCG_COND_HEADS, 0), // H4.5 Stiffen
    RULE(24, 0, TCG_DMG_NONE, 0, 0, 0, 0, TCG_POST_DAMAGE_ACTIVE, 10, 0, TCG_COND_ALWAYS, 3), // H4.5 Stare
    RULE(25, 0, TCG_DMG_NONE, 0, 0, 0, 0, TCG_POST_ATTACK_LOCK, TCG_COND_HEADS, 0, 0, 0), // H4.5 Tail Wag
    RULE(26, 1, TCG_DMG_NONE, 0, 0, 0, 0, TCG_POST_SEARCH_DECK, 5, 0, TCG_COND_ALWAYS, 0), // H4.5 Call for Family
    RULE(31, 0, TCG_DMG_NONE, 0, 0, 0, 0, TCG_POST_NEXT_BOOST, 40, TCG_COND_ALWAYS, 0, 0), // H4.5 Focus Energy
    RULE(40, 0, TCG_DMG_NONE, 0, 0, 0, 0, TCG_POST_SNIPE_RANDOM, 10, 2, 0, TCG_COND_ALWAYS), // H4.5 Flitter
    RULE(41, 1, TCG_DMG_NONE, 0, 0, 0, 0, TCG_POST_SEARCH_DECK, 6, 0, TCG_COND_HEADS, 0), // H4.5 Sprout
    RULE(48, 1, TCG_DMG_NONE, 0, 0, 0, 0, TCG_POST_SEARCH_DECK, 6, 0, TCG_COND_ALWAYS, 0), // H4.5 Scatter Spores
    RULE(55, 0, TCG_DMG_NONE, 0, 0, 0, 0, TCG_POST_GUARD, 0, 20, TCG_COND_HEADS, 0), // H4.5 Sway
    RULE(56, 1, TCG_DMG_NONE, 0, 0, 0, 0, TCG_POST_SEARCH_DECK, 6, 0, TCG_COND_ALWAYS, 0), // H4.5 Call for Family
    RULE(59, 0, TCG_DMG_NONE, 0, 0, 0, 0, TCG_POST_SWITCH_OPP, TCG_COND_ALWAYS, 0, 0, 0), // H4.5 Lure
    RULE(61, 1, TCG_DMG_NONE, 0, 0, 0, 0, TCG_POST_GUARD, 0, 20, TCG_COND_ALWAYS, 0), // H4.5 Minimize
    RULE(65, 0, TCG_DMG_NONE, 0, 0, 0, 0, TCG_POST_SWITCH_SELF, TCG_COND_ALWAYS, 0, 0, 0), // H4.5 Teleport
    RULE(75, 0, TCG_DMG_NONE, 0, 0, 0, 0, TCG_POST_NEXT_BOOST, 30, TCG_COND_ALWAYS, 0, 0), // H4.5 Swords Dance
    RULE(80, 0, TCG_DMG_NONE, 0, 0, 0, 0, TCG_POST_GUARD, 0, 10, TCG_COND_ALWAYS, 0), // H4.5 Growl
    RULE(87, 0, TCG_DMG_NONE, 0, 0, 0, 0, TCG_POST_SWITCH_OPP, TCG_COND_ALWAYS, 0, 0, 0), // H4.5 Foxfire
    RULE(88, 0, TCG_DMG_NONE, 0, 0, 0, 0, TCG_POST_SWITCH_OPP, TCG_COND_ALWAYS, 0, 0, 0), // H4.5 Lure
    RULE(89, 0, TCG_DMG_NONE, 0, 0, 0, 0, TCG_POST_MIX_UP, 0, 0, 0, 0), // H4.5 Mix-Up
    RULE(90, 0, TCG_DMG_NONE, 0, 0, 0, 0, TCG_POST_SKIP_DRAW, TCG_COND_ALWAYS, 0, 0, 0), // H4.5 Perplex
    RULE(92, 0, TCG_DMG_NONE, 0, 0, 0, 0, TCG_POST_SEARCH_DECK, 4, 0, TCG_COND_HEADS, 1), // H4.5 Errand-Running
    RULE(101, 1, TCG_DMG_NONE, 0, 0, 0, 0, TCG_POST_GUARD, 2, 0, TCG_COND_HEADS, 0), // H4.5 Agility
    RULE(102, 1, TCG_DMG_NONE, 0, 0, 0, 0, TCG_POST_FLAME_PILLAR, 10, 0, 0, 0), // H4.5 Flame Pillar
    RULE(110, 0, TCG_DMG_NONE, 0, 0, 0, 0, TCG_POST_WILDFIRE, 2, 0, 0, 0), // H4.5 Wildfire
    RULE(111, 0, TCG_DMG_NONE, 0, 0, 0, 0, TCG_POST_DISCARD_FOE_ENERGY, TCG_COND_HEADS, 1, 0, 0), // H4.5 Dry Up
    RULE(113, 1, TCG_DMG_NONE, 0, 0, 0, 0, TCG_POST_GUARD, 2, 0, TCG_COND_HEADS, 0), // H4.5 Withdraw
    RULE(115, 0, TCG_DMG_NONE, 0, 0, 0, 0, TCG_POST_NEXT_BOOST, 20, TCG_COND_ALWAYS, 0, 0), // H4.5 Water Power
    RULE(117, 0, TCG_DMG_NONE, 0, 0, 0, 0, TCG_POST_GUARD, 2, 0, TCG_COND_HEADS, 0), // H4.5 Withdraw
    RULE(119, 1, TCG_DMG_NONE, 0, 0, 0, 0, TCG_POST_GUARD, 0, 20, TCG_COND_HEADS, 0), // H4.5 Mirror Shell
    RULE(123, 0, TCG_DMG_NONE, 0, 0, 0, 0, TCG_POST_TRAINER_LOCK, TCG_COND_ALWAYS, 0, 0, 0), // H4.5 Headache
    RULE(124, 0, TCG_DMG_NONE, 0, 0, 0, 0, TCG_POST_DRAW, 1, TCG_COND_ALWAYS, 1, 1), // H4.5 Dizziness
    RULE(127, 0, TCG_DMG_NONE, 0, 0, 0, 0, TCG_POST_ENERGY_DISCARD_DRAW, 3, 0, 0, 0), // H4.5 Third Eye
    RULE(136, 0, TCG_DMG_NONE, 0, 0, 0, 0, TCG_POST_GUARD, 0, 10, TCG_COND_ALWAYS, 0), // H4.5 Growl
    RULE(140, 1, TCG_DMG_NONE, 0, 0, 0, 0, TCG_POST_GUARD, 0, 20, TCG_COND_ALWAYS, 0), // H4.5 Hide in Shell
    RULE(144, 0, TCG_DMG_NONE, 0, 0, 0, 0, TCG_POST_SEARCH_DECK, 6, 0, TCG_COND_ALWAYS, 0), // H4.5 Call for Family
    RULE(146, 0, TCG_DMG_NONE, 0, 0, 0, 0, TCG_POST_ATTACH_ENERGY, 2, 2, 0, 16), // H4.5 Salt Water
    RULE(148, 0, TCG_DMG_NONE, 0, 0, 0, 0, TCG_POST_GUARD, 0, 30, TCG_COND_HEADS, 0), // H4.5 Hide
    RULE(149, 1, TCG_DMG_NONE, 0, 0, 0, 0, TCG_POST_GUARD, 2, 0, TCG_COND_HEADS, 0), // H4.5 Agility
    RULE(157, 1, TCG_DMG_NONE, 0, 0, 0, 0, TCG_POST_SEARCH_DECK, 3, 0, TCG_COND_ALWAYS, 1), // H4.5 Rapid Evolution
    RULE(164, 0, TCG_DMG_NONE, 0, 0, 0, 0, TCG_POST_NEXT_BOOST, 30, TCG_COND_ALWAYS, 0, 0), // H4.5 Focus Energy
    RULE(174, 0, TCG_DMG_NONE, 0, 0, 0, 0, TCG_POST_SNIPE_RANDOM, 40, 1, 1, TCG_COND_ALWAYS), // H4.5 Ice Breath
    RULE(176, 1, TCG_DMG_NONE, 0, 0, 0, 0, TCG_POST_GUARD, 2, 0, TCG_COND_HEADS, 0), // H4.5 Agility
    RULE(178, 0, TCG_DMG_NONE, 0, 0, 0, 0, TCG_POST_ATTACH_ENERGY, 3, 1, 0, 0), // H4.5 Recharge
    RULE(180, 0, TCG_DMG_NONE, 0, 0, 0, 0, TCG_POST_GUARD, 0, 10, TCG_COND_ALWAYS, 0), // H4.5 Growl
    RULE(181, 0, TCG_DMG_NONE, 0, 0, 0, 0, TCG_POST_GUARD, 0, 10, TCG_COND_ALWAYS, 0), // H4.5 Growl
    RULE(182, 1, TCG_DMG_ALL_OR_NOTHING, 1, 0, 0, 0, TCG_POST_GUARD, 2, 0, TCG_COND_SAVED_HEADS, 0), // H4.5 Fly
    RULE(183, 1, TCG_DMG_ALL_OR_NOTHING, 1, 0, 0, 0, TCG_POST_GUARD, 2, 0, TCG_COND_SAVED_HEADS, 0), // H4.5 Fly
    RULE(186, 0, TCG_DMG_NONE, 0, 0, 0, 0, TCG_POST_SHORT_CIRCUIT, 10, 0, 0, 0), // H4.5 Short Circuit
    RULE(188, 0, TCG_DMG_NONE, 0, 0, 0, 0, TCG_POST_GUARD, 2, 0, TCG_COND_HEADS, 0), // H4.5 Agility
    RULE(194, 0, TCG_DMG_NONE, 0, 0, 0, 0, TCG_POST_DAMAGE_ACTIVE, 10, 10, TCG_COND_ALWAYS, 0), // H4.5 Superconductivity
    RULE(196, 0, TCG_DMG_NONE, 0, 0, 0, 0, TCG_POST_DAMAGE_ACTIVE, 20, 0, TCG_COND_ALWAYS, 2), // H4.5 Microwave
    RULE(198, 1, TCG_DMG_NONE, 0, 0, 0, 0, TCG_POST_DISCARD_FOE_ENERGY, TCG_COND_ALWAYS, 1, 0, 0), // H4.5 Magnetic Lines
    RULE(202, 1, TCG_DMG_NONE, 0, 0, 0, 0, TCG_POST_ATTACH_ENERGY, 3, 1, 0, 1), // H4.5 Energy Spike
    RULE(204, 1, TCG_DMG_NONE, 0, 0, 0, 0, TCG_POST_ENERGY_BOMB, 0, 0, 0, 0), // H4.5 Energy Bomb
    RULE(205, 0, TCG_DMG_NONE, 0, 0, 0, 0, TCG_POST_HALVE_NEXT, 0, 0, 0, 0), // H4.5 Light Screen
    RULE(214, 0, TCG_DMG_NONE, 0, 0, 0, 0, TCG_POST_SNIPE_RANDOM, 70, 1, 2, TCG_COND_ALWAYS), // H4.5 Big Thunder
    RULE(220, 0, TCG_DMG_NONE, 0, 0, 0, 0, TCG_POST_BENCH_CHOOSE, 10, 1, TCG_BENCH_CHOICE_FIXED, TCG_COND_ALWAYS), // H4.5 Dig Under
    RULE(227, 0, TCG_DMG_NONE, 0, 0, 0, 0, TCG_POST_HAND_RESET, 3, 0, 0, 0), // H4.5 Mischief
    RULE(230, 0, TCG_DMG_NONE, 0, 0, 0, 0, TCG_POST_NEXT_BOOST, 30, TCG_COND_HEADS, 0, 0), // H4.5 Focused One Shot
    RULE(233, 1, TCG_DMG_NONE, 0, 0, 0, 0, TCG_POST_DAMAGE_ACTIVE, 20, 0, TCG_COND_HEADS, 0), // H4.5 Focus Blast
    RULE(236, 0, TCG_DMG_NONE, 0, 0, 0, 0, TCG_POST_SWITCH_OPP, TCG_COND_ALWAYS, 0, 0, 0), // H4.5 Drag Off
    RULE(239, 1, TCG_DMG_NONE, 0, 0, 0, 0, TCG_POST_RETURN_FOE_ACTIVE, 0, 0, 0, 0), // H4.5 Fling
    RULE(240, 1, TCG_DMG_NONE, 0, 0, 0, 0, TCG_POST_GUARD, 0, 20, TCG_COND_ALWAYS, 0), // H4.5 Harden
    RULE(244, 0, TCG_DMG_NONE, 0, 0, 0, 0, TCG_POST_GUARD, 0, 30, TCG_COND_ALWAYS, 0), // H4.5 Harden
    RULE(246, 1, TCG_DMG_NONE, 0, 0, 0, 0, TCG_POST_ROCK_BLAST, 2, 20, 0, 0), // H4.5 Rock Blast
    RULE(247, 1, TCG_DMG_NONE, 0, 0, 0, 0, TCG_POST_GUARD, 0, 30, TCG_COND_ALWAYS, 0), // H4.5 Harden
    RULE(249, 0, TCG_DMG_NONE, 0, 0, 0, 0, TCG_POST_GUARD, 0, 20, TCG_COND_ALWAYS, 0), // H4.5 Snivel
    RULE(250, 0, TCG_DMG_NONE, 0, 0, 0, 0, TCG_POST_BONE_TOSS, 30, 10, 0, 0), // H4.5 Bone Toss
    RULE(251, 1, TCG_DMG_NONE, 0, 0, 0, 0, TCG_POST_SEARCH_DECK, 1, 5, TCG_COND_ALWAYS, 0), // H4.5 Call for Friend
    RULE(252, 0, TCG_DMG_NONE, 0, 0, 0, 0, TCG_POST_ATTACK_LOCK, TCG_COND_HEADS, 0, 0, 0), // H4.5 Bone Attack
    RULE(252, 1, TCG_DMG_NONE, 0, 0, 0, 0, TCG_POST_FILL_BENCH_BASIC, 1, 0, 0, 0), // H4.5 Wail
    RULE(255, 0, TCG_DMG_NONE, 0, 0, 0, 0, TCG_POST_BENCH_CHOOSE, 20, 1, TCG_BENCH_CHOICE_FIXED, TCG_COND_ALWAYS), // H4.5 Stretch Kick
    RULE(256, 0, TCG_DMG_NONE, 0, 0, 0, 0, TCG_POST_BENCH_CHOOSE, 10, 1, TCG_BENCH_CHOICE_FIXED, TCG_COND_HEADS), // H4.5 Mach Punch
    RULE(258, 0, TCG_DMG_NONE, 0, 0, 0, 0, TCG_POST_GUARD, 0, 20, TCG_COND_ALWAYS, 0), // H4.5 Leer
    RULE(266, 0, TCG_DMG_NONE, 0, 0, 0, 0, TCG_POST_DAMAGE_ACTIVE, 10, 0, TCG_COND_ALWAYS, 2), // H4.5 Psychic Beam
    RULE(268, 0, TCG_DMG_NONE, 0, 0, 0, 0, TCG_POST_RETURN_SELF, 0, 0, 0, 0), // H4.5 Vanish
    RULE(270, 1, TCG_DMG_NONE, 0, 0, 0, 0, TCG_POST_GUARD, 0, 20, TCG_COND_ALWAYS, 0), // H4.5 Blink
    RULE(274, 0, TCG_DMG_NONE, 0, 0, 0, 0, TCG_POST_SWITCH_SELF, TCG_COND_ALWAYS, 0, 0, 0), // H4.5 Teleport Blast
    RULE(276, 0, TCG_DMG_NONE, 0, 0, 0, 0, TCG_POST_ATTACH_ENERGY, 4, 1, 0, 4), // H4.5 Afternoon Nap
    RULE(281, 1, TCG_DMG_NONE, 0, 0, 0, 0, TCG_POST_DESTINY_BOND, 20, 10, 0, 0), // H4.5 Destiny Bond
    RULE(282, 0, TCG_DMG_NONE, 0, 0, 0, 0, TCG_POST_ATTACK_LOCK, TCG_COND_ALWAYS, 0, 0, 0), // H4.5 Spookify
    RULE(283, 1, TCG_DMG_NONE, 0, 0, 0, 0, TCG_POST_ENERGY_DISCARD_DRAW, 2, 10, 0, 0), // H4.5 Energy Conversion
    RULE(291, 0, TCG_DMG_NONE, 0, 0, 0, 0, TCG_POST_DISCARD_RANDOM_FOE_HAND, TCG_COND_HEADS, 0, 0, 0), // H4.5 Push Aside
    RULE(295, 0, TCG_DMG_NONE, 0, 0, 0, 0, TCG_POST_REORDER_TOP, 3, 0, 0, 0), // H4.5 Prophecy
    RULE(302, 0, TCG_DMG_NONE, 0, 0, 0, 0, TCG_POST_ATTACH_ENERGY, 4, 1, 0, 8), // H4.5 Energy Spike
    RULE(302, 1, TCG_DMG_NONE, 0, 0, 0, 0, TCG_POST_DAMAGE_ACTIVE, 30, 0, TCG_COND_ALWAYS, 0), // H4.5 Telekinesis
    RULE(305, 0, TCG_DMG_NONE, 0, 0, 0, 0, TCG_POST_ATTACH_ENERGY, 4, 2, 0, 0), // H4.5 Energy Absorption
    RULE(306, 0, TCG_DMG_NONE, 0, 0, 0, 0, TCG_POST_ATTACH_ENERGY, 4, 2, 0, 0), // H4.5 Energy Absorption
    RULE(310, 0, TCG_DMG_NONE, 0, 0, 0, 0, TCG_POST_MYSTERY_ATTACK, 0, 0, 0, 0), // H4.5 Mystery Attack
    RULE(311, 1, TCG_DMG_NONE, 0, 0, 0, 0, TCG_POST_DEVOLVE_FOE, 0, 0, 0, 0), // H4.5 Devolution Beam
    RULE(314, 1, TCG_DMG_OWN_DAMAGE, 40, 0, 0, 0, TCG_POST_NONE, 0, 0, 0, 0), // H4.5 Mirror Move
    RULE(315, 1, TCG_DMG_ALL_OR_NOTHING, 1, 0, 0, 0, TCG_POST_GUARD, 2, 0, TCG_COND_SAVED_HEADS, 0), // H4.5 Fly
    RULE(316, 0, TCG_DMG_NONE, 0, 0, 0, 0, TCG_POST_SNIPE_RANDOM, 30, 1, 0, TCG_COND_ALWAYS), // H4.5 Slicing Wind
    RULE(320, 1, TCG_DMG_NONE, 0, 0, 0, 0, TCG_POST_ATTACK_LOCK, TCG_COND_HEADS, 0, 0, 0), // H4.5 Tail Wag
    RULE(321, 1, TCG_DMG_HALF_HP, 0, 0, 0, 0, TCG_POST_NONE, 0, 0, 0, 0), // H4.5 Super Fang
    RULE(325, 1, TCG_DMG_OWN_DAMAGE, 40, 0, 0, 0, TCG_POST_NONE, 0, 0, 0, 0), // H4.5 Mirror Move
    RULE(327, 0, TCG_DMG_NONE, 0, 0, 0, 0, TCG_POST_GUARD, 2, 0, TCG_COND_HEADS, 0), // H4.5 Agility
    RULE(328, 0, TCG_DMG_NONE, 0, 0, 0, 0, TCG_POST_NEXT_BOOST, 40, TCG_COND_ALWAYS, 0, 0), // H4.5 Fly High
    RULE(329, 1, TCG_DMG_NONE, 0, 0, 0, 0, TCG_POST_COPY_FOE_ATTACK, TCG_COND_ALWAYS, 20, 0, 0), // H4.5 Metronome
    RULE(330, 0, TCG_DMG_NONE, 0, 0, 0, 0, TCG_POST_SWITCH_OPP, TCG_COND_ALWAYS, 0, 0, 0), // H4.5 Follow Me
    RULE(331, 0, TCG_DMG_NONE, 0, 0, 0, 0, TCG_POST_COPY_FOE_ATTACK, TCG_COND_ALWAYS, 20, 0, 0), // H4.5 Metronome
    RULE(331, 1, TCG_DMG_NONE, 0, 0, 0, 0, TCG_POST_GUARD, 0, 20, TCG_COND_ALWAYS, 0), // H4.5 Minimize
    RULE(334, 0, TCG_DMG_NONE, 0, 0, 0, 0, TCG_POST_SEARCH_DECK, 2, 0, TCG_COND_HEADS, 0), // H4.5 Friendship Song
    RULE(334, 1, TCG_DMG_NONE, 0, 0, 0, 0, TCG_POST_GUARD, 0, 10, TCG_COND_ALWAYS, 0), // H4.5 Expand
    RULE(337, 0, TCG_DMG_NONE, 0, 0, 0, 0, TCG_POST_GUARD, 0, 10, TCG_COND_ALWAYS, 0), // H4.5 Expand
    RULE(338, 0, TCG_DMG_NONE, 0, 0, 0, 0, TCG_POST_BENCH_CHOOSE, 20, 1, TCG_BENCH_CHOICE_FIXED, TCG_COND_HEADS), // H4.5 Coin Hurl
    RULE(339, 0, TCG_DMG_NONE, 0, 0, 0, 0, TCG_POST_SNIPE_RANDOM, 20, 1, 0, TCG_COND_ALWAYS), // H4.5 Cat Punch
    RULE(340, 1, TCG_DMG_NONE, 0, 0, 0, 0, TCG_POST_CLEAR_PROFIT, 4, 0, 0, 0), // H4.5 Clear Profit
    RULE(341, 0, TCG_DMG_NONE, 0, 0, 0, 0, TCG_POST_DRAW, 1, TCG_COND_HEADS, 0, 0), // H4.5 Pay Day
    RULE(343, 1, TCG_DMG_NONE, 0, 0, 0, 0, TCG_POST_GUARD, 0, 10, TCG_COND_ALWAYS, 0), // H4.5 Pounce
    RULE(344, 0, TCG_DMG_NONE, 0, 0, 0, 0, TCG_POST_SWITCH_OPP, TCG_COND_HEADS, 0, 0, 0), // H4.5 Fascinate
    RULE(345, 0, TCG_DMG_NONE, 0, 0, 0, 0, TCG_POST_SWITCH_OPP, TCG_COND_HEADS, 0, 0, 0), // H4.5 Fascinate
    RULE(348, 0, TCG_DMG_NONE, 0, 0, 0, 0, TCG_POST_GUARD, 0, 10, TCG_COND_ALWAYS, 0), // H4.5 Growl
    RULE(355, 0, TCG_DMG_NONE, 0, 0, 0, 0, TCG_POST_GUARD, 0, 30, TCG_COND_ALWAYS, 0), // H4.5 Scrunch
    RULE(358, 0, TCG_DMG_NONE, 0, 0, 0, 0, TCG_POST_DRAW, 1, TCG_COND_ALWAYS, 1, 2), // H4.5 Fetch
    RULE(364, 0, TCG_DMG_NONE, 0, 0, 0, 0, TCG_POST_ATTACK_LOCK, TCG_COND_HEADS, 0, 0, 0), // H4.5 Tail Wag
    RULE(365, 0, TCG_DMG_NONE, 0, 0, 0, 0, TCG_POST_CHANGE_TYPE_FOE, 0, 0, 0, 0), // H4.5 Conversion 1
    RULE(365, 1, TCG_DMG_NONE, 0, 0, 0, 0, TCG_POST_CHANGE_TYPE_RESIST, 10, 0, 0, 0), // H4.5 Conversion 2
    RULE(366, 1, TCG_DMG_NONE, 0, 0, 0, 0, TCG_POST_CHANGE_TYPE_RESIST, 10, 0, 0, 0), // H4.5 Conversion 2
    RULE(367, 0, TCG_DMG_NONE, 0, 0, 0, 0, TCG_POST_CHANGE_TYPE_FOE, 0, 0, 0, 0), // H4.5 Conversion 1
    RULE(368, 0, TCG_DMG_NONE, 0, 0, 0, 0, TCG_POST_TEXTURE_MAGIC, 1, 0, 0, 0), // H4.5 Texture Magic
    RULE(371, 0, TCG_DMG_NONE, 0, 0, 0, 0, TCG_POST_EAT, 20, 20, 0, 0), // H4.5 Eat
    RULE(380, 0, TCG_DMG_NONE, 0, 0, 0, 0, TCG_POST_GUARD, 0, 20, TCG_COND_ALWAYS, 0), // H4.5 Snivel
    RULE(380, 1, TCG_DMG_NONE, 0, 0, 0, 0, TCG_POST_COPY_FOE_ATTACK, TCG_COND_HEADS, 20, 0, 0), // H4.5 Mini-Metronome
    RULE(435, 0, TCG_DMG_NONE, 0, 0, 0, 0, TCG_POST_SHORT_CIRCUIT, 10, 0, 0, 0), // H4.5 Short Circuit
    RULE(438, 0, TCG_DMG_NONE, 0, 0, 0, 0, TCG_POST_BENCH_CHOOSE, 10, 1, TCG_BENCH_CHOICE_FIXED, TCG_COND_HEADS), // H4.5 Mach Punch
    RULE(440, 1, TCG_DMG_NONE, 0, 0, 0, 0, TCG_POST_SEARCH_DECK, 6, 0, TCG_COND_HEADS, 0), // H4.5 Sprout
    RULE(443, 1, TCG_DMG_NONE, 0, 0, 0, 0, TCG_POST_GUARD, 2, 0, TCG_COND_HEADS, 0), // H4.5 Agility
    RULE(445, 1, TCG_DMG_NONE, 0, 0, 0, 0, TCG_POST_GUARD, 2, 0, TCG_COND_HEADS, 0), // H4.5 Agility
    RULE(448, 0, TCG_DMG_NONE, 0, 0, 0, 0, TCG_POST_DAMAGE_ACTIVE, 10, 0, TCG_COND_ALWAYS, 2), // H4.5 Psychic Beam
    RULE(449, 0, TCG_DMG_NONE, 0, 0, 0, 0, TCG_POST_SNIPE_RANDOM, 30, 1, 0, TCG_COND_ALWAYS), // H4.5 Slicing Wind
    RULE(454, 0, TCG_DMG_NONE, 0, 0, 0, 0, TCG_POST_BENCH_CHOOSE, 20, 1, TCG_BENCH_CHOICE_FIXED, TCG_COND_HEADS), // H4.5 Coin Hurl
    RULE(455, 1, TCG_DMG_NONE, 0, 0, 0, 0, TCG_POST_COPY_FOE_ATTACK, TCG_COND_ALWAYS, 20, 0, 0), // H4.5 Metronome
    RULE(456, 1, TCG_DMG_NONE, 0, 0, 0, 0, TCG_POST_GUARD, 0, 30, TCG_COND_ALWAYS, 0), // H4.5 Harden
    RULE(457, 1, TCG_DMG_NONE, 0, 0, 0, 0, TCG_POST_GUARD, 0, 20, TCG_COND_ALWAYS, 0), // H4.5 Harden
    RULE(459, 0, TCG_DMG_NONE, 0, 0, 0, 0, TCG_POST_GUARD, 0, 20, TCG_COND_HEADS, 0), // H4.5 Sway
};

#undef RULE

static u8 sRuleSavedHeads;
static u8 sRuleSavedTails;
static bool8 sRuleSavedValid;
static s8 sRulePostCoin; // -1 = not flipped, 0 = tails, 1 = heads

static bool8 RuleConditionMet(u8 cond);
static bool8 RulePostCoinHeads(void);

static struct Pokemon *RuleParty(u8 side)
{
    return (side == B_SIDE_PLAYER) ? gParties[B_TRAINER_PLAYER]
                                   : gParties[B_TRAINER_OPPONENT_A];
}

static u8 RuleBattlerSide(u8 battler)
{
    return (battler == B_BATTLER_0 || battler == B_BATTLER_2)
        ? B_SIDE_PLAYER : B_SIDE_OPPONENT;
}

static enum BattlerId RuleActiveBattler(u8 side)
{
    return GetBattlerAtPosition(side == B_SIDE_PLAYER
        ? B_POSITION_PLAYER_LEFT : B_POSITION_OPPONENT_LEFT);
}

static bool8 RuleSlotAlive(u8 side, u8 slot)
{
    struct Pokemon *party = RuleParty(side);

    return slot < MAX_FIELD_POKEMON
        && GetMonData(&party[slot], MON_DATA_SPECIES) != SPECIES_NONE
        && GetMonData(&party[slot], MON_DATA_HP) > 0;
}

static bool8 RuleBenchProtected(u8 side, u8 slot)
{
    struct Pokemon *party = RuleParty(side);
    const struct TcgCardInfo *info;

    if (!RuleSlotAlive(side, slot))
        return TRUE;
    info = GetTcgCardInfo(GetMonCardId(&party[slot]));
    if (info != NULL && info->pokemonPowerId == 28)
        return TRUE; // Go Underground: attack damage only
    if (TcgSideActiveHasPower(side, 24))
        return TRUE; // Aurora Veil
    return FALSE;
}

static void RuleDamageActive(u8 battler, u16 amount)
{
    struct Pokemon *mon;
    u16 hp;

    if (battler >= gBattlersCount || amount == 0)
        return;
    if (gTcgBattleState.attackShield[battler] != 0)
    {
        TcgEffect_ShowText(COMPOUND_STRING("The attack was prevented!"), TRUE);
        return;
    }
    hp = gBattleMons[battler].hp;
    if (hp == 0)
        return;
    hp = (hp > amount) ? (hp - amount) : 0;
    gBattleMons[battler].hp = hp;
    mon = GetBattlerMon(battler);
    TcgCard_SetHp(mon, hp);
}

static void RuleSelfDamage(u8 battler, u16 amount)
{
    if (amount == 0)
        return;
    RuleDamageActive(battler, amount);
    TcgEffect_ShowSelfDamage(RuleBattlerSide(battler), 0, amount, TRUE);
}

static void RuleDamageBench(u8 side, u8 slot, u16 amount)
{
    struct Pokemon *party = RuleParty(side);
    u16 hp;

    if (slot == 0 || slot >= MAX_FIELD_POKEMON || amount == 0)
        return;
    if (RuleBenchProtected(side, slot))
        return;
    hp = GetMonData(&party[slot], MON_DATA_HP);
    TcgCard_SetHp(&party[slot], (hp > amount) ? (hp - amount) : 0);
    TcgEffect_ShowBenchDamage(side, slot, amount, TRUE);
}

static bool8 RuleApplyStatus(u8 battler, u8 kind)
{
    u8 side;
    const u8 *text;

    if (battler >= gBattlersCount || kind == TCG_ATTACK_STATUS_NONE)
        return FALSE;
    if (gBattleMons[battler].hp == 0)
        return FALSE;
    if (gTcgBattleState.attackShield[battler] == 2)
        return FALSE;
    side = RuleBattlerSide(battler);
    if (!TcgSideCanReceiveStatus(side, 0))
        return FALSE;

    if (kind == TCG_ATTACK_STATUS_CONFUSION)
    {
        if (gBattleMons[battler].volatiles.confusionTimer != 0)
            return FALSE;
        TcgStatus_SetConfusion(battler, 3);
        TcgEffect_ShowStatus(side, 0, TCG_TEXT_CONFUSED, TRUE);
        return TRUE;
    }
    if (gBattleMons[battler].status1 != 0)
        return FALSE;
    switch (kind)
    {
    case TCG_ATTACK_STATUS_POISON:
        TcgStatus_Set(battler, STATUS1_POISON);
        text = TCG_TEXT_POISONED;
        break;
    case TCG_ATTACK_STATUS_SLEEP:
        TcgStatus_Set(battler, STATUS1_SLEEP_TURN(2));
        text = TCG_TEXT_ASLEEP;
        break;
    case TCG_ATTACK_STATUS_PARALYSIS:
        TcgStatus_Set(battler, STATUS1_PARALYSIS);
        text = TCG_TEXT_PARALYZED;
        break;
    default:
        return FALSE;
    }
    TcgEffect_ShowStatus(side, 0, text, TRUE);
    return TRUE;
}

static bool8 RuleApplyStatusChecked(u8 battler, u8 kind, u8 cond)
{
    if (!RuleConditionMet(cond))
        return FALSE;
    return RuleApplyStatus(battler, kind);
}

static bool8 RulePostCoinHeads(void)
{
    if (sRulePostCoin < 0)
        sRulePostCoin = TcgCoinFlipDeferred() ? 1 : 0;
    return sRulePostCoin != 0;
}

static bool8 RuleConditionMet(u8 cond)
{
    switch (cond)
    {
    case TCG_COND_ALWAYS:
        return TRUE;
    case TCG_COND_HEADS:
        return RulePostCoinHeads();
    case TCG_COND_TAILS:
        return !RulePostCoinHeads();
    case TCG_COND_SAVED_HEADS:
        return sRuleSavedValid && sRuleSavedHeads > 0;
    case TCG_COND_SAVED_TAILS:
        return sRuleSavedValid && sRuleSavedTails > 0;
    default:
        return FALSE;
    }
}

static bool8 RuleForceSwitchSide(u8 side)
{
    u8 target = 0xFF;

    for (u8 slot = 1; slot < MAX_FIELD_POKEMON; slot++)
    {
        if (RuleSlotAlive(side, slot))
        {
            target = slot;
            break;
        }
    }
    if (target == 0xFF)
        return FALSE;
    if (!TcgForceSwitchSide(side, target))
        return FALSE;
    TcgEffect_ShowSwitch(side, 0, TRUE);
    return TRUE;
}

static bool8 RuleSelfSwitch(u8 side)
{
    return RuleForceSwitchSide(side);
}

static void RuleDamageAllBench(u8 side, u16 amount)
{
    for (u8 slot = 1; slot < MAX_FIELD_POKEMON; slot++)
    {
        if (RuleSlotAlive(side, slot) && !RuleBenchProtected(side, slot))
            RuleDamageBench(side, slot, amount);
    }
}

static void RuleDamageBenchN(u8 side, u16 amount, u8 maxTargets)
{
    u8 done = 0;

    for (u8 slot = 1; slot < MAX_FIELD_POKEMON && done < maxTargets; slot++)
    {
        if (!RuleSlotAlive(side, slot) || RuleBenchProtected(side, slot))
            continue;
        RuleDamageBench(side, slot, amount);
        done++;
    }
}

static u8 RuleAttachedWaterExtra(u8 side)
{
    u8 water = gTcgBattleState.slotEnergyByType[side][0][ENERGY_WATER];

    if (water <= 2)
        return 0;
    water -= 2;
    return (water > 2) ? 2 : water;
}

static void RuleDiscardEnergy(u8 side, u8 slot, u8 count)
{
    if (gTcgBattleState.slotEnergyCount[side][slot] == 0 || count == 0)
        return;
    if (TcgSlotHasEnergyBurn(side, slot))
    {
        DiscardEnergyFromSlot(side, slot, count);
        TcgEffect_ShowEnergyDiscard(side, slot, count, TRUE);
        return;
    }
    if (DiscardEnergyTypeFromSlot(side, slot, ENERGY_FIRE, count))
        TcgEffect_ShowEnergyDiscard(side, slot, count, TRUE);
}

static void RuleDiscardRandomEnergy(u8 side, u8 slot)
{
    u8 total = gTcgBattleState.slotEnergyCount[side][slot];
    u8 pick, seen = 0;

    if (total == 0)
        return;
    pick = Random() % total;
    for (u8 t = 0; t < NUM_ENERGY_TYPES; t++)
    {
        u8 count = gTcgBattleState.slotEnergyByType[side][slot][t];
        if (pick < seen + count)
        {
            gTcgBattleState.slotEnergyByType[side][slot][t]--;
            gTcgBattleState.slotEnergyCount[side][slot]--;
            return;
        }
        seen += count;
    }
    DiscardEnergyFromSlot(side, slot, 1);
}

static void RuleDrawCards(u8 side, u8 count)
{
    u8 drawn = 0;

    for (u8 i = 0; i < count; i++)
    {
        if (side == B_SIDE_PLAYER)
        {
            if (!DrawCardForPlayer())
                break;
        }
        else if (!DrawCardForOpponent())
            break;
        drawn++;
    }
    if (drawn > 0)
        TcgEffect_ShowDraw(side, drawn, TRUE);
    else
        TcgEffect_ShowText(COMPOUND_STRING("The deck is empty!"), TRUE);
}

static bool8 RuleIsDarkPokemonCard(const struct TcgCardInfo *info)
{
    if (info == NULL)
        return FALSE;
    if (info->cardId == CARD_G_RS_MEWTWO)
        return TRUE;
    return TcgTrainerRules_IsDarkEvolution(info->cardId);
}

static u8 RuleCountDarkBench(u8 side)
{
    struct Pokemon *party = RuleParty(side);
    u8 count = 0;

    for (u8 slot = 1; slot < MAX_FIELD_POKEMON; slot++)
    {
        if (!RuleSlotAlive(side, slot))
            continue;
        if (RuleIsDarkPokemonCard(GetTcgCardInfo(GetMonCardId(&party[slot]))))
            count++;
    }
    return count;
}

static u8 RuleCountKoffingWeezing(void)
{
    u8 count = 0;

    for (u8 side = 0; side < NUM_BATTLE_SIDES; side++)
    {
        struct Pokemon *party = RuleParty(side);
        for (u8 slot = 0; slot < MAX_FIELD_POKEMON; slot++)
        {
            const struct TcgCardInfo *info;
            if (!RuleSlotAlive(side, slot))
                continue;
            info = GetTcgCardInfo(GetMonCardId(&party[slot]));
            if (info != NULL && (info->species == SPECIES_KOFFING
             || info->species == SPECIES_WEEZING))
                count++;
        }
    }
    return count;
}

static u8 RuleCountTrainersInOpponentHand(u8 atkSide)
{
    u8 foeSide = atkSide ^ 1;
    u8 count = 0;

    if (foeSide == B_SIDE_PLAYER)
    {
        for (u8 i = 0; i < TcgHand_GetCount(); i++)
        {
            const struct TcgCardInfo *info = GetTcgCardInfo(TcgHand_GetCard(i));
            if (info != NULL && (info->cardType == CARD_TYPE_TRAINER_ITEM
             || info->cardType == CARD_TYPE_TRAINER_SUPPORTER))
                count++;
        }
    }
    else
    {
        for (u8 i = 0; i < gTcgBattleState.opponentHandCount; i++)
        {
            const struct TcgCardInfo *info = GetTcgCardInfo(gTcgBattleState.opponentHand[i]);
            if (info != NULL && (info->cardType == CARD_TYPE_TRAINER_ITEM
             || info->cardType == CARD_TYPE_TRAINER_SUPPORTER))
                count++;
        }
    }
    return count;
}

static u8 RuleFlipCoins(u8 count, u8 *outTails)
{
    u8 heads = 0;
    u8 tails = 0;

    for (u8 i = 0; i < count; i++)
    {
        if (TcgCoinFlipDeferred())
            heads++;
        else
            tails++;
    }
    if (outTails != NULL)
        *outTails = tails;
    return heads;
}


static u16 *RuleDeck(u8 side)
{
    return (side == B_SIDE_PLAYER) ? gTcgBattleState.playerDeckRemaining
                                   : gTcgBattleState.opponentDeckRemaining;
}

static u8 *RuleDeckCountPtr(u8 side)
{
    return (side == B_SIDE_PLAYER) ? &gTcgBattleState.playerDeckRemainingCount
                                   : &gTcgBattleState.opponentDeckRemainingCount;
}

static u8 RuleHandCount(u8 side)
{
    return (side == B_SIDE_PLAYER) ? TcgHand_GetCount() : gTcgBattleState.opponentHandCount;
}

static u16 RuleHandCardAt(u8 side, u8 index)
{
    return (side == B_SIDE_PLAYER) ? TcgHand_GetCard(index)
                                   : gTcgBattleState.opponentHand[index];
}

static void RuleRemoveHandAt(u8 side, u8 index)
{
    if (side == B_SIDE_PLAYER)
    {
        TcgHand_RemoveAt(index);
        return;
    }
    for (u8 i = index; i + 1 < gTcgBattleState.opponentHandCount; i++)
        gTcgBattleState.opponentHand[i] = gTcgBattleState.opponentHand[i + 1];
    gTcgBattleState.opponentHand[--gTcgBattleState.opponentHandCount] = 0;
}

static void RuleAddHandCard(u8 side, u16 cardId)
{
    if (side == B_SIDE_PLAYER)
        TcgHand_AddCard(cardId);
    else
        TcgOpponentHandAdd(cardId);
}

static void RuleShuffleDeck(u8 side)
{
    u16 *deck = RuleDeck(side);
    u8 count = *RuleDeckCountPtr(side);

    for (u8 i = count; i > 1; i--)
    {
        u8 j = (u8)(Random() % i);
        u16 tmp = deck[i - 1];
        deck[i - 1] = deck[j];
        deck[j] = tmp;
    }
}

static u8 RuleFirstEmptyBench(u8 side)
{
    for (u8 slot = 1; slot < MAX_FIELD_POKEMON; slot++)
        if (!RuleSlotAlive(side, slot))
            return slot;
    return 0xFF;
}

static u8 RuleFirstAliveBench(u8 side)
{
    for (u8 slot = 1; slot < MAX_FIELD_POKEMON; slot++)
        if (RuleSlotAlive(side, slot))
            return slot;
    return 0xFF;
}

static bool8 RulePlaceBasicOnBench(u8 side, u8 benchSlot, u16 cardId)
{
    struct Pokemon *party = RuleParty(side);
    u8 trainer = (side == B_SIDE_PLAYER) ? B_TRAINER_PLAYER : B_TRAINER_OPPONENT_A;

    if (benchSlot < 1 || benchSlot >= MAX_FIELD_POKEMON)
        return FALSE;
    DiscardEnergyFromSlot(side, benchSlot, 99);
    CreateTempMonFromCardId(&party[benchSlot], cardId);
    TcgSetFieldCardStack(side, benchSlot, cardId);
    MarkMonPlaced(side, benchSlot);
    TcgField_SyncSlotFromMon(side, benchSlot);
    if (benchSlot >= gPartiesCount[trainer])
        gPartiesCount[trainer] = benchSlot + 1;
    UpdateTcgBenchHealthboxes();
    return TRUE;
}

static bool8 RuleDiscardOneEnergy(u8 side, u8 slot)
{
    if (gTcgBattleState.slotEnergyCount[side][slot] == 0)
        return FALSE;
    DiscardEnergyFromSlot(side, slot, 1);
    return TRUE;
}

static void RulePostGuard(const struct TcgAttackRule *rule, u8 atk)
{
    if (!RuleConditionMet(rule->pp[2]))
    {
        TcgEffect_ShowNoEffect(RuleBattlerSide(atk), 0, TRUE);
        return;
    }
    if (rule->pp[0] == 0)
        gTcgBattleState.defenderBonus[atk] += rule->pp[1];
    else
        gTcgBattleState.attackShield[atk] = rule->pp[0];
    TcgEffect_ShowProtection(RuleBattlerSide(atk), 0, TRUE);
}

static void RulePostNextBoost(const struct TcgAttackRule *rule, u8 atk)
{
    if (!RuleConditionMet(rule->pp[1]))
    {
        TcgEffect_ShowNoEffect(RuleBattlerSide(atk), 0, TRUE);
        return;
    }
    if (gTcgBattleState.nextAttackBoost[atk] + rule->pp[0] > 90)
        gTcgBattleState.nextAttackBoost[atk] = 90;
    else
        gTcgBattleState.nextAttackBoost[atk] += rule->pp[0];
    gTcgBattleState.nextAttackBoostTurn[atk] = gBattleTurnCounter;
    TcgEffect_ShowBoost(RuleBattlerSide(atk), 0, rule->pp[0], TRUE);
}

static void RulePostSwitchSelf(const struct TcgAttackRule *rule, u8 atk)
{
    if (RuleConditionMet(rule->pp[0]))
        RuleSelfSwitch(RuleBattlerSide(atk));
    else
        TcgEffect_ShowNoEffect(RuleBattlerSide(atk), 0, TRUE);
}

static void RulePostAttackLock(const struct TcgAttackRule *rule, u8 atk, u8 def)
{
    if (!RuleConditionMet(rule->pp[0]))
    {
        TcgEffect_ShowNoEffect(RuleBattlerSide(atk), 0, TRUE);
        return;
    }
    gTcgBattleState.attackLockedSide[RuleBattlerSide(def)] = 1;
    TcgEffect_ShowStatus(RuleBattlerSide(def), 0, COMPOUND_STRING(" can't attack\nnext turn!"), TRUE);
}

static void RulePostTrainerLock(const struct TcgAttackRule *rule, u8 atk, u8 def)
{
    if (!RuleConditionMet(rule->pp[0]))
    {
        TcgEffect_ShowNoEffect(RuleBattlerSide(atk), 0, TRUE);
        return;
    }
    gTcgBattleState.trainerLockedSide[RuleBattlerSide(def)] = 1;
    TcgEffect_ShowStatus(RuleBattlerSide(def), 0, COMPOUND_STRING(" can't play\nTrainers next turn!"), TRUE);
}

static void RulePostHalveNext(u8 atk)
{
    gTcgBattleState.halveNextDamage[atk] = 1;
    TcgEffect_ShowProtection(RuleBattlerSide(atk), 0, TRUE);
}

static void RulePostDestinyBond(const struct TcgAttackRule *rule, u8 atk, u8 def)
{
    u8 atkSide = RuleBattlerSide(atk);
    if (!RuleDiscardOneEnergy(atkSide, 0))
    {
        TcgEffect_ShowNoEffect(atkSide, 0, TRUE);
        return;
    }
    gTcgBattleState.defenderBonus[atk] += rule->pp[0];
    RuleDamageActive(def, rule->pp[1]);
    TcgEffect_ShowText(COMPOUND_STRING("Destiny Bond set\na trap!"), TRUE);
}

static void RulePostMixUp(u8 atk, u8 def)
{
    u8 defSide = RuleBattlerSide(def);
    u16 moved[10];
    u8 movedCount = 0;

    for (u8 i = RuleHandCount(defSide); i > 0; i--)
    {
        const struct TcgCardInfo *info = GetTcgCardInfo(RuleHandCardAt(defSide, i - 1));
        if (info != NULL
         && (info->cardType == CARD_TYPE_POKEMON_BASIC
          || info->cardType == CARD_TYPE_POKEMON_STAGE1
          || info->cardType == CARD_TYPE_POKEMON_STAGE2))
        {
            moved[movedCount++] = RuleHandCardAt(defSide, i - 1);
            RuleRemoveHandAt(defSide, i - 1);
        }
    }
    (void)atk;
    if (movedCount == 0)
    {
        TcgEffect_ShowNoEffect(defSide, 0, TRUE);
        return;
    }
    for (u8 i = 0; i < movedCount; i++)
    {
        u16 *deck = RuleDeck(defSide);
        u8 *count = RuleDeckCountPtr(defSide);
        if (*count < DECK_SIZE)
            deck[(*count)++] = moved[i];
        else
            RecordDiscardedCard(defSide, moved[i]);
    }
    RuleShuffleDeck(defSide);
    for (u8 i = 0; i < movedCount; i++)
        RuleDrawCards(defSide, 1);
    TcgEffect_ShowText(COMPOUND_STRING("Foe shuffled hand\nPokemon into deck!"), TRUE);
}

static void RulePostHandReset(const struct TcgAttackRule *rule, u8 atk, u8 def)
{
    u8 defSide = RuleBattlerSide(def);
    u16 *deck = RuleDeck(defSide);
    u8 *count = RuleDeckCountPtr(defSide);
    u8 hand = RuleHandCount(defSide);

    (void)atk;
    for (u8 i = hand; i > 0; i--)
    {
        u16 cid = RuleHandCardAt(defSide, i - 1);
        RuleRemoveHandAt(defSide, i - 1);
        if (*count < DECK_SIZE)
            deck[(*count)++] = cid;
        else
            RecordDiscardedCard(defSide, cid);
    }
    RuleShuffleDeck(defSide);
    RuleDrawCards(defSide, rule->pp[0]);
    TcgEffect_ShowText(COMPOUND_STRING("Foe shuffled hand\nand redrew!"), TRUE);
}

static void RulePostDiscardRandomFoeHand(const struct TcgAttackRule *rule, u8 atk, u8 def)
{
    u8 defSide = RuleBattlerSide(def);
    u8 hand = RuleHandCount(defSide);
    u16 cid;
    u16 *deck;
    u8 *count;

    if (!RuleConditionMet(rule->pp[0]) || hand == 0)
    {
        TcgEffect_ShowNoEffect(RuleBattlerSide(atk), 0, TRUE);
        return;
    }
    cid = RuleHandCardAt(defSide, (u8)(Random() % hand));
    for (u8 i = 0; i < hand; i++)
    {
        if (RuleHandCardAt(defSide, i) == cid)
        {
            RuleRemoveHandAt(defSide, i);
            break;
        }
    }
    deck = RuleDeck(defSide);
    count = RuleDeckCountPtr(defSide);
    if (*count < DECK_SIZE)
        deck[(*count)++] = cid;
    else
        RecordDiscardedCard(defSide, cid);
    RuleShuffleDeck(defSide);
    TcgEffect_ShowText(COMPOUND_STRING("Foe card was\nshuffled into deck!"), TRUE);
}

static void RulePostReorderTop(const struct TcgAttackRule *rule, u8 atk)
{
    u8 side = RuleBattlerSide(atk);
    u16 *deck = RuleDeck(side);
    u8 count = *RuleDeckCountPtr(side);
    u8 top = count > rule->pp[0] ? rule->pp[0] : count;
    u16 tmp[8];
    u8 n = 0;

    if (top == 0)
    {
        TcgEffect_ShowNoEffect(side, 0, TRUE);
        return;
    }
    for (u8 i = 0; i < top; i++)
        tmp[i] = deck[i];
    for (u8 pass = 0; pass < 2; pass++)
    {
        for (u8 i = 0; i < top; i++)
        {
            const struct TcgCardInfo *info = GetTcgCardInfo(tmp[i]);
            bool8 trainer = (pass == 0 && info != NULL
                && (info->cardType == CARD_TYPE_TRAINER_ITEM
                 || info->cardType == CARD_TYPE_TRAINER_SUPPORTER));
            bool8 other = (pass == 1 && !(info != NULL
                && (info->cardType == CARD_TYPE_TRAINER_ITEM
                 || info->cardType == CARD_TYPE_TRAINER_SUPPORTER)));
            if (trainer || other)
                deck[n++] = tmp[i];
        }
    }
    TcgEffect_ShowText(COMPOUND_STRING("Top cards were\nreordered!"), TRUE);
}

static void RulePostSkipDraw(const struct TcgAttackRule *rule, u8 atk, u8 def)
{
    if (!RuleConditionMet(rule->pp[0]))
    {
        TcgEffect_ShowNoEffect(RuleBattlerSide(atk), 0, TRUE);
        return;
    }
    gTcgBattleState.skipDrawSide[RuleBattlerSide(def)] = 1;
    TcgEffect_ShowStatus(RuleBattlerSide(def), 0, COMPOUND_STRING(" will skip\ntheir next draw!"), TRUE);
}

static void RulePostReturnSelf(u8 atk)
{
    if (TcgReturnSlotToHand(RuleBattlerSide(atk), 0))
        TcgEffect_ShowText(COMPOUND_STRING("Returned to\nhand!"), TRUE);
    else
        TcgEffect_ShowNoEffect(RuleBattlerSide(atk), 0, TRUE);
}

static void RulePostChangeTypeFoe(u8 atk, u8 def)
{
    u8 atkSide = RuleBattlerSide(atk);
    u8 defSide = RuleBattlerSide(def);
    u8 newType = TcgSlotEffectiveType(defSide, 0);

    if (newType >= NUM_ENERGY_TYPES)
    {
        TcgEffect_ShowNoEffect(atkSide, 0, TRUE);
        return;
    }
    gTcgBattleState.slotTypeOverride[atkSide][0] = newType + 1;
    TcgEffect_ShowText(COMPOUND_STRING("Type copied from\nthe foe!"), TRUE);
}

static void RulePostChangeTypeResist(const struct TcgAttackRule *rule, u8 atk, u8 def)
{
    u8 atkSide = RuleBattlerSide(atk);
    u8 current = TcgSlotEffectiveType(atkSide, 0);
    u8 next = (u8)((current + 1) % NUM_ENERGY_TYPES);

    gTcgBattleState.slotTypeOverride[atkSide][0] = next + 1;
    gTcgBattleState.defenderBonus[atk] += rule->pp[0];
    TcgEffect_ShowProtection(atkSide, 0, TRUE);
    (void)def;
}

static void RulePostTextureMagic(const struct TcgAttackRule *rule, u8 atk, u8 def)
{
    u8 atkSide = RuleBattlerSide(atk);
    u8 defSide = RuleBattlerSide(def);
    u8 newType = TcgSlotEffectiveType(defSide, 0);

    if (newType < NUM_ENERGY_TYPES)
        gTcgBattleState.slotTypeOverride[atkSide][0] = newType + 1;
    RuleDrawCards(atkSide, rule->pp[0]);
    TcgEffect_ShowText(COMPOUND_STRING("Texture copied\nand drew a card!"), TRUE);
}

static void RulePostWildfire(const struct TcgAttackRule *rule, u8 atk, u8 def)
{
    u8 atkSide = RuleBattlerSide(atk);
    u8 defSide = RuleBattlerSide(def);
    u8 fire = gTcgBattleState.slotEnergyByType[atkSide][0][ENERGY_FIRE];
    u8 count = fire > rule->pp[0] ? rule->pp[0] : fire;
    u16 *deck = RuleDeck(defSide);
    u8 *deckCount = RuleDeckCountPtr(defSide);

    if (count == 0)
    {
        TcgEffect_ShowNoEffect(atkSide, 0, TRUE);
        return;
    }
    gTcgBattleState.slotEnergyByType[atkSide][0][ENERGY_FIRE] -= count;
    gTcgBattleState.slotEnergyCount[atkSide][0] -= count;
    for (u8 i = 0; i < count && *deckCount > 0; i++)
    {
        u16 cid = deck[0];
        for (u8 j = 0; j + 1 < *deckCount; j++)
            deck[j] = deck[j + 1];
        deck[--(*deckCount)] = 0;
        RecordDiscardedCard(defSide, cid);
    }
    TcgEffect_ShowEnergyDiscard(atkSide, 0, count, TRUE);
}

static void RulePostDiscardFoeEnergy(const struct TcgAttackRule *rule, u8 atk, u8 def)
{
    u8 defSide = RuleBattlerSide(def);

    if (!RuleConditionMet(rule->pp[0]) || gTcgBattleState.slotEnergyCount[defSide][0] == 0)
    {
        TcgEffect_ShowNoEffect(RuleBattlerSide(atk), 0, TRUE);
        return;
    }
    {
        u8 count = rule->pp[1];
        if (count > gTcgBattleState.slotEnergyCount[defSide][0])
            count = gTcgBattleState.slotEnergyCount[defSide][0];
        DiscardEnergyFromSlot(defSide, 0, count);
        TcgEffect_ShowEnergyDiscard(defSide, 0, count, TRUE);
    }
}

static void RulePostShortCircuit(const struct TcgAttackRule *rule, u8 atk, u8 def)
{
    u8 defSide = RuleBattlerSide(def);
    u8 water = gTcgBattleState.slotEnergyByType[defSide][0][ENERGY_WATER];
    u16 dmg = (u16)water * rule->pp[0];

    if (dmg == 0)
    {
        TcgEffect_ShowNoEffect(RuleBattlerSide(atk), 0, TRUE);
        return;
    }
    RuleDamageActive(def, dmg);
    TcgEffect_ShowText(COMPOUND_STRING("Water Energy took\nthe hit!"), TRUE);
}

static void RulePostAttachEnergy(const struct TcgAttackRule *rule, u8 atk)
{
    u8 side = RuleBattlerSide(atk);
    u8 target = (rule->pp[3] & 1) ? RuleFirstAliveBench(side) : 0;
    u8 type = rule->pp[0];
    u8 count = rule->pp[1];

    if ((rule->pp[3] & 0x10) && !TcgCoinFlipDeferred())
    {
        TcgEffect_ShowNoEffect(side, 0, TRUE);
        return;
    }
    if (target == 0xFF)
        target = 0;
    if (type < NUM_ENERGY_TYPES)
    {
        gTcgBattleState.slotEnergyByType[side][target][type] += count;
        gTcgBattleState.slotEnergyCount[side][target] += count;
        TcgEffect_ShowEnergyAttach(side, target, count, TRUE);
    }
    if (rule->pp[3] & 4)
    {
        struct Pokemon *party = RuleParty(side);
        u16 hp = GetMonData(&party[target], MON_DATA_HP);
        u16 maxHp = GetMonData(&party[target], MON_DATA_MAX_HP);
        if (hp > 0 && hp < maxHp)
        {
            hp += 10;
            if (hp > maxHp)
                hp = maxHp;
            TcgCard_SetHp(&party[target], hp);
            if (target == 0)
                gBattleMons[atk].hp = hp;
            TcgEffect_ShowHeal(side, target, 10, TRUE);
        }
    }
    if (rule->pp[3] & 8)
        RuleDrawCards(side, 1);
}

static void RulePostEnergyDiscardDraw(const struct TcgAttackRule *rule, u8 atk)
{
    u8 side = RuleBattlerSide(atk);

    if (!RuleDiscardOneEnergy(side, 0))
    {
        TcgEffect_ShowNoEffect(side, 0, TRUE);
        return;
    }
    TcgEffect_ShowEnergyDiscard(side, 0, 1, TRUE);
    RuleDrawCards(side, rule->pp[0]);
    if (rule->pp[1] > 0)
    {
        u16 amount = rule->pp[1];
        u16 hp = gBattleMons[atk].hp;
        hp = (hp > amount) ? (hp - amount) : 0;
        gBattleMons[atk].hp = hp;
        TcgCard_SetHp(GetBattlerMon(atk), hp);
        TcgEffect_ShowSelfDamage(side, 0, amount, TRUE);
    }
}

static void RulePostSnipeRandom(const struct TcgAttackRule *rule, u8 atk, u8 def)
{
    u8 atkSide = RuleBattlerSide(atk);
    u8 defSide = RuleBattlerSide(def);
    u8 sideList[8], slotList[8];
    u8 total = 0, hits = rule->pp[1];

    if (!RuleConditionMet(rule->pp[3]))
    {
        TcgEffect_ShowNoEffect(atkSide, 0, TRUE);
        return;
    }
    if (rule->pp[2] == 0 || rule->pp[2] == 2)
    {
        for (u8 s = 0; s < MAX_FIELD_POKEMON; s++)
        {
            if (s == 0) continue;
            if (RuleSlotAlive(defSide, s))
            {
                sideList[total] = defSide;
                slotList[total++] = s;
            }
        }
        if (rule->pp[2] == 0 && RuleSlotAlive(defSide, 0))
        {
            sideList[total] = defSide;
            slotList[total++] = 0;
        }
        if (rule->pp[2] == 2)
        {
            for (u8 s = 0; s < MAX_FIELD_POKEMON; s++)
            {
                if (!RuleSlotAlive(atkSide, s) || (atkSide == RuleBattlerSide(atk) && s == 0))
                    continue;
                if (atkSide == RuleBattlerSide(atk) && s == 0)
                    continue;
                sideList[total] = atkSide;
                slotList[total++] = s;
            }
            // Include the opponent Active as well (Big Thunder hits any other Pokemon).
            if (atkSide == RuleBattlerSide(atk) && RuleSlotAlive(defSide, 0))
            {
                sideList[total] = defSide;
                slotList[total++] = 0;
            }
        }
    }
    else
    {
        for (u8 s = 0; s < MAX_FIELD_POKEMON; s++)
        {
            if (RuleSlotAlive(atkSide, s))
            {
                sideList[total] = atkSide;
                slotList[total++] = s;
            }
        }
    }
    if (total == 0)
    {
        TcgEffect_ShowNoEffect(atkSide, 0, TRUE);
        return;
    }
    for (u8 i = total; i > 1; i--)
    {
        u8 j = (u8)(Random() % i);
        u8 ts = sideList[i - 1]; u8 tl = slotList[i - 1];
        sideList[i - 1] = sideList[j]; slotList[i - 1] = slotList[j];
        sideList[j] = ts; slotList[j] = tl;
    }
    if (hits > total)
        hits = total;
    for (u8 i = 0; i < hits; i++)
    {
        u8 side = sideList[i], slot = slotList[i];
        if (slot == 0)
        {
            enum BattlerId battler = RuleActiveBattler(side);
            u16 hpBefore = gBattleMons[battler].hp;

            RuleDamageActive(battler, rule->pp[0]);
            if (gBattleMons[battler].hp < hpBefore)
                TcgEffect_ShowBenchDamage(side, 0, hpBefore - gBattleMons[battler].hp, TRUE);
        }
        else
            RuleDamageBench(side, slot, rule->pp[0]);
    }
}

static void RulePostDamageActive(const struct TcgAttackRule *rule, u8 atk, u8 def)
{
    u8 defSide = RuleBattlerSide(def);
    u16 dmg = rule->pp[0];

    if (!RuleConditionMet(rule->pp[2]))
    {
        TcgEffect_ShowNoEffect(RuleBattlerSide(atk), 0, TRUE);
        return;
    }
    if (rule->pp[1] > 0 && gTcgBattleState.slotEnergyCount[defSide][0] > 0)
        dmg += rule->pp[1];
    if (dmg > 0)
    {
        RuleDamageActive(def, dmg);
        TcgEffect_ShowStatus(defSide, 0, COMPOUND_STRING(" took the hit!"), TRUE);
    }
    if (rule->pp[3] == 1 || (rule->pp[3] == 2 && TcgCoinFlipDeferred()))
        RulePostDiscardFoeEnergy(&(struct TcgAttackRule){ .pp = { TCG_COND_ALWAYS, 1 } }, atk, def);
    else if (rule->pp[3] == 3)
        gTcgBattleState.powerBlockedSide[defSide] = 1;
}

static void RulePostCopyFoeAttack(const struct TcgAttackRule *rule, u8 atk, u8 def)
{
    u8 defSide = RuleBattlerSide(def);
    const struct TcgCardInfo *info = GetTcgCardInfo(GetMonCardId(GetBattlerMon(def)));
    u16 dmg = 0;

    if (!RuleConditionMet(rule->pp[0]))
    {
        TcgEffect_ShowNoEffect(RuleBattlerSide(atk), 0, TRUE);
        return;
    }
    if (info != NULL)
    {
        dmg = info->move1Damage > info->move2Damage ? info->move1Damage : info->move2Damage;
    }
    if (dmg < rule->pp[1])
        dmg = rule->pp[1];
    RuleDamageActive(def, dmg);
    TcgEffect_ShowStatus(defSide, 0, COMPOUND_STRING(" was hit back!"), TRUE);
}

static void RulePostMysteryAttack(u8 atk, u8 def)
{
    u16 dmg = (u16)((Random() % 3 + 1) * 10);
    u8 kind = (u8)(Random() % 4 + 1);

    RuleDamageActive(def, dmg);
    if (RuleSlotAlive(RuleBattlerSide(def), 0))
    {
        if (kind == 1) RuleApplyStatus(def, TCG_ATTACK_STATUS_POISON);
        else if (kind == 2) RuleApplyStatus(def, TCG_ATTACK_STATUS_SLEEP);
        else if (kind == 3) RuleApplyStatus(def, TCG_ATTACK_STATUS_PARALYSIS);
        else RuleApplyStatus(def, TCG_ATTACK_STATUS_CONFUSION);
    }
    TcgEffect_ShowText(COMPOUND_STRING("A mysterious\nattack landed!"), TRUE);
    (void)atk;
}

static void RulePostFillBenchBasic(const struct TcgAttackRule *rule, u8 atk)
{
    for (u8 s = 0; s < NUM_BATTLE_SIDES; s++)
    {
        for (u8 n = 0; n < rule->pp[0]; n++)
        {
            u8 benchSlot = RuleFirstEmptyBench(s);
            u16 *deck = RuleDeck(s);
            u8 *count = RuleDeckCountPtr(s);
            u8 found = 0xFF;
            if (benchSlot == 0xFF)
                break;
            for (u8 i = 0; i < *count; i++)
            {
                const struct TcgCardInfo *info = GetTcgCardInfo(deck[i]);
                if (info != NULL && info->cardType == CARD_TYPE_POKEMON_BASIC
                 && info->species != SPECIES_NONE)
                {
                    found = i;
                    break;
                }
            }
            if (found == 0xFF)
                break;
            {
                u16 cid = deck[found];
                for (u8 i = found; i + 1 < *count; i++)
                    deck[i] = deck[i + 1];
                deck[--(*count)] = 0;
                RulePlaceBasicOnBench(s, benchSlot, cid);
            }
        }
    }
    TcgEffect_ShowText(COMPOUND_STRING("Both players filled\ntheir Bench!"), TRUE);
}

static bool8 RuleSearchDeckCard(const struct TcgAttackRule *rule, u8 side, u16 attackerSpecies, u8 *outIndex)
{
    u16 *deck = RuleDeck(side);
    u8 count = *RuleDeckCountPtr(side);
    u8 matches[20];
    u8 matchCount = 0;

    for (u8 i = 0; i < count; i++)
    {
        const struct TcgCardInfo *info = GetTcgCardInfo(deck[i]);
        bool8 ok = FALSE;
        if (info == NULL)
            continue;
        switch (rule->pp[0])
        {
        case 0: ok = info->cardType == CARD_TYPE_POKEMON_BASIC && info->species != SPECIES_NONE
                  && info->species == rule->pp[1]; break;
        case 1: ok = info->cardType == CARD_TYPE_POKEMON_BASIC && info->species != SPECIES_NONE
                  && info->energyType == rule->pp[1]; break;
        case 2: ok = info->cardType == CARD_TYPE_POKEMON_BASIC && info->species != SPECIES_NONE; break;
        case 3: ok = info->species == SPECIES_GYARADOS
                  && (info->cardType == CARD_TYPE_POKEMON_STAGE1 || info->cardType == CARD_TYPE_POKEMON_STAGE2); break;
        case 4: ok = info->cardType == CARD_TYPE_TRAINER_ITEM || info->cardType == CARD_TYPE_TRAINER_SUPPORTER; break;
        case 5: ok = info->cardType == CARD_TYPE_POKEMON_BASIC
                  && (info->species == SPECIES_NIDORAN_F || info->species == SPECIES_NIDORAN_M); break;
        case 6: ok = info->cardType == CARD_TYPE_POKEMON_BASIC && info->species != SPECIES_NONE
                  && info->species == attackerSpecies; break;
        default: break;
        }
        if (ok)
            matches[matchCount++] = i;
    }
    if (matchCount == 0)
        return FALSE;
    *outIndex = (rule->pp[0] == 2) ? matches[Random() % matchCount] : matches[0];
    return TRUE;
}

static void RulePostSearchDeck(const struct TcgAttackRule *rule, u8 atk)
{
    u8 side = RuleBattlerSide(atk);
    u8 attackerSpecies = SPECIES_NONE;
    const struct TcgCardInfo *atkInfo = GetTcgCardInfo(GetMonCardId(GetBattlerMon(atk)));
    u8 index;
    u8 toBench = (rule->pp[0] != 3 && rule->pp[0] != 4);
    u8 benchSlot = toBench ? RuleFirstEmptyBench(side) : 0;

    if (atkInfo != NULL)
        attackerSpecies = atkInfo->species;
    if ((toBench && benchSlot == 0xFF)
     || (rule->pp[3] == 1 && RuleHandCount(side) >= TCG_HAND_MAX))
    {
        TcgEffect_ShowNoEffect(side, 0, TRUE);
        return;
    }
    if (!RuleConditionMet(rule->pp[2]) || !RuleSearchDeckCard(rule, side, attackerSpecies, &index))
    {
        TcgEffect_ShowNoEffect(side, 0, TRUE);
        return;
    }
    {
        u16 *deck = RuleDeck(side);
        u8 *count = RuleDeckCountPtr(side);
        u16 cid = deck[index];
        for (u8 i = index; i + 1 < *count; i++)
            deck[i] = deck[i + 1];
        deck[--(*count)] = 0;
        RuleShuffleDeck(side);
        if (toBench && rule->pp[3] == 0)
        {
            RulePlaceBasicOnBench(side, benchSlot, cid);
            TcgEffect_ShowText(COMPOUND_STRING("A Basic POKéMON\nwas placed!"), TRUE);
        }
        else
        {
            RuleAddHandCard(side, cid);
            TcgEffect_ShowDraw(side, 1, TRUE);
        }
    }
}

static void RulePostDraw(const struct TcgAttackRule *rule, u8 atk)
{
    u8 side = RuleBattlerSide(atk);
    u8 count = rule->pp[0];

    if (!RuleConditionMet(rule->pp[1]))
    {
        TcgEffect_ShowNoEffect(side, 0, TRUE);
        return;
    }
    if (rule->pp[3] == 1 && gBattleMons[atk].volatiles.confusionTimer > 0)
        count += rule->pp[2];
    else if (rule->pp[3] == 2 && gBattleMons[atk].hp >= gBattleMons[atk].maxHP)
        count += rule->pp[2];
    RuleDrawCards(side, count);
}

static void RulePostClearProfit(const struct TcgAttackRule *rule, u8 atk)
{
    u8 side = RuleBattlerSide(atk);
    u8 heads = 0;

    while (heads < rule->pp[0] && TcgCoinFlipDeferred())
        heads++;
    if (heads == 0)
        TcgEffect_ShowNoEffect(side, 0, TRUE);
    else
        RuleDrawCards(side, heads);
}

static void RulePostBoneToss(const struct TcgAttackRule *rule, u8 atk, u8 def)
{
    if (TcgCoinFlipDeferred())
    {
        RuleDamageActive(def, rule->pp[0]);
    }
    else
    {
        u8 slot = RuleFirstAliveBench(RuleBattlerSide(def));
        if (slot != 0xFF)
            RuleDamageBench(RuleBattlerSide(def), slot, rule->pp[1]);
        else
            TcgEffect_ShowNoEffect(RuleBattlerSide(atk), 0, TRUE);
    }
}

static void RulePostFlamePillar(const struct TcgAttackRule *rule, u8 atk, u8 def)
{
    u8 atkSide = RuleBattlerSide(atk);
    u8 benchSlot = RuleFirstAliveBench(RuleBattlerSide(def));

    if (!RuleDiscardOneEnergy(atkSide, 0) || benchSlot == 0xFF)
    {
        TcgEffect_ShowNoEffect(atkSide, 0, TRUE);
        return;
    }
    TcgEffect_ShowEnergyDiscard(atkSide, 0, 1, TRUE);
    RuleDamageBench(RuleBattlerSide(def), benchSlot, rule->pp[0]);
}

static void RulePostEnergyBomb(u8 atk)
{
    u8 side = RuleBattlerSide(atk);
    u8 total = gTcgBattleState.slotEnergyCount[side][0];
    u8 benchSlot = RuleFirstAliveBench(side);

    if (total == 0)
    {
        TcgEffect_ShowNoEffect(side, 0, TRUE);
        return;
    }
    if (benchSlot == 0xFF)
    {
        DiscardEnergyFromSlot(side, 0, 99);
        TcgEffect_ShowEnergyDiscard(side, 0, total, TRUE);
        return;
    }
    for (u8 t = 0; t < NUM_ENERGY_TYPES; t++)
    {
        gTcgBattleState.slotEnergyByType[side][benchSlot][t] += gTcgBattleState.slotEnergyByType[side][0][t];
        gTcgBattleState.slotEnergyByType[side][0][t] = 0;
    }
    gTcgBattleState.slotEnergyCount[side][benchSlot] += total;
    gTcgBattleState.slotEnergyCount[side][0] = 0;
    TcgEffect_ShowEnergyAttach(side, benchSlot, total, TRUE);
}

static void RulePostReturnFoeActive(u8 atk, u8 def)
{
    u8 defSide = RuleBattlerSide(def);
    if (TcgReturnSlotToHand(defSide, 0))
        TcgEffect_ShowText(COMPOUND_STRING("Foe Active was\nreturned to hand!"), TRUE);
    else
        TcgEffect_ShowNoEffect(RuleBattlerSide(atk), 0, TRUE);
}

static void RulePostEat(const struct TcgAttackRule *rule, u8 atk, u8 def)
{
    u8 side = RuleBattlerSide(atk);
    u16 hp = gBattleMons[atk].hp;
    u16 maxHp = gBattleMons[atk].maxHP;

    if (hp < maxHp)
    {
        u16 heal = rule->pp[0];
        hp = (hp + heal > maxHp) ? maxHp : (u16)(hp + heal);
        gBattleMons[atk].hp = hp;
        TcgCard_SetHp(GetBattlerMon(atk), hp);
        TcgEffect_ShowHeal(side, 0, rule->pp[0], TRUE);
    }
    else
    {
        RuleDamageActive(def, rule->pp[1]);
        TcgEffect_ShowText(COMPOUND_STRING("Snorlax ate and\nstruck back!"), TRUE);
    }
}

static void RulePostRockBlast(const struct TcgAttackRule *rule, u8 atk, u8 def)
{
    u8 side = RuleBattlerSide(atk);
    u8 available = gTcgBattleState.slotEnergyByType[side][0][ENERGY_FIGHTING];
    u8 count = available > rule->pp[0] ? rule->pp[0] : available;

    if (count == 0 || RuleFirstAliveBench(RuleBattlerSide(def)) == 0xFF)
    {
        TcgEffect_ShowNoEffect(side, 0, TRUE);
        return;
    }
    DiscardEnergyFromSlot(side, 0, count);
    TcgEffect_ShowEnergyDiscard(side, 0, count, TRUE);
    RuleDamageBenchN(RuleBattlerSide(def), rule->pp[1], count);
}

u16 TcgAttackRules_Count(void)
{
    return ARRAY_COUNT(sTcgAttackRules);
}

const struct TcgAttackRule *TcgAttackRules_GetByIndex(u16 index)
{
    if (index >= ARRAY_COUNT(sTcgAttackRules))
        return NULL;
    return &sTcgAttackRules[index];
}

const struct TcgAttackRule *TcgAttackRules_Get(u16 cardId, u8 moveSlot)
{
    for (u32 i = 0; i < ARRAY_COUNT(sTcgAttackRules); i++)
        if (sTcgAttackRules[i].cardId == cardId
         && sTcgAttackRules[i].moveSlot == moveSlot)
            return &sTcgAttackRules[i];
    return NULL;
}

u8 TcgAttackRules_GetSavedHeads(void)
{
    return sRuleSavedValid ? sRuleSavedHeads : 0;
}

u8 TcgAttackRules_GetSavedTails(void)
{
    return sRuleSavedValid ? sRuleSavedTails : 0;
}

void TcgAttackRules_ResetSaved(void)
{
    sRuleSavedHeads = 0;
    sRuleSavedTails = 0;
    sRuleSavedValid = FALSE;
    sRulePostCoin = -1;
}

bool8 TcgAttackRules_IsBenchOnly(u16 cardId, u8 moveSlot)
{
    const struct TcgAttackRule *rule = TcgAttackRules_Get(cardId, moveSlot);
    const struct TcgCardInfo *info = GetTcgCardInfo(cardId);
    u16 dmg;

    if (rule == NULL || info == NULL)
        return FALSE;
    dmg = (moveSlot == 0) ? info->move1Damage : info->move2Damage;
    if (dmg > 0)
        return FALSE;
    return rule->postKind == TCG_POST_DARK_STARMIE
        || rule->postKind == TCG_POST_BENCH_CHOOSE;
}

bool8 TcgAttackRules_CanUse(const struct TcgAttackRule *rule, u8 side, u8 slot)
{
    if (rule == NULL || side >= NUM_BATTLE_SIDES)
        return TRUE;
    switch (rule->postKind)
    {
    case TCG_POST_BARRIER:
        return gTcgBattleState.slotEnergyByType[side][slot][ENERGY_PSYCHIC] > 0;
    case TCG_POST_DISCARD_FIRE:
        if (rule->pp[1] == TCG_COND_ALWAYS)
            return gTcgBattleState.slotEnergyByType[side][slot][ENERGY_FIRE] >= rule->pp[0];
        return TRUE;
    case TCG_POST_SWITCH_SELF:
    case TCG_POST_RETURN_SELF:
        return RuleFirstAliveBench(side) != 0xFF;
    case TCG_POST_RETURN_FOE_ACTIVE:
        return RuleFirstAliveBench(side ^ 1) != 0xFF && RuleHandCount(side ^ 1) < TCG_HAND_MAX;
    case TCG_POST_DESTINY_BOND:
    case TCG_POST_ENERGY_DISCARD_DRAW:
        return gTcgBattleState.slotEnergyCount[side][slot] > 0;
    case TCG_POST_DISCARD_FOE_ENERGY:
        return gTcgBattleState.slotEnergyCount[side ^ 1][0] > 0;
    default:
        return TRUE;
    }
}

s32 TcgAttackRules_ModifyDamage(const struct TcgAttackRule *rule, u8 battlerAtk,
                                u8 battlerDef, s32 dmg, bool8 aiCalc)
{
    u8 atkSide;

    sRulePostCoin = -1;
    if (rule == NULL)
    {
        sRuleSavedHeads = 0;
        sRuleSavedTails = 0;
        sRuleSavedValid = FALSE;
        return dmg;
    }
    if (aiCalc)
        return dmg;

    atkSide = RuleBattlerSide(battlerAtk);

    switch (rule->damageKind)
    {
    case TCG_DMG_MULTI_COIN:
        {
            u8 coins = 0;
            u8 tails = 0;
            u8 heads;

            switch (rule->dp[0])
            {
            case TCG_COINS_FIXED:
                coins = rule->dp[1];
                break;
            case TCG_COINS_ATTACHED_ENERGY:
                coins = gTcgBattleState.slotEnergyCount[atkSide][0];
                break;
            case TCG_COINS_DAMAGE_COUNTERS:
                {
                    u16 maxHp = gBattleMons[battlerAtk].maxHP;
                    u16 hp = gBattleMons[battlerAtk].hp;
                    coins = (maxHp > hp) ? ((maxHp - hp) / 10) : 0;
                }
                break;
            case TCG_COINS_DARK_BENCH:
                coins = RuleCountDarkBench(atkSide);
                break;
            default:
                break;
            }
            heads = RuleFlipCoins(coins, &tails);
            sRuleSavedHeads = heads;
            sRuleSavedTails = tails;
            sRuleSavedValid = TRUE;
            if (rule->dp[3] == 1)
                dmg = (s32)heads * rule->dp[2];
            else
                dmg += (s32)heads * rule->dp[2];
        }
        break;
    case TCG_DMG_ALL_OR_NOTHING:
        {
            u8 tails = 0;
            u8 heads = RuleFlipCoins(rule->dp[0], &tails);
            sRuleSavedHeads = heads;
            sRuleSavedTails = tails;
            sRuleSavedValid = TRUE;
            if (tails > 0)
                dmg = 0;
        }
        break;
    case TCG_DMG_DAMAGE_COUNTERS:
        {
            u16 maxHp = gBattleMons[battlerAtk].maxHP;
            u16 hp = gBattleMons[battlerAtk].hp;
            if (maxHp > hp)
                dmg += (s32)((maxHp - hp) / 10) * rule->dp[0];
        }
        break;
    case TCG_DMG_POISON_BONUS:
        if (gBattleMons[battlerDef].status1 & STATUS1_POISON)
            dmg += rule->dp[0];
        break;
    case TCG_DMG_MASS_EXPLOSION:
        dmg = (s32)RuleCountKoffingWeezing() * rule->dp[0];
        break;
    case TCG_DMG_POLTERGEIST:
        dmg = (s32)RuleCountTrainersInOpponentHand(atkSide) * rule->dp[0];
        break;
    case TCG_DMG_HALF_HP:
        {
            u16 hp = gBattleMons[battlerDef].hp;
            dmg = (s32)(((hp / 2 + 9) / 10) * 10);
        }
        break;
    case TCG_DMG_OWN_DAMAGE:
        {
            u16 maxHp = gBattleMons[battlerAtk].maxHP;
            u16 hp = gBattleMons[battlerAtk].hp;
            s32 val = (maxHp > hp) ? (s32)(maxHp - hp) : 0;
            if (val > rule->dp[0])
                val = rule->dp[0];
            dmg = val;
        }
        break;
    default:
        break;
    }
    return dmg;
}

static void RulePostSwitchOpp(const struct TcgAttackRule *rule, u8 atk, u8 def)
{
    u8 atkSide = RuleBattlerSide(atk);
    u8 defSide = RuleBattlerSide(def);
    u8 ownMode = rule->pp[1];
    u16 selfDamage = rule->pp[2];

    if (!RuleConditionMet(rule->pp[0]))
        return;
    if (ownMode == 2)
        RuleSelfSwitch(atkSide);
    if (selfDamage > 0)
        RuleSelfDamage(atk, selfDamage);
    RuleForceSwitchSide(defSide);
    if (ownMode == 1)
        RuleSelfSwitch(atkSide);
}

static void RulePostBenchAllOpp(const struct TcgAttackRule *rule, u8 atk, u8 def)
{
    u8 defSide = RuleBattlerSide(def);

    if (rule->pp[2] != TCG_ATTACK_STATUS_NONE)
        RuleApplyStatusChecked(def, rule->pp[2], rule->pp[3]);
    if (RuleConditionMet(rule->pp[1]))
        RuleDamageAllBench(defSide, rule->pp[0]);
    (void)atk;
}

static void RulePostBenchChoose(const struct TcgAttackRule *rule, u8 atk, u8 def)
{
    u8 defSide = RuleBattlerSide(def);
    u8 atkSide = RuleBattlerSide(atk);
    u8 count;

    if (!RuleConditionMet(rule->pp[3]))
    {
        TcgEffect_ShowNoEffect(RuleBattlerSide(atk), 0, TRUE);
        return;
    }
    if (TcgBenchSniper_IsConfirmed())
    {
        u8 target = TcgBenchSniper_GetTarget();
        TcgBenchSniper_Clear();
        if (TcgBenchSniper_IsValidTarget(defSide, target))
        {
            RuleDamageBench(defSide, target, rule->pp[0]);
            return;
        }
    }
    switch (rule->pp[2])
    {
    case TCG_BENCH_CHOICE_EXTRA_WATER:
        count = RuleAttachedWaterExtra(atkSide);
        if (count > rule->pp[1])
            count = rule->pp[1];
        break;
    case TCG_BENCH_CHOICE_TWO_COINS:
        count = RuleFlipCoins(2, NULL);
        if (count > rule->pp[1])
            count = rule->pp[1];
        break;
    default:
        count = rule->pp[1];
        break;
    }
    if (count > 0)
        RuleDamageBenchN(defSide, rule->pp[0], count);
    else
        TcgEffect_ShowNoEffect(defSide, 0, TRUE);
}

static void RulePostBenchRandomEach(const struct TcgAttackRule *rule, u8 atk, u8 def)
{
    u8 defSide = RuleBattlerSide(def);
    u16 amount = (u16)((Random() % rule->pp[1]) * rule->pp[0]);

    if (amount > 0)
        RuleDamageAllBench(defSide, amount);
    if (rule->pp[2] != 0)
        RuleForceSwitchSide(defSide);
    (void)atk;
}

static void RulePostChainLightning(const struct TcgAttackRule *rule, u8 atk, u8 def)
{
    u8 defSide = RuleBattlerSide(def);
    u8 type;
    u16 amount = rule->pp[0];

    if (gBattleMons[def].hp == 0)
        return;
    type = TcgSlotEffectiveType(defSide, 0);
    if (type == ENERGY_COLORLESS || type >= NUM_ENERGY_TYPES)
        return;

    for (u8 side = 0; side < NUM_BATTLE_SIDES; side++)
    {
        struct Pokemon *party = RuleParty(side);
        for (u8 slot = 1; slot < MAX_FIELD_POKEMON; slot++)
        {
            if (!RuleSlotAlive(side, slot) || RuleBenchProtected(side, slot))
                continue;
            if (TcgSlotEffectiveType(side, slot) == type)
                RuleDamageBench(side, slot, amount);
            (void)party;
        }
    }
    (void)atk;
}

static void RulePostDarkStarmie(const struct TcgAttackRule *rule, u8 atk, u8 def)
{
    u8 defSide = RuleBattlerSide(def);
    u8 slots[MAX_FIELD_POKEMON];
    u8 count = 0;
    u8 targets;
    u16 amount = rule->pp[0];

    if (!RulePostCoinHeads())
        return;

    for (u8 slot = 0; slot < MAX_FIELD_POKEMON; slot++)
    {
        if (RuleSlotAlive(defSide, slot)
         && (slot == 0 || !RuleBenchProtected(defSide, slot)))
            slots[count++] = slot;
    }
    if (count == 0)
        return;
    targets = (count == 1) ? 1 : (u8)(1 + (Random() % 2));
    if (targets > count)
        targets = count;

    // Shuffle the candidate list and hit the first 1-2 distinct slots.
    for (u8 i = 0; i < count; i++)
    {
        u8 j = (u8)(Random() % count);
        u8 tmp = slots[i];
        slots[i] = slots[j];
        slots[j] = tmp;
    }
    for (u8 i = 0; i < targets; i++)
    {
        u8 slot = slots[i];
        if (slot == 0)
            RuleDamageActive(RuleActiveBattler(defSide), amount);
        else
            RuleDamageBench(defSide, slot, amount);
        RuleDiscardRandomEnergy(defSide, slot);
    }
    (void)atk;
}

static void RulePostBenchAllOwn(const struct TcgAttackRule *rule, u8 atk)
{
    if (RuleConditionMet(rule->pp[1]))
        RuleDamageAllBench(RuleBattlerSide(atk), rule->pp[0]);
}

static void RulePostBlizzard(const struct TcgAttackRule *rule, u8 atk, u8 def)
{
    if (RulePostCoinHeads())
        RuleDamageAllBench(RuleBattlerSide(def), rule->pp[0]);
    else
        RuleDamageAllBench(RuleBattlerSide(atk), rule->pp[0]);
}

static void RulePostStatusDual(const struct TcgAttackRule *rule, u8 atk, u8 def)
{
    RuleApplyStatusChecked(def, rule->pp[0], rule->pp[1]);
    RuleApplyStatusChecked(def, rule->pp[2], rule->pp[3]);
    (void)atk;
}

static void RulePostZapdosThunderstorm(const struct TcgAttackRule *rule, u8 atk, u8 def)
{
    u8 defSide = RuleBattlerSide(def);
    u8 tails = 0;
    u16 benchDamage = rule->pp[0];
    u16 selfPerTail = rule->pp[1];

    for (u8 slot = 1; slot < MAX_FIELD_POKEMON; slot++)
    {
        if (!RuleSlotAlive(defSide, slot))
            continue;
        if (TcgCoinFlipDeferred())
            RuleDamageBench(defSide, slot, benchDamage);
        else
            tails++;
    }
    if (tails > 0)
        RuleSelfDamage(atk, (u16)tails * selfPerTail);
}

static void RulePostMountainBreaker(u8 atk)
{
    u8 atkSide = RuleBattlerSide(atk);
    u16 *deck = (atkSide == B_SIDE_PLAYER)
        ? gTcgBattleState.playerDeckRemaining : gTcgBattleState.opponentDeckRemaining;
    u8 *deckCount = (atkSide == B_SIDE_PLAYER)
        ? &gTcgBattleState.playerDeckRemainingCount : &gTcgBattleState.opponentDeckRemainingCount;
    u8 recovered = 0;

    for (u8 i = 0; i < 5 && *deckCount > 0; i++)
    {
        u16 cid = deck[0];
        const struct TcgCardInfo *info = GetTcgCardInfo(cid);
        for (u8 j = 0; j + 1 < *deckCount; j++)
            deck[j] = deck[j + 1];
        deck[--(*deckCount)] = 0;
        if (info != NULL && info->energyType == ENERGY_FIGHTING
         && ((atkSide == B_SIDE_PLAYER && TcgHand_GetCount() < TCG_HAND_MAX)
          || (atkSide == B_SIDE_OPPONENT && gTcgBattleState.opponentHandCount < 10)))
        {
            if (atkSide == B_SIDE_PLAYER)
                TcgHand_AddCard(cid);
            else
                TcgOpponentHandAdd(cid);
            recovered++;
        }
        else
        {
            RecordDiscardedCard(atkSide, cid);
        }
    }
    if (recovered > 0)
        TcgEffect_ShowText(COMPOUND_STRING("Fighting Energy was\nadded to the hand!"), TRUE);
    else
        TcgEffect_ShowText(COMPOUND_STRING("Discarded the top\n5 cards of the deck!"), TRUE);
}

static void RulePostOmastarGrip(u8 atk)
{
    u8 atkSide = RuleBattlerSide(atk);
    u8 water = gTcgBattleState.slotEnergyByType[atkSide][0][ENERGY_WATER];
    u8 heads;
    u8 drawn;

    heads = RuleFlipCoins(water, NULL);
    drawn = heads * 2;
    if (drawn > 0)
        RuleDrawCards(atkSide, drawn);
    else
        TcgEffect_ShowNoEffect(atkSide, 0, TRUE);
}

static void RulePostMassExplosion(const struct TcgAttackRule *rule)
{
    for (u8 side = 0; side < NUM_BATTLE_SIDES; side++)
    {
        struct Pokemon *party = RuleParty(side);
        for (u8 slot = 0; slot < MAX_FIELD_POKEMON; slot++)
        {
            const struct TcgCardInfo *info;
            if (!RuleSlotAlive(side, slot))
                continue;
            info = GetTcgCardInfo(GetMonCardId(&party[slot]));
            if (info == NULL || (info->species != SPECIES_KOFFING
             && info->species != SPECIES_WEEZING))
                continue;
            if (slot == 0)
                RuleDamageActive(RuleActiveBattler(side), rule->pp[0]);
            else
                RuleDamageBench(side, slot, rule->pp[0]);
        }
    }
}

void TcgAttackRules_ApplyPost(const struct TcgAttackRule *rule, u8 battlerAtk,
                              u8 battlerDef)
{
    if (rule == NULL)
        return;
    sRulePostCoin = -1;

    switch (rule->postKind)
    {
    case TCG_POST_SWITCH_OPP:
        RulePostSwitchOpp(rule, battlerAtk, battlerDef);
        break;
    case TCG_POST_BENCH_ALL_OPP:
        RulePostBenchAllOpp(rule, battlerAtk, battlerDef);
        break;
    case TCG_POST_BENCH_ALL_OWN:
        RulePostBenchAllOwn(rule, battlerAtk);
        break;
    case TCG_POST_BLIZZARD:
        RulePostBlizzard(rule, battlerAtk, battlerDef);
        break;
    case TCG_POST_BENCH_CHOOSE:
        RulePostBenchChoose(rule, battlerAtk, battlerDef);
        break;
    case TCG_POST_BENCH_RANDOM_EACH:
        RulePostBenchRandomEach(rule, battlerAtk, battlerDef);
        break;
    case TCG_POST_CHAIN_LIGHTNING:
        RulePostChainLightning(rule, battlerAtk, battlerDef);
        break;
    case TCG_POST_DARK_STARMIE:
        RulePostDarkStarmie(rule, battlerAtk, battlerDef);
        break;
    case TCG_POST_STATUS_DUAL:
        RulePostStatusDual(rule, battlerAtk, battlerDef);
        break;
    case TCG_POST_SELF_DAMAGE:
        {
            u16 amount = rule->pp[0];
            if (rule->pp[1] == 1)
                amount = (u16)(amount * sRuleSavedHeads);
            if (amount > 0)
                RuleSelfDamage(battlerAtk, amount);
        }
        break;
    case TCG_POST_SAND_VEIL:
        if (RulePostCoinHeads())
        {
            gTcgBattleState.attackShield[battlerAtk] = 1;
            TcgEffect_ShowProtection(RuleBattlerSide(battlerAtk), 0, TRUE);
        }
        else
        {
            TcgEffect_ShowNoEffect(RuleBattlerSide(battlerAtk), 0, TRUE);
        }
        break;
    case TCG_POST_ROCKET_TACKLE:
        RuleSelfDamage(battlerAtk, rule->pp[0]);
        if (RulePostCoinHeads())
        {
            gTcgBattleState.attackShield[battlerAtk] = 1;
            TcgEffect_ShowProtection(RuleBattlerSide(battlerAtk), 0, TRUE);
        }
        break;
    case TCG_POST_BARRIER:
        if (gTcgBattleState.slotEnergyByType[RuleBattlerSide(battlerAtk)][0][ENERGY_PSYCHIC] > 0)
        {
            DiscardEnergyTypeFromSlot(RuleBattlerSide(battlerAtk), 0, ENERGY_PSYCHIC, 1);
            gTcgBattleState.attackShield[battlerAtk] = 2;
            TcgEffect_ShowProtection(RuleBattlerSide(battlerAtk), 0, TRUE);
        }
        else
        {
            TcgEffect_ShowNoEffect(RuleBattlerSide(battlerAtk), 0, TRUE);
        }
        break;
    case TCG_POST_DISCARD_FIRE:
        if (RuleConditionMet(rule->pp[1]))
            RuleDiscardEnergy(RuleBattlerSide(battlerAtk), 0, rule->pp[0]);
        break;
    case TCG_POST_ZAPDOS_THUNDERSTORM:
        RulePostZapdosThunderstorm(rule, battlerAtk, battlerDef);
        break;
    case TCG_POST_MOUNTAIN_BREAKER:
        RulePostMountainBreaker(battlerAtk);
        break;
    case TCG_POST_OMASTAR_GRIP:
        RulePostOmastarGrip(battlerAtk);
        break;
    case TCG_POST_MASS_EXPLOSION:
        RulePostMassExplosion(rule);
        break;
    case TCG_POST_GUARD:
        RulePostGuard(rule, battlerAtk);
        break;
    case TCG_POST_NEXT_BOOST:
        RulePostNextBoost(rule, battlerAtk);
        break;
    case TCG_POST_SWITCH_SELF:
        RulePostSwitchSelf(rule, battlerAtk);
        break;
    case TCG_POST_ATTACK_LOCK:
        RulePostAttackLock(rule, battlerAtk, battlerDef);
        break;
    case TCG_POST_TRAINER_LOCK:
        RulePostTrainerLock(rule, battlerAtk, battlerDef);
        break;
    case TCG_POST_HALVE_NEXT:
        RulePostHalveNext(battlerAtk);
        break;
    case TCG_POST_DESTINY_BOND:
        RulePostDestinyBond(rule, battlerAtk, battlerDef);
        break;
    case TCG_POST_MIX_UP:
        RulePostMixUp(battlerAtk, battlerDef);
        break;
    case TCG_POST_HAND_RESET:
        RulePostHandReset(rule, battlerAtk, battlerDef);
        break;
    case TCG_POST_DISCARD_RANDOM_FOE_HAND:
        RulePostDiscardRandomFoeHand(rule, battlerAtk, battlerDef);
        break;
    case TCG_POST_REORDER_TOP:
        RulePostReorderTop(rule, battlerAtk);
        break;
    case TCG_POST_SKIP_DRAW:
        RulePostSkipDraw(rule, battlerAtk, battlerDef);
        break;
    case TCG_POST_RETURN_SELF:
        RulePostReturnSelf(battlerAtk);
        break;
    case TCG_POST_CHANGE_TYPE_FOE:
        RulePostChangeTypeFoe(battlerAtk, battlerDef);
        break;
    case TCG_POST_CHANGE_TYPE_RESIST:
        RulePostChangeTypeResist(rule, battlerAtk, battlerDef);
        break;
    case TCG_POST_TEXTURE_MAGIC:
        RulePostTextureMagic(rule, battlerAtk, battlerDef);
        break;
    case TCG_POST_WILDFIRE:
        RulePostWildfire(rule, battlerAtk, battlerDef);
        break;
    case TCG_POST_DISCARD_FOE_ENERGY:
        RulePostDiscardFoeEnergy(rule, battlerAtk, battlerDef);
        break;
    case TCG_POST_SHORT_CIRCUIT:
        RulePostShortCircuit(rule, battlerAtk, battlerDef);
        break;
    case TCG_POST_ATTACH_ENERGY:
        RulePostAttachEnergy(rule, battlerAtk);
        break;
    case TCG_POST_ENERGY_DISCARD_DRAW:
        RulePostEnergyDiscardDraw(rule, battlerAtk);
        break;
    case TCG_POST_SNIPE_RANDOM:
        RulePostSnipeRandom(rule, battlerAtk, battlerDef);
        break;
    case TCG_POST_DAMAGE_ACTIVE:
        RulePostDamageActive(rule, battlerAtk, battlerDef);
        break;
    case TCG_POST_COPY_FOE_ATTACK:
        RulePostCopyFoeAttack(rule, battlerAtk, battlerDef);
        break;
    case TCG_POST_MYSTERY_ATTACK:
        RulePostMysteryAttack(battlerAtk, battlerDef);
        break;
    case TCG_POST_FILL_BENCH_BASIC:
        RulePostFillBenchBasic(rule, battlerAtk);
        break;
    case TCG_POST_SEARCH_DECK:
        RulePostSearchDeck(rule, battlerAtk);
        break;
    case TCG_POST_DRAW:
        RulePostDraw(rule, battlerAtk);
        break;
    case TCG_POST_CLEAR_PROFIT:
        RulePostClearProfit(rule, battlerAtk);
        break;
    case TCG_POST_BONE_TOSS:
        RulePostBoneToss(rule, battlerAtk, battlerDef);
        break;
    case TCG_POST_FLAME_PILLAR:
        RulePostFlamePillar(rule, battlerAtk, battlerDef);
        break;
    case TCG_POST_ENERGY_BOMB:
        RulePostEnergyBomb(battlerAtk);
        break;
    case TCG_POST_RETURN_FOE_ACTIVE:
        RulePostReturnFoeActive(battlerAtk, battlerDef);
        break;
    case TCG_POST_EAT:
        RulePostEat(rule, battlerAtk, battlerDef);
        break;
    case TCG_POST_ROCK_BLAST:
        RulePostRockBlast(rule, battlerAtk, battlerDef);
        break;
    case TCG_POST_DEVOLVE_FOE:
        {
            u8 defSide = RuleBattlerSide(battlerDef);
            struct Pokemon *party = RuleParty(defSide);
            u8 depth = gTcgBattleState.fieldCardDepth[defSide][0];
            if (depth < 2 || RuleHandCount(defSide) >= TCG_HAND_MAX)
            {
                TcgEffect_ShowNoEffect(RuleBattlerSide(battlerAtk), 0, TRUE);
                break;
            }
            {
                u16 topCard = GetMonCardId(&party[0]);
                u16 preCard = TcgPeekFieldUnderCard(defSide, 0);
                u16 hp = GetMonData(&party[0], MON_DATA_HP);
                u16 maxHp = GetMonData(&party[0], MON_DATA_MAX_HP);
                u16 damage = (maxHp > hp) ? (u16)(maxHp - hp) : 0;
                u16 newMaxHp;
                u16 newHp;

                TcgPopFieldCard(defSide, 0);
                CreateTempMonFromCardId(&party[0], preCard);
                newMaxHp = GetMonData(&party[0], MON_DATA_MAX_HP);
                newHp = (newMaxHp > damage) ? (u16)(newMaxHp - damage) : 0;
                TcgCard_SetHp(&party[0], newHp);
                TcgField_SyncSlotFromMon(defSide, 0);
                RuleAddHandCard(defSide, topCard);
                SyncBattlerStructFromPartyMon(RuleActiveBattler(defSide));
                UpdateTcgBenchHealthboxes();
                TcgEffect_ShowText(COMPOUND_STRING("Foe Active was\ndevolved!"), TRUE);
            }
        }
        break;
    default:
        break;
    }
}
