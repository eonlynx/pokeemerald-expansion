#include "global.h"
#include "tcg.h"
#include "pokemon.h"
#include "battle.h"
#include "battle_controllers.h"
#include "random.h"
#include "sound.h"
#include "constants/songs.h"
#include "constants/tcg_cards.h"
#define sPlayerParty (gTcgBattleState.viewingHandInPartyMenu ? gTcgBattleState.playerFieldParty : gParties[B_TRAINER_PLAYER])
#define sEnemyParty  (gParties[B_TRAINER_OPPONENT_A])
#define sPlayerCount (gTcgBattleState.viewingHandInPartyMenu ? gTcgBattleState.playerFieldPartyCount : gPartiesCount[B_TRAINER_PLAYER])

static void DrawCardsToPlayerHand(u8 count)
{
    while (count > 0 && gTcgBattleState.playerDeckRemainingCount > 0 && gTcgBattleState.playerHandCount < 10)
    {
        DrawCardForPlayer();
        count--;
    }
}

static void DrawSpecificCardToPlayerHand(bool8 basicOnly, bool8 pokemonOnly, bool8 trainerOnly)
{
    for (u32 i = 0; i < gTcgBattleState.playerDeckRemainingCount; i++)
    {
        u16 cid = gTcgBattleState.playerDeckRemaining[i];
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

        if (match && gTcgBattleState.playerHandCount < 10)
        {
            for (u32 j = i; j + 1 < gTcgBattleState.playerDeckRemainingCount; j++)
                gTcgBattleState.playerDeckRemaining[j] = gTcgBattleState.playerDeckRemaining[j + 1];
            gTcgBattleState.playerDeckRemaining[gTcgBattleState.playerDeckRemainingCount - 1] = 0;
            gTcgBattleState.playerDeckRemainingCount--;
            gTcgBattleState.playerHand[gTcgBattleState.playerHandCount++] = cid;
            return;
        }
    }
    DrawCardsToPlayerHand(1);
}

static bool8 DrawEvolutionCardToPlayerHand(bool8 colorlessOnly, bool8 pokemonOnly)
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
        if (gTcgBattleState.playerHandCount >= 10)
            return FALSE;

        for (u32 j = i; j + 1 < gTcgBattleState.playerDeckRemainingCount; j++)
            gTcgBattleState.playerDeckRemaining[j] = gTcgBattleState.playerDeckRemaining[j + 1];
        gTcgBattleState.playerDeckRemaining[gTcgBattleState.playerDeckRemainingCount - 1] = 0;
        gTcgBattleState.playerDeckRemainingCount--;
        gTcgBattleState.playerHand[gTcgBattleState.playerHandCount++] = cid;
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
        if (gTcgBattleState.playerHandCount >= 10)
            return FALSE;
        for (u32 j = i; j + 1 < gTcgBattleState.playerDeckRemainingCount; j++)
            gTcgBattleState.playerDeckRemaining[j] = gTcgBattleState.playerDeckRemaining[j + 1];
        gTcgBattleState.playerDeckRemaining[gTcgBattleState.playerDeckRemainingCount - 1] = 0;
        gTcgBattleState.playerDeckRemainingCount--;
        gTcgBattleState.playerHand[gTcgBattleState.playerHandCount++] = cardId;
        return TRUE;
    }
    return FALSE;
}

static u8 DiscardPlayerHandCards(u8 count)
{
    u8 discarded = 0;
    while (discarded < count && gTcgBattleState.playerHandCount > 0)
    {
        u16 cid = gTcgBattleState.playerHand[gTcgBattleState.playerHandCount - 1];
        RecordDiscardedCard(B_SIDE_PLAYER, cid);
        RemoveCardFromPlayerHandAt(gTcgBattleState.playerHandCount - 1);
        discarded++;
    }
    return discarded;
}

