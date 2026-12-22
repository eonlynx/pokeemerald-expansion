#include "global.h"
#include "tcg_trainer_rules.h"
#include "tcg.h"
#include "tcg_hand.h"
#include "tcg_message.h"
#include "battle.h"
#include "pokemon.h"
#include "constants/battle.h"
#include "constants/battle_anim.h"
#include "constants/tcg_cards.h"

enum RuleCardFilter
{
    RULE_FILTER_POKEMON,
    RULE_FILTER_BASIC,
    RULE_FILTER_BASIC_NOT_SPECIAL,
    RULE_FILTER_EVOLUTION,
    RULE_FILTER_COLORLESS_EVOLUTION,
    RULE_FILTER_DARK_EVOLUTION,
    RULE_FILTER_TRAINER,
    RULE_FILTER_ITEM,
    RULE_FILTER_FOSSIL,
};

// Icons are 1:1 unique per Trainer. Every Trainer also has its own general
// battle animation id; the post-animation path restores BG scroll, textbox,
// battler graphics and healthboxes before the effect resolves.

static bool8 TcgTrainerRules_DefaultPlayerExecute(u16 cardId, u8 battler, u8 targetSlot);
static bool8 TcgTrainerRules_DefaultOpponentExecute(u16 cardId);
static bool8 TcgTrainerRules_CommonCanUse(u16 cardId, u8 side);
static bool8 TcgTrainerRules_IsValidTargetForOwner(u16 cardId, u8 ownerSide, u8 slot);
static u8 TcgTrainerRules_FindTargetForOwner(u16 cardId, u8 ownerSide);

#define TCG_TRAINER_RULE(id, target, anim) \
    { id, target, TCG_TRAINER_CONSUME_ON_USE, anim, NULL, \
      TcgTrainerRules_DefaultPlayerExecute, TcgTrainerRules_DefaultOpponentExecute }

