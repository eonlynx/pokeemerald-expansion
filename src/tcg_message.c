#include "global.h"
#include "tcg_message.h"
#include "tcg_cursor.h"
#include "battle.h"
#include "battle_message.h"
#include "battle_setup.h"
#include "data.h"
#include "pokemon.h"
#include "tcg.h"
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

// H4.2: a single chained effect (multi-coin summary + Weakness/PlusPower +
// status rider + Bench damage + KO line) can produce more than eight lines.
// The effect staging buffer and the sequential queue therefore keep 24 slots,
// matching the worst-case audited chain without dropping the oldest feedback.
#define TCG_MSG_QUEUE_SIZE      24
#define TCG_MSG_LENGTH          192
#define TCG_MSG_MAX_WAIT        180
#define TCG_MSG_WATCHDOG_FRAMES 300
#define TCG_MSG_HANG_FRAMES 120
#define TCG_EFFECT_MSG_SIZE     24
#define TCG_EFFECT_MSG_LENGTH   96

struct TcgQueuedMessage
{
    u8 windowId;
    u8 owner;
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
static EWRAM_DATA u8 sTcgEffectMessages[TCG_EFFECT_MSG_SIZE][TCG_EFFECT_MSG_LENGTH];
static EWRAM_DATA u8 sTcgEffectMessageCount;
static EWRAM_DATA u32 sTcgMessageDroppedCount;
static EWRAM_DATA u32 sTcgEffectDroppedCount;

static void TcgMessage_Copy(u8 *dest, const u8 *src);
static void Task_TcgMessage(u8 taskId);

#if TCG_DEBUG_LOGS
static void TcgMessage_LogHang(const char *where)
{
    u32 taskFunc = 0;

    if (sTcgMessageTaskId < NUM_TASKS && gTasks[sTcgMessageTaskId].isActive)
        taskFunc = (u32)gTasks[sTcgMessageTaskId].func;

    TCG_LOG(
        "[TCG-HANG] msg-%s count=%d active=%d task=%d/%08X susp=%d win=%d fallback=%d print=%d age=%u cool=%u",
        where, sTcgMessageCount, sTcgCurrentActive, sTcgMessageTaskId, taskFunc,
        sTcgUiSuspended, (s32)sTcgCurrentMessage.windowId, sTcgFallbackActive,
        (sTcgFallbackActive ? TcgMessage_IsPrinting(sTcgFallbackWindow) : 0),
        gMain.vblankCounter1 - sTcgMessageLastProgressFrame, sTcgMessageCooldownFrame);
}
#else
#define TcgMessage_LogHang(where) ((void)0)
#endif

u32 TcgMessage_GetProgressAge(void)
{
    return gMain.vblankCounter1 - sTcgMessageLastProgressFrame;
}

bool32 TcgMessage_IsBusyRaw(void)
{
    if (sTcgMessageCount != 0 || sTcgCurrentActive)
        return TRUE;

    if (sTcgMessageTaskId < NUM_TASKS
     && gTasks[sTcgMessageTaskId].isActive
     && gTasks[sTcgMessageTaskId].func == Task_TcgMessage)
        return TRUE;

    // A fallback print is only a live owner until its deadline. A stale
    // fallback must not make the rival monitor believe the turn is advancing.
    return sTcgFallbackActive
        && gMain.vblankCounter1 < sTcgFallbackDeadlineFrame;
}

#if TCG_DEBUG_LOGS
void TcgMessage_LogState(u32 tag)
{
    u32 taskFunc = 0;

    if (sTcgMessageTaskId < NUM_TASKS && gTasks[sTcgMessageTaskId].isActive)
        taskFunc = (u32)gTasks[sTcgMessageTaskId].func;

    TCG_LOG(
        "[TCG-MSG] tag=%d count=%d cur=%d susp=%d task=%d/%08X win=%d fallback=%d print=%d age=%u",
        tag, sTcgMessageCount, sTcgCurrentActive, sTcgUiSuspended,
        sTcgMessageTaskId, taskFunc, (s32)sTcgCurrentMessage.windowId,
        sTcgFallbackActive, TcgMessage_IsPrinting(B_WIN_MSG),
        gMain.vblankCounter1 - sTcgMessageLastProgressFrame);
}
#endif
static void TcgUi_Begin(u8 windowId);
static void TcgUi_End(void);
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

void TcgMessage_PrepareWindow(u8 windowId)
{
    if (!(gBattleTypeFlags & BATTLE_TYPE_TCG))
        return;

    TcgUi_ClearWindowWithBattleFill(windowId);
}

static EWRAM_DATA u8 sTcgPrintedText[256];

void TcgMessage_Print(u8 windowId, const u8 *text)
{
    u32 len = 0;

    // The TCG message layer owns every advance (engine waitmessage timeouts
    // and the queued auto-advance). A trailing page-wait control code would
    // park the text printer in RENDER_STATE_WAIT/CLEAR and leave
    // Controller_WaitForString waiting forever. Copy/strip it here so direct
    // engine prints follow the same contract as TcgMessage_Copy().
    if (text != NULL)
    {
        while (len < ARRAY_COUNT(sTcgPrintedText) - 1 && text[len] != EOS)
        {
            sTcgPrintedText[len] = text[len];
            len++;
        }
        while (len > 0
            && (sTcgPrintedText[len - 1] == CHAR_PROMPT_CLEAR
             || sTcgPrintedText[len - 1] == CHAR_PROMPT_SCROLL))
            len--;
        sTcgPrintedText[len] = EOS;
    }
    else
    {
        sTcgPrintedText[0] = EOS;
    }

    // Single print pipeline: palette -> fill/place -> printer. Keeping this in
    // one function prevents engine prints, TcgMessage and TcgUi from restoring
    // the palette or placing the window in different orders.
    TCG_LOG(
        "[TCG-MSG] print win=%d len=%u bg0=%d/%d",
        windowId, len, gBattle_BG0_X, gBattle_BG0_Y);
    TcgMessage_PrepareWindow(windowId);
    // PrepareWindow already filled, placed and copied the window. Tell the
    // battle printer not to fill/tilemap/copy it a second time; glyph updates
    // only need the window tile data copy performed by RunTextPrinters.
    BattlePutTextOnWindow(sTcgPrintedText, windowId | B_WIN_COPYTOVRAM);
}

static void TcgMessage_TouchProgress(void)
{
    sTcgMessageLastProgressFrame = gMain.vblankCounter1;
}

void TcgUi_RestoreBattlePalettes(void)
{
    // Single palette owner for the TCG textbox (BG palette 0), window frame
    // (BG palette 1), menu text (BG palette 5) and the private cursor palette.
    // Messages, animation exits and interface closes all route here so a late
    // animation cleanup cannot leave menu text or window borders black.
    LoadPalette(gBattleTextboxPalette, BG_PLTT_ID(0), PLTT_SIZE_4BPP);
    if (gSaveBlock2Ptr != NULL)
    {
        LoadPalette(GetWindowFrameTilesPal(gSaveBlock2Ptr->optionsWindowFrameType)->pal,
                    BG_PLTT_ID(1), PLTT_SIZE_4BPP);
    }
    LoadPalette(gBattleWindowTextPalette, BG_PLTT_ID(5), PLTT_SIZE_4BPP);
    TcgCursor_LoadPalette();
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
    TcgUi_RestoreBattlePalettes();

    FillWindowPixelBuffer(windowId, BattleGetWindowFillValue(windowId));
    PutWindowTilemap(windowId);
    CopyWindowToVram(windowId, COPYWIN_FULL);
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

    TcgUi_ClearWindowWithBattleFill(B_WIN_MSG);
    if (sTcgUiMessageWindow != B_WIN_MSG)
        TcgUi_ClearWindowWithBattleFill(sTcgUiMessageWindow);

    gBattle_BG0_X = sTcgUiSavedBg0X;
    gBattle_BG0_Y = sTcgUiSavedBg0Y;
    sTcgUiSuspended = FALSE;
    sTcgUiMessageWindow = 0xFF;
    TcgUi_RestoreBattlePalettes();
}

static void TcgMessage_ResetInternal(bool8 restoreBattleUi)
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
    sTcgFallbackDeadlineFrame = 0;
    sTcgMessageLastProgressFrame = 0;
    sTcgMessageDroppedCount = 0;
    sTcgEffectDroppedCount = 0;
    TcgEffect_ResetMessages();

