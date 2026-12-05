#ifndef GUARD_TCG_CARD_ICONS_H
#define GUARD_TCG_CARD_ICONS_H

#include "global.h"
#include "constants/items.h"

// Trainer item art is 24x24 and is copied into the top-left of a 32x32 icon
// slot. Shift it right/down when it has to line up with full 32x32 Pokémon
// icons in the same grid.
#define TCG_ITEM_ICON_OFFSET_X 4
#define TCG_ITEM_ICON_OFFSET_Y 4

// The party hand needs an extra vertical nudge to sit centered in its box.
#define TCG_HAND_ITEM_ICON_EXTRA_Y 2

void TcgCardIcon_Reset(void);
void TcgCardIcon_Free(void);
void TcgCardIcon_FreeSharedItemPalette(void);
u8 TcgCardIcon_GetSharedItemPalette(void);
void TcgCardIcon_RemapItemIconToSharedPalette(enum Item itemId, u8 *tiles);
u8 TcgCardIcon_CreateSprite(u16 cardId, s16 x, s16 y, u8 priority);
void TcgCardIcon_DestroySprite(u8 spriteId);

#endif // GUARD_TCG_CARD_ICONS_H
