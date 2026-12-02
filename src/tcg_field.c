#include "global.h"
#include "tcg.h"
#include "tcg_field.h"
#include "tcg_hand.h"
#include "battle.h"
#include "pokemon.h"
#include "constants/battle.h"
#include "constants/species.h"

EWRAM_DATA struct TcgField gTcgField = {0};

static enum BattleTrainer GetFieldTrainer(u8 side)
{
    return (side == B_SIDE_PLAYER) ? B_TRAINER_PLAYER : B_TRAINER_OPPONENT_A;
}

void TcgField_Reset(void)
{
    memset(&gTcgField, 0, sizeof(gTcgField));
}

struct TcgFieldSlot *TcgField_GetSlot(u8 side, u8 slot)
{
    if (side >= NUM_BATTLE_SIDES || slot >= TCG_FIELD_SLOTS)
        return NULL;
    return &gTcgField.slots[side][slot];
}

struct Pokemon *TcgField_GetMon(u8 side, u8 slot)
{
    if (side >= NUM_BATTLE_SIDES || slot >= TCG_FIELD_SLOTS)
        return NULL;
    return &gParties[GetFieldTrainer(side)][slot];
}

void TcgField_SyncSlotFromMon(u8 side, u8 slot)
{
    struct TcgFieldSlot *fieldSlot = TcgField_GetSlot(side, slot);
    struct Pokemon *mon = TcgField_GetMon(side, slot);
    u8 i;

    if (fieldSlot == NULL || mon == NULL)
        return;

    fieldSlot->cardId = GetMonCardId(mon);
    fieldSlot->depth = gTcgBattleState.fieldCardDepth[side][slot];
    for (i = 0; i < ARRAY_COUNT(fieldSlot->stack); i++)
        fieldSlot->stack[i] = gTcgBattleState.fieldCardStack[side][slot][i];

    if (fieldSlot->cardId == 0)
        fieldSlot->depth = 0;
}

void TcgField_SyncAllFromParty(void)
{
    u8 side, slot;

    for (side = 0; side < NUM_BATTLE_SIDES; side++)
        for (slot = 0; slot < TCG_FIELD_SLOTS; slot++)
            TcgField_SyncSlotFromMon(side, slot);
}

u8 TcgField_GetCount(u8 side)
{
    u8 slot, count = 0;

    for (slot = 0; slot < TCG_FIELD_SLOTS; slot++)
    {
        struct Pokemon *mon = TcgField_GetMon(side, slot);
        if (mon != NULL && GetMonData(mon, MON_DATA_SPECIES) != SPECIES_NONE)
            count = slot + 1;
    }
    return count;
}

bool8 TcgField_CanPlayBasic(u8 side, u8 slot)
{
    struct Pokemon *mon = TcgField_GetMon(side, slot);

    if (mon == NULL)
        return FALSE;

    if (side == B_SIDE_PLAYER && slot == 0 && !gTcgBattleState.activeMonPlaced)
        return TRUE;

    return GetMonData(mon, MON_DATA_SPECIES) == SPECIES_NONE
        || GetMonData(mon, MON_DATA_HP) == 0;
}

u8 TcgField_FindBenchSlot(u8 side)
{
    u8 slot;

    for (slot = 1; slot < TCG_FIELD_SLOTS; slot++)
        if (TcgField_CanPlayBasic(side, slot))
            return slot;
    return 0xFF;
}

static void TcgField_SeedEnergyForSlot(u8 side, u8 slot)
{
    gTcgBattleState.slotEnergyCount[side][slot] = 0;
    memset(gTcgBattleState.slotEnergyByType[side][slot], 0,
           sizeof(gTcgBattleState.slotEnergyByType[side][slot]));
    if (side == B_SIDE_PLAYER && slot == 0)
        gTcgBattleState.activeEnergyCount[GetBattlerAtPosition(B_POSITION_PLAYER_LEFT)] = 0;
}

bool8 TcgField_PlayBasic(u8 side, u16 cardId, u8 slot)
{
    struct TcgFieldSlot *fieldSlot = TcgField_GetSlot(side, slot);
    struct Pokemon *mon = TcgField_GetMon(side, slot);
    const struct TcgCardInfo *info = GetTcgCardInfo(cardId);

    if (fieldSlot == NULL || mon == NULL || info == NULL)
        return FALSE;
    if (info->cardType != CARD_TYPE_POKEMON_BASIC
     && cardId != CARD_MYSTERIOUS_FOSSIL && cardId != CARD_CLEFAIRY_DOLL)
        return FALSE;
    if (!TcgField_CanPlayBasic(side, slot))
        return FALSE;

    CreateTempMonFromCardId(mon, cardId);
    TcgSetFieldCardStack(side, slot, cardId);
    TcgField_SeedEnergyForSlot(side, slot);

    memset(fieldSlot, 0, sizeof(*fieldSlot));
    fieldSlot->cardId = cardId;
    fieldSlot->depth = 1;
    fieldSlot->stack[0] = cardId;

    if (side == B_SIDE_PLAYER)
    {
        MarkMonPlaced(slot);
        fieldSlot->turnPlaced = gTcgBattleState.turnMonPlaced[slot];
        if (slot == 0)
        {
            gTcgBattleState.activeMonPlaced = TRUE;
            gTcgBattleState.initialActiveCardId = cardId;
        }
        gPartiesCount[B_TRAINER_PLAYER] = TcgField_GetCount(side);
    }

    return TRUE;
}