// Safari-only animations (B_ANIM_POKEBLOCK_THROW, B_ANIM_SAFARI_REACTION) are
// deliberately absent from this table. Their scripts install
// SpriteCB_TrainerThrowObject on the attacker battler and assume a Safari
// trainer/one-target context, which can replace the 64x64 battler sprite with
// the Pokeblock particle. Every card uses a general safe animation instead.
static const struct TcgTrainerRule sTcgTrainerRules[] =
{
    TCG_TRAINER_RULE(CARD_SUPER_POTION,        TCG_TRAINER_TARGET_OWN_ANY,    B_ANIM_SIMPLE_HEAL),
    TCG_TRAINER_RULE(CARD_IMAKUNI_CARD,        TCG_TRAINER_TARGET_NONE,       B_ANIM_MON_SCARED),
    TCG_TRAINER_RULE(CARD_ENERGY_REMOVAL,      TCG_TRAINER_TARGET_OPP_ANY,    B_ANIM_LEECH_SEED_DRAIN),
    TCG_TRAINER_RULE(CARD_PROFESSOR_OAK,       TCG_TRAINER_TARGET_NONE,       B_ANIM_RAINBOW),
    TCG_TRAINER_RULE(CARD_FOSSIL_EXCAVATION,   TCG_TRAINER_TARGET_DECK,       B_ANIM_ROCK_THROW),
    TCG_TRAINER_RULE(CARD_POTION,              TCG_TRAINER_TARGET_OWN_ANY,    B_ANIM_WISH_HEAL),
    TCG_TRAINER_RULE(CARD_GAMBLER,             TCG_TRAINER_TARGET_NONE,       B_ANIM_RAINBOW),
    TCG_TRAINER_RULE(CARD_REVIVE,              TCG_TRAINER_TARGET_DISCARD,    B_ANIM_AQUA_RING_HEAL),
    TCG_TRAINER_RULE(CARD_MAX_REVIVE,          TCG_TRAINER_TARGET_DISCARD,    B_ANIM_HELD_ITEM_BERRY),
    TCG_TRAINER_RULE(CARD_SUPER_SCOOP_UP,      TCG_TRAINER_TARGET_OWN_BENCH,  B_ANIM_SMOKEBALL_ESCAPE),
    TCG_TRAINER_RULE(CARD_DEVOLUTION_SPRAY,    TCG_TRAINER_TARGET_OWN_ANY,    B_ANIM_FORM_CHANGE),
    TCG_TRAINER_RULE(CARD_ITEM_FINDER,         TCG_TRAINER_TARGET_DISCARD,    B_ANIM_ITEM_STEAL),
    TCG_TRAINER_RULE(CARD_CHALLENGE,           TCG_TRAINER_TARGET_NONE,       B_ANIM_MEGA_EVOLUTION),
    TCG_TRAINER_RULE(CARD_SUPER_ENERGY_REMOVAL, TCG_TRAINER_TARGET_OPP_ANY,   B_ANIM_ITEM_KNOCKOFF),
    TCG_TRAINER_RULE(CARD_MOON_STONE,          TCG_TRAINER_TARGET_DECK,       B_ANIM_TOTEM_FLARE),
    TCG_TRAINER_RULE(CARD_DEFENDER,            TCG_TRAINER_TARGET_OWN_ACTIVE, B_ANIM_PROTECTED_ITSELF),
    TCG_TRAINER_RULE(CARD_GUST_OF_WIND,        TCG_TRAINER_TARGET_OPP_BENCH,  B_ANIM_TAILWIND),
    TCG_TRAINER_RULE(CARD_FULL_HEAL,           TCG_TRAINER_TARGET_OWN_ACTIVE, B_ANIM_INGRAIN_HEAL),
    TCG_TRAINER_RULE(CARD_IMPOSTER_OAKS_REVENGE, TCG_TRAINER_TARGET_HAND,     B_ANIM_ILLUSION_OFF),
    TCG_TRAINER_RULE(CARD_IMPOSTER_PROFESSOR_OAK, TCG_TRAINER_TARGET_HAND,    B_ANIM_FORM_CHANGE_INSTANT),
    TCG_TRAINER_RULE(CARD_SLEEP,               TCG_TRAINER_TARGET_NONE,       B_ANIM_FOG_CONTINUES),
    TCG_TRAINER_RULE(CARD_COMPUTER_ERROR,      TCG_TRAINER_TARGET_NONE,       B_ANIM_ZMOVE_ACTIVATE),
    TCG_TRAINER_RULE(CARD_COMPUTER_SEARCH,     TCG_TRAINER_TARGET_DECK,       B_ANIM_ITEM_STEAL),
    TCG_TRAINER_RULE(CARD_DIGGER,              TCG_TRAINER_TARGET_NONE,       B_ANIM_BEAK_BLAST_SETUP),
    TCG_TRAINER_RULE(CARD_MR_FUJI,             TCG_TRAINER_TARGET_OWN_BENCH,  B_ANIM_RESTORE_BG),
    TCG_TRAINER_RULE(CARD_PLUS_POWER,          TCG_TRAINER_TARGET_OWN_ACTIVE, B_ANIM_STATS_CHANGE),
    TCG_TRAINER_RULE(CARD_SWITCH,              TCG_TRAINER_TARGET_OWN_BENCH,  B_ANIM_SLIDE_OFFSCREEN),
    TCG_TRAINER_RULE(CARD_SCOOP_UP,            TCG_TRAINER_TARGET_OWN_BENCH,  B_ANIM_MON_SCARED),
    TCG_TRAINER_RULE(CARD_POKEMON_TRADER,      TCG_TRAINER_TARGET_HAND,       B_ANIM_HANGED_ON),
    TCG_TRAINER_RULE(CARD_POKEMON_RECALL,      TCG_TRAINER_TARGET_DISCARD,    B_ANIM_RESTORE_BG),
    TCG_TRAINER_RULE(CARD_POKEDEX,             TCG_TRAINER_TARGET_DECK,       B_ANIM_ITEM_STEAL),
    TCG_TRAINER_RULE(CARD_POKEMON_CENTER,      TCG_TRAINER_TARGET_NONE,       B_ANIM_SIMPLE_HEAL),
    TCG_TRAINER_RULE(CARD_POKEMON_BREEDER,     TCG_TRAINER_TARGET_OWN_ANY,    B_ANIM_PRIMAL_REVERSION),
    TCG_TRAINER_RULE(CARD_POKEMON_FLUTE,       TCG_TRAINER_TARGET_DISCARD,    B_ANIM_AQUA_RING_HEAL),
    TCG_TRAINER_RULE(CARD_THE_BOSSS_WAY,       TCG_TRAINER_TARGET_DECK,       B_ANIM_SWAMP),
    TCG_TRAINER_RULE(CARD_GOOP_GAS_ATTACK,     TCG_TRAINER_TARGET_NONE,       B_ANIM_SEA_OF_FIRE),
    TCG_TRAINER_RULE(CARD_BILL,                TCG_TRAINER_TARGET_NONE,       B_ANIM_HELD_ITEM_EFFECT),
    TCG_TRAINER_RULE(CARD_BILLS_TELEPORTER,    TCG_TRAINER_TARGET_NONE,       B_ANIM_TURN_TRAP),
    TCG_TRAINER_RULE(CARD_BILLS_COMPUTER,      TCG_TRAINER_TARGET_DECK,       B_ANIM_ITEM_STEAL),
    TCG_TRAINER_RULE(CARD_MASTER_BALL,         TCG_TRAINER_TARGET_DECK,       B_ANIM_ITEM_STEAL),
    TCG_TRAINER_RULE(CARD_LASS,                TCG_TRAINER_TARGET_HAND,       B_ANIM_TRICK_ROOM),
    TCG_TRAINER_RULE(CARD_MAINTENANCE,         TCG_TRAINER_TARGET_HAND,       B_ANIM_WONDER_ROOM),
    TCG_TRAINER_RULE(CARD_POKE_RECEIVER,       TCG_TRAINER_TARGET_DECK,       B_ANIM_ITEM_STEAL),
    TCG_TRAINER_RULE(CARD_NIGHTLY_GARBAGE_RUN, TCG_TRAINER_TARGET_DISCARD,    B_ANIM_RESTORE_BG),
    TCG_TRAINER_RULE(CARD_RECYCLE,             TCG_TRAINER_TARGET_DISCARD,    B_ANIM_RESTORE_BG),
    TCG_TRAINER_RULE(CARD_ROCKETS_SNEAK_ATTACK, TCG_TRAINER_TARGET_HAND,      B_ANIM_GULP_MISSILE),
    TCG_TRAINER_RULE(CARD_HERE_COMES_TEAM_ROCKET, TCG_TRAINER_TARGET_NONE,    B_ANIM_FOG_CONTINUES),
    TCG_TRAINER_RULE(CARD_THE_ROCKETS_TRAP,    TCG_TRAINER_TARGET_HAND,       B_ANIM_TURN_TRAP),
};

static u8 RuleTrainerForSide(u8 side)
{
    return (side == B_SIDE_PLAYER) ? B_TRAINER_PLAYER : B_TRAINER_OPPONENT_A;
}

static u8 RuleHandCount(u8 side)
{
    return (side == B_SIDE_PLAYER) ? TcgHand_GetCount() : gTcgBattleState.opponentHandCount;
}

static u8 RuleDeckCount(u8 side)
{
    return (side == B_SIDE_PLAYER) ? gTcgBattleState.playerDeckRemainingCount
                                   : gTcgBattleState.opponentDeckRemainingCount;
}

static u8 RuleDiscardCount(u8 side)
{
    return (side == B_SIDE_PLAYER) ? gTcgBattleState.playerDiscardCount
                                   : gTcgBattleState.opponentDiscardCount;
}

static u16 RuleDeckCard(u8 side, u8 index)
{
    return (side == B_SIDE_PLAYER) ? gTcgBattleState.playerDeckRemaining[index]
                                   : gTcgBattleState.opponentDeckRemaining[index];
}

static u16 RuleDiscardCard(u8 side, u8 index)
{
    return (side == B_SIDE_PLAYER) ? gTcgBattleState.playerDiscardPile[index]
                                   : gTcgBattleState.opponentDiscardPile[index];
}

static u16 RuleHandCard(u8 side, u8 index)
{
    return (side == B_SIDE_PLAYER) ? TcgHand_GetCard(index)
                                   : gTcgBattleState.opponentHand[index];
}

