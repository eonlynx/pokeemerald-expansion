#ifndef GUARD_TCG_CURSOR_H
#define GUARD_TCG_CURSOR_H

#include "global.h"

// Private BG palette used by every TCG battle cursor. The TCG textbox palette
// maps colour 0 to black, which produced black boxes around the vanilla cursor
// tiles; this palette preserves the original white background and dark arrow.
#define TCG_CURSOR_PALETTE 6

void TcgCursor_LoadPalette(void);
u8 TcgCursor_GetPalette(void);

#endif // GUARD_TCG_CURSOR_H