bool8 TcgField_CanEvolve(u8 side, u8 slot, const struct TcgCardInfo *info)
{
    struct TcgFieldSlot *fieldSlot = TcgField_GetSlot(side, slot);
    struct Pokemon *mon = TcgField_GetMon(side, slot);
    u16 species, hp, cardId;

    if (fieldSlot == NULL || mon == NULL || info == NULL)
        return FALSE;
    if (info->cardType != CARD_TYPE_POKEMON_STAGE1 && info->cardType != CARD_TYPE_POKEMON_STAGE2)
        return FALSE;

    species = GetMonData(mon, MON_DATA_SPECIES);
    hp = GetMonData(mon, MON_DATA_HP);
    cardId = GetMonCardId(mon);
    if (species == SPECIES_NONE || hp == 0 || fieldSlot->depth >= ARRAY_COUNT(fieldSlot->stack))
        return FALSE;

    if (side == B_SIDE_PLAYER && !CanMonEvolveThisTurn(slot))
        return FALSE;

    if (cardId == CARD_MYSTERIOUS_FOSSIL)
        return info->species == SPECIES_OMANYTE || info->species == SPECIES_KABUTO
            || info->species == SPECIES_AERODACTYL;

    return species == info->preEvoSpecies
        && cardId != CARD_CLEFAIRY_DOLL;
}

u8 TcgField_FindEvolveSlot(u8 side, const struct TcgCardInfo *info)
{
    u8 slot;

    for (slot = 0; slot < TCG_FIELD_SLOTS; slot++)
        if (TcgField_CanEvolve(side, slot, info))
            return slot;
    return 0xFF;
}

bool8 TcgField_Evolve(u8 side, u8 slot, u16 cardId)
{
    struct TcgFieldSlot *fieldSlot = TcgField_GetSlot(side, slot);
    struct Pokemon *mon = TcgField_GetMon(side, slot);
    const struct TcgCardInfo *info = GetTcgCardInfo(cardId);
    u16 oldHp, oldMaxHp, damage, newMaxHp, newHp;
    u32 zeroStatus = 0;

    if (fieldSlot == NULL || mon == NULL || info == NULL)
        return FALSE;
    if (!TcgField_CanEvolve(side, slot, info))
        return FALSE;

    oldHp = GetMonData(mon, MON_DATA_HP);
    oldMaxHp = GetMonData(mon, MON_DATA_MAX_HP);
    damage = (oldMaxHp > oldHp) ? (oldMaxHp - oldHp) : 0;

    CreateTempMonFromCardId(mon, cardId);
    TcgPushFieldCard(side, slot, cardId);
    newMaxHp = GetMonData(mon, MON_DATA_MAX_HP);
    newHp = (newMaxHp > damage) ? (newMaxHp - damage) : 10;
    SetMonData(mon, MON_DATA_HP, &newHp);
    SetMonData(mon, MON_DATA_STATUS, &zeroStatus);

    if (side == B_SIDE_PLAYER)
    {
        MarkMonEvolved(slot);
        fieldSlot->turnEvolved = gTcgBattleState.turnMonEvolved[slot];
    }

    TcgField_SyncSlotFromMon(side, slot);
    return TRUE;
}

bool8 TcgField_PlayFromHand(u8 handIndex, u8 *outSlot, bool8 *outEvolved)
{
    u16 cardId = TcgHand_GetCard(handIndex);
    const struct TcgCardInfo *info = GetTcgCardInfo(cardId);
    u8 slot = 0xFF;
    bool8 evolved = FALSE;

    if (info == NULL)
        return FALSE;
    if (outEvolved != NULL)
        *outEvolved = FALSE;

    if (info->cardType == CARD_TYPE_POKEMON_BASIC
     || cardId == CARD_MYSTERIOUS_FOSSIL || cardId == CARD_CLEFAIRY_DOLL)
    {
        if (!gTcgBattleState.activeMonPlaced)
        {
            if (cardId == CARD_MYSTERIOUS_FOSSIL || cardId == CARD_CLEFAIRY_DOLL)
                return FALSE;
            slot = 0;
        }
        else
        {
            slot = TcgField_FindBenchSlot(B_SIDE_PLAYER);
        }
    }
    else if (info->cardType == CARD_TYPE_POKEMON_STAGE1 || info->cardType == CARD_TYPE_POKEMON_STAGE2)
    {
        slot = TcgField_FindEvolveSlot(B_SIDE_PLAYER, info);
        evolved = TRUE;
    }
    else
    {
        return FALSE;
    }

    if (slot == 0xFF)
        return FALSE;

    if (evolved)
    {
        if (!TcgField_Evolve(B_SIDE_PLAYER, slot, cardId))
            return FALSE;
    }
    else
    {
        if (!TcgField_PlayBasic(B_SIDE_PLAYER, cardId, slot))
            return FALSE;
    }

    TcgHand_RemoveAt(handIndex);
    if (outSlot != NULL)
        *outSlot = slot;
    if (outEvolved != NULL)
        *outEvolved = evolved;
    return TRUE;
}