    if (restoreBattleUi)
    {
        TcgStatus_FlushPendingIcons();
        TcgUi_End();
        DeactivateAllTextPrinters();
        TcgUi_RestoreBattlePalettes();
    }
    else
    {
        // Battle teardown happens after the screen is already faded to black.
        // Cancel ownership without clearing windows or reloading battle
        // palettes; LoadPalette writes gPlttBufferFaded directly and would
        // flash the old textbox on the black screen before the map loads.
        TcgStatus_ClearPendingIcons();
        sTcgUiSuspended = FALSE;
        sTcgUiMessageWindow = 0xFF;
        sTcgUiSavedBg0X = 0;
        sTcgUiSavedBg0Y = 0;
        DeactivateAllTextPrinters();
    }
}

void TcgMessage_Reset(void)
{
    TCG_LOG(
        "[TCG-MSG] reset count=%d cur=%d task=%d susp=%d fallback=%d age=%u",
        sTcgMessageCount, sTcgCurrentActive, sTcgMessageTaskId,
        sTcgUiSuspended, sTcgFallbackActive,
        gMain.vblankCounter1 - sTcgMessageLastProgressFrame);

    TcgMessage_ResetInternal(TRUE);
}

void TcgMessage_ResetForBattleEnd(void)
{
    TCG_LOG(
        "[TCG-MSG] battle-end-reset count=%d cur=%d task=%d susp=%d fallback=%d",
        sTcgMessageCount, sTcgCurrentActive, sTcgMessageTaskId,
        sTcgUiSuspended, sTcgFallbackActive);

    TcgMessage_ResetInternal(FALSE);
}

bool32 TcgMessage_Cancel(u8 owner)
{
    if (sTcgCurrentActive && sTcgCurrentMessage.owner == owner)
    {
        TcgMessage_Reset();
        return TRUE;
    }
    return FALSE;
}

void TcgEffect_ResetMessages(void)
{
    sTcgEffectMessageCount = 0;
    sTcgEffectDroppedCount = 0;
}

u16 TcgMessage_GetPendingCount(void)
{
    return (u16)sTcgMessageCount + (sTcgCurrentActive ? 1 : 0);
}

u16 TcgEffect_GetPendingCount(void)
{
    return sTcgEffectMessageCount;
}

u32 TcgMessage_GetDroppedCount(void)
{
    return sTcgMessageDroppedCount;
}

u16 TcgEffect_GetDroppedCount(void)
{
    return (u16)sTcgEffectDroppedCount;
}

void TcgEffect_QueueMessage(const u8 *text)
{
    if (text == NULL || text[0] == EOS)
        return;

    // Keep the newest feedback when a single move produces more lines than
    // the buffer can hold. Older lines are the least likely to be missed.
    if (sTcgEffectMessageCount >= TCG_EFFECT_MSG_SIZE)
    {
        sTcgEffectDroppedCount++;
        for (u8 i = 1; i < TCG_EFFECT_MSG_SIZE; i++)
            TcgMessage_Copy(sTcgEffectMessages[i - 1], sTcgEffectMessages[i]);
        sTcgEffectMessageCount--;
    }

    TcgMessage_Copy(sTcgEffectMessages[sTcgEffectMessageCount], text);
    sTcgEffectMessageCount++;
}

void TcgEffect_FlushMessages(void)
{
    if (sTcgEffectMessageCount != 0)
        TCG_LOG( "[TCG-MSG] flush count=%d", sTcgEffectMessageCount);

    for (u8 i = 0; i < sTcgEffectMessageCount; i++)
        TcgUi_ShowMessage(B_WIN_MSG, sTcgEffectMessages[i]);
    sTcgEffectMessageCount = 0;
}

