#include "global.h"
#include "tcg_message.h"
#include "battle.h"
#include "battle_message.h"
#include "bg.h"
#include "graphics.h"
#include "main.h"
#include "palette.h"
#include "string_util.h"
#include "task.h"
#include "text.h"
#include "text_window.h"
#include "window.h"
#include "constants/battle.h"
#include "constants/characters.h"

#define TCG_MSG_QUEUE_SIZE      8
#define TCG_MSG_LENGTH          192
#define TCG_MSG_MAX_WAIT        180
#define TCG_MSG_WATCHDOG_FRAMES 600

struct TcgQueuedMessage
{
    u8 windowId;
    u16 autoDelay;
    u8 text[TCG_MSG_LENGTH];
};

static EWRAM_DATA struct TcgQueuedMessage sTcgMessageQueue[TCG_MSG_QUEUE_SIZE];
static EWRAM_DATA struct TcgQueuedMessage sTcgCurrentMessage;
static EWRAM_DATA u8 sTcgMessageHead;
static EWRAM_DATA u8 sTcgMessageTail;
static EWRAM_DATA u8 sTcgMessageCount;
static EWRAM_DATA u8 sTcgMessageTaskId;
static EWRAM_DATA u8 sTcgFallbackWindow;
static EWRAM_DATA bool8 sTcgCurrentActive;
static EWRAM_DATA bool8 sTcgFallbackActive;
static EWRAM_DATA u32 sTcgMessageCooldownFrame;
static EWRAM_DATA u32 sTcgFallbackDeadlineFrame;
static EWRAM_DATA u32 sTcgMessageLastProgressFrame;

// The battle menus live on BG0. A message shown while the action menu is
// scrolled down would be printed outside the visible screen, exactly like a
// vanilla printstring whose controller forgot to reset gBattle_BG0_Y. The UI
// message owner saves the menu scroll, moves BG0 to the message box, and puts
// the menu back when the whole queue has drained.
static EWRAM_DATA u16 sTcgUiSavedBg0X;
static EWRAM_DATA u16 sTcgUiSavedBg0Y;
static EWRAM_DATA bool8 sTcgUiSuspended;
static EWRAM_DATA u8 sTcgUiMessageWindow;

static void TcgMessage_Copy(u8 *dest, const u8 *src);
static void TcgMessage_RestorePalette(u8 windowId);
static void TcgMessage_PrintNow(u8 windowId, const u8 *text);
static void Task_TcgMessage(u8 taskId);
static void TcgUi_Begin(u8 windowId);
static void TcgUi_End(void);
static void TcgUi_ClearWindow(u8 windowId);
static void TcgMessage_TouchProgress(void);

static void TcgMessage_Copy(u8 *dest, const u8 *src)
{
    u32 i;

    if (src == NULL)
    {
        dest[0] = EOS;
        return;
    }

    for (i = 0; i < TCG_MSG_LENGTH - 1 && src[i] != EOS; i++)
        dest[i] = src[i];

    // The queue owns the A/timer advance. Strip a trailing page wait so the
    // battle text printer cannot block the sequence waiting for input.
    while (i > 0 && (dest[i - 1] == CHAR_PROMPT_CLEAR || dest[i - 1] == CHAR_PROMPT_SCROLL))
        i--;
    dest[i] = EOS;
}

static void TcgMessage_RestorePalette(u8 windowId)
{
    switch (windowId)
    {
    case B_WIN_MSG:
    case B_WIN_ACTION_PROMPT:
        // Preserve the project's original battle textbox colors (text 1,
        // background 15) and the user's window frame at palette 1.
        LoadPalette(gBattleTextboxPalette, BG_PLTT_ID(0), PLTT_SIZE_4BPP);
        LoadPalette(GetWindowFrameTilesPal(gSaveBlock2Ptr->optionsWindowFrameType)->pal,
                    BG_PLTT_ID(1), PLTT_SIZE_4BPP);
        break;
    case B_WIN_ACTION_MENU:
    case B_WIN_YESNO:
        LoadPalette(gBattleTextboxPalette, BG_PLTT_ID(0), PLTT_SIZE_4BPP);
        LoadPalette(GetWindowFrameTilesPal(gSaveBlock2Ptr->optionsWindowFrameType)->pal,
                    BG_PLTT_ID(1), PLTT_SIZE_4BPP);
        LoadPalette(gBattleWindowTextPalette, BG_PLTT_ID(5), PLTT_SIZE_4BPP);
        break;
    default:
        break;
    }
}

