#ifndef GUARD_TCG_HAND_H
#define GUARD_TCG_HAND_H

#include "global.h"

#define TCG_HAND_MAX 10
#define TCG_HAND_VISIBLE TCG_HAND_MAX

// The player's hand is a list of card IDs. It is deliberately independent from
// struct Pokemon / gParties: a card is not a party member.
struct TcgHand
{
    u16 cards[TCG_HAND_MAX];
    u8 count;
    u8 scroll;
};

extern EWRAM_DATA struct TcgHand gTcgHand;

void TcgHand_Reset(void);
bool8 TcgHand_AddCard(u16 cardId);
bool8 TcgHand_ReturnCard(u16 cardId);
bool8 TcgHand_RemoveAt(u8 index);
u16 TcgHand_GetCard(u8 index);
u8 TcgHand_GetCount(void);
void TcgHand_ClampScroll(void);
// Battle-start invariant: exactly five valid cards before the opening Active
// is chosen. Repairs a truncated/invalid opening hand from the deck/fallback.
void TcgHand_RepairOpeningHand(void);

#endif // GUARD_TCG_HAND_H