static const u16 sDarkEvolutionCardIds[] = {
    6, 10, 24, 40, 44, 46, 63, 71, 82, 85, 90, 102, 109, 119, 122,
    127, 156, 161, 166, 190, 198, 204, 210, 224, 229, 236, 239, 253,
    271, 274, 280, 288, 291, 296, 322, 328, 332, 344, 345, 375, 379,
};

bool8 TcgTrainerRules_IsDarkEvolution(u16 cardId)
{
    const struct TcgCardInfo *info = GetTcgCardInfo(cardId);

    if (info == NULL
     || (info->cardType != CARD_TYPE_POKEMON_STAGE1
      && info->cardType != CARD_TYPE_POKEMON_STAGE2))
        return FALSE;

    for (u32 i = 0; i < ARRAY_COUNT(sDarkEvolutionCardIds); i++)
        if (sDarkEvolutionCardIds[i] == cardId)
            return TRUE;
    return FALSE;
}

static bool8 RuleIsDarkEvolution(const struct TcgCardInfo *info)
{
    return info != NULL && TcgTrainerRules_IsDarkEvolution(info->cardId);
}

static bool8 RuleCardMatchesFilter(u16 cardId, u8 filter)
{
    const struct TcgCardInfo *info = GetTcgCardInfo(cardId);

    if (info == NULL)
        return FALSE;

    switch (filter)
    {
    case RULE_FILTER_POKEMON:
        return info->species != SPECIES_NONE;
    case RULE_FILTER_BASIC:
        return info->cardType == CARD_TYPE_POKEMON_BASIC && info->species != SPECIES_NONE;
    case RULE_FILTER_BASIC_NOT_SPECIAL:
        return info->cardType == CARD_TYPE_POKEMON_BASIC
            && info->species != SPECIES_NONE
            && cardId != CARD_MYSTERIOUS_FOSSIL
            && cardId != CARD_CLEFAIRY_DOLL;
    case RULE_FILTER_EVOLUTION:
        return info->cardType == CARD_TYPE_POKEMON_STAGE1
            || info->cardType == CARD_TYPE_POKEMON_STAGE2;
    case RULE_FILTER_COLORLESS_EVOLUTION:
        return (info->cardType == CARD_TYPE_POKEMON_STAGE1
             || info->cardType == CARD_TYPE_POKEMON_STAGE2)
            && info->energyType == ENERGY_COLORLESS;
    case RULE_FILTER_DARK_EVOLUTION:
        return RuleIsDarkEvolution(info);
    case RULE_FILTER_TRAINER:
        return info->cardType == CARD_TYPE_TRAINER_ITEM
            || info->cardType == CARD_TYPE_TRAINER_SUPPORTER;
    case RULE_FILTER_ITEM:
        return info->cardType == CARD_TYPE_TRAINER_ITEM;
    case RULE_FILTER_FOSSIL:
        return cardId == CARD_MYSTERIOUS_FOSSIL;
    default:
        return FALSE;
    }
}

static bool8 RuleDeckHas(u8 side, u8 filter)
{
    u8 count = RuleDeckCount(side);

    for (u8 i = 0; i < count; i++)
        if (RuleCardMatchesFilter(RuleDeckCard(side, i), filter))
            return TRUE;
    return FALSE;
}

static bool8 RuleTopDeckHas(u8 side, u8 topCount, u8 filter)
{
    u8 count = RuleDeckCount(side);

    if (count > topCount)
        count = topCount;

    for (u8 i = 0; i < count; i++)
        if (RuleCardMatchesFilter(RuleDeckCard(side, i), filter))
            return TRUE;
    return FALSE;
}

static bool8 RuleDiscardHas(u8 side, u8 filter)
{
    u8 count = RuleDiscardCount(side);

    for (u8 i = 0; i < count; i++)
        if (RuleCardMatchesFilter(RuleDiscardCard(side, i), filter))
            return TRUE;
    return FALSE;
}

static bool8 RuleHandHas(u8 side, u8 filter)
{
    u8 count = RuleHandCount(side);

    for (u8 i = 0; i < count; i++)
        if (RuleCardMatchesFilter(RuleHandCard(side, i), filter))
            return TRUE;
    return FALSE;
}

static bool8 RuleBenchSpace(u8 side)
{
    u8 trainer = RuleTrainerForSide(side);

    for (u8 slot = 1; slot < MAX_FIELD_POKEMON; slot++)
    {
        u16 species = GetMonData(&gParties[trainer][slot], MON_DATA_SPECIES);
        if (species == SPECIES_NONE || GetMonData(&gParties[trainer][slot], MON_DATA_HP) == 0)
            return TRUE;
    }
    return FALSE;
}

static bool8 RuleActiveAlive(u8 side)
{
    struct Pokemon *mon = &gParties[RuleTrainerForSide(side)][0];
    return GetMonData(mon, MON_DATA_SPECIES) != SPECIES_NONE
        && GetMonData(mon, MON_DATA_HP) > 0;
}

static bool8 RuleActiveHasStatus(u8 side)
{
    enum BattlerId battler = GetBattlerAtPosition(side == B_SIDE_PLAYER
        ? B_POSITION_PLAYER_LEFT : B_POSITION_OPPONENT_LEFT);

    return (gBattleMons[battler].status1 != 0
         || gBattleMons[battler].volatiles.confusionTimer > 0);
}

static bool8 RuleHasDamagedPokemon(u8 side)
{
    u8 trainer = RuleTrainerForSide(side);

    for (u8 slot = 0; slot < MAX_FIELD_POKEMON; slot++)
    {
        u16 hp = GetMonData(&gParties[trainer][slot], MON_DATA_HP);
        u16 maxHp = GetMonData(&gParties[trainer][slot], MON_DATA_MAX_HP);
        if (GetMonData(&gParties[trainer][slot], MON_DATA_SPECIES) != SPECIES_NONE
         && hp > 0 && hp < maxHp)
            return TRUE;
    }
    return FALSE;
}