void TcgMessage_Show(u8 windowId, const u8 *text)
{
    TCG_LOG(
        "[TCG-MSG] show win=%d len=%d bg0=%d/%d",
        windowId, text != NULL ? StringLength(text) : 0,
        gBattle_BG0_X, gBattle_BG0_Y);
    TcgMessage_Print(windowId, text);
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
        sTcgMessageDroppedCount++;
        sTcgMessageHead = (sTcgMessageHead + 1) % TCG_MSG_QUEUE_SIZE;
        sTcgMessageCount--;
    }

    entry = &sTcgMessageQueue[sTcgMessageTail];
    entry->windowId = windowId;
    entry->owner = TCG_MSG_OWNER_SYSTEM;
    entry->autoDelay = autoDelay;
    TcgMessage_Copy(entry->text, text);
    sTcgMessageTail = (sTcgMessageTail + 1) % TCG_MSG_QUEUE_SIZE;
    sTcgMessageCount++;

    TCG_LOG(
        "[TCG-MSG] queue win=%d auto=%d count=%d task=%d susp=%d",
        windowId, autoDelay, sTcgMessageCount, sTcgMessageTaskId, sTcgUiSuspended);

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
        TCG_LOG(
            "[TCG-MSG] queue-task-failed task=%d count=%d", taskId, sTcgMessageCount);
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
    TcgMessage_Print(windowId, text);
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
            TcgMessage_LogHang("lost-owner");
            TcgMessage_Reset();
            return FALSE;
        }

        if (gMain.vblankCounter1 - sTcgMessageLastProgressFrame > TCG_MSG_HANG_FRAMES
         && gMain.vblankCounter1 - sTcgMessageLastProgressFrame <= TCG_MSG_HANG_FRAMES + 1)
        {
            TcgMessage_LogHang("slow");
        }

        if (gMain.vblankCounter1 - sTcgMessageLastProgressFrame > TCG_MSG_WATCHDOG_FRAMES)
        {
            TcgMessage_LogHang("timeout");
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
            TcgMessage_LogHang("idle-timeout");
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

        sTcgFallbackActive = FALSE;
        sTcgFallbackWindow = 0xFF;
        sTcgFallbackDeadlineFrame = 0;
        TcgUi_End();
        TcgStatus_FlushPendingIcons();
    }

    // UI suspension is only ever opened by the queue/fallback owner. If no
    // owner remains, a leaked suspend would block every player menu forever
    // while the last "drew cards" line stays on screen. Release it here.
    if (sTcgUiSuspended)
    {
        TcgMessage_LogHang("ui-leak");
        TcgUi_End();
    }
    return FALSE;
}

static void Task_TcgMessage(u8 taskId)
{
    s16 *data = gTasks[taskId].data;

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
            TCG_LOG( "[TCG-MSG] drained");
            sTcgCurrentActive = FALSE;
            sTcgMessageTaskId = TASK_NONE;
            TcgUi_End();
            TcgStatus_FlushPendingIcons();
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
        // Defensive clamp: a corrupted queue entry must not create an
        // effectively infinite delay in the rival message handshake.
        if (data[2] <= 0 || data[2] > TCG_MSG_MAX_WAIT)
            data[2] = TCG_MSG_MAX_WAIT;
        data[3] = 0;
        TCG_LOG(
            "[TCG-MSG] pop win=%d auto=%d remaining=%d",
            sTcgCurrentMessage.windowId, data[2], sTcgMessageCount);
        TcgUi_Begin(sTcgCurrentMessage.windowId);
        TcgMessage_Print(sTcgCurrentMessage.windowId, sTcgCurrentMessage.text);
        TcgMessage_TouchProgress();
        data[0] = 1;
        break;
    case 1:
        if (++data[3] == TCG_MSG_HANG_FRAMES)
        {
            TcgMessage_LogHang("print");
        }
        if (!TcgMessage_IsPrinting(sTcgCurrentMessage.windowId))
        {
            TCG_LOG(
                "[TCG-MSG] printed win=%d frames=%d",
                sTcgCurrentMessage.windowId, data[3]);
            data[1] = 0;
            TcgMessage_TouchProgress();
            data[0] = 2;
        }
        break;
    case 2:
        data[1]++;
        if (JOY_NEW(A_BUTTON) || data[1] >= data[2])
        {
            TCG_LOG(
                "[TCG-MSG] done win=%d hold=%d/%d",
                sTcgCurrentMessage.windowId, data[1], data[2]);
            sTcgMessageCooldownFrame = gMain.vblankCounter1 + 2;
            sTcgCurrentActive = FALSE;
            TcgMessage_TouchProgress();
            data[0] = 0;
        }
        break;
    }
}

// --- Shared TCG name/prefix helpers -----------------------------------------
// FireRed addresses a rival trainer's Pokémon as "Foe <name>" and a wild
// Pokémon as "Wild <name>". The player is addressed by name without a prefix.

void TcgMessage_GetSideName(u8 side, u8 *out)
{
    if (side == B_SIDE_PLAYER)
    {
        StringCopy(out, gSaveBlock2Ptr->playerName);
        return;
    }

    if (Tcg_IsWildBattle())
    {
        TcgMessage_GetSlotNameEx(B_SIDE_OPPONENT, 0, out, TRUE);
        return;
    }

    {
        const u8 *className = GetTrainerClassNameFromId(TRAINER_BATTLE_PARAM.opponentA);
        const u8 *name = GetTrainerNameFromId(TRAINER_BATTLE_PARAM.opponentA);

        if (className != NULL && className[0] != EOS)
        {
            StringCopy(out, className);
            StringCopy(out + StringLength(out), COMPOUND_STRING(" "));
        }
        StringCopy(out + StringLength(out), (name != NULL && name[0] != EOS) ? name : COMPOUND_STRING("Rival"));
    }
}

