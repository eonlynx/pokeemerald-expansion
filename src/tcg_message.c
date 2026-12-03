#include "global.h"
#include "tcg_message.h"
#include "battle_message.h"
#include "graphics.h"
#include "main.h"
#include "palette.h"
#include "string_util.h"
#include "task.h"
#include "text.h"
#include "window.h"
#include "constants/battle.h"
#include "constants/characters.h"

#define TCG_MSG_QUEUE_SIZE 8
#define TCG_MSG_LENGTH     128
#define TCG_MSG_MAX_WAIT   180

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

static void TcgMessage_Copy(u8 *dest, const u8 *src);
static void TcgMessage_RestorePalette(u8 windowId);
static void Task_TcgMessage(u8 taskId);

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
        LoadPalette(gBattleTextboxPalette, BG_PLTT_ID(0), 2 * PLTT_SIZE_4BPP);
        break;
    case B_WIN_ACTION_MENU:
        LoadPalette(gBattleWindowTextPalette, BG_PLTT_ID(5), PLTT_SIZE_4BPP);
        break;
    default:
        break;
    }
}

void TcgMessage_Reset(void)
{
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
    DeactivateAllTextPrinters();
}

void TcgMessage_HideActionWindows(void)
{
    // Clear the tilemaps, not just the text: BattlePutTextOnWindow("") would
    // re-put the menu window and cover the B_WIN_MSG text underneath it.
    ClearWindowTilemap(B_WIN_ACTION_PROMPT);
    CopyWindowToVram(B_WIN_ACTION_PROMPT, COPYWIN_FULL);
    ClearWindowTilemap(B_WIN_ACTION_MENU);
    CopyWindowToVram(B_WIN_ACTION_MENU, COPYWIN_FULL);

    // Immediately draw an empty message box over the area the action menu
    // occupied. Restore its palette and fill its pixel buffer first; just
    // re-putting the tilemap showed an uninitialised black box. The queued
    // opponent message then prints into this same window.
    TcgMessage_RestorePalette(B_WIN_MSG);
    BattlePutTextOnWindow(COMPOUND_STRING(""), B_WIN_MSG);
}

void TcgMessage_Show(u8 windowId, const u8 *text)
{
    TcgMessage_RestorePalette(windowId);
    DeactivateTextPrinterOnWindow(windowId);
    BattlePutTextOnWindow(text, windowId);
    sTcgFallbackWindow = windowId;
    sTcgFallbackActive = TRUE;
}

bool32 TcgMessage_Queue(u8 windowId, const u8 *text, u16 autoDelay)
{
    struct TcgQueuedMessage *entry;

    if (text == NULL)
        return FALSE;

    if (sTcgMessageCount >= TCG_MSG_QUEUE_SIZE)
    {
        // The queue is only eight messages deep. Reset it and print the newest
        // message instead of mixing stale entries with a fallback printer.
        TcgMessage_Reset();
        TcgMessage_Show(windowId, text);
        return FALSE;
    }

    entry = &sTcgMessageQueue[sTcgMessageTail];
    entry->windowId = windowId;
    entry->autoDelay = autoDelay;
    TcgMessage_Copy(entry->text, text);
    sTcgMessageTail = (sTcgMessageTail + 1) % TCG_MSG_QUEUE_SIZE;
    sTcgMessageCount++;

    if (sTcgMessageTaskId == TASK_NONE
     || sTcgMessageTaskId >= NUM_TASKS
     || !gTasks[sTcgMessageTaskId].isActive
     || gTasks[sTcgMessageTaskId].func != Task_TcgMessage)
    {
        u8 taskId = CreateTask(Task_TcgMessage, 1);

        if (taskId >= NUM_TASKS || !gTasks[taskId].isActive || gTasks[taskId].func != Task_TcgMessage)
        {
            // Fail open: drop the queue, print now, and report busy only until
            // the fallback printer ends.
            TcgMessage_Reset();
            TcgMessage_Show(windowId, text);
            return FALSE;
        }

        sTcgMessageTaskId = taskId;
        gTasks[taskId].data[0] = 0;
        gTasks[taskId].data[1] = 0;
    }

    return TRUE;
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
        return TRUE;
    if (sTcgMessageTaskId < NUM_TASKS
     && gTasks[sTcgMessageTaskId].isActive
     && gTasks[sTcgMessageTaskId].func == Task_TcgMessage)
        return TRUE;
    if (sTcgFallbackActive)
    {
        if (TcgMessage_IsPrinting(sTcgFallbackWindow))
            return TRUE;
        sTcgFallbackActive = FALSE;
        sTcgFallbackWindow = 0xFF;
    }
    return FALSE;
}

static void Task_TcgMessage(u8 taskId)
{
    s16 *data = gTasks[taskId].data;

    switch (data[0])
    {
    case 0:
        if (sTcgMessageCount == 0)
        {
            sTcgCurrentActive = FALSE;
            sTcgMessageTaskId = TASK_NONE;
            DestroyTask(taskId);
            return;
        }

        sTcgCurrentMessage = sTcgMessageQueue[sTcgMessageHead];
        sTcgMessageHead = (sTcgMessageHead + 1) % TCG_MSG_QUEUE_SIZE;
        sTcgMessageCount--;
        sTcgCurrentActive = TRUE;
        data[1] = 0;
        data[2] = (sTcgCurrentMessage.autoDelay != 0)
            ? sTcgCurrentMessage.autoDelay : TCG_MSG_MAX_WAIT;
        TcgMessage_Show(sTcgCurrentMessage.windowId, sTcgCurrentMessage.text);
        data[0] = 1;
        break;
    case 1:
        if (!TcgMessage_IsPrinting(sTcgCurrentMessage.windowId))
        {
            data[1] = 0;
            data[0] = 2;
        }
        break;
    case 2:
        data[1]++;
        if (JOY_NEW(A_BUTTON) || data[1] >= data[2])
        {
            sTcgMessageCooldownFrame = gMain.vblankCounter1 + 2;
            sTcgCurrentActive = FALSE;
            data[0] = 0;
        }
        break;
    }
}
