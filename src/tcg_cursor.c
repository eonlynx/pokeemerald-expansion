#include "global.h"
#include "tcg_cursor.h"
#include "battle.h"
#include "palette.h"
#include "constants/rgb.h"
#include "constants/battle.h"

// The original BG cursor tiles use index 1 as their white background, index 9
// as the dark arrow and indices 7/10 for the drop shadow.
static const u16 sTcgCursorPalette[16] =
{
    [0] = RGB(0, 0, 0),
    [1] = RGB(31, 31, 31),
    [5] = RGB(31, 31, 31),
    [7] = RGB(26, 26, 26),
    [9] = RGB(9, 9, 9),
    [10] = RGB(16, 16, 16),
    [14] = RGB(31, 31, 31),
    [15] = RGB(31, 31, 31),
};

void TcgCursor_LoadPalette(void)
{
    if (gBattleTypeFlags & BATTLE_TYPE_TCG)
        LoadPalette(sTcgCursorPalette, BG_PLTT_ID(TCG_CURSOR_PALETTE), PLTT_SIZE_4BPP);
}

u8 TcgCursor_GetPalette(void)
{
    if (gBattleTypeFlags & BATTLE_TYPE_TCG)
    {
        TcgCursor_LoadPalette();
        return TCG_CURSOR_PALETTE;
    }

    return 0x11;
}
