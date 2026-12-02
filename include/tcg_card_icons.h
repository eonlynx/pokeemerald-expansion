#ifndef GUARD_TCG_CARD_ICONS_H
#define GUARD_TCG_CARD_ICONS_H

#include "global.h"

void TcgCardIcon_Reset(void);
void TcgCardIcon_Free(void);
u8 TcgCardIcon_CreateSprite(u16 cardId, s16 x, s16 y, u8 priority);
void TcgCardIcon_DestroySprite(u8 spriteId);

#endif // GUARD_TCG_CARD_ICONS_H
