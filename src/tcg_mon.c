#include "global.h"
#include "tcg.h"
#include "tcg_mon.h"
#include "pokemon.h"
#include "string_util.h"
#include "constants/characters.h"
#include "constants/moves.h"
#include "constants/species.h"

u16 TcgMon_GetCardMaxHp(u16 cardId)
{
    const struct TcgCardInfo *info = GetTcgCardInfo(cardId);
    return (info != NULL && info->maxHp > 0) ? info->maxHp : TCG_MON_DEFAULT_HP;
}

static u16 GetBoxMonCardIdInternal(const struct BoxPokemon *boxMon)
{
    return (u16)(GetBoxMonData((struct BoxPokemon *)boxMon, MON_DATA_EXP) & 0xFFFF);
}

static bool8 BoxMonMatchesCard(const struct BoxPokemon *boxMon, u16 cardId)
{
    const struct TcgCardInfo *info = GetTcgCardInfo(cardId);
    u16 species;

    if (info == NULL)
        return FALSE;

    species = GetBoxMonData((struct BoxPokemon *)boxMon, MON_DATA_SPECIES);
    if (info->species != SPECIES_NONE)
        return species == info->species;

    // Trainer cards are created as Unown so the party/box structs can hold a
    // real species. PC icons may use a lettered Unown form, so accept the whole
    // Unown range and confirm the card nickname to avoid matching normal Unown.
    if (species != SPECIES_UNOWN
     && (species < SPECIES_UNOWN_B || species > SPECIES_UNOWN_QUESTION))
        return FALSE;

    {
        u8 nickname[POKEMON_NAME_LENGTH + 1];
        GetBoxMonData((struct BoxPokemon *)boxMon, MON_DATA_NICKNAME, nickname);
        return StringCompare(nickname, info->name) == 0;
    }
}

bool8 TcgMon_IsCardMon(const struct Pokemon *mon)
{
    u16 cardId = GetMonCardId(mon);
    const struct TcgCardInfo *info = GetTcgCardInfo(cardId);
    u16 species;

    if (info == NULL)
        return FALSE;

    species = GetMonData((struct Pokemon *)mon, MON_DATA_SPECIES);
    if (info->species != SPECIES_NONE)
        return species == info->species;

    if (species != SPECIES_UNOWN
     && (species < SPECIES_UNOWN_B || species > SPECIES_UNOWN_QUESTION))
        return FALSE;

    {
        u8 nickname[POKEMON_NAME_LENGTH + 1];
        GetMonData((struct Pokemon *)mon, MON_DATA_NICKNAME, nickname);
        return StringCompare(nickname, info->name) == 0;
    }
}

// The canonical card -> Pokemon constructor. Every field that is not derived
// from the card (OT, personality, encryption, checksum) is initialized by
// CreateMon. Card HP, card ID, status, moves and PP are applied afterwards.
// Setting max HP before current HP makes SetMonData write hpLost = 0 into the
// embedded BoxPokemon.
void CreateTempMonFromCardId(struct Pokemon *mon, u16 cardId)
{
    const struct TcgCardInfo *info = GetTcgCardInfo(cardId);
    u16 species;
    u16 hp;
    u32 zeroStatus = 0;
    u8 nickname[POKEMON_NAME_LENGTH + 1];

    ZeroMonData(mon);
    if (info == NULL)
        return;

    if (info->cardType == CARD_TYPE_TRAINER_ITEM || info->cardType == CARD_TYPE_TRAINER_SUPPORTER)
        species = SPECIES_UNOWN;
    else
        species = info->species != SPECIES_NONE ? info->species : SPECIES_BULBASAUR;

    CreateMon(mon, species, 1, 0, (struct OriginalTrainerId){0});

    StringCopyN(nickname, info->name, POKEMON_NAME_LENGTH);
    nickname[POKEMON_NAME_LENGTH] = EOS;
    SetMonData(mon, MON_DATA_NICKNAME, nickname);

    hp = TcgMon_GetCardMaxHp(cardId);
    SetMonData(mon, MON_DATA_MAX_HP, &hp);
    SetMonData(mon, MON_DATA_HP, &hp);
    SetMonData(mon, MON_DATA_STATUS, &zeroStatus);

    SetMonCardId(mon, cardId);
    mon->box.isBadEgg = FALSE;
    mon->box.isEgg = FALSE;

    if (info->isRareShiny)
    {
        bool32 isShiny = TRUE;
        SetMonData(mon, MON_DATA_IS_SHINY, &isShiny);
    }

    if (info->cardType == CARD_TYPE_TRAINER_ITEM || info->cardType == CARD_TYPE_TRAINER_SUPPORTER)
    {
        u16 none = MOVE_NONE;
        SetMonData(mon, MON_DATA_MOVE1, &none);
        SetMonData(mon, MON_DATA_MOVE2, &none);
        SetMonData(mon, MON_DATA_MOVE3, &none);
        SetMonData(mon, MON_DATA_MOVE4, &none);
        return;
    }

    // Populate combat moves from the TCG card.
    {
        u16 m1;
        u16 m2;
        u16 m3 = MOVE_NONE;
        u16 m4 = MOVE_RETREAT;

        if (info->pokemonPowerId != 0)
        {
            // Pokemon Power occupies Slot 1 (MOVE_HELPING_HAND marker).
            m1 = MOVE_HELPING_HAND;
            m2 = info->move1 != MOVE_NONE ? info->move1 : MOVE_TACKLE;
            m3 = info->move2;
        }
        else
        {
            m1 = info->move1 != MOVE_NONE ? info->move1 : MOVE_TACKLE;
            m2 = info->move2;
        }

        SetMonData(mon, MON_DATA_MOVE1, &m1);
        SetMonData(mon, MON_DATA_MOVE2, &m2);
        SetMonData(mon, MON_DATA_MOVE3, &m3);
        SetMonData(mon, MON_DATA_MOVE4, &m4);
    }

    {
        u8 maxPp = 99;
        SetMonData(mon, MON_DATA_PP1, &maxPp);
        SetMonData(mon, MON_DATA_PP2, &maxPp);
        SetMonData(mon, MON_DATA_PP3, &maxPp);
        SetMonData(mon, MON_DATA_PP4, &maxPp);
    }
}

bool8 TcgMon_ProjectBoxMon(const struct BoxPokemon *boxMon, struct Pokemon *mon)
{
    u16 cardId = GetBoxMonCardIdInternal(boxMon);

    if (!BoxMonMatchesCard(boxMon, cardId))
        return FALSE;

    // A deck card is always a fresh, full-HP card. Recreating it is deliberate:
    // BoxPokemon cannot store max HP, and the card metadata is the source of
    // truth for HP. This also forces hpLost = 0 and status = 0.
    CreateTempMonFromCardId(mon, cardId);
    return TRUE;
}

void TcgMon_InitBoxMonFromCard(struct BoxPokemon *boxMon, u16 cardId)
{
    struct Pokemon temp;

    CreateTempMonFromCardId(&temp, cardId);
    *boxMon = temp.box;
}
