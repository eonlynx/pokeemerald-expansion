#include "global.h"
#include "tcg.h"
#include "tcg_attack_rules.h"
#include "tcg_hand.h"
#include "tcg_message.h"
#include "tcg_trainer_rules.h"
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

    return rule != NULL && rule->postKind == TCG_POST_DARK_STARMIE;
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
    default:
        break;
    }
}
