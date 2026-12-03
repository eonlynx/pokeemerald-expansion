#ifndef GUARD_TCG_BENCH_UI_H
#define GUARD_TCG_BENCH_UI_H

#include "global.h"

struct TcgBenchSlotLayout
{
    s16 originX;
    s16 originY;
    s16 iconX;
    s16 iconY;
    s16 hpX;
    s16 hpY;
};

// Bottom bench bar for TCG Pocket battles. Each side owns three slots; every
// slot shows the same card icon used by the hand/deck views plus the current
// HP, and the action-menu cursor is reused as the slot selector.
void TcgBenchUi_GetSlotLayout(u8 side, u8 slot, s16 boxX, s16 boxY, struct TcgBenchSlotLayout *layout);
s8 TcgBenchUi_GetIconVisualYOffset(u8 iconSpriteId);
void TcgBenchUi_Reset(void);
void TcgBenchUi_Update(void);
void TcgBenchUi_SetSelection(u8 side, u8 slot);
void TcgBenchUi_HideSelection(void);
void TcgBenchUi_ShowActionCursor(s16 x, s16 y);
void TcgBenchUi_HideActionCursor(void);

#endif // GUARD_TCG_BENCH_UI_H
