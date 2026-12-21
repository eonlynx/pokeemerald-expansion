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