static u16 TcgMessage_DebugMapEntry(u8 windowId)
{
    u16 *map;
    u32 left, top;

    if (windowId >= WINDOWS_MAX)
        return 0xFFFF;

    map = GetBgTilemapBuffer(0);
    left = GetWindowAttribute(windowId, WINDOW_TILEMAP_LEFT);
    top = GetWindowAttribute(windowId, WINDOW_TILEMAP_TOP);
    if (map == NULL || left >= 32)
        return 0xFFFF;
    return map[top * 32 + left];
}

void TcgMessage_LogState(u32 tag)
{
    DebugPrintfLevel(MGBA_LOG_ERROR,
        "TCGMSG tag=%d count=%d cur=%d susp=%d task=%d printer=%d fallback=%d bg0=%d/%d",
        tag, sTcgMessageCount, sTcgCurrentActive, sTcgUiSuspended,
        sTcgMessageTaskId, TcgMessage_IsPrinting(B_WIN_MSG), sTcgFallbackActive,
        gBattle_BG0_X, gBattle_BG0_Y);
}

void TcgMessage_PrepareWindow(u8 windowId)
{
    u32 tile0 = 0;

    if (!(gBattleTypeFlags & BATTLE_TYPE_TCG))
        return;

    if (windowId < WINDOWS_MAX && gWindows[windowId].tileData != NULL)
        tile0 = *(u32 *)gWindows[windowId].tileData;

    DebugPrintfLevel(MGBA_LOG_ERROR,
        "TCGMSG prep win=%d bg0=%d/%d fill=%d map=%04x tile0=%08x printer=%d susp=%d",
        windowId, gBattle_BG0_X, gBattle_BG0_Y,
        BattleGetWindowFillValue(windowId), TcgMessage_DebugMapEntry(windowId),
        tile0, TcgMessage_IsPrinting(windowId), sTcgUiSuspended);

    TcgMessage_RestorePalette(windowId);
    TcgUi_ClearWindowWithBattleFill(windowId);
}

void TcgMessage_Print(u8 windowId, const u8 *text)
{
    // Single print pipeline: palette -> fill/place -> printer. Keeping this in
    // one function prevents engine prints, TcgMessage and TcgUi from restoring
    // the palette or placing the window in different orders.
    DebugPrintfLevel(MGBA_LOG_ERROR,
        "TCGMSG print win=%d len=%d bg0=%d/%d map=%04x",
        windowId, text != NULL ? StringLength(text) : 0,
        gBattle_BG0_X, gBattle_BG0_Y, TcgMessage_DebugMapEntry(windowId));
    TcgMessage_PrepareWindow(windowId);
    BattlePutTextOnWindow(text, windowId);
    DebugPrintfLevel(MGBA_LOG_ERROR,
        "TCGMSG print-done win=%d printer=%d bg0=%d/%d",
        windowId, TcgMessage_IsPrinting(windowId), gBattle_BG0_X, gBattle_BG0_Y);
}

static void TcgMessage_PrintNow(u8 windowId, const u8 *text)
{
    TcgMessage_Print(windowId, text);
}

static void TcgMessage_TouchProgress(void)
{
    sTcgMessageLastProgressFrame = gMain.vblankCounter1;
}

void TcgUi_ClearWindowWithBattleFill(u8 windowId)
{
    if (windowId >= WINDOWS_MAX)
        return;

    // Re-fill and re-place the window. Clearing a window's tilemap entries
    // exposes BG0's black backdrop, which showed as a one-frame black box at
    // turn boundaries. Filling with the battle palette color keeps the box
    // seamless even when the clear happens a frame before the next print.
    DeactivateTextPrinterOnWindow(windowId);

    // Palette first, then the fill/place copy. Both are committed on the next
    // VBlank, so the first visible frame already has the correct colors.
    if (windowId == B_WIN_MSG
     || windowId == B_WIN_ACTION_PROMPT
     || windowId == B_WIN_ACTION_MENU
     || windowId == B_WIN_YESNO)
    {
        LoadPalette(gBattleTextboxPalette, BG_PLTT_ID(0), PLTT_SIZE_4BPP);
        LoadPalette(GetWindowFrameTilesPal(gSaveBlock2Ptr->optionsWindowFrameType)->pal,
                    BG_PLTT_ID(1), PLTT_SIZE_4BPP);
        if (windowId == B_WIN_ACTION_MENU || windowId == B_WIN_YESNO)
            LoadPalette(gBattleWindowTextPalette, BG_PLTT_ID(5), PLTT_SIZE_4BPP);
    }

    FillWindowPixelBuffer(windowId, BattleGetWindowFillValue(windowId));
    PutWindowTilemap(windowId);
    CopyWindowToVram(windowId, COPYWIN_FULL);
}

