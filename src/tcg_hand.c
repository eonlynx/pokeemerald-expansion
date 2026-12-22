#include "global.h"
#include "tcg_hand.h"
#include "tcg.h"
#include "constants/tcg_cards.h"

EWRAM_DATA struct TcgHand gTcgHand = {0};

void TcgHand_Reset(void)
{
    memset(&gTcgHand, 0, sizeof(gTcgHand));
}

bool8 TcgHand_AddCard(u16 cardId)
{
    if (cardId == 0 || gTcgHand.count >= TCG_HAND_MAX)
        return FALSE;

    gTcgHand.cards[gTcgHand.count++] = cardId;
    return TRUE;
}

bool8 TcgHand_ReturnCard(u16 cardId)
{
    if (cardId == 0 || gTcgHand.count >= TCG_HAND_MAX)
        return FALSE;

    gTcgHand.cards[gTcgHand.count++] = cardId;
    return TRUE;
}

bool8 TcgHand_RemoveAt(u8 index)
{
    u8 i;

    if (index >= gTcgHand.count)
        return FALSE;

    for (i = index; i + 1 < gTcgHand.count; i++)
        gTcgHand.cards[i] = gTcgHand.cards[i + 1];

    gTcgHand.cards[gTcgHand.count - 1] = 0;
    gTcgHand.count--;
    TcgHand_ClampScroll();
    return TRUE;
}

u16 TcgHand_GetCard(u8 index)
{
    if (index >= gTcgHand.count)
        return 0;
    return gTcgHand.cards[index];
}

u8 TcgHand_GetCount(void)
{
    return gTcgHand.count;
}

void TcgHand_ClampScroll(void)
{
    // All ten hand slots are visible at once; there is no pagination.
    gTcgHand.scroll = 0;
}

static bool8 TcgHand_IsOpeningBasic(u16 cardId)
{
    const struct TcgCardInfo *info = GetTcgCardInfo(cardId);

    // Mysterious Fossil and Clefairy Doll are Basic cards in the TCG rulebook
    // but cannot be the starting Active in this implementation.
    return info != NULL
        && info->cardType == CARD_TYPE_POKEMON_BASIC
        && info->species != SPECIES_NONE
        && cardId != CARD_MYSTERIOUS_FOSSIL
        && cardId != CARD_CLEFAIRY_DOLL;
}

void TcgHand_RepairOpeningHand(void)
{
    u8 i = 0;
    u8 basicSlot = 0xFF;

    // Remove holes first; TcgHand_AddCard refuses ID 0.
    while (i < gTcgHand.count)
    {
        if (gTcgHand.cards[i] == 0)
            TcgHand_RemoveAt(i);
        else
            i++;
    }

    // Fill a short hand only from the remaining current deck. Never invent a
    // card: every entry must already belong to the active duel deck.
    while (gTcgHand.count < 5 && gTcgBattleState.playerDeckRemainingCount > 0)
    {
        u16 cid = gTcgBattleState.playerDeckRemaining[0];

        for (u32 j = 0; j + 1 < gTcgBattleState.playerDeckRemainingCount; j++)
            gTcgBattleState.playerDeckRemaining[j] = gTcgBattleState.playerDeckRemaining[j + 1];
        gTcgBattleState.playerDeckRemaining[--gTcgBattleState.playerDeckRemainingCount] = 0;

        if (!TcgHand_AddCard(cid))
            break;
    }

    // The opening five should contain a Basic when the active deck has one.
    // Swap only between existing hand/deck cards. This function is also called
    // at UI boundaries after the Turn 1 draw (hand 6 + deck 14), so it must
    // never pad the deck back to 15 or substitute a card from outside the deck.
    for (i = 0; i < gTcgHand.count && i < 5; i++)
    {
        if (TcgHand_IsOpeningBasic(gTcgHand.cards[i]))
        {
            basicSlot = i;
            break;
        }
    }

    if (basicSlot == 0xFF && gTcgHand.count > 0)
    {
        u8 handSlot = (gTcgHand.count >= 5) ? 4 : (u8)(gTcgHand.count - 1);

        for (i = 0; i < gTcgBattleState.playerDeckRemainingCount; i++)
        {
            if (TcgHand_IsOpeningBasic(gTcgBattleState.playerDeckRemaining[i]))
            {
                u16 tmp = gTcgHand.cards[handSlot];

                gTcgHand.cards[handSlot] = gTcgBattleState.playerDeckRemaining[i];
                gTcgBattleState.playerDeckRemaining[i] = tmp;
                break;
            }
        }
    }
}
