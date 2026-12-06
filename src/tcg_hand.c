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

void TcgHand_RepairOpeningHand(void)
{
    u8 i = 0;

    // Remove holes first; TcgHand_AddCard refuses ID 0, which is how a short
    // or malformed deck previously produced a two-card opening hand.
    while (i < gTcgHand.count)
    {
        if (gTcgHand.cards[i] == 0)
            TcgHand_RemoveAt(i);
        else
            i++;
    }

    // Fill from the top of the remaining deck before using the hard fallback.
    while (gTcgHand.count < 5 && gTcgBattleState.playerDeckRemainingCount > 0)
    {
        u16 cid = gTcgBattleState.playerDeckRemaining[0];

        for (u32 j = 0; j + 1 < gTcgBattleState.playerDeckRemainingCount; j++)
            gTcgBattleState.playerDeckRemaining[j] = gTcgBattleState.playerDeckRemaining[j + 1];
        gTcgBattleState.playerDeckRemaining[--gTcgBattleState.playerDeckRemainingCount] = 0;

        if (!TcgHand_AddCard(cid))
            break;
    }

    while (gTcgHand.count < 5)
    {
        if (!TcgHand_AddCard(CARD_BULBASAUR_LV12))
            break;
    }

    // Keep the 20-card total invariant: hand 5 + deck 15. Repairing a short
    // hand from the deck must not leave the deck at 14 for the rest of the duel.
    while (gTcgBattleState.playerDeckRemainingCount < 15)
        gTcgBattleState.playerDeckRemaining[gTcgBattleState.playerDeckRemainingCount++] = CARD_BULBASAUR_LV12;
}
