#ifndef GUARD_TCG_MESSAGE_H
#define GUARD_TCG_MESSAGE_H

#include "global.h"

// Sequential battle-message owner for the TCG layer. Messages are copied into
// persistent storage, printed one at a time, and advanced by A or a readable
// fallback timer. Callers must not process battle input while this is busy.
void TcgMessage_Reset(void);
void TcgMessage_HideActionWindows(void);
void TcgMessage_Show(u8 windowId, const u8 *text);
bool32 TcgMessage_Queue(u8 windowId, const u8 *text, u16 autoDelay);
bool32 TcgMessage_IsBusy(void);
bool32 TcgMessage_IsPrinting(u8 windowId);

#endif // GUARD_TCG_MESSAGE_H