void TcgMessage_GetSlotNameEx(u8 side, u8 slot, u8 *out, bool8 capitalizePrefix)
{
    struct Pokemon *party = (side == B_SIDE_PLAYER) ? gParties[B_TRAINER_PLAYER] : gParties[B_TRAINER_OPPONENT_A];
    u8 nickname[POKEMON_NAME_LENGTH + 1];

    out[0] = EOS;
    if (slot >= PARTY_SIZE || GetMonData(&party[slot], MON_DATA_SPECIES) == SPECIES_NONE)
        return;

    GetMonData(&party[slot], MON_DATA_NICKNAME, nickname);
    StringGet_Nickname(nickname);

    if (side == B_SIDE_PLAYER)
    {
        StringCopy(out, nickname);
        return;
    }

    if (Tcg_IsWildBattle())
        StringCopy(out, capitalizePrefix ? COMPOUND_STRING("Wild ") : COMPOUND_STRING("wild "));
    else
        StringCopy(out, capitalizePrefix ? COMPOUND_STRING("Foe ") : COMPOUND_STRING("foe "));
    StringCopy(out + StringLength(out), nickname);
}

void TcgMessage_GetSlotName(u8 side, u8 slot, u8 *out)
{
    TcgMessage_GetSlotNameEx(side, slot, out, TRUE);
}

// Mid-sentence form: "foe Wartortle" / "wild Caterpie". Only the sentence-start
// form capitalizes the prefix.
void TcgMessage_GetSlotNameMid(u8 side, u8 slot, u8 *out)
{
    TcgMessage_GetSlotNameEx(side, slot, out, FALSE);
}

void TcgMessage_LowercaseSidePrefix(u8 *name)
{
    if (name == NULL)
        return;
    if (name[0] == 'F' && name[1] == 'o' && name[2] == 'e' && name[3] == ' ')
        name[0] = 'f';
    else if (name[0] == 'W' && name[1] == 'i' && name[2] == 'l' && name[3] == 'd' && name[4] == ' ')
        name[0] = 'w';
}

void TcgMessage_GetBattlerName(u8 battler, u8 *out)
{
    u8 nickname[POKEMON_NAME_LENGTH + 1];
    u8 side = GetBattlerSide(battler);
    u8 slot = gBattlerPartyIndexes[battler];
    struct Pokemon *party = (side == B_SIDE_PLAYER)
        ? gParties[B_TRAINER_PLAYER] : gParties[B_TRAINER_OPPONENT_A];

    // Single prefix owner: use the shared slot-name formatter whenever the
    // battler still maps to a real party slot. The raw fallback only covers a
    // promotion/transition where the slot is already PARTY_SIZE.
    if (slot < PARTY_SIZE
     && GetMonData(&party[slot], MON_DATA_SPECIES) != SPECIES_NONE)
    {
        TcgMessage_GetSlotNameEx(side, slot, out, TRUE);
        return;
    }

    GetMonData(GetBattlerMon(battler), MON_DATA_NICKNAME, nickname);
    StringGet_Nickname(nickname);
    StringCopy(out, nickname);
}

void TcgMessage_BuildPlayerRetreat(u8 benchSlot, u8 *comeBack, u8 *go)
{
    struct Pokemon *party = gParties[B_TRAINER_PLAYER];
    u8 oldName[POKEMON_NAME_LENGTH + 1];
    u8 newName[POKEMON_NAME_LENGTH + 1];
    u8 *ptr;

    GetMonData(&party[0], MON_DATA_NICKNAME, oldName);
    StringGet_Nickname(oldName);
    GetMonData(&party[benchSlot], MON_DATA_NICKNAME, newName);
    StringGet_Nickname(newName);

    ptr = StringCopy(comeBack, oldName);
    ptr = StringCopy(ptr, COMPOUND_STRING(", that's enough!\nCome back!"));
    *ptr = EOS;

    ptr = StringCopy(go, COMPOUND_STRING("Go! "));
    ptr = StringCopy(ptr, newName);
    *ptr++ = CHAR_EXCL_MARK;
    *ptr = EOS;
}

void TcgMessage_BuildOpponentRetreat(u8 benchSlot, u8 *withdrew, u8 *sentOut)
{
    struct Pokemon *party = gParties[B_TRAINER_OPPONENT_A];
    u8 oldName[POKEMON_NAME_LENGTH + 1];
    u8 newName[POKEMON_NAME_LENGTH + 1];
    u8 *ptr;

    // The swap has already happened when this runs: the outgoing Active is
    // now in benchSlot and the incoming Active is party[0].
    GetMonData(&party[benchSlot], MON_DATA_NICKNAME, oldName);
    StringGet_Nickname(oldName);
    GetMonData(&party[0], MON_DATA_NICKNAME, newName);
    StringGet_Nickname(newName);

    if (Tcg_IsWildBattle())
    {
        // Use the shared prefix formatter instead of rebuilding "Wild " here.
        TcgMessage_GetSlotName(B_SIDE_OPPONENT, benchSlot, withdrew);
        ptr = withdrew + StringLength(withdrew);
        ptr = StringCopy(ptr, COMPOUND_STRING("\nwas switched out!"));
        *ptr = EOS;

        TcgMessage_GetSlotName(B_SIDE_OPPONENT, 0, sentOut);
        ptr = sentOut + StringLength(sentOut);
        ptr = StringCopy(ptr, COMPOUND_STRING("\nstepped in!"));
        *ptr = EOS;
        return;
    }

    {
        u8 trainer[POKEMON_NAME_LENGTH + 24];
        TcgMessage_GetSideName(B_SIDE_OPPONENT, trainer);

        ptr = StringCopy(withdrew, trainer);
        ptr = StringCopy(ptr, COMPOUND_STRING("\nwithdrew "));
        ptr = StringCopy(ptr, oldName);
        *ptr++ = CHAR_EXCL_MARK;
        *ptr = EOS;

        ptr = StringCopy(sentOut, trainer);
        ptr = StringCopy(ptr, COMPOUND_STRING(" sent\nout "));
        ptr = StringCopy(ptr, newName);
        *ptr++ = CHAR_EXCL_MARK;
        *ptr = EOS;
    }
}

