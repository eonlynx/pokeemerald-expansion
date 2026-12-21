#ifndef GUARD_TCG_ATTACK_RULES_H
#define GUARD_TCG_ATTACK_RULES_H

#include "global.h"

struct TcgAttackRule
{
    u16 cardId;
    u8 moveSlot;     // 0-based attack slot on the card
    u8 damageKind;   // enum TcgAttackDamageKind
    u8 postKind;     // enum TcgAttackPostKind
    u8 dp[4];        // damage-phase parameters
    u8 pp[4];        // post-phase parameters
};

// Damage-phase kinds (applied before Weakness/PlusPower modifiers).
enum TcgAttackDamageKind
{
    TCG_DMG_NONE = 0,
    TCG_DMG_MULTI_COIN,        // p0 source, p1 fixed count, p2 per-head, p3 0=add / 1=multiply
    TCG_DMG_ALL_OR_NOTHING,    // p0 coin count; any tails => 0 damage
    TCG_DMG_DAMAGE_COUNTERS,   // p0 bonus per 10 HP damage on the attacker
    TCG_DMG_POISON_BONUS,      // p0 bonus when the defender is already Poisoned
    TCG_DMG_MASS_EXPLOSION,    // p0 damage per Koffing/Weezing/Dark Weezing in play
    TCG_DMG_POLTERGEIST,       // p0 damage per Trainer in the opponent's hand
    TCG_DMG_HALF_HP,           // half of the defender's remaining HP, rounded up to 10
    TCG_DMG_OWN_DAMAGE,        // damage equal to the attacker's own damage counters (cap p0)
};

enum TcgAttackCoinSource
{
    TCG_COINS_FIXED = 0,
    TCG_COINS_ATTACHED_ENERGY,
    TCG_COINS_DAMAGE_COUNTERS,
    TCG_COINS_DARK_BENCH,
};

// Post-animation kinds.
enum TcgAttackPostKind
{
    TCG_POST_NONE = 0,
    TCG_POST_SWITCH_OPP,        // p0 cond, p1 own-switch mode (0/1 after/2 before), p2 self damage
    TCG_POST_BENCH_ALL_OPP,     // p0 damage, p1 bench cond, p2 status, p3 status cond
    TCG_POST_BENCH_ALL_OWN,     // p0 damage, p1 cond
    TCG_POST_BLIZZARD,          // p0 damage; heads opp bench, tails own bench
    TCG_POST_BENCH_CHOOSE,      // p0 per target, p1 max targets, p2 count source
    TCG_POST_BENCH_RANDOM_EACH, // p0 unit, p1 tiers, p2 force switch after (0/1)
    TCG_POST_CHAIN_LIGHTNING,   // p0 damage
    TCG_POST_DARK_STARMIE,      // p0 damage
    TCG_POST_STATUS_DUAL,       // p0 status A, p1 cond A, p2 status B, p3 cond B
    TCG_POST_SELF_DAMAGE,       // p0 amount, p1 mode (0 flat, 1 per saved head)
    TCG_POST_SAND_VEIL,         // heads: prevent all damage next turn
    TCG_POST_ROCKET_TACKLE,     // 10 self damage; heads: prevent all damage next turn
    TCG_POST_BARRIER,           // discard 1 Psychic Energy; prevent all attack effects next turn
    TCG_POST_DISCARD_FIRE,      // p0 count, p1 cond
    TCG_POST_ZAPDOS_THUNDERSTORM,
    TCG_POST_MOUNTAIN_BREAKER,
    TCG_POST_OMASTAR_GRIP,
    TCG_POST_MASS_EXPLOSION,    // p0 damage to every Koffing/Weezing/Dark Weezing
    // H4.5 rule-driven utilities that replace the old generic approximations.
    TCG_POST_GUARD,             // p0 mode (0 reduce/1 damage shield/2 all shield), p1 amount, p2 condition
    TCG_POST_NEXT_BOOST,        // p0 bonus, p1 condition
    TCG_POST_SWITCH_SELF,       // p0 condition
    TCG_POST_ATTACK_LOCK,       // p0 condition; defender cannot attack next turn
    TCG_POST_TRAINER_LOCK,      // p0 condition; defender cannot play Trainers next turn
    TCG_POST_HALVE_NEXT,        // halve the next attack damage
    TCG_POST_DESTINY_BOND,      // p0 reduce; discard 1 Energy, reduce next damage and deal p1 to foe Active
    TCG_POST_MIX_UP,            // foe shuffles Basic/Evolution cards from hand into deck and redraws them
    TCG_POST_HAND_RESET,        // p0 draws; foe shuffles hand into deck
    TCG_POST_DISCARD_RANDOM_FOE_HAND, // p0 condition; shuffle 1 random foe hand card into deck
    TCG_POST_REORDER_TOP,       // p0 number of top deck cards; Trainers first
    TCG_POST_SKIP_DRAW,         // p0 condition; foe skips next draw
    TCG_POST_RETURN_SELF,       // return the attacker to hand (requires Bench)
    TCG_POST_CHANGE_TYPE_FOE,   // copy foe Active's type
    TCG_POST_CHANGE_TYPE_RESIST,// change type and reduce next damage by p0
    TCG_POST_TEXTURE_MAGIC,     // copy foe Active's type and draw p0
    TCG_POST_WILDFIRE,          // p0 max Fire Energy discarded; mill that many foe deck cards
    TCG_POST_DISCARD_FOE_ENERGY,// p0 condition, p1 count from foe Active
    TCG_POST_SHORT_CIRCUIT,     // p0 damage per Water Energy attached to foe Active
    TCG_POST_ATTACH_ENERGY,     // p0 type, p1 count, p2 target, p3 flags (rider/coin)
    TCG_POST_ENERGY_DISCARD_DRAW, // discard 1 own Energy; draw p0, self takes p1
    TCG_POST_SNIPE_RANDOM,      // p0 damage, p1 hits, p2 pool, p3 condition
    TCG_POST_DAMAGE_ACTIVE,     // p0 damage, p1 bonus if defender has Energy, p2 condition, p3 rider
    TCG_POST_COPY_FOE_ATTACK,   // p0 condition, p1 fallback damage
    TCG_POST_MYSTERY_ATTACK,    // random 10-30 damage and random condition
    TCG_POST_FILL_BENCH_BASIC,  // p0 Basics per side from deck to Bench
    TCG_POST_SEARCH_DECK,       // p0 mode, p1 species/type, p2 condition, p3 destination
    TCG_POST_DRAW,              // p0 draw, p1 condition, p2 bonus, p3 bonus mode
    TCG_POST_CLEAR_PROFIT,      // p0 max coins; flip until tails and draw per head
    TCG_POST_BONE_TOSS,         // p0 heads active damage, p1 tails bench damage
    TCG_POST_FLAME_PILLAR,      // p0 bench damage after discarding 1 Fire Energy
    TCG_POST_ENERGY_BOMB,       // move all own Energy to the first living Bench slot
    TCG_POST_RETURN_FOE_ACTIVE, // return foe Active to hand (requires Bench)
    TCG_POST_EAT,               // heal p0; if full HP deal p1 to foe Active
    TCG_POST_ROCK_BLAST,        // discard up to p0 Fighting Energy, p1 bench damage per card
    TCG_POST_DEVOLVE_FOE,       // return the top Evolution card of foe Active to its hand
};