static void TcgUi_ClearWindow(u8 windowId)
{
    TcgUi_ClearWindowWithBattleFill(windowId);
}

static void TcgUi_Begin(u8 windowId)
{
    if (!sTcgUiSuspended)
    {
        sTcgUiSavedBg0X = gBattle_BG0_X;
        sTcgUiSavedBg0Y = gBattle_BG0_Y;
        sTcgUiSuspended = TRUE;
    }

    sTcgUiMessageWindow = windowId;
    gBattle_BG0_X = 0;
    gBattle_BG0_Y = 0;
}

static void TcgUi_End(void)
{
    if (!sTcgUiSuspended)
        return;

    TcgUi_ClearWindow(B_WIN_MSG);
    if (sTcgUiMessageWindow != B_WIN_MSG)
        TcgUi_ClearWindow(sTcgUiMessageWindow);

    gBattle_BG0_X = sTcgUiSavedBg0X;
    gBattle_BG0_Y = sTcgUiSavedBg0Y;
    sTcgUiSuspended = FALSE;
    sTcgUiMessageWindow = 0xFF;
}

void TcgMessage_Reset(void)
{
    DebugPrintfLevel(MGBA_LOG_ERROR,
        "TCGMSG reset count=%d cur=%d task=%d susp=%d fallback=%d",
        sTcgMessageCount, sTcgCurrentActive, sTcgMessageTaskId,
        sTcgUiSuspended, sTcgFallbackActive);

    if (sTcgMessageTaskId < NUM_TASKS
     && gTasks[sTcgMessageTaskId].isActive
     && gTasks[sTcgMessageTaskId].func == Task_TcgMessage)
        DestroyTask(sTcgMessageTaskId);

    sTcgMessageTaskId = TASK_NONE;
    sTcgMessageHead = 0;
    sTcgMessageTail = 0;
    sTcgMessageCount = 0;
    sTcgCurrentActive = FALSE;
    sTcgFallbackActive = FALSE;
    sTcgFallbackWindow = 0xFF;
    sTcgMessageCooldownFrame = 0;
    sTcgFallbackDeadlineFrame = 0;
    sTcgMessageLastProgressFrame = 0;
    TcgUi_End();
    DeactivateAllTextPrinters();
}

void TcgMessage_Show(u8 windowId, const u8 *text)
{
    DebugPrintfLevel(MGBA_LOG_ERROR,
        "TCGMSG show win=%d len=%d bg0=%d/%d",
        windowId, text != NULL ? StringLength(text) : 0,
        gBattle_BG0_X, gBattle_BG0_Y);
    TcgMessage_PrintNow(windowId, text);
    sTcgFallbackWindow = windowId;
    sTcgFallbackActive = TRUE;
    sTcgFallbackDeadlineFrame = gMain.vblankCounter1 + TCG_MSG_WATCHDOG_FRAMES;
}