// --- Card use/result formatters ---------------------------------------------
void TcgMessage_BuildPlayerTrainerResult(u16 cardId, u8 target, const u8 *targetNick, u8 *line)
{
    const struct TcgCardInfo *info = GetTcgCardInfo(cardId);
    const u8 *cardName = info ? info->name : TCG_TEXT_THE_CARD;
    const u8 *subject = gSaveBlock2Ptr->playerName;
    u8 *ptr = line;
    u8 lowerNick[POKEMON_NAME_LENGTH + 8];

    StringCopy(lowerNick, (targetNick != NULL) ? targetNick : COMPOUND_STRING(""));
    TcgMessage_LowercaseSidePrefix(lowerNick);

    switch (cardId)
    {
    case CARD_POTION:
    case CARD_SUPER_POTION:
        ptr = StringCopy(ptr, cardName);
        ptr = StringCopy(ptr, TCG_TEXT_RESTORED);
        ptr = StringCopy(ptr, lowerNick);
        ptr = StringCopy(ptr, TCG_TEXT_HP_SUFFIX);
        break;
    case CARD_FULL_HEAL:
        ptr = StringCopy(ptr, cardName);
        ptr = StringCopy(ptr, TCG_TEXT_CURED);
        ptr = StringCopy(ptr, lowerNick);
        ptr = StringCopy(ptr, TCG_TEXT_CURED_SUFFIX);
        break;
    case CARD_POKEMON_CENTER:
        ptr = StringCopy(ptr, subject);
        ptr = StringCopy(ptr, COMPOUND_STRING(" healed\nall POKéMON!"));
        break;
    case CARD_REVIVE:
    case CARD_MAX_REVIVE:
        ptr = StringCopy(ptr, subject);
        ptr = StringCopy(ptr, COMPOUND_STRING(" placed\na POKéMON!"));
        break;
    case CARD_POKEMON_FLUTE:
        ptr = StringCopy(ptr, targetNick);
        ptr = StringCopy(ptr, COMPOUND_STRING(" was placed\non your Bench!"));
        break;
    case CARD_SWITCH:
        ptr = StringCopy(ptr, COMPOUND_STRING("Go! "));
        ptr = StringCopy(ptr, targetNick);
        *ptr++ = CHAR_EXCL_MARK;
        break;
    case CARD_GUST_OF_WIND:
        ptr = StringCopy(ptr, targetNick);
        ptr = StringCopy(ptr, TCG_TEXT_DRAGGED_OUT);
        break;
    case CARD_SCOOP_UP:
    case CARD_SUPER_SCOOP_UP:
        ptr = StringCopy(ptr, targetNick);
        ptr = StringCopy(ptr, TCG_TEXT_RETURNED_TO_HAND);
        break;
    case CARD_MR_FUJI:
        ptr = StringCopy(ptr, targetNick);
        ptr = StringCopy(ptr, TCG_TEXT_SHUFFLED_INTO_DECK);
        break;
    case CARD_DEVOLUTION_SPRAY:
        ptr = StringCopy(ptr, targetNick);
        ptr = StringCopy(ptr, TCG_TEXT_DEVOLVED);
        break;
    case CARD_POKEMON_BREEDER:
        ptr = StringCopy(ptr, targetNick);
        ptr = StringCopy(ptr, TCG_TEXT_EVOLVED);
        break;
    case CARD_ENERGY_REMOVAL:
    case CARD_SUPER_ENERGY_REMOVAL:
        ptr = StringCopy(ptr, targetNick);
        ptr = StringCopy(ptr, TCG_TEXT_ENERGY_REMOVED);
        ptr = StringCopy(ptr, TCG_TEXT_EXCLAMATION);
        break;
    case CARD_PLUSPOWER:
        ptr = StringCopy(ptr, targetNick);
        ptr = StringCopy(ptr, TCG_TEXT_ATTACK_ROSE);
        break;
    case CARD_DEFENDER:
        ptr = StringCopy(ptr, targetNick);
        ptr = StringCopy(ptr, TCG_TEXT_DEFENSE_ROSE);
        break;
    case CARD_SLEEP:
    {
        u8 foeNick[POKEMON_NAME_LENGTH + 8];
        TcgMessage_GetSlotName(B_SIDE_OPPONENT, 0, foeNick);
        ptr = StringCopy(ptr, foeNick);
        ptr = StringCopy(ptr, TCG_TEXT_ASLEEP);
        break;
    }
    case CARD_IMAKUNI:
        ptr = StringCopy(ptr, targetNick);
        ptr = StringCopy(ptr, TCG_TEXT_CONFUSED);
        break;
    case CARD_GOOP_GAS_ATTACK:
        ptr = StringCopy(ptr, TCG_TEXT_POWERS_BLOCKED);
        break;
    case CARD_BILL:
    case CARD_PROFESSOR_OAK:
    case CARD_BILLS_TELEPORTER:
    case CARD_CHALLENGE:
        ptr = StringCopy(ptr, gSaveBlock2Ptr->playerName);
        ptr = StringCopy(ptr, TCG_TEXT_DREW_CARDS);
        break;
    case CARD_HERE_COMES_TEAM_ROCKET:
        ptr = StringCopy(ptr, gSaveBlock2Ptr->playerName);
        ptr = StringCopy(ptr, COMPOUND_STRING(" drew 2 cards!"));
        break;
    case CARD_COMPUTER_ERROR:
        ptr = StringCopy(ptr, TCG_TEXT_COMPUTER_ERROR_RESULT);
        break;
    case CARD_IMPOSTER_PROF_OAK:
        TcgMessage_GetSideName(B_SIDE_OPPONENT, ptr);
        ptr += StringLength(ptr);
        ptr = StringCopy(ptr, COMPOUND_STRING(" shuffled\nits hand; drew 5!"));
        break;
    case CARD_IMPOSTER_OAK_REVENGE:
        TcgMessage_GetSideName(B_SIDE_OPPONENT, ptr);
        ptr += StringLength(ptr);
        ptr = StringCopy(ptr, COMPOUND_STRING(" shuffled\nits hand; drew 4!"));
        break;
    case CARD_LASS:
        ptr = StringCopy(ptr, TCG_TEXT_LASS_RESULT);
        break;
    case CARD_ROCKET_SNEAK_ATTACK:
        ptr = StringCopy(ptr, subject);
        ptr = StringCopy(ptr, COMPOUND_STRING(" shuffled a\nTrainer card away!"));
        break;
    case CARD_THE_ROCKETS_TRAP:
        ptr = StringCopy(ptr, subject);
        ptr = StringCopy(ptr, COMPOUND_STRING(" shuffled up to\n3 cards away!"));
        break;
    case CARD_GAMBLER:
        ptr = StringCopy(ptr, gSaveBlock2Ptr->playerName);
        ptr = StringCopy(ptr, TCG_TEXT_SHUFFLED_HAND);
        break;
    case CARD_POKEDEX:
        ptr = StringCopy(ptr, subject);
        ptr = StringCopy(ptr, COMPOUND_STRING(" reordered the\ntop 5 cards!"));
        break;
    case CARD_RECYCLE:
        ptr = StringCopy(ptr, subject);
        ptr = StringCopy(ptr, COMPOUND_STRING(" put a card\non the deck!"));
        break;
    case CARD_POKEMON_RETRANSFER:
        ptr = StringCopy(ptr, subject);
        ptr = StringCopy(ptr, COMPOUND_STRING(" put an\nEvolution on deck!"));
        break;
    case CARD_ITEM_FINDER:
        ptr = StringCopy(ptr, gSaveBlock2Ptr->playerName);
        ptr = StringCopy(ptr, TCG_TEXT_RECOVERED_CARD);
        break;
    case CARD_POKE_RECEIVER:
        ptr = StringCopy(ptr, gSaveBlock2Ptr->playerName);
        ptr = StringCopy(ptr, TCG_TEXT_GOT_BASIC);
        break;
    case CARD_MASTER_BALL:
        ptr = StringCopy(ptr, subject);
        ptr = StringCopy(ptr, COMPOUND_STRING(" took\na POKéMON!"));
        break;
    case CARD_BILLS_PC:
        ptr = StringCopy(ptr, subject);
        ptr = StringCopy(ptr, COMPOUND_STRING(" moved a card\ninto the deck!"));
        break;
    case CARD_MOON_STONE:
        ptr = StringCopy(ptr, subject);
        ptr = StringCopy(ptr, COMPOUND_STRING(" drew an\nEvolution card!"));
        break;
    case CARD_THE_BOSSS_WAY:
        ptr = StringCopy(ptr, subject);
        ptr = StringCopy(ptr, COMPOUND_STRING(" searched\nfor an Evolution!"));
        break;
    case CARD_COMPUTER_SEARCH:
        ptr = StringCopy(ptr, subject);
        ptr = StringCopy(ptr, COMPOUND_STRING(" searched\nfor a card!"));
        break;
    case CARD_FOSSIL_EXCAVATION:
        ptr = StringCopy(ptr, subject);
        ptr = StringCopy(ptr, COMPOUND_STRING(" recovered\na Fossil!"));
        break;
    case CARD_NIGHTLY_GARBAGE_RUN:
        ptr = StringCopy(ptr, subject);
        ptr = StringCopy(ptr, COMPOUND_STRING(" recovered\na POKéMON!"));
        break;
    case CARD_POKEMON_TRADER:
        ptr = StringCopy(ptr, subject);
        ptr = StringCopy(ptr, COMPOUND_STRING(" traded\na card!"));
        break;
    case CARD_MAINTENANCE:
        ptr = StringCopy(ptr, subject);
        ptr = StringCopy(ptr, COMPOUND_STRING(" shuffled\n2 cards!"));
        break;
    default:
        ptr = StringCopy(ptr, cardName);
        ptr = StringCopy(ptr, TCG_TEXT_EFFECT_RESOLVED);
        break;
    }
    *ptr = EOS;
}


