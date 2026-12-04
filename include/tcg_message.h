#ifndef GUARD_TCG_MESSAGE_H
#define GUARD_TCG_MESSAGE_H

#include "global.h"

// Sequential battle-message owner for the TCG layer. Messages are copied into
// persistent storage, printed one at a time, and advanced by A or a readable
// fallback timer. Callers must not process battle input while this is busy.
void TcgMessage_Reset(void);
void TcgMessage_Show(u8 windowId, const u8 *text);
bool32 TcgMessage_Queue(u8 windowId, const u8 *text, u16 autoDelay);
bool32 TcgMessage_IsBusy(void);
bool32 TcgMessage_IsPrinting(u8 windowId);
void TcgMessage_PrepareWindow(u8 windowId);
void TcgMessage_LogState(u32 tag);
void TcgMessage_Print(u8 windowId, const u8 *text);

// Dynamic battle messages (turn results, Trainer results, Energy, coin flips)
// must use this owner. It moves BG0 back to the message box for the duration of
// the queue and restores the menu scroll afterwards.
void TcgUi_ShowMessage(u8 windowId, const u8 *text);
void TcgUi_ShowMessageEx(u8 windowId, const u8 *text, u16 autoDelay);
bool32 TcgUi_IsSuspended(void);
void TcgUi_ClearWindowWithBattleFill(u8 windowId);

#endif // GUARD_TCG_MESSAGE_H