static bool8 RuleHasLivingTarget(u8 side, u8 targetType)
{
    u8 start = (targetType == TCG_TRAINER_TARGET_OWN_BENCH
             || targetType == TCG_TRAINER_TARGET_OPP_BENCH) ? 1 : 0;
    u8 trainer = RuleTrainerForSide(side);

    for (u8 slot = start; slot < MAX_FIELD_POKEMON; slot++)
    {
        if (GetMonData(&gParties[trainer][slot], MON_DATA_SPECIES) != SPECIES_NONE
         && GetMonData(&gParties[trainer][slot], MON_DATA_HP) > 0)
            return TRUE;
    }
    return FALSE;
}

static u8 RuleSlotEnergy(u8 side, u8 slot)
{
    return (side < NUM_BATTLE_SIDES && slot < PARTY_SIZE)
        ? gTcgBattleState.slotEnergyCount[side][slot] : 0;
}

static bool8 RuleHasEnergy(u8 side)
{
    for (u8 slot = 0; slot < MAX_FIELD_POKEMON; slot++)
        if (RuleSlotEnergy(side, slot) != 0)
            return TRUE;
    return FALSE;
}

static u16 RuleFindStage1ForBasic(u16 basicSpecies)
{
    for (u16 c = 1; c <= NUM_TCG_CARDS; c++)
    {
        const struct TcgCardInfo *info = &gTcgCards[c];
        if (info->cardType == CARD_TYPE_POKEMON_STAGE1 && info->preEvoSpecies == basicSpecies)
            return info->species;
    }
    return SPECIES_NONE;
}

static bool8 RuleHandHasStage2ForBasic(u8 side, u16 basicSpecies)
{
    u16 stage1 = RuleFindStage1ForBasic(basicSpecies);
    u8 handCount;

    if (stage1 == SPECIES_NONE)
        return FALSE;

    handCount = RuleHandCount(side);
    for (u8 i = 0; i < handCount; i++)
    {
        const struct TcgCardInfo *evo = GetTcgCardInfo(RuleHandCard(side, i));
        if (evo != NULL
         && evo->cardType == CARD_TYPE_POKEMON_STAGE2
         && evo->preEvoSpecies == stage1)
            return TRUE;
    }
    return FALSE;
}

static bool8 RuleCanUseBreeder(u8 side)
{
    u8 trainer = RuleTrainerForSide(side);

    // Aerodactyl: Prehistoric Power blocks Evolution while it is Active.
    if (TcgSideActiveHasPower(side ^ 1, 35))
        return FALSE;

    for (u8 slot = 0; slot < MAX_FIELD_POKEMON; slot++)
    {
        struct Pokemon *mon = &gParties[trainer][slot];
        const struct TcgCardInfo *info = GetTcgCardInfo(GetMonCardId(mon));

        if (info == NULL
         || info->cardType != CARD_TYPE_POKEMON_BASIC
         || info->species == SPECIES_NONE
         || GetMonData(mon, MON_DATA_HP) == 0)
            continue;
        if (!CanMonEvolveThisTurn(side, slot))
            continue;
        if (gTcgBattleState.fieldCardDepth[side][slot] >= 3)
            continue;
        if (RuleHandHasStage2ForBasic(side, info->species))
            return TRUE;
    }
    return FALSE;
}

static bool8 RuleCanUseNoTarget(u16 cardId, u8 side)
{
    u8 other = side ^ 1;

    switch (cardId)
    {
    case CARD_PROFESSOR_OAK:
    case CARD_BILL:
    case CARD_BILLS_TELEPORTER:
    case CARD_HERE_COMES_TEAM_ROCKET:
    case CARD_GAMBLER:
        return RuleDeckCount(side) > 0;

    case CARD_CHALLENGE:
        return gTcgBattleState.slotEnergyCount[other][0] > 0
            || RuleDeckCount(side) > 0;

    case CARD_POKEDEX:
        return RuleTopDeckHas(side, 4, RULE_FILTER_BASIC)
            && RuleHandCount(side) < TCG_HAND_MAX;
    case CARD_BILLS_COMPUTER:
        return RuleDeckHas(side, RULE_FILTER_EVOLUTION);
    case CARD_MOON_STONE:
        return RuleDeckHas(side, RULE_FILTER_COLORLESS_EVOLUTION);
    case CARD_THE_BOSSS_WAY:
        return RuleDeckHas(side, RULE_FILTER_DARK_EVOLUTION);
    case CARD_MASTER_BALL:
        return RuleTopDeckHas(side, 7, RULE_FILTER_POKEMON);
    case CARD_POKE_RECEIVER:
        return RuleDeckHas(side, RULE_FILTER_BASIC_NOT_SPECIAL);

    case CARD_FOSSIL_EXCAVATION:
        return RuleHandCount(side) < TCG_HAND_MAX
            && (RuleDeckHas(side, RULE_FILTER_FOSSIL)
             || RuleDiscardHas(side, RULE_FILTER_FOSSIL));

    case CARD_REVIVE:
    case CARD_MAX_REVIVE:
        return RuleDiscardHas(side, RULE_FILTER_BASIC_NOT_SPECIAL) && RuleBenchSpace(side);

    case CARD_POKEMON_FLUTE:
        return RuleDiscardHas(other, RULE_FILTER_BASIC_NOT_SPECIAL) && RuleBenchSpace(other);

    case CARD_ITEM_FINDER:
        return RuleHandCount(side) >= 3 && RuleDiscardHas(side, RULE_FILTER_ITEM);

    case CARD_COMPUTER_SEARCH:
    case CARD_MAINTENANCE:
        return RuleHandCount(side) >= 3 && RuleDeckCount(side) > 0;

    case CARD_POKEMON_TRADER:
        return RuleHandHas(side, RULE_FILTER_POKEMON) && RuleDeckHas(side, RULE_FILTER_POKEMON);

    case CARD_POKEMON_RECALL:
        return RuleDiscardHas(side, RULE_FILTER_EVOLUTION) && RuleDeckCount(side) < DECK_SIZE;

    case CARD_NIGHTLY_GARBAGE_RUN:
        return RuleDiscardHas(side, RULE_FILTER_POKEMON) && RuleDeckCount(side) < DECK_SIZE;

    case CARD_RECYCLE:
        return RuleDiscardCount(side) > 0 && RuleDeckCount(side) < DECK_SIZE;

    case CARD_POKEMON_CENTER:
        return RuleHasDamagedPokemon(side);

    case CARD_IMAKUNI_CARD:
        return RuleActiveAlive(side)
            && TcgSideCanReceiveStatus(side, 0)
            && gBattleMons[GetBattlerAtPosition(side == B_SIDE_PLAYER
                ? B_POSITION_PLAYER_LEFT : B_POSITION_OPPONENT_LEFT)].volatiles.confusionTimer == 0;

    case CARD_SLEEP:
        return RuleActiveAlive(other)
            && TcgSideCanReceiveStatus(other, 0)
            && !(gBattleMons[GetBattlerAtPosition(other == B_SIDE_PLAYER
                ? B_POSITION_PLAYER_LEFT : B_POSITION_OPPONENT_LEFT)].status1 & STATUS1_SLEEP);

    case CARD_DIGGER:
        return RuleActiveAlive(side) && RuleActiveAlive(other);

    case CARD_DEFENDER:
    case CARD_PLUS_POWER:
        return RuleActiveAlive(side);

    case CARD_COMPUTER_ERROR:
        return RuleDeckCount(side) > 0 || RuleDeckCount(other) > 0;

    case CARD_IMPOSTER_OAKS_REVENGE:
        return RuleHandCount(side) >= 2;

    case CARD_IMPOSTER_PROFESSOR_OAK:
        return RuleHandCount(other) > 0 || RuleDeckCount(other) > 0;

    case CARD_LASS:
        return RuleHandHas(side, RULE_FILTER_TRAINER) || RuleHandHas(other, RULE_FILTER_TRAINER);

    case CARD_ROCKETS_SNEAK_ATTACK:
        return RuleHandHas(other, RULE_FILTER_TRAINER);

    case CARD_THE_ROCKETS_TRAP:
        return RuleHandCount(other) > 0;

    case CARD_GOOP_GAS_ATTACK:
        return TRUE;

    case CARD_POKEMON_BREEDER:
        return RuleCanUseBreeder(side);

    default:
        return TRUE;
    }
}