static void MovePlayerHandCardsToDeck(u8 count)
{
    while (count > 0 && gTcgBattleState.playerHandCount > 0 && gTcgBattleState.playerDeckRemainingCount < DECK_SIZE)
    {
        u16 cid = gTcgBattleState.playerHand[gTcgBattleState.playerHandCount - 1];
        RemoveCardFromPlayerHandAt(gTcgBattleState.playerHandCount - 1);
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
    while (drawCount-- > 0)
        DrawCardForOpponent();
}

static bool8 IsTrainerCardId(u16 cardId)
{
    const struct TcgCardInfo *info = GetTcgCardInfo(cardId);
    return info && (info->cardType == CARD_TYPE_TRAINER_ITEM || info->cardType == CARD_TYPE_TRAINER_SUPPORTER);
}

static void ShuffleTrainerCardsFromHandsIntoDecks(void)
{
    u32 i = gTcgBattleState.playerHandCount;
    while (i > 0)
    {
        u16 cid = gTcgBattleState.playerHand[--i];
        if (!IsTrainerCardId(cid) || gTcgBattleState.playerDeckRemainingCount >= DECK_SIZE)
            continue;
        RemoveCardFromPlayerHandAt(i);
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
}

bool8 ExecuteOpponentTrainerCardEffect(u16 cardId)
{
    const struct TcgCardInfo *info = GetTcgCardInfo(cardId);
    if (!info)
        return FALSE;

    enum BattlerId oppBattler = GetBattlerAtPosition(B_POSITION_OPPONENT_LEFT);
    struct Pokemon *oppParty = gParties[B_TRAINER_OPPONENT_A];

    if (info->cardType == CARD_TYPE_TRAINER_SUPPORTER)
    {
        if (gTcgBattleState.supporterUsedBySide[B_SIDE_OPPONENT])
            return FALSE;
    }

    switch (cardId)
    {
    case CARD_BILL:
        for (u8 i = 0; i < 2; i++)
            DrawCardForOpponent();
        break;
    case CARD_PROFESSOR_OAK:
        gTcgBattleState.opponentHandCount = 0;
        for (u8 i = 0; i < 5; i++)
            DrawCardForOpponent();
        break;
    case CARD_BILLS_TELEPORTER:
        if ((Random() & 1) == 0)
        {
            for (u8 i = 0; i < 4; i++)
                DrawCardForOpponent();
        }
        break;
    case CARD_POTION:
    case CARD_SUPER_POTION:
        {
            u16 hp = GetMonData(&oppParty[0], MON_DATA_HP);
            u16 maxHp = GetMonData(&oppParty[0], MON_DATA_MAX_HP);
            if (hp == 0 || hp >= maxHp)
                return FALSE;
            hp += (cardId == CARD_POTION) ? 20 : 40;
            if (hp > maxHp)
                hp = maxHp;
            SetMonData(&oppParty[0], MON_DATA_HP, &hp);
            gBattleMons[oppBattler].hp = hp;
            if (cardId == CARD_SUPER_POTION)
                DiscardEnergyFromSlot(B_SIDE_OPPONENT, 0, 1);
        }
        break;
    case CARD_PLUSPOWER:
        gTcgBattleState.plusPowerBonus[oppBattler] += 10;
        break;
    case CARD_DEFENDER:
        gTcgBattleState.defenderBonus[oppBattler] += 20;
        break;
    case CARD_ENERGY_REMOVAL:
        DiscardEnergyFromSlot(B_SIDE_PLAYER, 0, 1);
        break;
    case CARD_SUPER_ENERGY_REMOVAL:
        DiscardEnergyFromSlot(B_SIDE_OPPONENT, 0, 1);
        DiscardEnergyFromSlot(B_SIDE_PLAYER, 0, 2);
        break;
    case CARD_SWITCH:
        for (u8 i = 1; i < MAX_FIELD_POKEMON; i++)
        {
            if (GetMonData(&oppParty[i], MON_DATA_SPECIES) != SPECIES_NONE
             && GetMonData(&oppParty[i], MON_DATA_HP) > 0)
            {
                struct Pokemon tmp = oppParty[0];
                oppParty[0] = oppParty[i];
                oppParty[i] = tmp;
                SwapSlotEnergies(B_SIDE_OPPONENT, 0, i);
                SyncBattlerStructFromPartyMon(oppBattler);
                break;
            }
        }
        break;
    case CARD_GUST_OF_WIND:
        {
            enum BattlerId playerBattler = GetBattlerAtPosition(B_POSITION_PLAYER_LEFT);
            struct Pokemon *playerParty = gParties[B_TRAINER_PLAYER];
            for (u8 i = 1; i < MAX_FIELD_POKEMON; i++)
            {
                if (GetMonData(&playerParty[i], MON_DATA_SPECIES) != SPECIES_NONE
                 && GetMonData(&playerParty[i], MON_DATA_HP) > 0)
                {
                    struct Pokemon tmp = playerParty[0];
                    playerParty[0] = playerParty[i];
                    playerParty[i] = tmp;
                    SwapSlotEnergies(B_SIDE_PLAYER, 0, i);
                    SyncBattlerStructFromPartyMon(playerBattler);
                    break;
                }
            }
        }
        break;
    default:
        return FALSE;
    }

    if (info->cardType == CARD_TYPE_TRAINER_SUPPORTER)
        gTcgBattleState.supporterUsedBySide[B_SIDE_OPPONENT] = TRUE;
    return TRUE;
}

bool8 ExecuteTrainerCardEffect(u16 cardId, u8 battler, u8 targetSlot)
{
    const struct TcgCardInfo *info = GetTcgCardInfo(cardId);
    if (!info)
        return FALSE;

    if (targetSlot >= MAX_FIELD_POKEMON)
        targetSlot = 0;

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
        // Discard all remaining cards in playerHand and draw 5 cards
        for (u32 i = 0; i < gTcgBattleState.playerHandCount; i++)
            RecordDiscardedCard(B_SIDE_PLAYER, gTcgBattleState.playerHand[i]);
        gTcgBattleState.playerHandCount = 0;
        gTcgBattleState.handScrollOffset = 0;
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
        if ((Random() & 1) == 0)
            DrawCardsToPlayerHand(4);
        PlaySE(SE_SELECT);
        success = TRUE;
        break;

    case CARD_POKE_RECEIVER:
        if ((Random() & 1) == 0)
            DrawSpecificCardToPlayerHand(TRUE, TRUE, FALSE);
        PlaySE(SE_USE_ITEM);
        success = TRUE;
        break;

    case CARD_MASTER_BALL:
    case CARD_POKEMON_TRADER:
        DrawSpecificCardToPlayerHand(FALSE, TRUE, FALSE);
        PlaySE(SE_SELECT);
        success = TRUE;
        break;

    case CARD_BILLS_PC:
        DrawEvolutionCardToPlayerHand(FALSE, TRUE);
        PlaySE(SE_SELECT);
        success = TRUE;
        break;

    case CARD_MOON_STONE:
        DrawEvolutionCardToPlayerHand(TRUE, FALSE);
        PlaySE(SE_SELECT);
        success = TRUE;
        break;

    case CARD_THE_BOSSS_WAY:
        DrawEvolutionCardToPlayerHand(FALSE, FALSE);
        PlaySE(SE_SELECT);
        success = TRUE;
        break;

    case CARD_COMPUTER_SEARCH:
        DiscardPlayerHandCards(2);
        DrawCardsToPlayerHand(1);
        PlaySE(SE_SELECT);
        success = TRUE;
        break;

    case CARD_ITEM_FINDER:
        DiscardPlayerHandCards(2);
        {
            bool8 recovered = FALSE;
            for (u32 i = gTcgBattleState.playerDiscardCount; i > 0 && gTcgBattleState.playerHandCount < 10; i--)
            {
                u16 rec = gTcgBattleState.playerDiscardPile[i - 1];
                const struct TcgCardInfo *recInfo = GetTcgCardInfo(rec);
                if (recInfo && recInfo->cardType == CARD_TYPE_TRAINER_ITEM)
                {
                    for (u32 j = i - 1; j + 1 < gTcgBattleState.playerDiscardCount; j++)
                        gTcgBattleState.playerDiscardPile[j] = gTcgBattleState.playerDiscardPile[j + 1];
                    gTcgBattleState.playerDiscardCount--;
                    gTcgBattleState.playerHand[gTcgBattleState.playerHandCount++] = rec;
                    recovered = TRUE;
                    break;
                }
            }
            if (!recovered)
                DrawSpecificCardToPlayerHand(FALSE, FALSE, TRUE);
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
        DiscardEnergyFromSlot(B_SIDE_OPPONENT, 0, 1);
        PlaySE(SE_USE_ITEM);
        success = TRUE;
        break;

    case CARD_SUPER_ENERGY_REMOVAL:
        DiscardEnergyFromSlot(B_SIDE_PLAYER, 0, 1);
        DiscardEnergyFromSlot(B_SIDE_OPPONENT, 0, 2);
        PlaySE(SE_USE_ITEM);
        success = TRUE;
        break;

    case CARD_SWITCH:
        for (u32 i = 1; i < MAX_FIELD_POKEMON; i++)
        {
            u16 spec = GetMonData(&sPlayerParty[i], MON_DATA_SPECIES);
            u16 hp = GetMonData(&sPlayerParty[i], MON_DATA_HP);
            if (spec != SPECIES_NONE && hp > 0)
            {
                struct Pokemon temp = sPlayerParty[0];
                sPlayerParty[0] = sPlayerParty[i];
                sPlayerParty[i] = temp;
                SwapSlotEnergies(B_SIDE_PLAYER, 0, i);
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
                break;
            }
        }
        if (!success)
        {
            PlaySE(SE_FAILURE);
            return FALSE;
        }
        break;

    case CARD_GUST_OF_WIND:
        for (u32 i = 1; i < PARTY_SIZE; i++)
        {
            u16 spec = GetMonData(&sEnemyParty[i], MON_DATA_SPECIES);
            u16 hp = GetMonData(&sEnemyParty[i], MON_DATA_HP);
            if (spec != SPECIES_NONE && hp > 0)
            {
                struct Pokemon temp = sEnemyParty[0];
                sEnemyParty[0] = sEnemyParty[i];
                sEnemyParty[i] = temp;
                SwapSlotEnergies(B_SIDE_OPPONENT, 0, i);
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
                break;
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
            if (discInfo && discInfo->cardType == CARD_TYPE_POKEMON_BASIC && discInfo->species != SPECIES_NONE)
            {
                for (u8 slot = 1; slot < MAX_FIELD_POKEMON; slot++)
                {
                    if (GetMonData(&sPlayerParty[slot], MON_DATA_SPECIES) == SPECIES_NONE
                     || GetMonData(&sPlayerParty[slot], MON_DATA_HP) == 0)
                    {
                        CreateTempMonFromCardId(&sPlayerParty[slot], discCid);
                        if (cardId == CARD_REVIVE)
                        {
                            u16 halfHp = GetMonData(&sPlayerParty[slot], MON_DATA_MAX_HP) / 2;
                            if (halfHp < 10) halfHp = 10;
                            SetMonData(&sPlayerParty[slot], MON_DATA_HP, &halfHp);
                        }
                        if (slot >= sPlayerCount)
                        {
                            if (gTcgBattleState.viewingHandInPartyMenu)
                                gTcgBattleState.playerFieldPartyCount = slot + 1;
                            else
                                gPartiesCount[B_TRAINER_PLAYER] = slot + 1;
                        }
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
            // Fallback: heal Active Pokémon by 30 HP if no fainted Basic in discard
            if (gBattleMons[battler].hp < gBattleMons[battler].maxHP)
            {
                u16 heal = (cardId == CARD_MAX_REVIVE) ? gBattleMons[battler].maxHP : (gBattleMons[battler].hp + 30);
                if (heal > gBattleMons[battler].maxHP)
                    heal = gBattleMons[battler].maxHP;
                gBattleMons[battler].hp = heal;
                SetMonData(&sPlayerParty[0], MON_DATA_HP, &heal);
                PlaySE(SE_USE_ITEM);
                success = TRUE;
            }
            else
            {
                PlaySE(SE_FAILURE);
                return FALSE;
            }
        }
        break;

    case CARD_POKE_FLUTE:
        if (gBattleMons[battler].status1 & STATUS1_SLEEP)
        {
            gBattleMons[battler].status1 &= ~STATUS1_SLEEP;
            SetMonData(&sPlayerParty[0], MON_DATA_STATUS, &gBattleMons[battler].status1);
        }
        if (opponent < gBattlersCount && (gBattleMons[opponent].status1 & STATUS1_SLEEP))
        {
            gBattleMons[opponent].status1 &= ~STATUS1_SLEEP;
            SetMonData(&sEnemyParty[gBattlerPartyIndexes[opponent]], MON_DATA_STATUS, &gBattleMons[opponent].status1);
        }
        PlaySE(SE_USE_ITEM);
        success = TRUE;
        break;

    case CARD_GAMBLER:
        for (u32 i = 0; i < gTcgBattleState.playerHandCount; i++)
        {
            if (gTcgBattleState.playerDeckRemainingCount < DECK_SIZE)
                gTcgBattleState.playerDeckRemaining[gTcgBattleState.playerDeckRemainingCount++] = gTcgBattleState.playerHand[i];
        }
        gTcgBattleState.playerHandCount = 0;
        gTcgBattleState.handScrollOffset = 0;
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
        for (u32 i = 1; i < MAX_FIELD_POKEMON; i++)
        {
            if (GetMonData(&sPlayerParty[i], MON_DATA_SPECIES) != SPECIES_NONE && GetMonData(&sPlayerParty[i], MON_DATA_HP) > 0)
            {
                u16 benchCid = GetMonCardId(&sPlayerParty[i]);
                if (benchCid != 0 && gTcgBattleState.playerHandCount < 10)
                    gTcgBattleState.playerHand[gTcgBattleState.playerHandCount++] = benchCid;
                ZeroMonData(&sPlayerParty[i]);
                DiscardEnergyFromSlot(B_SIDE_PLAYER, i, 99);
                PlaySE(SE_SELECT);
                success = TRUE;
                break;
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
        if ((Random() & 1) == 0 && opponent < gBattlersCount)
        {
            gBattleMons[opponent].status1 |= STATUS1_SLEEP;
            SetMonData(&sEnemyParty[gBattlerPartyIndexes[opponent]], MON_DATA_STATUS, &gBattleMons[opponent].status1);
            PlaySE(SE_USE_ITEM);
        }
        else
        {
            PlaySE(SE_FAILURE);
        }
        success = TRUE;
        break;

    case CARD_POKEDEX:
    case CARD_POKEMON_BREEDER:
    case CARD_DEVOLUTION_SPRAY:
        DrawCardsToPlayerHand(1);
        PlaySE(SE_SELECT);
        success = TRUE;
        break;

    case CARD_FOSSIL_EXCAVATION:
        if (!FindCardInPlayerDeck(CARD_MYSTERIOUS_FOSSIL))
        {
            for (u32 i = gTcgBattleState.playerDiscardCount; i > 0 && gTcgBattleState.playerHandCount < 10; i--)
            {
                if (gTcgBattleState.playerDiscardPile[i - 1] == CARD_MYSTERIOUS_FOSSIL)
                {
                    for (u32 j = i - 1; j + 1 < gTcgBattleState.playerDiscardCount; j++)
                        gTcgBattleState.playerDiscardPile[j] = gTcgBattleState.playerDiscardPile[j + 1];
                    gTcgBattleState.playerDiscardCount--;
                    gTcgBattleState.playerHand[gTcgBattleState.playerHandCount++] = CARD_MYSTERIOUS_FOSSIL;
                    break;
                }
            }
        }
        PlaySE(SE_SELECT);
        success = TRUE;
        break;

    case CARD_POKEMON_RETRANSFER:
        for (u32 i = gTcgBattleState.playerDiscardCount; i > 0 && gTcgBattleState.playerHandCount < 10; i--)
        {
            u16 rec = gTcgBattleState.playerDiscardPile[i - 1];
            const struct TcgCardInfo *recInfo = GetTcgCardInfo(rec);
            if (recInfo && (recInfo->cardType == CARD_TYPE_POKEMON_STAGE1 || recInfo->cardType == CARD_TYPE_POKEMON_STAGE2))
            {
                for (u32 j = i - 1; j + 1 < gTcgBattleState.playerDiscardCount; j++)
                    gTcgBattleState.playerDiscardPile[j] = gTcgBattleState.playerDiscardPile[j + 1];
                gTcgBattleState.playerDiscardCount--;
                gTcgBattleState.playerHand[gTcgBattleState.playerHandCount++] = rec;
                break;
            }
        }
        PlaySE(SE_SELECT);
        success = TRUE;
        break;

    case CARD_MAINTENANCE:
        MovePlayerHandCardsToDeck(2);
        DrawCardsToPlayerHand(1);
        PlaySE(SE_SELECT);
        success = TRUE;
        break;

    case CARD_RECYCLE:
        if ((Random() & 1) == 0 && gTcgBattleState.playerDiscardCount > 0 && gTcgBattleState.playerHandCount < 10)
        {
            u16 rec = gTcgBattleState.playerDiscardPile[--gTcgBattleState.playerDiscardCount];
            gTcgBattleState.playerHand[gTcgBattleState.playerHandCount++] = rec;
        }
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
        for (u32 i = 1; i < MAX_FIELD_POKEMON; i++)
        {
            if (GetMonData(&sPlayerParty[i], MON_DATA_SPECIES) != SPECIES_NONE && GetMonData(&sPlayerParty[i], MON_DATA_HP) > 0)
            {
                u16 benchCid = GetMonCardId(&sPlayerParty[i]);
                if (benchCid != 0 && gTcgBattleState.playerDeckRemainingCount < DECK_SIZE)
                    gTcgBattleState.playerDeckRemaining[gTcgBattleState.playerDeckRemainingCount++] = benchCid;
                ZeroMonData(&sPlayerParty[i]);
                DiscardEnergyFromSlot(B_SIDE_PLAYER, i, 99);
                PlaySE(SE_SELECT);
                success = TRUE;
                break;
            }
        }
        if (!success)
        {
            PlaySE(SE_FAILURE);
            return FALSE;
        }
        break;

    case CARD_GOOP_GAS_ATTACK:
        gTcgBattleState.goopGasActive[B_SIDE_OPPONENT] = TRUE;
        PlaySE(SE_USE_ITEM);
        success = TRUE;
        break;

    case CARD_DIGGER:
        if (opponent < gBattlersCount && (Random() & 1) == 0)
        {
            if (gBattleMons[opponent].hp > 10)
                gBattleMons[opponent].hp -= 10;
            else
                gBattleMons[opponent].hp = 0;
            SetMonData(&sEnemyParty[gBattlerPartyIndexes[opponent]], MON_DATA_HP, &gBattleMons[opponent].hp);
        }
        else if (gBattleMons[battler].hp > 10)
        {
            gBattleMons[battler].hp -= 10;
            SetMonData(&sPlayerParty[0], MON_DATA_HP, &gBattleMons[battler].hp);
        }
        PlaySE(SE_USE_ITEM);
        success = TRUE;
        break;

    case CARD_LASS:
        ShuffleTrainerCardsFromHandsIntoDecks();
        PlaySE(SE_SELECT);
        success = TRUE;
        break;

    case CARD_IMPOSTER_PROF_OAK:
        ShuffleOpponentHandIntoDeck(4);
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
        MoveOpponentHandCardsToDeck(1);
        PlaySE(SE_SELECT);
        success = TRUE;
        break;

    case CARD_THE_ROCKETS_TRAP:
        if ((Random() & 1) == 0)
            MoveOpponentHandCardsToDeck(3);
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
