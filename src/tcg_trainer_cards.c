#include "global.h"
#include "tcg.h"
#include "tcg_hand.h"
#include "tcg_field.h"
#include "pokemon.h"
#include "battle.h"
#include "battle_controllers.h"
#include "random.h"
#include "sound.h"
#include "constants/songs.h"
#include "constants/tcg_cards.h"
#define sPlayerParty (gParties[B_TRAINER_PLAYER])
#define sEnemyParty  (gParties[B_TRAINER_OPPONENT_A])
#define sPlayerCount (gPartiesCount[B_TRAINER_PLAYER])

static bool8 IsTrainerCardId(u16 cardId);

static u16 FindCardForSpecies(u16 species, u8 cardType)
{
    for (u32 c = 1; c <= NUM_TCG_CARDS; c++)
    {
        const struct TcgCardInfo *info = &gTcgCards[c];
        if (info->species == species && (cardType == 0xFF || info->cardType == cardType))
            return c;
    }
    return 0;
}

static u16 FindStage1SpeciesForBasic(u16 basicSpecies)
{
    for (u32 c = 1; c <= NUM_TCG_CARDS; c++)
    {
        const struct TcgCardInfo *info = &gTcgCards[c];
        if (info->cardType == CARD_TYPE_POKEMON_STAGE1 && info->preEvoSpecies == basicSpecies)
            return info->species;
    }
    return SPECIES_NONE;
}

static void ApplyCardToSlotPreservingDamage(struct Pokemon *mon, u16 cardId, bool8 cureStatus)
{
    u16 hp = GetMonData(mon, MON_DATA_HP);
    u16 maxHp = GetMonData(mon, MON_DATA_MAX_HP);
    u16 damage = (maxHp > hp) ? (maxHp - hp) : 0;

    CreateTempMonFromCardId(mon, cardId);

    u16 newMaxHp = GetMonData(mon, MON_DATA_MAX_HP);
    u16 newHp = (newMaxHp > damage) ? (newMaxHp - damage) : 0;
    SetMonData(mon, MON_DATA_HP, &newHp);

    if (cureStatus)
    {
        u32 zeroStatus = 0;
        SetMonData(mon, MON_DATA_STATUS, &zeroStatus);
    }
}

static void DrawCardsToPlayerHand(u8 count)
{
    while (count > 0 && gTcgBattleState.playerDeckRemainingCount > 0 && TcgHand_GetCount() < TCG_HAND_MAX)
    {
        DrawCardForPlayer();
        count--;
    }
}

static bool8 DrawSpecificCardFromTopToPlayerHand(u8 topCount, bool8 basicOnly, bool8 pokemonOnly, bool8 trainerOnly)
{
    u32 searchCount = topCount;
    u32 i;

    if (searchCount > gTcgBattleState.playerDeckRemainingCount)
        searchCount = gTcgBattleState.playerDeckRemainingCount;

    for (i = 0; i < searchCount; i++)
    {
        u16 cid = gTcgBattleState.playerDeckRemaining[i];
        const struct TcgCardInfo *info = GetTcgCardInfo(cid);
        bool8 match = TRUE;

        if (!info)
            continue;

        if (basicOnly && (info->cardType != CARD_TYPE_POKEMON_BASIC || info->species == SPECIES_NONE || cid == CARD_MYSTERIOUS_FOSSIL))
            match = FALSE;
        if (pokemonOnly && info->species == SPECIES_NONE)
            match = FALSE;
        if (trainerOnly && info->cardType != CARD_TYPE_TRAINER_ITEM && info->cardType != CARD_TYPE_TRAINER_SUPPORTER)
            match = FALSE;

        if (match && TcgHand_GetCount() < TCG_HAND_MAX)
        {
            for (u32 j = i; j + 1 < gTcgBattleState.playerDeckRemainingCount; j++)
                gTcgBattleState.playerDeckRemaining[j] = gTcgBattleState.playerDeckRemaining[j + 1];
            gTcgBattleState.playerDeckRemaining[gTcgBattleState.playerDeckRemainingCount - 1] = 0;
            gTcgBattleState.playerDeckRemainingCount--;
            TcgHand_AddCard(cid);
            return TRUE;
        }
    }
    return FALSE;
}

static bool8 DrawSpecificCardToPlayerHand(bool8 basicOnly, bool8 pokemonOnly, bool8 trainerOnly)
{
    return DrawSpecificCardFromTopToPlayerHand(DECK_SIZE, basicOnly, pokemonOnly, trainerOnly);
}

static void ShufflePlayerDeckRemaining(void);
static void ShuffleOpponentDeckRemaining(void);
static bool8 DrawSpecificCardFromTopToOpponentHand(u8 topCount, bool8 basicOnly, bool8 pokemonOnly, bool8 trainerOnly);

static bool8 TradePokemonCardWithDeck(void)
{
    for (u32 i = 0; i < TcgHand_GetCount(); i++)
    {
        u16 handCard = TcgHand_GetCard(i);
        const struct TcgCardInfo *handInfo = GetTcgCardInfo(handCard);

        if (handInfo == NULL || handInfo->species == SPECIES_NONE)
            continue;

        TcgHand_RemoveAt(i);
        if (!DrawSpecificCardFromTopToPlayerHand(DECK_SIZE, FALSE, TRUE, FALSE))
        {
            TcgHand_AddCard(handCard);
            return FALSE;
        }

        // The traded card goes into the deck, then the deck is shuffled.
        if (gTcgBattleState.playerDeckRemainingCount < DECK_SIZE)
            gTcgBattleState.playerDeckRemaining[gTcgBattleState.playerDeckRemainingCount++] = handCard;
        ShufflePlayerDeckRemaining();
        return TRUE;
    }

    return FALSE;
}

static bool8 TradePokemonCardWithDeckForOpponent(void)
{
    for (u32 i = 0; i < gTcgBattleState.opponentHandCount; i++)
    {
        u16 handCard = gTcgBattleState.opponentHand[i];
        const struct TcgCardInfo *handInfo = GetTcgCardInfo(handCard);

        if (handInfo == NULL || handInfo->species == SPECIES_NONE)
            continue;

        for (u32 j = i; j + 1 < gTcgBattleState.opponentHandCount; j++)
            gTcgBattleState.opponentHand[j] = gTcgBattleState.opponentHand[j + 1];
        gTcgBattleState.opponentHand[--gTcgBattleState.opponentHandCount] = 0;

        if (!DrawSpecificCardFromTopToOpponentHand(DECK_SIZE, FALSE, TRUE, FALSE))
        {
            gTcgBattleState.opponentHand[gTcgBattleState.opponentHandCount++] = handCard;
            return FALSE;
        }

        if (gTcgBattleState.opponentDeckRemainingCount < DECK_SIZE)
            gTcgBattleState.opponentDeckRemaining[gTcgBattleState.opponentDeckRemainingCount++] = handCard;
        ShuffleOpponentDeckRemaining();
        return TRUE;
    }
    return FALSE;
}

static void ShufflePlayerDeckRemaining(void)
{
    for (u32 i = gTcgBattleState.playerDeckRemainingCount; i > 1; i--)
    {
        u32 j = Random() % i;
        u16 tmp = gTcgBattleState.playerDeckRemaining[i - 1];
        gTcgBattleState.playerDeckRemaining[i - 1] = gTcgBattleState.playerDeckRemaining[j];
        gTcgBattleState.playerDeckRemaining[j] = tmp;
    }
}

static void ShuffleOpponentDeckRemaining(void)
{
    for (u32 i = gTcgBattleState.opponentDeckRemainingCount; i > 1; i--)
    {
        u32 j = Random() % i;
        u16 tmp = gTcgBattleState.opponentDeckRemaining[i - 1];
        gTcgBattleState.opponentDeckRemaining[i - 1] = gTcgBattleState.opponentDeckRemaining[j];
        gTcgBattleState.opponentDeckRemaining[j] = tmp;
    }
}

static void PutCardOnTopOfPlayerDeck(u16 cardId)
{
    if (gTcgBattleState.playerDeckRemainingCount >= DECK_SIZE)
        return;

    for (u32 i = gTcgBattleState.playerDeckRemainingCount; i > 0; i--)
        gTcgBattleState.playerDeckRemaining[i] = gTcgBattleState.playerDeckRemaining[i - 1];
    gTcgBattleState.playerDeckRemaining[0] = cardId;
    gTcgBattleState.playerDeckRemainingCount++;
}

static void PutCardOnTopOfOpponentDeck(u16 cardId)
{
    if (gTcgBattleState.opponentDeckRemainingCount >= DECK_SIZE)
        return;

    for (u32 i = gTcgBattleState.opponentDeckRemainingCount; i > 0; i--)
        gTcgBattleState.opponentDeckRemaining[i] = gTcgBattleState.opponentDeckRemaining[i - 1];
    gTcgBattleState.opponentDeckRemaining[0] = cardId;
    gTcgBattleState.opponentDeckRemainingCount++;
}

static bool8 IsDarkEvolutionCard(const struct TcgCardInfo *info)
{
    if (info == NULL
     || (info->cardType != CARD_TYPE_POKEMON_STAGE1 && info->cardType != CARD_TYPE_POKEMON_STAGE2))
        return FALSE;

    return info->name != NULL
        && info->name[0] == 'D'
        && info->name[1] == 'a'
        && info->name[2] == 'r'
        && info->name[3] == 'k'
        && info->name[4] == ' ';
}

static u8 TcgReorderPriority(u16 cardId)
{
    const struct TcgCardInfo *info = GetTcgCardInfo(cardId);

    if (info == NULL)
        return 3;
    if (info->cardType == CARD_TYPE_POKEMON_BASIC && info->species != SPECIES_NONE)
        return 0;
    if (info->cardType == CARD_TYPE_POKEMON_STAGE1 || info->cardType == CARD_TYPE_POKEMON_STAGE2)
        return 1;
    if (info->cardType == CARD_TYPE_TRAINER_ITEM || info->cardType == CARD_TYPE_TRAINER_SUPPORTER)
        return 2;
    return 3;
}

// Pokedex keeps its card-advantage-neutral behaviour: the top five cards stay
// in the deck, but are ordered so the most playable card is on top. A full
// manual reorder UI is outside the current battle window set.
static void ReorderTopDeckCards(u8 side)
{
    u16 *deck = (side == B_SIDE_PLAYER)
        ? gTcgBattleState.playerDeckRemaining
        : gTcgBattleState.opponentDeckRemaining;
    u8 count = (side == B_SIDE_PLAYER)
        ? gTcgBattleState.playerDeckRemainingCount
        : gTcgBattleState.opponentDeckRemainingCount;
    u8 n = (count < 5) ? count : 5;

    for (u8 i = 1; i < n; i++)
    {
        u16 key = deck[i];
        u8 keyPriority = TcgReorderPriority(key);
        s8 j = i - 1;

        while (j >= 0 && TcgReorderPriority(deck[j]) > keyPriority)
        {
            deck[j + 1] = deck[j];
            j--;
        }
        deck[j + 1] = key;
    }
}