static bool8 TcgTrainerRules_CommonCanUse(u16 cardId, u8 side)
{
    u8 targetType = TcgTrainerRules_TargetType(cardId);

    if (cardId == CARD_SUPER_ENERGY_REMOVAL && !RuleHasEnergy(side))
        return FALSE;

    // These cards move a card to hand (Scoop Up/Super Scoop Up, Devolution
    // Spray) or back to the deck (Mr. Fuji). Refuse when the destination is
    // full so the source card can never vanish during the move.
    if ((cardId == CARD_SCOOP_UP || cardId == CARD_SUPER_SCOOP_UP
      || cardId == CARD_DEVOLUTION_SPRAY)
     && RuleHandCount(side) >= TCG_HAND_MAX)
        return FALSE;
    if (cardId == CARD_MR_FUJI && RuleDeckCount(side) >= DECK_SIZE)
        return FALSE;

    switch (targetType)
    {
    case TCG_TRAINER_TARGET_OWN_ACTIVE:
    case TCG_TRAINER_TARGET_OPP_ACTIVE:
        // Fixed-target cards have no selector; validate the sole target now.
        return TcgTrainerRules_IsValidTargetForOwner(cardId, side, 0);
    case TCG_TRAINER_TARGET_OWN_ANY:
    case TCG_TRAINER_TARGET_OWN_BENCH:
        // Selector cards open whenever a living target exists. The effect
        // condition is checked on the confirmed slot, after the field screen.
        return RuleHasLivingTarget(side, targetType);
    case TCG_TRAINER_TARGET_OPP_ANY:
    case TCG_TRAINER_TARGET_OPP_BENCH:
        return RuleHasLivingTarget(side ^ 1, targetType);
    case TCG_TRAINER_TARGET_NONE:
    case TCG_TRAINER_TARGET_DECK:
    case TCG_TRAINER_TARGET_DISCARD:
    case TCG_TRAINER_TARGET_HAND:
    default:
        return RuleCanUseNoTarget(cardId, side);
    }
}

static bool8 TcgTrainerRules_IsValidTargetForOwner(u16 cardId, u8 ownerSide, u8 slot)
{
    u8 targetType = TcgTrainerRules_TargetType(cardId);
    u8 side;
    u8 trainer;
    struct Pokemon *mon;
    u16 species;
    u16 hp;
    const struct TcgCardInfo *info;

    if (targetType == TCG_TRAINER_TARGET_NONE
     || targetType == TCG_TRAINER_TARGET_DECK
     || targetType == TCG_TRAINER_TARGET_DISCARD
     || targetType == TCG_TRAINER_TARGET_HAND)
        return FALSE;

    if (targetType == TCG_TRAINER_TARGET_OWN_ACTIVE
     || targetType == TCG_TRAINER_TARGET_OWN_BENCH
     || targetType == TCG_TRAINER_TARGET_OWN_ANY)
        side = ownerSide;
    else
        side = ownerSide ^ 1;

    if (targetType == TCG_TRAINER_TARGET_OWN_ACTIVE
     || targetType == TCG_TRAINER_TARGET_OPP_ACTIVE)
    {
        if (slot != 0)
            return FALSE;
    }
    else if (targetType == TCG_TRAINER_TARGET_OWN_BENCH
          || targetType == TCG_TRAINER_TARGET_OPP_BENCH)
    {
        if (slot == 0 || slot >= MAX_FIELD_POKEMON)
            return FALSE;
    }
    else if (slot >= MAX_FIELD_POKEMON)
    {
        return FALSE;
    }

    trainer = RuleTrainerForSide(side);
    mon = &gParties[trainer][slot];
    species = GetMonData(mon, MON_DATA_SPECIES);
    hp = GetMonData(mon, MON_DATA_HP);

    if (species == SPECIES_NONE || hp == 0)
        return FALSE;

    switch (cardId)
    {
    case CARD_POTION:
    case CARD_SUPER_POTION:
        if (hp >= GetMonData(mon, MON_DATA_MAX_HP))
            return FALSE;
        if (cardId == CARD_SUPER_POTION && RuleSlotEnergy(side, slot) == 0)
            return FALSE;
        break;

    case CARD_FULL_HEAL:
        if (slot != 0)
            return FALSE;
        if (GetMonData(mon, MON_DATA_STATUS) == 0
         && gBattleMons[GetBattlerAtPosition(side == B_SIDE_PLAYER
                ? B_POSITION_PLAYER_LEFT : B_POSITION_OPPONENT_LEFT)].volatiles.confusionTimer == 0)
            return FALSE;
        break;

    case CARD_ENERGY_REMOVAL:
    case CARD_SUPER_ENERGY_REMOVAL:
        if (RuleSlotEnergy(side, slot) == 0)
            return FALSE;
        break;

    case CARD_DEVOLUTION_SPRAY:
        info = GetTcgCardInfo(GetMonCardId(mon));
        if (info == NULL
         || (info->cardType != CARD_TYPE_POKEMON_STAGE1
          && info->cardType != CARD_TYPE_POKEMON_STAGE2)
         || info->preEvoSpecies == SPECIES_NONE)
            return FALSE;
        break;

    case CARD_POKEMON_BREEDER:
        info = GetTcgCardInfo(GetMonCardId(mon));
        if (info == NULL
         || info->cardType != CARD_TYPE_POKEMON_BASIC
         || info->species == SPECIES_NONE
         || !RuleHandHasStage2ForBasic(ownerSide, info->species))
            return FALSE;
        break;

    default:
        break;
    }

    return TRUE;
}

