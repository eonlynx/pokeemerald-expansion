#ifndef GUARD_TCG_HAND_UI_H
#define GUARD_TCG_HAND_UI_H

#include "global.h"

enum TcgHandUiMode
{
    TCG_HAND_UI_PLAY,
    TCG_HAND_UI_CHOOSE_ACTIVE,
};

void TcgHandUi_Open(enum TcgHandUiMode mode);
bool8 TcgHandUi_IsOpen(void);
void TcgHandUi_CloseFromBattle(void);

#endif // GUARD_TCG_HAND_UI_H