static void TcgDealTenToActive(enum BattlerId battler)
{
    struct Pokemon *mon = GetBattlerMon(battler);
    u16 hp = GetMonData(mon, MON_DATA_HP);

    hp = (hp > 10) ? hp - 10 : 0;
    SetMonData(mon, MON_DATA_HP, &hp);
    gBattleMons[battler].hp = hp;
}

// Digger alternates coin flips until someone gets tails; that duelist's
// Active Pokémon takes 10 damage.
static void TcgResolveDigger(enum BattlerId first, enum BattlerId second)
{
    enum BattlerId flipper = first;

    while (TRUE)
    {
        if ((Random() & 1) == 0)
        {
            TcgDealTenToActive(flipper);
            return;
        }
        flipper = (flipper == first) ? second : first;
    }
}

static bool8 MoveTrainerCardFromHandToDeck(u8 side)
{
    if (side == B_SIDE_PLAYER)
    {
        for (u32 i = 0; i < TcgHand_GetCount(); i++)
        {
            u16 cardId = TcgHand_GetCard(i);
            if (!IsTrainerCardId(cardId)
             || gTcgBattleState.playerDeckRemainingCount >= DECK_SIZE)
                continue;
            TcgHand_RemoveAt(i);
            gTcgBattleState.playerDeckRemaining[gTcgBattleState.playerDeckRemainingCount++] = cardId;
            return TRUE;
        }
    }
    else
    {
        for (u32 i = 0; i < gTcgBattleState.opponentHandCount; i++)
        {
            u16 cardId = gTcgBattleState.opponentHand[i];
            if (!IsTrainerCardId(cardId)
             || gTcgBattleState.opponentDeckRemainingCount >= DECK_SIZE)
                continue;
            for (u32 j = i; j + 1 < gTcgBattleState.opponentHandCount; j++)
                gTcgBattleState.opponentHand[j] = gTcgBattleState.opponentHand[j + 1];
            gTcgBattleState.opponentHand[--gTcgBattleState.opponentHandCount] = 0;
            gTcgBattleState.opponentDeckRemaining[gTcgBattleState.opponentDeckRemainingCount++] = cardId;
            return TRUE;
        }
    }

    return FALSE;
}

static bool8 DrawEvolutionCardToPlayerHand(bool8 colorlessOnly, bool8 pokemonOnly, bool8 darkOnly)
{
    for (u32 i = 0; i < gTcgBattleState.playerDeckRemainingCount; i++)
    {
        u16 cid = gTcgBattleState.playerDeckRemaining[i];
        const struct TcgCardInfo *info = GetTcgCardInfo(cid);
        if (!info)
            continue;
        if (info->cardType != CARD_TYPE_POKEMON_STAGE1 && info->cardType != CARD_TYPE_POKEMON_STAGE2)
            continue;
        if (pokemonOnly && info->species == SPECIES_NONE)
            continue;
        if (colorlessOnly && info->energyType != ENERGY_COLORLESS)
            continue;
        if (darkOnly && !IsDarkEvolutionCard(info))
            continue;
        if (TcgHand_GetCount() >= TCG_HAND_MAX)
            return FALSE;

        for (u32 j = i; j + 1 < gTcgBattleState.playerDeckRemainingCount; j++)
            gTcgBattleState.playerDeckRemaining[j] = gTcgBattleState.playerDeckRemaining[j + 1];
        gTcgBattleState.playerDeckRemaining[gTcgBattleState.playerDeckRemainingCount - 1] = 0;
        gTcgBattleState.playerDeckRemainingCount--;
        TcgHand_AddCard(cid);
        return TRUE;
    }
    return FALSE;
}

static bool8 FindCardInPlayerDeck(u16 cardId)
{
    for (u32 i = 0; i < gTcgBattleState.playerDeckRemainingCount; i++)
    {
        if (gTcgBattleState.playerDeckRemaining[i] != cardId)
            continue;
        if (TcgHand_GetCount() >= TCG_HAND_MAX)
            return FALSE;
        for (u32 j = i; j + 1 < gTcgBattleState.playerDeckRemainingCount; j++)
            gTcgBattleState.playerDeckRemaining[j] = gTcgBattleState.playerDeckRemaining[j + 1];
        gTcgBattleState.playerDeckRemaining[gTcgBattleState.playerDeckRemainingCount - 1] = 0;
        gTcgBattleState.playerDeckRemainingCount--;
        TcgHand_AddCard(cardId);
        return TRUE;
    }
    return FALSE;
}

static u8 DiscardPlayerHandCards(u8 count)
{
    u8 discarded = 0;
    while (discarded < count && TcgHand_GetCount() > 0)
    {
        u16 cid = TcgHand_GetCard(TcgHand_GetCount() - 1);
        RecordDiscardedCard(B_SIDE_PLAYER, cid);
        TcgHand_RemoveAt(TcgHand_GetCount() - 1);
        discarded++;
    }
    return discarded;
}

static void MovePlayerHandCardsToDeck(u8 count)
{
    while (count > 0 && TcgHand_GetCount() > 0 && gTcgBattleState.playerDeckRemainingCount < DECK_SIZE)
    {
        u16 cid = TcgHand_GetCard(TcgHand_GetCount() - 1);
        TcgHand_RemoveAt(TcgHand_GetCount() - 1);
        gTcgBattleState.playerDeckRemaining[gTcgBattleState.playerDeckRemainingCount++] = cid;
        count--;
    }
}

static void MoveOpponentHandCardsToDeck(u8 count)
{
    while (count > 0 && gTcgBattleState.opponentHandCount > 0 && gTcgBattleState.opponentDeckRemainingCount < DECK_SIZE)
    {
        u16 cid = gTcgBattleState.opponentHand[gTcgBattleState.opponentHandCount - 1];
        gTcgBattleState.opponentHand[--gTcgBattleState.opponentHandCount] = 0;
        gTcgBattleState.opponentDeckRemaining[gTcgBattleState.opponentDeckRemainingCount++] = cid;
        count--;
    }
}

static void ShuffleOpponentHandIntoDeck(u8 drawCount)
{
    MoveOpponentHandCardsToDeck(gTcgBattleState.opponentHandCount);
    ShuffleOpponentDeckRemaining();
    while (drawCount-- > 0)
        DrawCardForOpponent();
}

static void ShufflePlayerHandIntoDeck(u8 drawCount)
{
    MovePlayerHandCardsToDeck(TcgHand_GetCount());
    ShufflePlayerDeckRemaining();
    while (drawCount-- > 0)
        DrawCardForPlayer();
}

static u8 FindOpponentHealTarget(u16 cardId)
{
    u8 best = 0xFF;
    u32 bestScore = 0;
    struct Pokemon *party = gParties[B_TRAINER_OPPONENT_A];

    for (u8 slot = 0; slot < MAX_FIELD_POKEMON; slot++)
    {
        u16 species = GetMonData(&party[slot], MON_DATA_SPECIES);
        u16 hp = GetMonData(&party[slot], MON_DATA_HP);
        u16 maxHp = GetMonData(&party[slot], MON_DATA_MAX_HP);
        if (species == SPECIES_NONE || hp == 0)
            continue;

        u32 score = 0;
        if (cardId == CARD_FULL_HEAL)
        {
            // Full Heal is an Active-only card in this project.
            if (slot != 0)
                continue;
            score = GetMonData(&party[slot], MON_DATA_STATUS) != 0;
            if (gBattleMons[GetBattlerAtPosition(B_POSITION_OPPONENT_LEFT)].volatiles.confusionTimer > 0)
                score = 1;
        }
        else
        {
            if (cardId == CARD_SUPER_POTION
             && gTcgBattleState.slotEnergyCount[B_SIDE_OPPONENT][slot] == 0)
                continue;
            score = (maxHp > hp) ? (maxHp - hp) : 0;
        }

        if (score > bestScore)
        {
            bestScore = score;
            best = slot;
        }
    }
    return best;
}

static u8 FindOpponentSwitchTarget(void)
{
    u8 best = 0xFF;
    u16 bestHp = 0;
    struct Pokemon *party = gParties[B_TRAINER_OPPONENT_A];

    for (u8 slot = 1; slot < MAX_FIELD_POKEMON; slot++)
    {
        u16 species = GetMonData(&party[slot], MON_DATA_SPECIES);
        u16 hp = GetMonData(&party[slot], MON_DATA_HP);
        if (species != SPECIES_NONE && hp > bestHp)
        {
            bestHp = hp;
            best = slot;
        }
    }
    return best;
}

static u8 FindEnergySlotForSide(u8 side, u8 minEnergy)
{
    u8 trainer = (side == B_SIDE_PLAYER) ? B_TRAINER_PLAYER : B_TRAINER_OPPONENT_A;

    for (u8 slot = 0; slot < MAX_FIELD_POKEMON; slot++)
    {
        if (GetMonData(&gParties[trainer][slot], MON_DATA_SPECIES) != SPECIES_NONE
         && GetMonData(&gParties[trainer][slot], MON_DATA_HP) > 0
         && gTcgBattleState.slotEnergyCount[side][slot] >= minEnergy)
            return slot;
    }
    return 0xFF;
}

static u8 FindPlayerEnergySlot(u8 minEnergy)
{
    return FindEnergySlotForSide(B_SIDE_PLAYER, minEnergy);
}

static u8 FindPlayerGustTarget(void)
{
    u8 best = 0xFF;
    u16 bestHp = 0;
    struct Pokemon *party = gParties[B_TRAINER_PLAYER];

    for (u8 slot = 1; slot < MAX_FIELD_POKEMON; slot++)
    {
        u16 species = GetMonData(&party[slot], MON_DATA_SPECIES);
        u16 hp = GetMonData(&party[slot], MON_DATA_HP);
        if (species != SPECIES_NONE && hp > bestHp)
        {
            bestHp = hp;
            best = slot;
        }
    }
    return best;
}