bool32 TcgMessage_Queue(u8 windowId, const u8 *text, u16 autoDelay)
{
    struct TcgQueuedMessage *entry;
    u8 taskId;

    if (text == NULL)
        return FALSE;

    // Backpressure without destroying the owner. When the queue is full the
    // oldest pending message is dropped; the current message and its printer
    // are never reset behind the caller's back.
    if (sTcgMessageCount >= TCG_MSG_QUEUE_SIZE)
    {
        sTcgMessageHead = (sTcgMessageHead + 1) % TCG_MSG_QUEUE_SIZE;
        sTcgMessageCount--;
    }

    entry = &sTcgMessageQueue[sTcgMessageTail];
    entry->windowId = windowId;
    entry->autoDelay = autoDelay;
    TcgMessage_Copy(entry->text, text);
    sTcgMessageTail = (sTcgMessageTail + 1) % TCG_MSG_QUEUE_SIZE;
    sTcgMessageCount++;

    DebugPrintfLevel(MGBA_LOG_ERROR,
        "TCGMSG queue win=%d auto=%d count=%d task=%d",
        windowId, autoDelay, sTcgMessageCount, sTcgMessageTaskId);

    if (sTcgMessageTaskId != TASK_NONE
     && sTcgMessageTaskId < NUM_TASKS
     && gTasks[sTcgMessageTaskId].isActive
     && gTasks[sTcgMessageTaskId].func == Task_TcgMessage)
        return TRUE;

    taskId = CreateTask(Task_TcgMessage, 1);
    if (taskId >= NUM_TASKS || !gTasks[taskId].isActive || gTasks[taskId].func != Task_TcgMessage)
    {
        // Roll back this entry so a failed owner never leaves a message that
        // nobody can print. The caller may fail open with a direct fallback.
        DebugPrintfLevel(MGBA_LOG_ERROR,
            "TCGMSG queue-task-failed task=%d count=%d", taskId, sTcgMessageCount);
        sTcgMessageTail = (sTcgMessageTail + TCG_MSG_QUEUE_SIZE - 1) % TCG_MSG_QUEUE_SIZE;
        sTcgMessageCount--;
        return FALSE;
    }

    sTcgMessageTaskId = taskId;
    gTasks[taskId].data[0] = 0;
    gTasks[taskId].data[1] = 0;
    TcgMessage_TouchProgress();
    return TRUE;
}

void TcgUi_ShowMessageEx(u8 windowId, const u8 *text, u16 autoDelay)
{
    if (text == NULL)
        return;

    if (TcgMessage_Queue(windowId, text, autoDelay))
        return;

    // Task table exhausted: print immediately and keep the UI suspended only
    // until the printer ends or the watchdog expires.
    TcgUi_Begin(windowId);
    TcgMessage_PrintNow(windowId, text);
    sTcgFallbackWindow = windowId;
    sTcgFallbackActive = TRUE;
    sTcgFallbackDeadlineFrame = gMain.vblankCounter1 + TCG_MSG_WATCHDOG_FRAMES;
}

void TcgUi_ShowMessage(u8 windowId, const u8 *text)
{
    TcgUi_ShowMessageEx(windowId, text, 70);
}

bool32 TcgUi_IsSuspended(void)
{
    return sTcgUiSuspended;
}

bool32 TcgMessage_IsPrinting(u8 windowId)
{
    return IsTextPrinterActiveOnWindow(windowId);
}

bool32 TcgMessage_IsBusy(void)
{
    if (gMain.vblankCounter1 < sTcgMessageCooldownFrame)
        return TRUE;

    if (sTcgMessageCount != 0 || sTcgCurrentActive)
    {
        if (sTcgMessageTaskId >= NUM_TASKS
         || !gTasks[sTcgMessageTaskId].isActive
         || gTasks[sTcgMessageTaskId].func != Task_TcgMessage)
        {
            // The queue lost its owner. Do not wait forever for a printer that
            // nobody advances.
            DebugPrintfLevel(MGBA_LOG_ERROR,
                "TCGMSG busy-lost-owner count=%d cur=%d task=%d",
                sTcgMessageCount, sTcgCurrentActive, sTcgMessageTaskId);
            TcgMessage_Reset();
            return FALSE;
        }

        if (gMain.vblankCounter1 - sTcgMessageLastProgressFrame > TCG_MSG_WATCHDOG_FRAMES)
        {
            DebugPrintfLevel(MGBA_LOG_ERROR,
                "TCGMSG busy-timeout count=%d cur=%d task=%d last=%d now=%d",
                sTcgMessageCount, sTcgCurrentActive, sTcgMessageTaskId,
                sTcgMessageLastProgressFrame, gMain.vblankCounter1);
            TcgMessage_Reset();
            return FALSE;
        }
        return TRUE;
    }

    if (sTcgMessageTaskId < NUM_TASKS
     && gTasks[sTcgMessageTaskId].isActive
     && gTasks[sTcgMessageTaskId].func == Task_TcgMessage)
    {
        if (gMain.vblankCounter1 - sTcgMessageLastProgressFrame > TCG_MSG_WATCHDOG_FRAMES)
        {
            TcgMessage_Reset();
            return FALSE;
        }
        return TRUE;
    }

    if (sTcgFallbackActive)
    {
        if (TcgMessage_IsPrinting(sTcgFallbackWindow)
         && gMain.vblankCounter1 < sTcgFallbackDeadlineFrame)
            return TRUE;

        DebugPrintfLevel(MGBA_LOG_ERROR,
            "TCGMSG fallback-clear win=%d printing=%d now=%d deadline=%d",
            sTcgFallbackWindow, TcgMessage_IsPrinting(sTcgFallbackWindow),
            gMain.vblankCounter1, sTcgFallbackDeadlineFrame);
        sTcgFallbackActive = FALSE;
        sTcgFallbackWindow = 0xFF;
        sTcgFallbackDeadlineFrame = 0;
        TcgUi_End();
    }
    return FALSE;
}