static u8 TcgTrainerRules_FindTargetForOwner(u16 cardId, u8 ownerSide)
{
    u8 targetType = TcgTrainerRules_TargetType(cardId);
    u8 start = (targetType == TCG_TRAINER_TARGET_OWN_BENCH
             || targetType == TCG_TRAINER_TARGET_OPP_BENCH) ? 1 : 0;

    for (u8 slot = start; slot < MAX_FIELD_POKEMON; slot++)
        if (TcgTrainerRules_IsValidTargetForOwner(cardId, ownerSide, slot))
            return slot;
    return 0xFF;
}

const struct TcgTrainerRule *TcgTrainerRules_Get(u16 cardId)
{
    for (u32 i = 0; i < ARRAY_COUNT(sTcgTrainerRules); i++)
        if (sTcgTrainerRules[i].cardId == cardId)
            return &sTcgTrainerRules[i];
    return NULL;
}

const struct TcgTrainerRule *TcgTrainerRules_GetByIndex(u16 index)
{
    if (index >= ARRAY_COUNT(sTcgTrainerRules))
        return NULL;
    return &sTcgTrainerRules[index];
}

u16 TcgTrainerRules_GetCount(void)
{
    return ARRAY_COUNT(sTcgTrainerRules);
}

u8 TcgTrainerRules_TargetType(u16 cardId)
{
    const struct TcgTrainerRule *rule = TcgTrainerRules_Get(cardId);
    return rule ? rule->targetType : TCG_TRAINER_TARGET_NONE;
}

u8 TcgTrainerRules_TargetSide(u16 cardId)
{
    switch (TcgTrainerRules_TargetType(cardId))
    {
    case TCG_TRAINER_TARGET_OPP_ACTIVE:
    case TCG_TRAINER_TARGET_OPP_BENCH:
    case TCG_TRAINER_TARGET_OPP_ANY:
        return B_SIDE_OPPONENT;
    default:
        return B_SIDE_PLAYER;
    }
}

u8 TcgTrainerRules_FindFirstSelectableTarget(u16 cardId, u8 side)
{
    u8 targetType = TcgTrainerRules_TargetType(cardId);
    u8 targetSide;
    u8 start;

    switch (targetType)
    {
    case TCG_TRAINER_TARGET_OWN_ANY:
    case TCG_TRAINER_TARGET_OWN_BENCH:
        targetSide = side;
        break;
    case TCG_TRAINER_TARGET_OPP_ANY:
    case TCG_TRAINER_TARGET_OPP_BENCH:
        targetSide = side ^ 1;
        break;
    default:
        return 0xFF;
    }

    start = (targetType == TCG_TRAINER_TARGET_OWN_BENCH
          || targetType == TCG_TRAINER_TARGET_OPP_BENCH) ? 1 : 0;

    for (u8 slot = start; slot < MAX_FIELD_POKEMON; slot++)
    {
        struct Pokemon *mon = &gParties[RuleTrainerForSide(targetSide)][slot];

        if (GetMonData(mon, MON_DATA_SPECIES) != SPECIES_NONE
         && GetMonData(mon, MON_DATA_HP) > 0)
            return slot;
    }

    return 0xFF;
}

u8 TcgTrainerRules_FindFirstTargetForSide(u16 cardId, u8 side)
{
    return TcgTrainerRules_FindTargetForOwner(cardId, side);
}

u8 TcgTrainerRules_GetAnimationTargetBattler(u16 cardId, u8 ownerSide, u8 slot)
{
    u8 targetType = TcgTrainerRules_TargetType(cardId);
    u8 targetSide;

    switch (targetType)
    {
    case TCG_TRAINER_TARGET_OWN_ACTIVE:
    case TCG_TRAINER_TARGET_OWN_BENCH:
    case TCG_TRAINER_TARGET_OWN_ANY:
        targetSide = ownerSide;
        break;
    case TCG_TRAINER_TARGET_OPP_ACTIVE:
    case TCG_TRAINER_TARGET_OPP_BENCH:
    case TCG_TRAINER_TARGET_OPP_ANY:
        targetSide = ownerSide ^ 1;
        break;
    default:
        targetSide = ownerSide;
        break;
    }

    if (targetType == TCG_TRAINER_TARGET_OWN_ANY
     || targetType == TCG_TRAINER_TARGET_OWN_BENCH
     || targetType == TCG_TRAINER_TARGET_OPP_ANY
     || targetType == TCG_TRAINER_TARGET_OPP_BENCH)
    {
        if (slot == 0xFF || slot >= MAX_FIELD_POKEMON)
        {
            slot = TcgTrainerRules_FindFirstTargetForSide(cardId, ownerSide);
            if (slot == 0xFF)
                slot = TcgTrainerRules_FindFirstSelectableTarget(cardId, ownerSide);
        }
    }

    if (slot == 0xFF || slot >= MAX_FIELD_POKEMON)
        slot = 0;

    // Bench targets use only bench-slot feedback; a full-screen animation on
    // the Active would falsely imply the effect hit the Active.
    if (slot > 0)
        return 0xFF;

    return (targetSide == B_SIDE_PLAYER) ? B_BATTLER_0 : B_BATTLER_1;
}