void TcgMessage_BuildOpponentTrainerResult(u16 cardId, u8 *line)
{
    const struct TcgCardInfo *info = GetTcgCardInfo(cardId);
    const u8 *cardName = info ? info->name : TCG_TEXT_THE_CARD;
    u8 sideName[POKEMON_NAME_LENGTH + 24];
    u8 ownName[POKEMON_NAME_LENGTH + 8];
    u8 ownNameMid[POKEMON_NAME_LENGTH + 8];
    u8 targetName[POKEMON_NAME_LENGTH + 8];
    u8 rawName[POKEMON_NAME_LENGTH + 1];
    u8 *ptr = line;

    TcgMessage_GetSideName(B_SIDE_OPPONENT, sideName);
    TcgMessage_GetSlotName(B_SIDE_OPPONENT, 0, ownName);
    StringCopy(ownNameMid, ownName);
    TcgMessage_LowercaseSidePrefix(ownNameMid);
    TcgMessage_GetSlotName(B_SIDE_PLAYER, 0, targetName);

    GetMonData(&gParties[B_TRAINER_OPPONENT_A][0], MON_DATA_NICKNAME, rawName);
    StringGet_Nickname(rawName);

    switch (cardId)
    {
    case CARD_BILL:
    case CARD_PROFESSOR_OAK:
    case CARD_BILLS_TELEPORTER:
    case CARD_CHALLENGE:
        ptr = StringCopy(ptr, sideName);
        ptr = StringCopy(ptr, COMPOUND_STRING(" drew\ncards!"));
        break;
    case CARD_HERE_COMES_TEAM_ROCKET:
        ptr = StringCopy(ptr, sideName);
        ptr = StringCopy(ptr, COMPOUND_STRING(" drew 2 cards!"));
        break;
    case CARD_COMPUTER_ERROR:
        ptr = StringCopy(ptr, TCG_TEXT_COMPUTER_ERROR_RESULT);
        break;
    case CARD_IMPOSTER_PROF_OAK:
        ptr = StringCopy(ptr, sideName);
        ptr = StringCopy(ptr, COMPOUND_STRING(" shuffled\nyour hand; draw 5!"));
        break;
    case CARD_IMPOSTER_OAK_REVENGE:
        ptr = StringCopy(ptr, sideName);
        ptr = StringCopy(ptr, COMPOUND_STRING(" shuffled\nyour hand; draw 4!"));
        break;
    case CARD_LASS:
        ptr = StringCopy(ptr, TCG_TEXT_LASS_RESULT);
        break;
    case CARD_ROCKET_SNEAK_ATTACK:
        ptr = StringCopy(ptr, sideName);
        ptr = StringCopy(ptr, COMPOUND_STRING(" shuffled\nyour Trainer card away!"));
        break;
    case CARD_THE_ROCKETS_TRAP:
        ptr = StringCopy(ptr, sideName);
        ptr = StringCopy(ptr, COMPOUND_STRING(" shuffled\n3 of your cards away!"));
        break;
    case CARD_GAMBLER:
        ptr = StringCopy(ptr, sideName);
        ptr = StringCopy(ptr, COMPOUND_STRING(" shuffled its\nhand away!"));
        break;
    case CARD_POKEDEX:
        ptr = StringCopy(ptr, sideName);
        ptr = StringCopy(ptr, COMPOUND_STRING(" reordered the\ntop 5 cards!"));
        break;
    case CARD_RECYCLE:
        ptr = StringCopy(ptr, sideName);
        ptr = StringCopy(ptr, COMPOUND_STRING(" put a card\non its deck!"));
        break;
    case CARD_POKEMON_RETRANSFER:
        ptr = StringCopy(ptr, sideName);
        ptr = StringCopy(ptr, COMPOUND_STRING(" put an\nEvolution on deck!"));
        break;
    case CARD_ITEM_FINDER:
        ptr = StringCopy(ptr, sideName);
        ptr = StringCopy(ptr, COMPOUND_STRING(" recovered\na card!"));
        break;
    case CARD_POKE_RECEIVER:
        ptr = StringCopy(ptr, sideName);
        ptr = StringCopy(ptr, COMPOUND_STRING(" got a\nBasic POKéMON!"));
        break;
    case CARD_MASTER_BALL:
        ptr = StringCopy(ptr, sideName);
        ptr = StringCopy(ptr, COMPOUND_STRING(" took\na POKéMON!"));
        break;
    case CARD_BILLS_PC:
        ptr = StringCopy(ptr, sideName);
        ptr = StringCopy(ptr, COMPOUND_STRING(" moved a card\ninto the deck!"));
        break;
    case CARD_MOON_STONE:
        ptr = StringCopy(ptr, sideName);
        ptr = StringCopy(ptr, COMPOUND_STRING(" drew an\nEvolution card!"));
        break;
    case CARD_THE_BOSSS_WAY:
        ptr = StringCopy(ptr, sideName);
        ptr = StringCopy(ptr, COMPOUND_STRING(" searched for\nan Evolution!"));
        break;
    case CARD_COMPUTER_SEARCH:
        ptr = StringCopy(ptr, sideName);
        ptr = StringCopy(ptr, COMPOUND_STRING(" searched for\na card!"));
        break;
    case CARD_FOSSIL_EXCAVATION:
        ptr = StringCopy(ptr, sideName);
        ptr = StringCopy(ptr, COMPOUND_STRING(" recovered\na Fossil!"));
        break;
    case CARD_NIGHTLY_GARBAGE_RUN:
        ptr = StringCopy(ptr, sideName);
        ptr = StringCopy(ptr, COMPOUND_STRING(" recovered\na POKéMON!"));
        break;
    case CARD_POTION:
    case CARD_SUPER_POTION:
        ptr = StringCopy(ptr, cardName);
        ptr = StringCopy(ptr, COMPOUND_STRING(" restored\n"));
        ptr = StringCopy(ptr, ownNameMid);
        ptr = StringCopy(ptr, COMPOUND_STRING("'s HP!"));
        break;
    case CARD_FULL_HEAL:
        ptr = StringCopy(ptr, cardName);
        ptr = StringCopy(ptr, COMPOUND_STRING(" cured\n"));
        ptr = StringCopy(ptr, ownNameMid);
        *ptr++ = CHAR_EXCL_MARK;
        break;
    case CARD_POKEMON_CENTER:
        ptr = StringCopy(ptr, sideName);
        ptr = StringCopy(ptr, COMPOUND_STRING(" healed\nall its POKéMON!"));
        break;
    case CARD_REVIVE:
    case CARD_MAX_REVIVE:
        ptr = StringCopy(ptr, sideName);
        ptr = StringCopy(ptr, COMPOUND_STRING(" placed\na Basic POKéMON!"));
        break;
    case CARD_SWITCH:
        ptr = StringCopy(ptr, sideName);
        ptr = StringCopy(ptr, COMPOUND_STRING(" sent\nout "));
        ptr = StringCopy(ptr, rawName);
        *ptr++ = CHAR_EXCL_MARK;
        break;
    case CARD_GUST_OF_WIND:
        ptr = StringCopy(ptr, sideName);
        ptr = StringCopy(ptr, COMPOUND_STRING(" dragged out\na POKéMON!"));
        break;
    case CARD_SCOOP_UP:
    case CARD_SUPER_SCOOP_UP:
        ptr = StringCopy(ptr, ownName);
        ptr = StringCopy(ptr, COMPOUND_STRING(" returned\nto hand!"));
        break;
    case CARD_MR_FUJI:
        ptr = StringCopy(ptr, ownName);
        ptr = StringCopy(ptr, COMPOUND_STRING(" was shuffled\ninto the deck!"));
        break;
    case CARD_DEVOLUTION_SPRAY:
        ptr = StringCopy(ptr, ownName);
        ptr = StringCopy(ptr, COMPOUND_STRING(" devolved!"));
        break;
    case CARD_POKEMON_BREEDER:
        ptr = StringCopy(ptr, ownName);
        ptr = StringCopy(ptr, COMPOUND_STRING(" evolved!"));
        break;
    case CARD_ENERGY_REMOVAL:
    case CARD_SUPER_ENERGY_REMOVAL:
        ptr = StringCopy(ptr, sideName);
        ptr = StringCopy(ptr, COMPOUND_STRING(" removed\nan Energy card!"));
        break;
    case CARD_PLUSPOWER:
        ptr = StringCopy(ptr, ownName);
        ptr = StringCopy(ptr, COMPOUND_STRING("'s Attack\nrose!"));
        break;
    case CARD_DEFENDER:
        ptr = StringCopy(ptr, ownName);
        ptr = StringCopy(ptr, COMPOUND_STRING("'s Defense\nrose!"));
        break;
    case CARD_SLEEP:
        ptr = StringCopy(ptr, targetName);
        ptr = StringCopy(ptr, COMPOUND_STRING(" fell asleep!"));
        break;
    case CARD_IMAKUNI:
        ptr = StringCopy(ptr, targetName);
        ptr = StringCopy(ptr, COMPOUND_STRING(" became\nconfused!"));
        break;
    case CARD_GOOP_GAS_ATTACK:
        ptr = StringCopy(ptr, TCG_TEXT_POWERS_BLOCKED);
        break;
    case CARD_DIGGER:
        ptr = StringCopy(ptr, COMPOUND_STRING("Digger dealt\n10 damage!"));
        break;
    case CARD_POKEMON_FLUTE:
        ptr = StringCopy(ptr, sideName);
        ptr = StringCopy(ptr, COMPOUND_STRING(" placed\na POKéMON!"));
        break;
    case CARD_POKEMON_TRADER:
        ptr = StringCopy(ptr, sideName);
        ptr = StringCopy(ptr, COMPOUND_STRING(" traded a card\nwith the deck!"));
        break;
    case CARD_MAINTENANCE:
        ptr = StringCopy(ptr, sideName);
        ptr = StringCopy(ptr, COMPOUND_STRING(" shuffled 2 cards\ninto the deck!"));
        break;
    default:
        ptr = StringCopy(ptr, cardName);
        ptr = StringCopy(ptr, COMPOUND_STRING("'s effect\nresolved!"));
        break;
    }
    *ptr = EOS;
}