static u8 FindOpponentScoopTarget(void)
{
    u8 best = 0xFF;
    u16 bestHp = 0xFFFF;
    struct Pokemon *party = gParties[B_TRAINER_OPPONENT_A];

    for (u8 slot = 1; slot < MAX_FIELD_POKEMON; slot++)
    {
        u16 species = GetMonData(&party[slot], MON_DATA_SPECIES);
        u16 hp = GetMonData(&party[slot], MON_DATA_HP);
        if (species != SPECIES_NONE && hp > 0 && hp < bestHp)
        {
            bestHp = hp;
            best = slot;
        }
    }
    return best;
}

static void DrawCardsToOpponentHand(u8 count)
{
    while (count > 0 && gTcgBattleState.opponentHandCount < 10)
    {
        if (!DrawCardForOpponent())
            break;
        count--;
    }
}

static bool8 DrawSpecificCardFromTopToOpponentHand(u8 topCount, bool8 basicOnly, bool8 pokemonOnly, bool8 trainerOnly)
{
    u32 searchCount = topCount;

    if (searchCount > gTcgBattleState.opponentDeckRemainingCount)
        searchCount = gTcgBattleState.opponentDeckRemainingCount;

    for (u32 i = 0; i < searchCount; i++)
    {
        u16 cid = gTcgBattleState.opponentDeckRemaining[i];
        const struct TcgCardInfo *info = GetTcgCardInfo(cid);
        bool8 match = TRUE;

        if (info == NULL)
            continue;
        if (basicOnly && (info->cardType != CARD_TYPE_POKEMON_BASIC || info->species == SPECIES_NONE || cid == CARD_MYSTERIOUS_FOSSIL))
            match = FALSE;
        if (pokemonOnly && info->species == SPECIES_NONE)
            match = FALSE;
        if (trainerOnly && info->cardType != CARD_TYPE_TRAINER_ITEM && info->cardType != CARD_TYPE_TRAINER_SUPPORTER)
            match = FALSE;

        if (match && gTcgBattleState.opponentHandCount < 10)
        {
            for (u32 j = i; j + 1 < gTcgBattleState.opponentDeckRemainingCount; j++)
                gTcgBattleState.opponentDeckRemaining[j] = gTcgBattleState.opponentDeckRemaining[j + 1];
            gTcgBattleState.opponentDeckRemaining[gTcgBattleState.opponentDeckRemainingCount - 1] = 0;
            gTcgBattleState.opponentDeckRemainingCount--;
            gTcgBattleState.opponentHand[gTcgBattleState.opponentHandCount++] = cid;
            return TRUE;
        }
    }

    return FALSE;
}

static bool8 DrawSpecificCardToOpponentHand(bool8 basicOnly, bool8 pokemonOnly, bool8 trainerOnly)
{
    for (u32 i = 0; i < gTcgBattleState.opponentDeckRemainingCount; i++)
    {
        u16 cid = gTcgBattleState.opponentDeckRemaining[i];
        const struct TcgCardInfo *info = GetTcgCardInfo(cid);
        if (!info)
            continue;

        bool8 match = TRUE;
        if (basicOnly && (info->cardType != CARD_TYPE_POKEMON_BASIC || info->species == SPECIES_NONE || cid == CARD_MYSTERIOUS_FOSSIL))
            match = FALSE;
        if (pokemonOnly && info->species == SPECIES_NONE)
            match = FALSE;
        if (trainerOnly && info->cardType != CARD_TYPE_TRAINER_ITEM && info->cardType != CARD_TYPE_TRAINER_SUPPORTER)
            match = FALSE;

        if (match && gTcgBattleState.opponentHandCount < 10)
        {
            for (u32 j = i; j + 1 < gTcgBattleState.opponentDeckRemainingCount; j++)
                gTcgBattleState.opponentDeckRemaining[j] = gTcgBattleState.opponentDeckRemaining[j + 1];
            gTcgBattleState.opponentDeckRemaining[gTcgBattleState.opponentDeckRemainingCount - 1] = 0;
            gTcgBattleState.opponentDeckRemainingCount--;
            gTcgBattleState.opponentHand[gTcgBattleState.opponentHandCount++] = cid;
            return TRUE;
        }
    }
    return FALSE;
}

static bool8 DrawEvolutionCardToOpponentHand(bool8 colorlessOnly, bool8 pokemonOnly, bool8 darkOnly)
{
    for (u32 i = 0; i < gTcgBattleState.opponentDeckRemainingCount; i++)
    {
        u16 cid = gTcgBattleState.opponentDeckRemaining[i];
        const struct TcgCardInfo *info = GetTcgCardInfo(cid);
        if (!info)
            continue;
        if (info->cardType != CARD_TYPE_POKEMON_STAGE1 && info->cardType != CARD_TYPE_POKEMON_STAGE2)
            continue;
        if (pokemonOnly && info->species == SPECIES_NONE)
            continue;
        if (colorlessOnly && info->energyType != ENERGY_COLORLESS)
            continue;
        if (darkOnly && !IsDarkEvolutionCard(info))
            continue;
        if (gTcgBattleState.opponentHandCount >= 10)
            return FALSE;

        for (u32 j = i; j + 1 < gTcgBattleState.opponentDeckRemainingCount; j++)
            gTcgBattleState.opponentDeckRemaining[j] = gTcgBattleState.opponentDeckRemaining[j + 1];
        gTcgBattleState.opponentDeckRemaining[gTcgBattleState.opponentDeckRemainingCount - 1] = 0;
        gTcgBattleState.opponentDeckRemainingCount--;
        gTcgBattleState.opponentHand[gTcgBattleState.opponentHandCount++] = cid;
        return TRUE;
    }
    return FALSE;
}

static void DiscardOpponentHandCards(u8 count)
{
    while (count > 0 && gTcgBattleState.opponentHandCount > 0)
    {
        u16 cid = gTcgBattleState.opponentHand[gTcgBattleState.opponentHandCount - 1];
        RecordDiscardedCard(B_SIDE_OPPONENT, cid);
        gTcgBattleState.opponentHand[--gTcgBattleState.opponentHandCount] = 0;
        count--;
    }
}

static bool8 IsTrainerCardId(u16 cardId)
{
    const struct TcgCardInfo *info = GetTcgCardInfo(cardId);
    return info && (info->cardType == CARD_TYPE_TRAINER_ITEM || info->cardType == CARD_TYPE_TRAINER_SUPPORTER);
}

static void ShuffleTrainerCardsFromHandsIntoDecks(void)
{
    u32 i = TcgHand_GetCount();
    while (i > 0)
    {
        u16 cid = TcgHand_GetCard(--i);
        if (!IsTrainerCardId(cid) || gTcgBattleState.playerDeckRemainingCount >= DECK_SIZE)
            continue;
        TcgHand_RemoveAt(i);
        gTcgBattleState.playerDeckRemaining[gTcgBattleState.playerDeckRemainingCount++] = cid;
    }

    i = gTcgBattleState.opponentHandCount;
    while (i > 0)
    {
        u16 cid = gTcgBattleState.opponentHand[i - 1];
        if (!IsTrainerCardId(cid) || gTcgBattleState.opponentDeckRemainingCount >= DECK_SIZE)
        {
            i--;
            continue;
        }
        gTcgBattleState.opponentHand[i - 1] = gTcgBattleState.opponentHand[--gTcgBattleState.opponentHandCount];
        gTcgBattleState.opponentDeckRemaining[gTcgBattleState.opponentDeckRemainingCount++] = cid;
        i = gTcgBattleState.opponentHandCount;
    }

    ShufflePlayerDeckRemaining();
    ShuffleOpponentDeckRemaining();
}

