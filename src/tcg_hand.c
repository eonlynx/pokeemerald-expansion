#include "global.h"
#include "tcg_hand.h"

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
    if (gTcgHand.count <= TCG_HAND_VISIBLE)
        gTcgHand.scroll = 0;
    else if (gTcgHand.scroll + TCG_HAND_VISIBLE > gTcgHand.count)
        gTcgHand.scroll = gTcgHand.count - TCG_HAND_VISIBLE;
    else if (gTcgHand.scroll >= gTcgHand.count)
        gTcgHand.scroll = gTcgHand.count - 1;
}