enum TcgAttackCondition
{
    TCG_COND_ALWAYS = 0,
    TCG_COND_HEADS,          // flip in post when no damage-phase coin exists
    TCG_COND_TAILS,
    TCG_COND_SAVED_HEADS,    // use the damage-phase coin result
    TCG_COND_SAVED_TAILS,
};

enum TcgAttackStatusKind
{
    TCG_ATTACK_STATUS_NONE = 0,
    TCG_ATTACK_STATUS_POISON,
    TCG_ATTACK_STATUS_SLEEP,
    TCG_ATTACK_STATUS_PARALYSIS,
    TCG_ATTACK_STATUS_CONFUSION,
};

enum TcgAttackBenchChoiceSource
{
    TCG_BENCH_CHOICE_FIXED = 0,
    TCG_BENCH_CHOICE_EXTRA_WATER,
    TCG_BENCH_CHOICE_TWO_COINS,
};

const struct TcgAttackRule *TcgAttackRules_Get(u16 cardId, u8 moveSlot);
const struct TcgAttackRule *TcgAttackRules_GetByIndex(u16 index);
u16 TcgAttackRules_Count(void);
bool8 TcgAttackRules_CanUse(const struct TcgAttackRule *rule, u8 side, u8 slot);
s32 TcgAttackRules_ModifyDamage(const struct TcgAttackRule *rule, u8 battlerAtk,
                                u8 battlerDef, s32 dmg, bool8 aiCalc);
void TcgAttackRules_ApplyPost(const struct TcgAttackRule *rule, u8 battlerAtk,
                              u8 battlerDef);
u8 TcgAttackRules_GetSavedHeads(void);
u8 TcgAttackRules_GetSavedTails(void);
void TcgAttackRules_ResetSaved(void);
bool8 TcgAttackRules_IsBenchOnly(u16 cardId, u8 moveSlot);

#endif // GUARD_TCG_ATTACK_RULES_H