static void Task_TcgMessage(u8 taskId)
{
    s16 *data = gTasks[taskId].data;

    if (++data[5] >= 60)
    {
        data[5] = 0;
        DebugPrintfLevel(MGBA_LOG_ERROR,
            "TCGMSG task-tick id=%d state=%d d1=%d d2=%d d4=%d prev=%d next=%d active=%d",
            taskId, data[0], data[1], data[2], data[4],
            gTasks[taskId].prev, gTasks[taskId].next, gTasks[taskId].isActive);
    }

    if (gMain.vblankCounter1 - sTcgMessageLastProgressFrame > TCG_MSG_WATCHDOG_FRAMES)
    {
        TcgMessage_Reset();
        return;
    }

    switch (data[0])
    {
    case 0:
        if (sTcgMessageCount == 0)
        {
            sTcgCurrentActive = FALSE;
            sTcgMessageTaskId = TASK_NONE;
            TcgUi_End();
            DestroyTask(taskId);
            return;
        }

        sTcgCurrentMessage = sTcgMessageQueue[sTcgMessageHead];
        sTcgMessageHead = (sTcgMessageHead + 1) % TCG_MSG_QUEUE_SIZE;
        sTcgMessageCount--;
        sTcgCurrentActive = TRUE;
        DebugPrintfLevel(MGBA_LOG_ERROR,
            "TCGMSG pop win=%d auto=%d remaining=%d",
            sTcgCurrentMessage.windowId, sTcgCurrentMessage.autoDelay, sTcgMessageCount);
        data[1] = 0;
        data[2] = (sTcgCurrentMessage.autoDelay != 0)
            ? sTcgCurrentMessage.autoDelay : TCG_MSG_MAX_WAIT;
        // Defensive clamp: a corrupted queue entry must not create an
        // effectively infinite delay in the rival message handshake.
        if (data[2] <= 0 || data[2] > TCG_MSG_MAX_WAIT)
            data[2] = TCG_MSG_MAX_WAIT;
        TcgUi_Begin(sTcgCurrentMessage.windowId);
        TcgMessage_PrintNow(sTcgCurrentMessage.windowId, sTcgCurrentMessage.text);
        TcgMessage_TouchProgress();
        data[0] = 1;
        break;
    case 1:
        if (++data[4] >= 60)
        {
            data[4] = 0;
            TcgMessage_LogState(2);
        }
        if (!TcgMessage_IsPrinting(sTcgCurrentMessage.windowId))
        {
            data[1] = 0;
            data[4] = 0;
            TcgMessage_TouchProgress();
            DebugPrintfLevel(MGBA_LOG_ERROR, "TCGMSG printed win=%d", sTcgCurrentMessage.windowId);
            data[0] = 2;
        }
        break;
    case 2:
        data[1]++;
        if (++data[4] >= 60)
        {
            data[4] = 0;
            TcgMessage_LogState(3);
        }
        if (JOY_NEW(A_BUTTON) || data[1] >= data[2])
        {
            sTcgMessageCooldownFrame = gMain.vblankCounter1 + 2;
            sTcgCurrentActive = FALSE;
            TcgMessage_TouchProgress();
            data[4] = 0;
            data[0] = 0;
        }
        break;
    }
}