bool8 ExecuteOpponentTrainerCardEffect(u16 cardId)
{
    const struct TcgCardInfo *info = GetTcgCardInfo(cardId);
    if (!info)
        return FALSE;

    enum BattlerId oppBattler = GetBattlerAtPosition(B_POSITION_OPPONENT_LEFT);
    struct Pokemon *oppParty = gParties[B_TRAINER_OPPONENT_A];

    // Vileplume: Hay Fever blocks the opponent's Trainer Item cards.
    if (info->cardType == CARD_TYPE_TRAINER_ITEM && TcgSideActiveHasPower(B_SIDE_PLAYER, 9))
        return FALSE;

    if (info->cardType == CARD_TYPE_TRAINER_SUPPORTER)
    {
        if (gTcgBattleState.supporterUsedBySide[B_SIDE_OPPONENT])
            return FALSE;
    }

    switch (cardId)
    {
    case CARD_BILL:
    case CARD_CHALLENGE:
    case CARD_HERE_COMES_TEAM_ROCKET:
        DrawCardsToOpponentHand(2);
        break;
    case CARD_PROFESSOR_OAK:
        DiscardOpponentHandCards(gTcgBattleState.opponentHandCount);
        DrawCardsToOpponentHand(5);
        break;
    case CARD_BILLS_TELEPORTER:
        if ((Random() & 1) != 0)
            return FALSE;
        DrawCardsToOpponentHand(4);
        break;
    case CARD_COMPUTER_ERROR:
        DrawCardsToOpponentHand(5);
        DrawCardsToPlayerHand(5);
        break;
    case CARD_GAMBLER:
        MoveOpponentHandCardsToDeck(gTcgBattleState.opponentHandCount);
        ShuffleOpponentDeckRemaining();
        DrawCardsToOpponentHand((Random() & 1) == 0 ? 8 : 1);
        break;
    case CARD_MAINTENANCE:
        MoveOpponentHandCardsToDeck(2);
        ShuffleOpponentDeckRemaining();
        DrawCardsToOpponentHand(1);
        break;
    case CARD_POKE_RECEIVER:
        if ((Random() & 1) != 0)
            return FALSE;
        if (!DrawSpecificCardToOpponentHand(TRUE, TRUE, FALSE))
            return FALSE;
        ShuffleOpponentDeckRemaining();
        break;
    case CARD_MASTER_BALL:
        // Look at the top 7 cards, take a Pokémon, then shuffle the rest.
        if (!DrawSpecificCardFromTopToOpponentHand(7, FALSE, TRUE, FALSE))
            return FALSE;
        ShuffleOpponentDeckRemaining();
        break;
    case CARD_POKEMON_TRADER:
        if (!TradePokemonCardWithDeckForOpponent())
            return FALSE;
        break;
    case CARD_BILLS_PC:
        if (!DrawEvolutionCardToOpponentHand(FALSE, TRUE, FALSE))
            return FALSE;
        ShuffleOpponentDeckRemaining();
        break;
    case CARD_MOON_STONE:
        if (!DrawEvolutionCardToOpponentHand(TRUE, FALSE, FALSE))
            return FALSE;
        ShuffleOpponentDeckRemaining();
        break;
    case CARD_THE_BOSSS_WAY:
        if (!DrawEvolutionCardToOpponentHand(FALSE, FALSE, TRUE))
            return FALSE;
        ShuffleOpponentDeckRemaining();
        break;
    case CARD_COMPUTER_SEARCH:
        DiscardOpponentHandCards(2);
        if (!DrawSpecificCardToOpponentHand(FALSE, FALSE, FALSE))
            return FALSE;
        ShuffleOpponentDeckRemaining();
        break;
    case CARD_ITEM_FINDER:
    {
        bool8 recovered = FALSE;
        DiscardOpponentHandCards(2);
        for (u32 i = gTcgBattleState.opponentDiscardCount; i > 0 && gTcgBattleState.opponentHandCount < 10; i--)
        {
            u16 rec = gTcgBattleState.opponentDiscardPile[i - 1];
            const struct TcgCardInfo *recInfo = GetTcgCardInfo(rec);
            if (recInfo && recInfo->cardType == CARD_TYPE_TRAINER_ITEM)
            {
                for (u32 j = i - 1; j + 1 < gTcgBattleState.opponentDiscardCount; j++)
                    gTcgBattleState.opponentDiscardPile[j] = gTcgBattleState.opponentDiscardPile[j + 1];
                gTcgBattleState.opponentDiscardCount--;
                gTcgBattleState.opponentHand[gTcgBattleState.opponentHandCount++] = rec;
                recovered = TRUE;
                break;
            }
        }
        if (!recovered)
            return FALSE;
        break;
    }
    case CARD_FOSSIL_EXCAVATION:
        {
            bool8 recovered = FALSE;
            for (u32 i = 0; i < gTcgBattleState.opponentDeckRemainingCount; i++)
            {
                if (gTcgBattleState.opponentDeckRemaining[i] != CARD_MYSTERIOUS_FOSSIL)
                    continue;
                if (gTcgBattleState.opponentHandCount >= 10)
                    break;
                for (u32 j = i; j + 1 < gTcgBattleState.opponentDeckRemainingCount; j++)
                    gTcgBattleState.opponentDeckRemaining[j] = gTcgBattleState.opponentDeckRemaining[j + 1];
                gTcgBattleState.opponentDeckRemaining[gTcgBattleState.opponentDeckRemainingCount - 1] = 0;
                gTcgBattleState.opponentDeckRemainingCount--;
                gTcgBattleState.opponentHand[gTcgBattleState.opponentHandCount++] = CARD_MYSTERIOUS_FOSSIL;
                recovered = TRUE;
                break;
            }
            if (!recovered)
            {
                for (u32 i = gTcgBattleState.opponentDiscardCount; i > 0 && gTcgBattleState.opponentHandCount < 10; i--)
                {
                    if (gTcgBattleState.opponentDiscardPile[i - 1] == CARD_MYSTERIOUS_FOSSIL)
                    {
                        u16 rec = gTcgBattleState.opponentDiscardPile[i - 1];
                        for (u32 j = i - 1; j + 1 < gTcgBattleState.opponentDiscardCount; j++)
                            gTcgBattleState.opponentDiscardPile[j] = gTcgBattleState.opponentDiscardPile[j + 1];
                        gTcgBattleState.opponentDiscardCount--;
                        gTcgBattleState.opponentHand[gTcgBattleState.opponentHandCount++] = rec;
                        recovered = TRUE;
                        break;
                    }
                }
            }
            if (!recovered)
                return FALSE;
            ShuffleOpponentDeckRemaining();
        }
        break;
    case CARD_POKEMON_RETRANSFER:
    {
        bool8 moved = FALSE;
        for (u32 i = gTcgBattleState.opponentDiscardCount; i > 0 && gTcgBattleState.opponentDeckRemainingCount < DECK_SIZE; i--)
        {
            u16 rec = gTcgBattleState.opponentDiscardPile[i - 1];
            const struct TcgCardInfo *recInfo = GetTcgCardInfo(rec);
            if (recInfo && (recInfo->cardType == CARD_TYPE_POKEMON_STAGE1 || recInfo->cardType == CARD_TYPE_POKEMON_STAGE2))
            {
                for (u32 j = i - 1; j + 1 < gTcgBattleState.opponentDiscardCount; j++)
                    gTcgBattleState.opponentDiscardPile[j] = gTcgBattleState.opponentDiscardPile[j + 1];
                gTcgBattleState.opponentDiscardCount--;
                PutCardOnTopOfOpponentDeck(rec);
                moved = TRUE;
                break;
            }
        }
        if (!moved)
            return FALSE;
        break;
    }
    case CARD_NIGHTLY_GARBAGE_RUN:
        {
            u8 moved = 0;
            u32 i = gTcgBattleState.opponentDiscardCount;
            while (i > 0 && moved < 3 && gTcgBattleState.opponentDeckRemainingCount < DECK_SIZE)
            {
                u16 rec = gTcgBattleState.opponentDiscardPile[i - 1];
                const struct TcgCardInfo *recInfo = GetTcgCardInfo(rec);
                if (!recInfo || recInfo->species == SPECIES_NONE)
                {
                    i--;
                    continue;
                }
                for (u32 j = i - 1; j + 1 < gTcgBattleState.opponentDiscardCount; j++)
                    gTcgBattleState.opponentDiscardPile[j] = gTcgBattleState.opponentDiscardPile[j + 1];
                gTcgBattleState.opponentDiscardCount--;
                gTcgBattleState.opponentDeckRemaining[gTcgBattleState.opponentDeckRemainingCount++] = rec;
                moved++;
                i = gTcgBattleState.opponentDiscardCount;
            }
            if (moved > 0)
                ShuffleOpponentDeckRemaining();
        }
        break;
    case CARD_RECYCLE:
        if ((Random() & 1) != 0
         || gTcgBattleState.opponentDiscardCount == 0
         || gTcgBattleState.opponentDeckRemainingCount >= DECK_SIZE)
            return FALSE;
        PutCardOnTopOfOpponentDeck(gTcgBattleState.opponentDiscardPile[--gTcgBattleState.opponentDiscardCount]);
        break;
    case CARD_POKEDEX:
        ReorderTopDeckCards(B_SIDE_OPPONENT);
        break;
    case CARD_POTION:
    case CARD_SUPER_POTION:
        {
            u8 slot = FindOpponentHealTarget(cardId);
            if (slot == 0xFF)
                return FALSE;
            u16 hp = GetMonData(&oppParty[slot], MON_DATA_HP);
            u16 maxHp = GetMonData(&oppParty[slot], MON_DATA_MAX_HP);
            hp += (cardId == CARD_POTION) ? 20 : 40;
            if (hp > maxHp)
                hp = maxHp;
            SetMonData(&oppParty[slot], MON_DATA_HP, &hp);
            if (slot == 0)
                gBattleMons[oppBattler].hp = hp;
            if (cardId == CARD_SUPER_POTION)
                DiscardEnergyFromSlot(B_SIDE_OPPONENT, slot, 1);
        }
        break;
    case CARD_FULL_HEAL:
        {
            u8 slot = FindOpponentHealTarget(cardId);
            if (slot == 0xFF)
                return FALSE;
            u32 zeroStatus = 0;
            SetMonData(&oppParty[slot], MON_DATA_STATUS, &zeroStatus);
            if (slot == 0)
            {
                gBattleMons[oppBattler].status1 = 0;
                gBattleMons[oppBattler].volatiles.confusionTimer = 0;
            }
        }
        break;
    case CARD_POKEMON_CENTER:
        for (u8 slot = 0; slot < MAX_FIELD_POKEMON; slot++)
        {
            u16 species = GetMonData(&oppParty[slot], MON_DATA_SPECIES);
            if (species == SPECIES_NONE || GetMonData(&oppParty[slot], MON_DATA_HP) == 0)
                continue;
            u16 maxHp = GetMonData(&oppParty[slot], MON_DATA_MAX_HP);
            SetMonData(&oppParty[slot], MON_DATA_HP, &maxHp);
            DiscardEnergyFromSlot(B_SIDE_OPPONENT, slot, 99);
            if (slot == 0)
                gBattleMons[oppBattler].hp = maxHp;
        }
        break;
    case CARD_REVIVE:
    case CARD_MAX_REVIVE:
        for (u32 i = gTcgBattleState.opponentDiscardCount; i > 0; i--)
        {
            u16 cid = gTcgBattleState.opponentDiscardPile[i - 1];
            const struct TcgCardInfo *discInfo = GetTcgCardInfo(cid);
            if (discInfo == NULL || discInfo->cardType != CARD_TYPE_POKEMON_BASIC
             || discInfo->species == SPECIES_NONE
             || cid == CARD_MYSTERIOUS_FOSSIL || cid == CARD_CLEFAIRY_DOLL)
                continue;
            for (u8 slot = 1; slot < MAX_FIELD_POKEMON; slot++)
            {
                if (GetMonData(&oppParty[slot], MON_DATA_SPECIES) == SPECIES_NONE
                 || GetMonData(&oppParty[slot], MON_DATA_HP) == 0)
                {
                    CreateTempMonFromCardId(&oppParty[slot], cid);
                    TcgSetFieldCardStack(B_SIDE_OPPONENT, slot, cid);
                    TcgField_SyncSlotFromMon(B_SIDE_OPPONENT, slot);
                    if (cardId == CARD_REVIVE)
                    {
                        u16 halfHp = GetMonData(&oppParty[slot], MON_DATA_MAX_HP) / 2;
                        if (halfHp < 10)
                            halfHp = 10;
                        SetMonData(&oppParty[slot], MON_DATA_HP, &halfHp);
                    }
                    if (slot >= gPartiesCount[B_TRAINER_OPPONENT_A])
                        gPartiesCount[B_TRAINER_OPPONENT_A] = slot + 1;
                    for (u32 j = i - 1; j + 1 < gTcgBattleState.opponentDiscardCount; j++)
                        gTcgBattleState.opponentDiscardPile[j] = gTcgBattleState.opponentDiscardPile[j + 1];
                    gTcgBattleState.opponentDiscardCount--;
                    return TRUE; // Card consumed
                }
            }
        }
        return FALSE;
    case CARD_PLUSPOWER:
        gTcgBattleState.plusPowerBonus[oppBattler] += 10;
        break;
    case CARD_DEFENDER:
        gTcgBattleState.defenderBonus[oppBattler] += 20;
        break;
    case CARD_ENERGY_REMOVAL:
        {
            u8 slot = FindPlayerEnergySlot(1);
            if (slot == 0xFF)
                return FALSE;
            DiscardEnergyFromSlot(B_SIDE_PLAYER, slot, 1);
        }
        break;
    case CARD_SUPER_ENERGY_REMOVAL:
        {
            u8 ownSlot = FindEnergySlotForSide(B_SIDE_OPPONENT, 1);
            u8 slot = FindPlayerEnergySlot(1);
            if (slot == 0xFF || ownSlot == 0xFF)
                return FALSE;
            DiscardEnergyFromSlot(B_SIDE_OPPONENT, ownSlot, 1);
            DiscardEnergyFromSlot(B_SIDE_PLAYER, slot, 2);
        }
        break;
    case CARD_SWITCH:
        {
            u8 slot = FindOpponentSwitchTarget();
            if (slot == 0xFF)
                return FALSE;
            struct Pokemon tmp = oppParty[0];
            oppParty[0] = oppParty[slot];
            oppParty[slot] = tmp;
            SwapSlotEnergies(B_SIDE_OPPONENT, 0, slot);
            TcgField_SyncSlotFromMon(B_SIDE_OPPONENT, 0);
            TcgField_SyncSlotFromMon(B_SIDE_OPPONENT, slot);
            SyncBattlerStructFromPartyMon(oppBattler);
        }
        break;
    case CARD_GUST_OF_WIND:
        {
            u8 slot = FindPlayerGustTarget();
            if (slot == 0xFF)
                return FALSE;
            enum BattlerId playerBattler = GetBattlerAtPosition(B_POSITION_PLAYER_LEFT);
            struct Pokemon *playerParty = gParties[B_TRAINER_PLAYER];
            struct Pokemon tmp = playerParty[0];
            playerParty[0] = playerParty[slot];
            playerParty[slot] = tmp;
            SwapSlotEnergies(B_SIDE_PLAYER, 0, slot);
            TcgField_SyncSlotFromMon(B_SIDE_PLAYER, 0);
            TcgField_SyncSlotFromMon(B_SIDE_PLAYER, slot);
            SyncBattlerStructFromPartyMon(playerBattler);
        }
        break;
    case CARD_SCOOP_UP:
    case CARD_SUPER_SCOOP_UP:
        if (cardId == CARD_SUPER_SCOOP_UP && (Random() & 1) != 0)
            break;
        {
            u8 slot = FindOpponentScoopTarget();
            if (slot == 0xFF)
                return FALSE;
            u16 benchCid = GetMonCardId(&oppParty[slot]);
            if (benchCid != 0 && gTcgBattleState.opponentHandCount < 10)
                gTcgBattleState.opponentHand[gTcgBattleState.opponentHandCount++] = benchCid;
            ZeroMonData(&oppParty[slot]);
            DiscardEnergyFromSlot(B_SIDE_OPPONENT, slot, 99);
            TcgClearFieldCardStack(B_SIDE_OPPONENT, slot);
            TcgField_SyncSlotFromMon(B_SIDE_OPPONENT, slot);
        }
        break;
    case CARD_MR_FUJI:
        {
            u8 slot = FindOpponentScoopTarget();
            if (slot == 0xFF)
                return FALSE;
            u16 benchCid = GetMonCardId(&oppParty[slot]);
            if (benchCid != 0 && gTcgBattleState.opponentDeckRemainingCount < DECK_SIZE)
            {
                gTcgBattleState.opponentDeckRemaining[gTcgBattleState.opponentDeckRemainingCount++] = benchCid;
                ShuffleOpponentDeckRemaining();
            }
            ZeroMonData(&oppParty[slot]);
            DiscardEnergyFromSlot(B_SIDE_OPPONENT, slot, 99);
            TcgClearFieldCardStack(B_SIDE_OPPONENT, slot);
            TcgField_SyncSlotFromMon(B_SIDE_OPPONENT, slot);
        }
        break;
    case CARD_DEVOLUTION_SPRAY:
        {
            u8 slot = 0xFF;
            for (u8 s = 0; s < MAX_FIELD_POKEMON; s++)
            {
                const struct TcgCardInfo *curInfo = GetTcgCardInfo(GetMonCardId(&oppParty[s]));
                if (GetMonData(&oppParty[s], MON_DATA_SPECIES) != SPECIES_NONE
                 && curInfo != NULL
                 && (curInfo->cardType == CARD_TYPE_POKEMON_STAGE1 || curInfo->cardType == CARD_TYPE_POKEMON_STAGE2))
                {
                    slot = s;
                    break;
                }
            }
            if (slot == 0xFF)
                return FALSE;
            u16 curCard = GetMonCardId(&oppParty[slot]);
            const struct TcgCardInfo *curInfo = GetTcgCardInfo(curCard);
            u16 preCard = TcgPeekFieldUnderCard(B_SIDE_OPPONENT, slot);
            if (preCard == 0)
                preCard = FindCardForSpecies(curInfo->preEvoSpecies, 0xFF);
            if (preCard == 0)
                return FALSE;
            ApplyCardToSlotPreservingDamage(&oppParty[slot], preCard, TRUE);
            TcgPopFieldCard(B_SIDE_OPPONENT, slot);
            TcgField_SyncSlotFromMon(B_SIDE_OPPONENT, slot);
            if (gTcgBattleState.opponentHandCount < 10)
                gTcgBattleState.opponentHand[gTcgBattleState.opponentHandCount++] = curCard;
            if (slot == 0)
                SyncBattlerStructFromPartyMon(oppBattler);
        }
        break;
    case CARD_POKEMON_BREEDER:
        {
            for (u8 slot = 0; slot < MAX_FIELD_POKEMON; slot++)
            {
                u16 basicSpecies = GetMonData(&oppParty[slot], MON_DATA_SPECIES);
                if (basicSpecies == SPECIES_NONE || GetMonData(&oppParty[slot], MON_DATA_HP) == 0)
                    continue;
                if (TcgSideActiveHasPower(B_SIDE_PLAYER, 35)
                 || !CanMonEvolveThisTurn(B_SIDE_OPPONENT, slot))
                    continue;
                u16 stage1Species = FindStage1SpeciesForBasic(basicSpecies);
                if (stage1Species == SPECIES_NONE)
                    continue;
                for (u32 h = 0; h < gTcgBattleState.opponentHandCount; h++)
                {
                    u16 handCard = gTcgBattleState.opponentHand[h];
                    const struct TcgCardInfo *evoInfo = GetTcgCardInfo(handCard);
                    if (evoInfo == NULL || evoInfo->cardType != CARD_TYPE_POKEMON_STAGE2 || evoInfo->preEvoSpecies != stage1Species)
                        continue;
                    for (u32 k = h; k + 1 < gTcgBattleState.opponentHandCount; k++)
                        gTcgBattleState.opponentHand[k] = gTcgBattleState.opponentHand[k + 1];
                    gTcgBattleState.opponentHand[--gTcgBattleState.opponentHandCount] = 0;
                    ApplyCardToSlotPreservingDamage(&oppParty[slot], handCard, TRUE);
                    TcgPushFieldCard(B_SIDE_OPPONENT, slot, handCard);
                    TcgField_SyncSlotFromMon(B_SIDE_OPPONENT, slot);
                    MarkMonEvolved(B_SIDE_OPPONENT, slot);
                    TcgTriggerOnPlayPower(B_SIDE_OPPONENT, slot, handCard);
                    if (slot == 0)
                        SyncBattlerStructFromPartyMon(oppBattler);
                    return TRUE;
                }
            }
        }
        return FALSE;
    case CARD_SLEEP:
        if ((Random() & 1) != 0)
            return FALSE;
        {
            enum BattlerId playerBattler = GetBattlerAtPosition(B_POSITION_PLAYER_LEFT);
            gBattleMons[playerBattler].status1 |= STATUS1_SLEEP;
            SetMonData(&gParties[B_TRAINER_PLAYER][0], MON_DATA_STATUS, &gBattleMons[playerBattler].status1);
        }
        break;
    case CARD_IMAKUNI:
        gBattleMons[oppBattler].volatiles.confusionTimer = 3;
        break;
    case CARD_GOOP_GAS_ATTACK:
        gTcgBattleState.goopGasActive[B_SIDE_PLAYER] = TRUE;
        gTcgBattleState.goopGasActive[B_SIDE_OPPONENT] = TRUE;
        gTcgBattleState.goopGasTurns = 2;
        break;
    case CARD_DIGGER:
        TcgResolveDigger(oppBattler, GetBattlerAtPosition(B_POSITION_PLAYER_LEFT));
        break;
    case CARD_LASS:
        ShuffleTrainerCardsFromHandsIntoDecks();
        break;
    case CARD_IMPOSTER_PROF_OAK:
        // TCG Pocket contract: shuffle the hand and draw 5, not the GB2 7.
        ShufflePlayerHandIntoDeck(5);
        break;
    case CARD_IMPOSTER_OAK_REVENGE:
        DiscardOpponentHandCards(1);
        ShufflePlayerHandIntoDeck(4);
        break;
    case CARD_ROCKET_SNEAK_ATTACK:
        if (!MoveTrainerCardFromHandToDeck(B_SIDE_PLAYER))
            return FALSE;
        ShufflePlayerDeckRemaining();
        PlaySE(SE_SELECT);
        break;
    case CARD_THE_ROCKETS_TRAP:
        if ((Random() & 1) == 0)
        {
            MovePlayerHandCardsToDeck(3);
            ShufflePlayerDeckRemaining();
        }
        PlaySE(SE_SELECT);
        break;
    case CARD_POKEMON_FLUTE:
        for (u32 i = gTcgBattleState.playerDiscardCount; i > 0; i--)
        {
            u16 cid = gTcgBattleState.playerDiscardPile[i - 1];
            const struct TcgCardInfo *discInfo = GetTcgCardInfo(cid);
            if (discInfo == NULL || discInfo->cardType != CARD_TYPE_POKEMON_BASIC
             || discInfo->species == SPECIES_NONE
             || cid == CARD_MYSTERIOUS_FOSSIL || cid == CARD_CLEFAIRY_DOLL)
                continue;
            for (u8 slot = 1; slot < MAX_FIELD_POKEMON; slot++)
            {
                if (GetMonData(&gParties[B_TRAINER_PLAYER][slot], MON_DATA_SPECIES) == SPECIES_NONE
                 || GetMonData(&gParties[B_TRAINER_PLAYER][slot], MON_DATA_HP) == 0)
                {
                    CreateTempMonFromCardId(&gParties[B_TRAINER_PLAYER][slot], cid);
                    TcgSetFieldCardStack(B_SIDE_PLAYER, slot, cid);
                    if (slot >= gPartiesCount[B_TRAINER_PLAYER])
                        gPartiesCount[B_TRAINER_PLAYER] = slot + 1;
                    for (u32 j = i - 1; j + 1 < gTcgBattleState.playerDiscardCount; j++)
                        gTcgBattleState.playerDiscardPile[j] = gTcgBattleState.playerDiscardPile[j + 1];
                    gTcgBattleState.playerDiscardCount--;
                    return TRUE;
                }
            }
        }
        return FALSE;
    default:
        return FALSE;
    }

    if (info->cardType == CARD_TYPE_TRAINER_SUPPORTER)
        gTcgBattleState.supporterUsedBySide[B_SIDE_OPPONENT] = TRUE;
    RecordDiscardedCard(B_SIDE_OPPONENT, cardId);
    return TRUE;
}

