#include "global.h"
#include "tcg.h"
#include "tcg_field.h"
#include "tcg_message.h"
#include "tcg_visual.h"
#include "tcg_bench_ui.h"
#include "battle.h"
#include "battle_message.h"
#include "pokemon.h"
#include "string_util.h"
#include "tcg_message.h"
#include "constants/battle.h"
#include "constants/characters.h"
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

void TcgField_AssertSlot(u8 side, u8 slot)
{
#if defined(TCG_DEBUG_ASSERTS)
    struct TcgFieldSlot *fieldSlot = TcgField_GetSlot(side, slot);
    struct Pokemon *mon = TcgField_GetMon(side, slot);
    u16 species;

    if (fieldSlot == NULL || mon == NULL)
        return;
    species = GetMonData(mon, MON_DATA_SPECIES);
    if (species != SPECIES_NONE)
    {
        assertf(fieldSlot->depth >= 1, "TCG slot %d/%d has species but depth 0", side, slot);
        assertf(fieldSlot->stack[fieldSlot->depth - 1] == GetMonCardId(mon),
                "TCG slot %d/%d stack top does not match card", side, slot);
    }
#endif
}

void TcgField_Project(u8 side, u8 slot)
{
    TcgField_SyncSlotFromMon(side, slot);
    TcgField_AssertSlot(side, slot);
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

    TcgTriggerOnPlayPower(side, slot, cardId);
    MarkMonPlaced(side, slot);
    fieldSlot->turnPlaced = gTcgBattleState.turnMonPlaced[side * PARTY_SIZE + slot];
    if (side == B_SIDE_PLAYER && slot == 0)
        gTcgBattleState.activeMonPlaced = TRUE;
    gPartiesCount[GetFieldTrainer(side)] = TcgField_GetCount(side);

    if (slot == 0 && gTcgBattleState.phase == TCG_PHASE_BATTLE)
        TcgBattlerVisual_SwitchChange(side);
    else
        UpdateTcgBenchHealthboxes();

    if (side == B_SIDE_PLAYER)
    {
        u8 line[64];
        u8 *ptr = StringCopy(line, info->name);
        ptr = StringCopy(ptr, (slot == 0)
            ? COMPOUND_STRING(" was placed\nin the Arena!")
            : COMPOUND_STRING(" was placed\non the Bench!"));
        *ptr = EOS;
        TcgUi_ShowMessage(B_WIN_MSG, line);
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

    if (TcgSideActiveHasPower(side ^ 1, 35)) // Aerodactyl: Prehistoric Power
        return FALSE;
    if (!CanMonEvolveThisTurn(side, slot))
        return FALSE;

    if (cardId == CARD_MYSTERIOUS_FOSSIL)
        return info->species == SPECIES_OMANYTE || info->species == SPECIES_KABUTO
            || info->species == SPECIES_AERODACTYL;

    return species == info->preEvoSpecies
        && cardId != CARD_CLEFAIRY_DOLL;
}

u8 TcgField_EvolveFailureReason(u8 side, u8 slot, const struct TcgCardInfo *info)
{
    struct TcgFieldSlot *fieldSlot = TcgField_GetSlot(side, slot);
    struct Pokemon *mon = TcgField_GetMon(side, slot);
    u16 species, hp, cardId;
    u8 index;

    if (side >= NUM_BATTLE_SIDES || slot >= PARTY_SIZE
     || fieldSlot == NULL || mon == NULL || info == NULL)
        return TCG_EVOLVE_NO_TARGET;

    species = GetMonData(mon, MON_DATA_SPECIES);
    hp = GetMonData(mon, MON_DATA_HP);
    cardId = GetMonCardId(mon);
    if (species == SPECIES_NONE || hp == 0)
        return TCG_EVOLVE_NO_TARGET;

    // Compatibility first: an invalid target must always read as invalid,
    // even during the first turn or while another rule blocks evolution.
    if (cardId == CARD_MYSTERIOUS_FOSSIL)
    {
        if (info->species != SPECIES_OMANYTE && info->species != SPECIES_KABUTO
         && info->species != SPECIES_AERODACTYL)
            return TCG_EVOLVE_NO_MATCH;
    }
    else if (species != info->preEvoSpecies || cardId == CARD_CLEFAIRY_DOLL)
    {
        return TCG_EVOLVE_NO_MATCH;
    }

    if (fieldSlot->depth >= ARRAY_COUNT(fieldSlot->stack))
        return TCG_EVOLVE_NO_TARGET;

    if (TcgSideActiveHasPower(side ^ 1, 35))
        return TCG_EVOLVE_POWER_BLOCKED;

    if (gBattleTurnCounter <= 1)
        return TCG_EVOLVE_FIRST_TURN;

    index = side * PARTY_SIZE + slot;
    if (gTcgBattleState.turnMonPlaced[index] == gBattleTurnCounter)
        return TCG_EVOLVE_SAME_TURN;
    if (gTcgBattleState.turnMonEvolved[index] == gBattleTurnCounter)
        return TCG_EVOLVE_ALREADY_EVOLVED;

    return TCG_EVOLVE_OK;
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
    u8 oldName[POKEMON_NAME_LENGTH + 1];

    if (fieldSlot == NULL || mon == NULL || info == NULL)
        return FALSE;
    if (!TcgField_CanEvolve(side, slot, info))
        return FALSE;

    oldHp = GetMonData(mon, MON_DATA_HP);
    oldMaxHp = GetMonData(mon, MON_DATA_MAX_HP);
    damage = (oldMaxHp > oldHp) ? (oldMaxHp - oldHp) : 0;
    GetMonData(mon, MON_DATA_NICKNAME, oldName);
    StringGet_Nickname(oldName);

    CreateTempMonFromCardId(mon, cardId);
    TcgPushFieldCard(side, slot, cardId);
    newMaxHp = GetMonData(mon, MON_DATA_MAX_HP);
    newHp = (newMaxHp > damage) ? (newMaxHp - damage) : 0;
    TcgCard_SetHp(mon, newHp);
    SetMonData(mon, MON_DATA_STATUS, &zeroStatus);
    // Evolution changes the card and therefore resets the once-per-turn
    // Pokémon Power flag, exactly like the decomp's ARENA_CARD_FLAGS reset.
    gTcgBattleState.powerUsedThisTurn[side * PARTY_SIZE + slot] = FALSE;

    MarkMonEvolved(side, slot);
    fieldSlot->turnEvolved = gTcgBattleState.turnMonEvolved[side * PARTY_SIZE + slot];
    TcgTriggerOnPlayPower(side, slot, cardId);

    TcgField_SyncSlotFromMon(side, slot);
    if (newHp == 0)
        Tcg_ResolveFaints(FALSE);

    if (slot == 0)
    {
        // A fainting evolution clears party[0] and may leave a promotion
        // pending. Do not rebuild the Active sprite from an empty slot; the
        // faint/promotion flow owns the replacement visuals.
        if (GetMonData(mon, MON_DATA_SPECIES) != SPECIES_NONE)
            TcgBattlerVisual_Refresh(side, TCG_VISUAL_EVOLVE);
    }
    else
    {
        UpdateTcgBenchHealthboxes();
    }

    if (side == B_SIDE_PLAYER)
    {
        u8 line[64];
        u8 *ptr = StringCopy(line, oldName[0] != EOS ? oldName : info->name);
        ptr = StringCopy(ptr, TCG_TEXT_EVOLVED_INTO);
        ptr = StringCopy(ptr, info->name);
        *ptr++ = CHAR_EXCL_MARK;
        *ptr = EOS;
        TcgUi_ShowMessage(B_WIN_MSG, line);
    }
    return TRUE;
}
