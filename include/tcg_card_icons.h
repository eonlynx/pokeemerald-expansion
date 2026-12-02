#ifndef GUARD_TCG_CARD_ICONS_H
#define GUARD_TCG_CARD_ICONS_H

#include "global.h"
#include "constants/items.h"

void TcgCardIcon_Reset(void);
void TcgCardIcon_Free(void);
void TcgCardIcon_FreeSharedItemPalette(void);
u8 TcgCardIcon_GetSharedItemPalette(void);
void TcgCardIcon_RemapItemIconToSharedPalette(enum Item itemId, u8 *tiles);
u8 TcgCardIcon_CreateSprite(u16 cardId, s16 x, s16 y, u8 priority);
void TcgCardIcon_DestroySprite(u8 spriteId);

#endif // GUARD_TCG_CARD_ICONS_H