bool8 ExecuteTrainerCardEffect(u16 cardId, u8 battler, u8 targetSlot)
{
    const struct TcgCardInfo *info = GetTcgCardInfo(cardId);
    if (!info)
        return FALSE;

    if (targetSlot >= MAX_FIELD_POKEMON)
        targetSlot = 0;

    // Vileplume: Hay Fever blocks the opponent's Trainer Item cards.
    if (info->cardType == CARD_TYPE_TRAINER_ITEM && TcgSideActiveHasPower(B_SIDE_OPPONENT, 9))
        return FALSE;

    u8 opponent = battler ^ 1;

    // Supporter restriction: only 1 Supporter per turn
    if (info->cardType == CARD_TYPE_TRAINER_SUPPORTER)
    {
        if (gTcgBattleState.supporterUsedBySide[B_SIDE_PLAYER])
        {
            PlaySE(SE_FAILURE);
            return FALSE;
        }
    }

    bool8 success = FALSE;

    switch (cardId)
    {
    case CARD_PROFESSOR_OAK:
        // Discard all remaining cards in the hand and draw 5 cards
        for (u32 i = 0; i < TcgHand_GetCount(); i++)
            RecordDiscardedCard(B_SIDE_PLAYER, TcgHand_GetCard(i));
        TcgHand_Reset();
        gTcgHand.scroll = 0;
        DrawCardsToPlayerHand(5);
        PlaySE(SE_SELECT);
        success = TRUE;
        break;

    case CARD_BILL:
        DrawCardsToPlayerHand(2);
        PlaySE(SE_SELECT);
        success = TRUE;
        break;

    case CARD_BILLS_TELEPORTER:
        if ((Random() & 1) != 0)
        {
            PlaySE(SE_FAILURE);
            success = FALSE;
            break;
        }
        DrawCardsToPlayerHand(4);
        PlaySE(SE_SELECT);
        success = TRUE;
        break;

    case CARD_POKE_RECEIVER:
        if ((Random() & 1) != 0)
        {
            PlaySE(SE_FAILURE);
            success = FALSE;
            break;
        }
        if (!DrawSpecificCardToPlayerHand(TRUE, TRUE, FALSE))
        {
            PlaySE(SE_FAILURE);
            success = FALSE;
            break;
        }
        ShufflePlayerDeckRemaining();
        PlaySE(SE_USE_ITEM);
        success = TRUE;
        break;

    case CARD_MASTER_BALL:
        // Look at the top 7 cards, take a Pokémon, then shuffle.
        success = DrawSpecificCardFromTopToPlayerHand(7, FALSE, TRUE, FALSE);
        ShufflePlayerDeckRemaining();
        PlaySE(success ? SE_SELECT : SE_FAILURE);
        break;

    case CARD_POKEMON_TRADER:
        success = TradePokemonCardWithDeck();
        if (success)
            PlaySE(SE_SELECT);
        break;

    case CARD_BILLS_PC:
        success = DrawEvolutionCardToPlayerHand(FALSE, TRUE, FALSE);
        if (success)
            ShufflePlayerDeckRemaining();
        PlaySE(success ? SE_SELECT : SE_FAILURE);
        break;

    case CARD_MOON_STONE:
        success = DrawEvolutionCardToPlayerHand(TRUE, FALSE, FALSE);
        if (success)
            ShufflePlayerDeckRemaining();
        PlaySE(success ? SE_SELECT : SE_FAILURE);
        break;

    case CARD_THE_BOSSS_WAY:
        success = DrawEvolutionCardToPlayerHand(FALSE, FALSE, TRUE);
        if (success)
            ShufflePlayerDeckRemaining();
        PlaySE(success ? SE_SELECT : SE_FAILURE);
        break;

    case CARD_COMPUTER_SEARCH:
        DiscardPlayerHandCards(2);
        if (!DrawSpecificCardToPlayerHand(FALSE, FALSE, FALSE))
        {
            PlaySE(SE_FAILURE);
            success = FALSE;
            break;
        }
        ShufflePlayerDeckRemaining();
        PlaySE(SE_SELECT);
        success = TRUE;
        break;

    case CARD_ITEM_FINDER:
        DiscardPlayerHandCards(2);
        {
            bool8 recovered = FALSE;
            for (u32 i = gTcgBattleState.playerDiscardCount; i > 0 && TcgHand_GetCount() < TCG_HAND_MAX; i--)
            {
                u16 rec = gTcgBattleState.playerDiscardPile[i - 1];
                const struct TcgCardInfo *recInfo = GetTcgCardInfo(rec);
                if (recInfo && recInfo->cardType == CARD_TYPE_TRAINER_ITEM)
                {
                    for (u32 j = i - 1; j + 1 < gTcgBattleState.playerDiscardCount; j++)
                        gTcgBattleState.playerDiscardPile[j] = gTcgBattleState.playerDiscardPile[j + 1];
                    gTcgBattleState.playerDiscardCount--;
                    TcgHand_AddCard(rec);
                    recovered = TRUE;
                    break;
                }
            }
            if (!recovered)
            {
                PlaySE(SE_FAILURE);
                success = FALSE;
                break;
            }
        }
        PlaySE(SE_SELECT);
        success = TRUE;
        break;

    case CARD_POTION:
        {
            u16 hp = GetMonData(&sPlayerParty[targetSlot], MON_DATA_HP);
            u16 maxHp = GetMonData(&sPlayerParty[targetSlot], MON_DATA_MAX_HP);
            if (hp > 0 && hp < maxHp)
            {
                hp += 20;
                if (hp > maxHp)
                    hp = maxHp;
                SetMonData(&sPlayerParty[targetSlot], MON_DATA_HP, &hp);
                if (targetSlot == 0)
                    gBattleMons[battler].hp = hp;
                PlaySE(SE_USE_ITEM);
                success = TRUE;
                break;
            }
        }
        PlaySE(SE_FAILURE);
        return FALSE;

    case CARD_SUPER_POTION:
        {
            u16 hp = GetMonData(&sPlayerParty[targetSlot], MON_DATA_HP);
            u16 maxHp = GetMonData(&sPlayerParty[targetSlot], MON_DATA_MAX_HP);
            if (hp > 0 && hp < maxHp)
            {
                hp += 40;
                if (hp > maxHp)
                    hp = maxHp;
                SetMonData(&sPlayerParty[targetSlot], MON_DATA_HP, &hp);
                if (targetSlot == 0)
                    gBattleMons[battler].hp = hp;
                DiscardEnergyFromSlot(B_SIDE_PLAYER, targetSlot, 1);
                PlaySE(SE_USE_ITEM);
                success = TRUE;
                break;
            }
        }
        PlaySE(SE_FAILURE);
        return FALSE;

    case CARD_FULL_HEAL:
        {
            u32 status = GetMonData(&sPlayerParty[targetSlot], MON_DATA_STATUS);
            if (status != 0 || (targetSlot == 0 && gBattleMons[battler].volatiles.confusionTimer > 0))
            {
                u32 zeroStatus = 0;
                SetMonData(&sPlayerParty[targetSlot], MON_DATA_STATUS, &zeroStatus);
                if (targetSlot == 0)
                {
                    gBattleMons[battler].status1 = 0;
                    gBattleMons[battler].volatiles.confusionTimer = 0;
                }
                PlaySE(SE_USE_ITEM);
                success = TRUE;
                break;
            }
        }
        PlaySE(SE_FAILURE);
        return FALSE;

    case CARD_PLUSPOWER:
        gTcgBattleState.plusPowerBonus[battler] += 10;
        PlaySE(SE_SELECT);
        success = TRUE;
        break;

    case CARD_DEFENDER:
        gTcgBattleState.defenderBonus[battler] += 20;
        PlaySE(SE_SELECT);
        success = TRUE;
        break;

    case CARD_ENERGY_REMOVAL:
        if (gTcgBattleState.slotEnergyCount[B_SIDE_OPPONENT][targetSlot] == 0)
        {
            PlaySE(SE_FAILURE);
            return FALSE;
        }
        DiscardEnergyFromSlot(B_SIDE_OPPONENT, targetSlot, 1);
        PlaySE(SE_USE_ITEM);
        success = TRUE;
        break;

    case CARD_SUPER_ENERGY_REMOVAL:
        {
            u8 ownSlot = FindEnergySlotForSide(B_SIDE_PLAYER, 1);
            if (ownSlot == 0xFF
             || gTcgBattleState.slotEnergyCount[B_SIDE_OPPONENT][targetSlot] == 0)
            {
                PlaySE(SE_FAILURE);
                return FALSE;
            }
            DiscardEnergyFromSlot(B_SIDE_PLAYER, ownSlot, 1);
            DiscardEnergyFromSlot(B_SIDE_OPPONENT, targetSlot, 2);
        }
        PlaySE(SE_USE_ITEM);
        success = TRUE;
        break;

    case CARD_SWITCH:
        {
            u32 i = targetSlot;
            if (i > 0 && i < MAX_FIELD_POKEMON
             && GetMonData(&sPlayerParty[i], MON_DATA_SPECIES) != SPECIES_NONE
             && GetMonData(&sPlayerParty[i], MON_DATA_HP) > 0)
            {
                struct Pokemon temp = sPlayerParty[0];
                sPlayerParty[0] = sPlayerParty[i];
                sPlayerParty[i] = temp;
                SwapSlotEnergies(B_SIDE_PLAYER, 0, i);
                TcgField_SyncSlotFromMon(B_SIDE_PLAYER, 0);
                TcgField_SyncSlotFromMon(B_SIDE_PLAYER, i);
                gBattleMons[battler].species = GetMonData(&sPlayerParty[0], MON_DATA_SPECIES);
                gBattleMons[battler].hp = GetMonData(&sPlayerParty[0], MON_DATA_HP);
                gBattleMons[battler].maxHP = GetMonData(&sPlayerParty[0], MON_DATA_MAX_HP);
                gBattleMons[battler].status1 = 0;
                gBattleMons[battler].volatiles.confusionTimer = 0;
                {
                    u32 zeroStatus = 0;
                    SetMonData(&sPlayerParty[0], MON_DATA_STATUS, &zeroStatus);
                    SetMonData(&sPlayerParty[i], MON_DATA_STATUS, &zeroStatus);
                }
                for (u8 m = 0; m < MAX_MON_MOVES; m++)
                    gBattleMons[battler].moves[m] = GetMonData(&sPlayerParty[0], MON_DATA_MOVE1 + m);
                PlaySE(SE_SELECT);
                success = TRUE;
            }
        }
        if (!success)
        {
            PlaySE(SE_FAILURE);
            return FALSE;
        }
        break;

    case CARD_GUST_OF_WIND:
        {
            u32 i = targetSlot;
            if (i > 0 && i < MAX_FIELD_POKEMON
             && GetMonData(&sEnemyParty[i], MON_DATA_SPECIES) != SPECIES_NONE
             && GetMonData(&sEnemyParty[i], MON_DATA_HP) > 0)
            {
                struct Pokemon temp = sEnemyParty[0];
                sEnemyParty[0] = sEnemyParty[i];
                sEnemyParty[i] = temp;
                SwapSlotEnergies(B_SIDE_OPPONENT, 0, i);
                TcgField_SyncSlotFromMon(B_SIDE_OPPONENT, 0);
                TcgField_SyncSlotFromMon(B_SIDE_OPPONENT, i);
                if (opponent < gBattlersCount)
                {
                    gBattleMons[opponent].species = GetMonData(&sEnemyParty[0], MON_DATA_SPECIES);
                    gBattleMons[opponent].hp = GetMonData(&sEnemyParty[0], MON_DATA_HP);
                    gBattleMons[opponent].maxHP = GetMonData(&sEnemyParty[0], MON_DATA_MAX_HP);
                    gBattleMons[opponent].status1 = 0;
                    gBattleMons[opponent].volatiles.confusionTimer = 0;
                    {
                        u32 zeroStatus = 0;
                        SetMonData(&sEnemyParty[0], MON_DATA_STATUS, &zeroStatus);
                        SetMonData(&sEnemyParty[i], MON_DATA_STATUS, &zeroStatus);
                    }
                    for (u8 m = 0; m < MAX_MON_MOVES; m++)
                        gBattleMons[opponent].moves[m] = GetMonData(&sEnemyParty[0], MON_DATA_MOVE1 + m);
                }
                PlaySE(SE_SELECT);
                success = TRUE;
            }
        }
        if (!success)
        {
            PlaySE(SE_FAILURE);
            return FALSE;
        }
        break;

    case CARD_REVIVE:
    case CARD_MAX_REVIVE:
        for (u32 d = 0; d < gTcgBattleState.playerDiscardCount; d++)
        {
            u16 discCid = gTcgBattleState.playerDiscardPile[d];
            const struct TcgCardInfo *discInfo = GetTcgCardInfo(discCid);
            if (discInfo && discInfo->cardType == CARD_TYPE_POKEMON_BASIC
             && discInfo->species != SPECIES_NONE
             && discCid != CARD_MYSTERIOUS_FOSSIL
             && discCid != CARD_CLEFAIRY_DOLL)
            {
                for (u8 slot = 1; slot < MAX_FIELD_POKEMON; slot++)
                {
                    if (GetMonData(&sPlayerParty[slot], MON_DATA_SPECIES) == SPECIES_NONE
                     || GetMonData(&sPlayerParty[slot], MON_DATA_HP) == 0)
                    {
                        CreateTempMonFromCardId(&sPlayerParty[slot], discCid);
                        TcgSetFieldCardStack(B_SIDE_PLAYER, slot, discCid);
                        if (cardId == CARD_REVIVE)
                        {
                            u16 halfHp = GetMonData(&sPlayerParty[slot], MON_DATA_MAX_HP) / 2;
                            if (halfHp < 10) halfHp = 10;
                            SetMonData(&sPlayerParty[slot], MON_DATA_HP, &halfHp);
                        }
                        if (slot >= sPlayerCount)
                            gPartiesCount[B_TRAINER_PLAYER] = slot + 1;
                        TcgField_SyncSlotFromMon(B_SIDE_PLAYER, slot);
                        for (u32 k = d; k + 1 < gTcgBattleState.playerDiscardCount; k++)
                            gTcgBattleState.playerDiscardPile[k] = gTcgBattleState.playerDiscardPile[k + 1];
                        gTcgBattleState.playerDiscardCount--;
                        PlaySE(SE_USE_ITEM);
                        success = TRUE;
                        break;
                    }
                }
                if (success)
                    break;
            }
        }
        if (!success)
        {
            PlaySE(SE_FAILURE);
            return FALSE;
        }
        break;

    case CARD_POKEMON_FLUTE:
        {
            u32 i = gTcgBattleState.opponentDiscardCount;
            while (i > 0)
            {
                u16 cid = gTcgBattleState.opponentDiscardPile[i - 1];
                const struct TcgCardInfo *discInfo = GetTcgCardInfo(cid);
                if (discInfo != NULL
                 && discInfo->cardType == CARD_TYPE_POKEMON_BASIC
                 && discInfo->species != SPECIES_NONE
                 && cid != CARD_MYSTERIOUS_FOSSIL
                 && cid != CARD_CLEFAIRY_DOLL)
                {
                    for (u8 slot = 1; slot < MAX_FIELD_POKEMON; slot++)
                    {
                        if (GetMonData(&sEnemyParty[slot], MON_DATA_SPECIES) == SPECIES_NONE
                         || GetMonData(&sEnemyParty[slot], MON_DATA_HP) == 0)
                        {
                            CreateTempMonFromCardId(&sEnemyParty[slot], cid);
                            TcgSetFieldCardStack(B_SIDE_OPPONENT, slot, cid);
                            TcgField_SyncSlotFromMon(B_SIDE_OPPONENT, slot);
                            if (slot >= gPartiesCount[B_TRAINER_OPPONENT_A])
                                gPartiesCount[B_TRAINER_OPPONENT_A] = slot + 1;
                            for (u32 j = i - 1; j + 1 < gTcgBattleState.opponentDiscardCount; j++)
                                gTcgBattleState.opponentDiscardPile[j] = gTcgBattleState.opponentDiscardPile[j + 1];
                            gTcgBattleState.opponentDiscardCount--;
                            PlaySE(SE_SELECT);
                            success = TRUE;
                            break;
                        }
                    }
                }
                if (success)
                    break;
                i--;
            }
        }
        if (!success)
        {
            PlaySE(SE_FAILURE);
            return FALSE;
        }
        break;

    case CARD_GAMBLER:
        MovePlayerHandCardsToDeck(TcgHand_GetCount());
        ShufflePlayerDeckRemaining();
        gTcgHand.scroll = 0;
        if ((Random() & 1) == 0)
            DrawCardsToPlayerHand(8);
        else
            DrawCardsToPlayerHand(1);
        PlaySE(SE_SELECT);
        success = TRUE;
        break;

    case CARD_SCOOP_UP:
    case CARD_SUPER_SCOOP_UP:
        if (cardId == CARD_SUPER_SCOOP_UP && (Random() & 1) != 0)
        {
            PlaySE(SE_FAILURE);
            success = TRUE; // Card consumed on Tails
            break;
        }
        {
            u32 i = targetSlot;
            if (i > 0 && i < MAX_FIELD_POKEMON
             && GetMonData(&sPlayerParty[i], MON_DATA_SPECIES) != SPECIES_NONE
             && GetMonData(&sPlayerParty[i], MON_DATA_HP) > 0)
            {
                u16 benchCid = GetMonCardId(&sPlayerParty[i]);
                if (benchCid != 0 && TcgHand_GetCount() < TCG_HAND_MAX)
                    TcgHand_AddCard(benchCid);
                ZeroMonData(&sPlayerParty[i]);
                DiscardEnergyFromSlot(B_SIDE_PLAYER, i, 99);
                TcgClearFieldCardStack(B_SIDE_PLAYER, i);
                TcgField_SyncSlotFromMon(B_SIDE_PLAYER, i);
                PlaySE(SE_SELECT);
                success = TRUE;
            }
        }
        if (!success)
        {
            PlaySE(SE_FAILURE);
            return FALSE;
        }
        break;

    case CARD_IMAKUNI:
        gBattleMons[battler].volatiles.confusionTimer = 3;
        PlaySE(SE_USE_ITEM);
        success = TRUE;
        break;

    case CARD_POKEMON_CENTER:
        gBattleMons[battler].hp = gBattleMons[battler].maxHP;
        SetMonData(&sPlayerParty[0], MON_DATA_HP, &gBattleMons[battler].maxHP);
        DiscardEnergyFromSlot(B_SIDE_PLAYER, 0, 99);
        for (u32 i = 1; i < MAX_FIELD_POKEMON; i++)
        {
            u16 maxHp = GetMonData(&sPlayerParty[i], MON_DATA_MAX_HP);
            if (GetMonData(&sPlayerParty[i], MON_DATA_SPECIES) != SPECIES_NONE && GetMonData(&sPlayerParty[i], MON_DATA_HP) > 0)
            {
                SetMonData(&sPlayerParty[i], MON_DATA_HP, &maxHp);
                DiscardEnergyFromSlot(B_SIDE_PLAYER, i, 99);
            }
        }
        PlaySE(SE_USE_ITEM);
        success = TRUE;
        break;

    case CARD_SLEEP:
        if ((Random() & 1) != 0 || opponent >= gBattlersCount)
        {
            PlaySE(SE_FAILURE);
            success = FALSE;
            break;
        }
        gBattleMons[opponent].status1 |= STATUS1_SLEEP;
        SetMonData(&sEnemyParty[gBattlerPartyIndexes[opponent]], MON_DATA_STATUS, &gBattleMons[opponent].status1);
        PlaySE(SE_USE_ITEM);
        success = TRUE;
        break;

    case CARD_DEVOLUTION_SPRAY:
        {
            u32 i = targetSlot;
            if (i < MAX_FIELD_POKEMON)
            {
                u16 curCard = GetMonCardId(&sPlayerParty[i]);
                const struct TcgCardInfo *curInfo = GetTcgCardInfo(curCard);
                if (curInfo != NULL
                 && (curInfo->cardType == CARD_TYPE_POKEMON_STAGE1 || curInfo->cardType == CARD_TYPE_POKEMON_STAGE2)
                 && curInfo->preEvoSpecies != SPECIES_NONE)
                {
                    u16 preCard = TcgPeekFieldUnderCard(B_SIDE_PLAYER, i);
                    if (preCard != 0)
                    {
                        ApplyCardToSlotPreservingDamage(&sPlayerParty[i], preCard, TRUE);
                        TcgPopFieldCard(B_SIDE_PLAYER, i);
                        TcgField_SyncSlotFromMon(B_SIDE_PLAYER, i);
                        if (TcgHand_GetCount() < TCG_HAND_MAX)
                            TcgHand_AddCard(curCard);
                        PlaySE(SE_SELECT);
                        success = TRUE;
                    }
                }
            }
        }
        if (!success)
        {
            PlaySE(SE_FAILURE);
            return FALSE;
        }
        break;

    case CARD_POKEMON_BREEDER:
        {
            u32 i = targetSlot;
            if (i < MAX_FIELD_POKEMON
             && !TcgSideActiveHasPower(B_SIDE_OPPONENT, 35)
             && CanMonEvolveThisTurn(B_SIDE_PLAYER, i))
            {
                u16 basicSpecies = GetMonData(&sPlayerParty[i], MON_DATA_SPECIES);
                u16 stage1Species = FindStage1SpeciesForBasic(basicSpecies);
                if (stage1Species != SPECIES_NONE)
                {
                    for (u32 h = 0; h < TcgHand_GetCount(); h++)
                    {
                        u16 handCard = TcgHand_GetCard(h);
                        const struct TcgCardInfo *evoInfo = GetTcgCardInfo(handCard);
                        if (evoInfo == NULL
                         || evoInfo->cardType != CARD_TYPE_POKEMON_STAGE2
                         || evoInfo->preEvoSpecies != stage1Species)
                            continue;

                        TcgHand_RemoveAt(h);
                        ApplyCardToSlotPreservingDamage(&sPlayerParty[i], handCard, TRUE);
                        TcgPushFieldCard(B_SIDE_PLAYER, i, handCard);
                        TcgField_SyncSlotFromMon(B_SIDE_PLAYER, i);
                        MarkMonEvolved(B_SIDE_PLAYER, i);
                        TcgTriggerOnPlayPower(B_SIDE_PLAYER, i, handCard);
                        PlaySE(SE_SELECT);
                        success = TRUE;
                        break;
                    }
                }
            }
        }
        if (!success)
        {
            PlaySE(SE_FAILURE);
            return FALSE;
        }
        break;

    case CARD_POKEDEX:
        if (gTcgBattleState.playerDeckRemainingCount == 0)
        {
            PlaySE(SE_FAILURE);
            success = FALSE;
            break;
        }
        ReorderTopDeckCards(B_SIDE_PLAYER);
        PlaySE(SE_SELECT);
        success = TRUE;
        break;

    case CARD_FOSSIL_EXCAVATION:
        if (!FindCardInPlayerDeck(CARD_MYSTERIOUS_FOSSIL))
        {
            for (u32 i = gTcgBattleState.playerDiscardCount; i > 0 && TcgHand_GetCount() < TCG_HAND_MAX; i--)
            {
                if (gTcgBattleState.playerDiscardPile[i - 1] == CARD_MYSTERIOUS_FOSSIL)
                {
                    for (u32 j = i - 1; j + 1 < gTcgBattleState.playerDiscardCount; j++)
                        gTcgBattleState.playerDiscardPile[j] = gTcgBattleState.playerDiscardPile[j + 1];
                    gTcgBattleState.playerDiscardCount--;
                    TcgHand_AddCard(CARD_MYSTERIOUS_FOSSIL);
                    break;
                }
            }
        }
        ShufflePlayerDeckRemaining();
        PlaySE(SE_SELECT);
        success = TRUE;
        break;

    case CARD_POKEMON_RETRANSFER:
    {
        bool8 moved = FALSE;
        for (u32 i = gTcgBattleState.playerDiscardCount; i > 0 && gTcgBattleState.playerDeckRemainingCount < DECK_SIZE; i--)
        {
            u16 rec = gTcgBattleState.playerDiscardPile[i - 1];
            const struct TcgCardInfo *recInfo = GetTcgCardInfo(rec);
            if (recInfo && (recInfo->cardType == CARD_TYPE_POKEMON_STAGE1 || recInfo->cardType == CARD_TYPE_POKEMON_STAGE2))
            {
                for (u32 j = i - 1; j + 1 < gTcgBattleState.playerDiscardCount; j++)
                    gTcgBattleState.playerDiscardPile[j] = gTcgBattleState.playerDiscardPile[j + 1];
                gTcgBattleState.playerDiscardCount--;
                PutCardOnTopOfPlayerDeck(rec);
                moved = TRUE;
                break;
            }
        }
        if (!moved)
        {
            PlaySE(SE_FAILURE);
            success = FALSE;
            break;
        }
        PlaySE(SE_SELECT);
        success = TRUE;
        break;
    }

    case CARD_MAINTENANCE:
        MovePlayerHandCardsToDeck(2);
        ShufflePlayerDeckRemaining();
        DrawCardsToPlayerHand(1);
        PlaySE(SE_SELECT);
        success = TRUE;
        break;

    case CARD_RECYCLE:
        if ((Random() & 1) != 0
         || gTcgBattleState.playerDiscardCount == 0
         || gTcgBattleState.playerDeckRemainingCount >= DECK_SIZE)
        {
            PlaySE(SE_FAILURE);
            success = FALSE;
            break;
        }
        PutCardOnTopOfPlayerDeck(gTcgBattleState.playerDiscardPile[--gTcgBattleState.playerDiscardCount]);
        PlaySE(SE_SELECT);
        success = TRUE;
        break;

    case CARD_NIGHTLY_GARBAGE_RUN:
        {
            u8 moved = 0;
            u32 i = gTcgBattleState.playerDiscardCount;
            while (i > 0 && moved < 3 && gTcgBattleState.playerDeckRemainingCount < DECK_SIZE)
            {
                u16 rec = gTcgBattleState.playerDiscardPile[i - 1];
                const struct TcgCardInfo *recInfo = GetTcgCardInfo(rec);
                if (!recInfo || recInfo->species == SPECIES_NONE)
                {
                    i--;
                    continue;
                }
                for (u32 j = i - 1; j + 1 < gTcgBattleState.playerDiscardCount; j++)
                    gTcgBattleState.playerDiscardPile[j] = gTcgBattleState.playerDiscardPile[j + 1];
                gTcgBattleState.playerDiscardCount--;
                gTcgBattleState.playerDeckRemaining[gTcgBattleState.playerDeckRemainingCount++] = rec;
                moved++;
                i = gTcgBattleState.playerDiscardCount;
            }
            if (moved > 0)
                ShufflePlayerDeckRemaining();
        }
        PlaySE(SE_SELECT);
        success = TRUE;
        break;

    case CARD_CHALLENGE:
    case CARD_HERE_COMES_TEAM_ROCKET:
        DrawCardsToPlayerHand(2);
        PlaySE(SE_SELECT);
        success = TRUE;
        break;

    case CARD_COMPUTER_ERROR:
        DrawCardsToPlayerHand(5);
        for (u8 i = 0; i < 5; i++)
            DrawCardForOpponent();
        PlaySE(SE_SELECT);
        success = TRUE;
        break;

    case CARD_MR_FUJI:
        {
            u32 i = targetSlot;
            if (i > 0 && i < MAX_FIELD_POKEMON
             && GetMonData(&sPlayerParty[i], MON_DATA_SPECIES) != SPECIES_NONE
             && GetMonData(&sPlayerParty[i], MON_DATA_HP) > 0)
            {
                u16 benchCid = GetMonCardId(&sPlayerParty[i]);
                if (benchCid != 0 && gTcgBattleState.playerDeckRemainingCount < DECK_SIZE)
                {
                    gTcgBattleState.playerDeckRemaining[gTcgBattleState.playerDeckRemainingCount++] = benchCid;
                    ShufflePlayerDeckRemaining();
                }
                ZeroMonData(&sPlayerParty[i]);
                DiscardEnergyFromSlot(B_SIDE_PLAYER, i, 99);
                TcgClearFieldCardStack(B_SIDE_PLAYER, i);
                TcgField_SyncSlotFromMon(B_SIDE_PLAYER, i);
                PlaySE(SE_SELECT);
                success = TRUE;
            }
        }
        if (!success)
        {
            PlaySE(SE_FAILURE);
            return FALSE;
        }
        break;

    case CARD_GOOP_GAS_ATTACK:
        gTcgBattleState.goopGasActive[B_SIDE_PLAYER] = TRUE;
        gTcgBattleState.goopGasActive[B_SIDE_OPPONENT] = TRUE;
        gTcgBattleState.goopGasTurns = 2;
        PlaySE(SE_USE_ITEM);
        success = TRUE;
        break;

    case CARD_DIGGER:
        TcgResolveDigger(battler, opponent);
        PlaySE(SE_USE_ITEM);
        success = TRUE;
        break;

    case CARD_LASS:
        ShuffleTrainerCardsFromHandsIntoDecks();
        PlaySE(SE_SELECT);
        success = TRUE;
        break;

    case CARD_IMPOSTER_PROF_OAK:
        ShuffleOpponentHandIntoDeck(5);
        PlaySE(SE_SELECT);
        success = TRUE;
        break;

    case CARD_IMPOSTER_OAK_REVENGE:
        DiscardPlayerHandCards(1);
        ShuffleOpponentHandIntoDeck(4);
        PlaySE(SE_SELECT);
        success = TRUE;
        break;

    case CARD_ROCKET_SNEAK_ATTACK:
        if (!MoveTrainerCardFromHandToDeck(B_SIDE_OPPONENT))
        {
            PlaySE(SE_FAILURE);
            success = FALSE;
            break;
        }
        ShuffleOpponentDeckRemaining();
        PlaySE(SE_SELECT);
        success = TRUE;
        break;

    case CARD_THE_ROCKETS_TRAP:
        if ((Random() & 1) == 0)
        {
            MoveOpponentHandCardsToDeck(3);
            ShuffleOpponentDeckRemaining();
        }
        PlaySE(SE_SELECT);
        success = TRUE;
        break;

    default:
        PlaySE(SE_SELECT);
        success = TRUE;
        break;
    }

    if (success)
    {
        if (info->cardType == CARD_TYPE_TRAINER_SUPPORTER)
            gTcgBattleState.supporterUsedBySide[B_SIDE_PLAYER] = 1;
        RecordDiscardedCard(B_SIDE_PLAYER, cardId);
    }

    return success;
}