const u8 *TcgTrainerRules_GetTargetFailureText(u16 cardId, u8 ownerSide, u8 slot)
{
    u8 targetType = TcgTrainerRules_TargetType(cardId);
    u8 side;
    struct Pokemon *mon;
    const struct TcgCardInfo *info;
    u16 hp;
    u16 maxHp;

    if ((targetType == TCG_TRAINER_TARGET_OWN_ACTIVE
      || targetType == TCG_TRAINER_TARGET_OPP_ACTIVE) && slot != 0)
        return TCG_TEXT_TRAINER_NO_TARGET;
    if ((targetType == TCG_TRAINER_TARGET_OWN_BENCH
      || targetType == TCG_TRAINER_TARGET_OPP_BENCH) && (slot == 0 || slot >= MAX_FIELD_POKEMON))
        return TCG_TEXT_TRAINER_NO_TARGET;
    if (slot >= MAX_FIELD_POKEMON)
        return TCG_TEXT_TRAINER_NO_TARGET;

    switch (targetType)
    {
    case TCG_TRAINER_TARGET_OWN_ACTIVE:
    case TCG_TRAINER_TARGET_OWN_BENCH:
    case TCG_TRAINER_TARGET_OWN_ANY:
        side = ownerSide;
        break;
    case TCG_TRAINER_TARGET_OPP_ACTIVE:
    case TCG_TRAINER_TARGET_OPP_BENCH:
    case TCG_TRAINER_TARGET_OPP_ANY:
        side = ownerSide ^ 1;
        break;
    default:
        return TCG_TEXT_TRAINER_NO_TARGET;
    }

    mon = &gParties[RuleTrainerForSide(side)][slot];
    if (GetMonData(mon, MON_DATA_SPECIES) == SPECIES_NONE
     || GetMonData(mon, MON_DATA_HP) == 0)
        return (slot == 0) ? TCG_TEXT_TRAINER_NO_TARGET : TCG_TEXT_BENCH_EMPTY;

    hp = GetMonData(mon, MON_DATA_HP);
    maxHp = GetMonData(mon, MON_DATA_MAX_HP);

    switch (cardId)
    {
    case CARD_POTION:
    case CARD_SUPER_POTION:
        if (hp >= maxHp)
            return TCG_TEXT_TRAINER_NO_DAMAGE;
        if (cardId == CARD_SUPER_POTION && RuleSlotEnergy(side, slot) == 0)
            return TCG_TEXT_TRAINER_NO_ENERGY;
        break;
    case CARD_FULL_HEAL:
        if (GetMonData(mon, MON_DATA_STATUS) == 0
         && gBattleMons[GetBattlerAtPosition(side == B_SIDE_PLAYER
                ? B_POSITION_PLAYER_LEFT : B_POSITION_OPPONENT_LEFT)].volatiles.confusionTimer == 0)
            return TCG_TEXT_TRAINER_NO_STATUS;
        break;
    case CARD_ENERGY_REMOVAL:
    case CARD_SUPER_ENERGY_REMOVAL:
        if (RuleSlotEnergy(side, slot) == 0)
            return TCG_TEXT_TRAINER_NO_ENERGY;
        break;
    case CARD_DEVOLUTION_SPRAY:
        info = GetTcgCardInfo(GetMonCardId(mon));
        if (info == NULL
         || (info->cardType != CARD_TYPE_POKEMON_STAGE1
          && info->cardType != CARD_TYPE_POKEMON_STAGE2)
         || info->preEvoSpecies == SPECIES_NONE)
            return TCG_TEXT_TRAINER_NO_EVOLUTION;
        break;
    case CARD_POKEMON_BREEDER:
        info = GetTcgCardInfo(GetMonCardId(mon));
        if (info == NULL
         || info->cardType != CARD_TYPE_POKEMON_BASIC
         || info->species == SPECIES_NONE
         || !CanMonEvolveThisTurn(side, slot)
         || gTcgBattleState.fieldCardDepth[side][slot] >= 3
         || !RuleHandHasStage2ForBasic(ownerSide, info->species))
            return TCG_TEXT_TRAINER_NO_EVOLUTION;
        break;
    default:
        break;
    }

    return NULL;
}

bool8 TcgTrainerRules_IsFirstTurnSupporterBlock(u16 cardId, u8 side)
{
    const struct TcgCardInfo *info = GetTcgCardInfo(cardId);

    if (info == NULL || info->cardType != CARD_TYPE_TRAINER_SUPPORTER)
        return FALSE;

    // TCG Pocket: the side that takes the very first turn cannot play a
    // Supporter. Items and all other actions remain available.
    return gBattleTurnCounter == 0
        && ((side == B_SIDE_PLAYER) == (gTcgBattleState.firstTurnFirstPlayer != 0));
}

bool8 TcgTrainerRules_CanUse(u16 cardId, u8 side)
{
    const struct TcgTrainerRule *rule = TcgTrainerRules_Get(cardId);
    const struct TcgCardInfo *info = GetTcgCardInfo(cardId);

    if (rule == NULL)
        return FALSE;
    if (TcgTrainerRules_IsFirstTurnSupporterBlock(cardId, side))
        return FALSE;
    // H4.5 Headache/Spookify: Trainer cards are locked for the foe's turn.
    if (side < NUM_BATTLE_SIDES && gTcgBattleState.trainerLockedSide[side])
        return FALSE;
    if (info != NULL
     && info->cardType == CARD_TYPE_TRAINER_SUPPORTER
     && gTcgBattleState.supporterUsedBySide[side])
        return FALSE;
    // Dark Vileplume: Hay Fever blocks Trainer Item cards while it is Active.
    if (info != NULL
     && info->cardType == CARD_TYPE_TRAINER_ITEM
     && TcgSideActiveHasPower(side ^ 1, 9))
        return FALSE;
    if (rule->canUse != NULL)
        return rule->canUse(cardId, side);
    return TcgTrainerRules_CommonCanUse(cardId, side);
}

bool8 TcgTrainerRules_CanUseBreeder(u8 side)
{
    return RuleCanUseBreeder(side);
}