void TcgMessage_BuildOpponentPlay(u16 cardId, u8 *line)
{
    const struct TcgCardInfo *info = GetTcgCardInfo(cardId);
    u8 sideName[POKEMON_NAME_LENGTH + 24];
    u8 *ptr = line;

    TcgMessage_GetSideName(B_SIDE_OPPONENT, sideName);
    ptr = StringCopy(ptr, sideName);
    ptr = StringCopy(ptr, COMPOUND_STRING("\nused "));
    ptr = StringCopy(ptr, (info != NULL && info->name != NULL) ? info->name : TCG_TEXT_A_CARD);
    *ptr++ = CHAR_EXCL_MARK;
    *ptr = EOS;
}

void TcgMessage_BuildOpponentSentOut(u8 *line)
{
    u8 sideName[POKEMON_NAME_LENGTH + 24];
    u8 nick[POKEMON_NAME_LENGTH + 1];
    u8 *ptr = line;

    TcgMessage_GetSideName(B_SIDE_OPPONENT, sideName);
    // H3.88: after "<Trainer> sent out" the Pokemon name is bare. The Trainer
    // already identifies the side, so the sent-out line must not add a prefix.
    GetMonData(&gParties[B_TRAINER_OPPONENT_A][0], MON_DATA_NICKNAME, nick);
    StringGet_Nickname(nick);
    ptr = StringCopy(ptr, sideName);
    ptr = StringCopy(ptr, COMPOUND_STRING(" sent out\n"));
    ptr = StringCopy(ptr, nick);
    *ptr++ = CHAR_EXCL_MARK;
    *ptr = EOS;
}

