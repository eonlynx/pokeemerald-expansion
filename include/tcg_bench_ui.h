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

// Bench geometry and the action-menu arrow. The visible 32x32 bench icons and
// their HP labels are owned by battle_interface.c; this unit only provides the
// slot layout and the selection cursor used by the action menus.
void TcgBenchUi_GetSlotLayout(u8 side, u8 slot, s16 boxX, s16 boxY, struct TcgBenchSlotLayout *layout);
void TcgBenchUi_SetPriority(u8 priority);
void TcgBenchUi_Reset(void);
void TcgBenchUi_SetSelection(u8 side, u8 slot);
void TcgBenchUi_HideSelection(void);
void TcgBenchUi_HideActionCursor(void);

#endif // GUARD_TCG_BENCH_UI_H