const u8 *TcgTrainerRules_GetFailureText(u16 cardId, u8 side)
{    const struct TcgCardInfo *info = GetTcgCardInfo(cardId);
    u8 targetType;

    if (info == NULL
     || (info->cardType != CARD_TYPE_TRAINER_ITEM
      && info->cardType != CARD_TYPE_TRAINER_SUPPORTER))
        return TCG_TEXT_TRAINER_GENERIC;

    if (TcgTrainerRules_IsFirstTurnSupporterBlock(cardId, side))
        return TCG_TEXT_TURN1_NO_SUPPORTER;

    if (info->cardType == CARD_TYPE_TRAINER_SUPPORTER
     && gTcgBattleState.supporterUsedBySide[side])
        return TCG_TEXT_SUPPORTER_ALREADY;

    if (info->cardType == CARD_TYPE_TRAINER_ITEM
     && TcgSideActiveHasPower(side ^ 1, 9))
        return TCG_TEXT_TRAINER_HAY_FEVER;

    switch (cardId)
    {
    case CARD_POTION:
    case CARD_SUPER_POTION:
        if (!RuleHasDamagedPokemon(side))
            return TCG_TEXT_TRAINER_NO_DAMAGE;
        if (cardId == CARD_SUPER_POTION && !RuleHasEnergy(side))
            return TCG_TEXT_TRAINER_NO_ENERGY;
        break;

    case CARD_FULL_HEAL:
        if (!RuleActiveHasStatus(side))
            return TCG_TEXT_TRAINER_NO_STATUS;
        break;

    case CARD_POKEMON_CENTER:
        if (!RuleHasDamagedPokemon(side))
            return TCG_TEXT_TRAINER_NO_DAMAGE;
        break;

    case CARD_POKEMON_BREEDER:
        if (!RuleCanUseBreeder(side))
            return TCG_TEXT_TRAINER_NO_EVOLUTION;
        break;

    case CARD_REVIVE:
    case CARD_MAX_REVIVE:
        if (!RuleBenchSpace(side))
            return TCG_TEXT_TRAINER_BENCH_FULL;
        if (!RuleDiscardHas(side, RULE_FILTER_BASIC_NOT_SPECIAL))
            return TCG_TEXT_TRAINER_NO_TARGET;
        break;

    case CARD_POKEMON_FLUTE:
        if (!RuleBenchSpace(side ^ 1))
            return TCG_TEXT_TRAINER_BENCH_FULL;
        break;

    case CARD_SWITCH:
        if (TcgTrainerRules_FindTargetForOwner(cardId, side) == 0xFF)
            return TCG_TEXT_TRAINER_NO_SWITCH_BENCH;
        break;

    case CARD_GUST_OF_WIND:
    case CARD_MR_FUJI:
    case CARD_SUPER_SCOOP_UP:
    case CARD_SCOOP_UP:
        if (TcgTrainerRules_FindTargetForOwner(cardId, side) == 0xFF)
            return TCG_TEXT_TRAINER_NO_TARGET;
        break;

    default:
        break;
    }

    targetType = TcgTrainerRules_TargetType(cardId);
    if ((targetType == TCG_TRAINER_TARGET_OWN_ACTIVE
      || targetType == TCG_TRAINER_TARGET_OWN_BENCH
      || targetType == TCG_TRAINER_TARGET_OWN_ANY
      || targetType == TCG_TRAINER_TARGET_OPP_ACTIVE
      || targetType == TCG_TRAINER_TARGET_OPP_BENCH
      || targetType == TCG_TRAINER_TARGET_OPP_ANY)
     && TcgTrainerRules_FindTargetForOwner(cardId, side) == 0xFF)
        return TCG_TEXT_TRAINER_NO_TARGET;

    if ((targetType == TCG_TRAINER_TARGET_DECK
      || targetType == TCG_TRAINER_TARGET_DISCARD
      || targetType == TCG_TRAINER_TARGET_HAND)
     && RuleDeckCount(side) == 0
     && RuleDiscardCount(side) == 0
     && RuleHandCount(side) == 0)
        return TCG_TEXT_TRAINER_DECK_EMPTY;

    return TCG_TEXT_TRAINER_GENERIC;
}

bool8 TcgTrainerRules_IsValidTarget(u16 cardId, u8 slot)
{
    return TcgTrainerRules_IsValidTargetForOwner(cardId, B_SIDE_PLAYER, slot);
}

u8 TcgTrainerRules_FindFirstTarget(u16 cardId)
{
    return TcgTrainerRules_FindTargetForOwner(cardId, B_SIDE_PLAYER);
}

static bool8 TcgTrainerRules_DefaultPlayerExecute(u16 cardId, u8 battler, u8 targetSlot)
{
    return ExecuteTrainerCardEffect(cardId, battler, targetSlot);
}

static bool8 TcgTrainerRules_DefaultOpponentExecute(u16 cardId)
{
    return ExecuteOpponentTrainerCardEffect(cardId);
}

bool8 TcgTrainerRules_ExecutePlayer(u16 cardId, u8 battler, u8 targetSlot)
{
    const struct TcgTrainerRule *rule = TcgTrainerRules_Get(cardId);
    if (rule == NULL || rule->executePlayer == NULL)
        return FALSE;
    return rule->executePlayer(cardId, battler, targetSlot);
}

bool8 TcgTrainerRules_ExecuteOpponent(u16 cardId)
{
    const struct TcgTrainerRule *rule = TcgTrainerRules_Get(cardId);
    if (rule == NULL || rule->executeOpponent == NULL)
        return FALSE;
    return rule->executeOpponent(cardId);
}

u8 TcgTrainerRules_GetAnimation(u16 cardId)
{
    const struct TcgTrainerRule *rule = TcgTrainerRules_Get(cardId);
    return rule ? rule->animationId : B_ANIM_HELD_ITEM_EFFECT;
}

bool8 TcgTrainerRules_ShouldConsume(u16 cardId, bool8 success)
{
    const struct TcgTrainerRule *rule = TcgTrainerRules_Get(cardId);
    if (rule == NULL)
        return FALSE;
    if (rule->consumePolicy == TCG_TRAINER_CONSUME_ON_USE)
        return TRUE;
    return success;
}