void TcgMessage_BuildOpponentPlace(u16 cardId, u8 *line)
{
    const struct TcgCardInfo *info = GetTcgCardInfo(cardId);
    u8 sideName[POKEMON_NAME_LENGTH + 24];
    u8 *ptr = line;

    TcgMessage_GetSideName(B_SIDE_OPPONENT, sideName);
    ptr = StringCopy(ptr, sideName);
    ptr = StringCopy(ptr, COMPOUND_STRING(" placed\n"));
    ptr = StringCopy(ptr, (info != NULL && info->name != NULL) ? info->name : TCG_TEXT_A_CARD);
    ptr = StringCopy(ptr, COMPOUND_STRING(" on the bench!"));
    *ptr = EOS;
}



void TcgMessage_BuildOpponentEvolve(u8 slot, u8 *line)
{
    u8 name[POKEMON_NAME_LENGTH + 8];
    u8 *ptr;

    TcgMessage_GetSlotName(B_SIDE_OPPONENT, slot, name);
    ptr = StringCopy(line, name);
    if (slot == 0)
        ptr = StringCopy(ptr, COMPOUND_STRING("\nevolved!"));
    else
        ptr = StringCopy(ptr, COMPOUND_STRING(" on\nthe Bench evolved!"));
    *ptr = EOS;
}

void TcgMessage_BuildPlayerPlay(u16 cardId, u8 *line)
{
    const struct TcgCardInfo *info = GetTcgCardInfo(cardId);
    u8 *ptr = StringCopy(line, gSaveBlock2Ptr->playerName);

    ptr = StringCopy(ptr, COMPOUND_STRING(" used\n"));
    ptr = StringCopy(ptr, (info != NULL && info->name != NULL) ? info->name : TCG_TEXT_A_CARD);
    *ptr++ = CHAR_EXCL_MARK;
    *ptr = EOS;
}

void TcgMessage_BuildPlayerPlace(u16 cardId, u8 slot, u8 *line)
{
    const struct TcgCardInfo *info = GetTcgCardInfo(cardId);
    u8 *ptr = StringCopy(line, gSaveBlock2Ptr->playerName);

    (void)slot;
    ptr = StringCopy(ptr, COMPOUND_STRING(" placed\n"));
    ptr = StringCopy(ptr, (info != NULL && info->name != NULL) ? info->name : TCG_TEXT_A_CARD);
    ptr = StringCopy(ptr, COMPOUND_STRING(" on the bench!"));
    *ptr = EOS;
}
