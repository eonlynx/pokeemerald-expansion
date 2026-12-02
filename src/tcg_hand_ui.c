#include "global.h"
#include "tcg.h"
#include "tcg_hand.h"
#include "tcg_field.h"
#include "tcg_hand_ui.h"
#include "tcg_card_icons.h"
#include "battle.h"
#include "bg.h"
#include "battle_controllers.h"
#include "gpu_regs.h"
#include "main.h"
#include "menu.h"
#include "menu_helpers.h"
#include "palette.h"
#include "pokemon.h"
#include "pokemon_summary_screen.h"
#include "scanline_effect.h"
#include "sound.h"
#include "sprite.h"
#include "string_util.h"
#include "task.h"
#include "text.h"
#include "text_window.h"
#include "window.h"

#include "constants/characters.h"
#include "constants/battle.h"
#include "constants/rgb.h"
#include "constants/songs.h"
#include "constants/species.h"

enum
{
    TCGHAND_WIN_LIST,
    TCGHAND_WIN_ACTION,
    TCGHAND_WIN_MSG,
};

enum
{
    TCGHAND_STATE_LIST,
    TCGHAND_STATE_ACTION,
    TCGHAND_STATE_CLOSING,
};

enum
{
    TCGHAND_ACT_PLAY_ACTIVE,
    TCGHAND_ACT_PLAY_BENCH,
    TCGHAND_ACT_EVOLVE,
    TCGHAND_ACT_USE,
    TCGHAND_ACT_SUMMARY,
    TCGHAND_ACT_CANCEL,
};

struct TcgHandUiState
{
    enum TcgHandUiMode mode;
    u8 cursor;
    u8 state;
    u8 actionCursor;
    u8 actionCount;
    u8 actions[6];
    u8 taskId;
    u8 iconSpriteIds[TCG_HAND_VISIBLE];
    u8 iconScroll;
    u8 iconCount;
    bool8 opened;
    bool8 fadeIn;
};

static EWRAM_DATA struct TcgHandUiState sHandUi;
static EWRAM_DATA struct Pokemon sSummaryMon;

static const struct BgTemplate sTcgHandBgTemplates[] =
{
    {
        .bg = 0,
        .charBaseIndex = 0,
        .mapBaseIndex = 31,
        .screenSize = 0,
        .paletteMode = 0,
        .priority = 1,
        .baseTile = 0,
    },
};

static const struct WindowTemplate sTcgHandWindowTemplates[] =
{
    [TCGHAND_WIN_LIST] =
    {
        .bg = 0,
        .tilemapLeft = 0,
        .tilemapTop = 0,
        .width = 30,
        .height = 17,
        .paletteNum = 13,
        .baseBlock = 0x001,
    },
    [TCGHAND_WIN_ACTION] =
    {
        .bg = 0,
        .tilemapLeft = 14,
        .tilemapTop = 5,
        .width = 16,
        .height = 9,
        .paletteNum = 13,
        .baseBlock = 0x1AA,
    },
    [TCGHAND_WIN_MSG] =
    {
        .bg = 0,
        .tilemapLeft = 0,
        .tilemapTop = 17,
        .width = 30,
        .height = 3,
        .paletteNum = 13,
        .baseBlock = 0x23A,
    },
    DUMMY_WIN_TEMPLATE,
};

static const u8 sTcgHandTextColors[][3] =
{
    {TEXT_COLOR_TRANSPARENT, TEXT_COLOR_LIGHT_GRAY, TEXT_COLOR_DARK_GRAY},
    {TEXT_COLOR_TRANSPARENT, TEXT_COLOR_WHITE, TEXT_COLOR_GREEN},
};

static const u8 *const sActionNames[] =
{
    [TCGHAND_ACT_PLAY_ACTIVE] = COMPOUND_STRING("PLAY ACTIVE"),
    [TCGHAND_ACT_PLAY_BENCH] = COMPOUND_STRING("PLAY BENCH"),
    [TCGHAND_ACT_EVOLVE] = COMPOUND_STRING("EVOLVE"),
    [TCGHAND_ACT_USE] = COMPOUND_STRING("USE"),
    [TCGHAND_ACT_SUMMARY] = COMPOUND_STRING("SUMMARY"),
    [TCGHAND_ACT_CANCEL] = COMPOUND_STRING("CANCEL"),
};

static void Task_TcgHandUi(u8 taskId);
static void Task_TcgHandUiClose(u8 taskId);
static void CB2_TcgHandUi(void);
static void VBlankCB_TcgHandUi(void);
static void TcgHandUi_OpenInternal(enum TcgHandUiMode mode, bool8 reset);
static void TcgHandUi_OpenSummary(void);
static void TcgHandUi_ReopenAfterSummary(void);
static void TcgHandUi_Close(void);
static void TcgHandUi_FreeGraphics(void);
static void TcgHandUi_DrawList(void);
static void TcgHandUi_DrawActions(void);
static void TcgHandUi_SetMessage(const u8 *text);
static void TcgHandUi_BuildActions(void);
static void TcgHandUi_ExecuteAction(void);
static void TcgHandUi_ClampCursor(void);
static void TcgHandUi_DestroyIcons(void);
static void TcgHandUi_CreateIcons(void);
static void TcgHandUi_AddAction(u8 action);
static void TcgHandUi_InitGraphics(void);

static void TcgHandUi_FormatCardNumber(u16 cardId, u8 *buf)
{
    const struct TcgCardInfo *info = GetTcgCardInfo(cardId);
    u8 *ptr;

    buf[0] = EOS;
    if (info == NULL)
        return;

    ptr = StringCopy(buf, COMPOUND_STRING("{NO}"));
    *ptr++ = info->setCode;
    ptr = ConvertIntToDecimalStringN(ptr, info->setNumber, STR_CONV_MODE_LEADING_ZEROS, 2);
    *ptr = EOS;
}

static void TcgHandUi_FormatSubtitle(u16 cardId, u8 *buf)
{
    const struct TcgCardInfo *info = GetTcgCardInfo(cardId);
    u8 number[12];
    u8 *ptr;

    TcgHandUi_FormatCardNumber(cardId, number);
    ptr = StringCopy(buf, number);
    *ptr++ = CHAR_SPACE;

    if (info == NULL)
    {
        *ptr = EOS;
        return;
    }

    if (info->cardType == CARD_TYPE_TRAINER_ITEM || info->cardType == CARD_TYPE_TRAINER_SUPPORTER)
    {
        StringCopy(ptr, (info->cardType == CARD_TYPE_TRAINER_ITEM)
            ? COMPOUND_STRING("ITEM")
            : COMPOUND_STRING("SUPPORTER"));
        return;
    }

    ptr = StringCopy(ptr, COMPOUND_STRING("HP"));
    *ptr++ = CHAR_SPACE;
    ptr = ConvertIntToDecimalStringN(ptr, info->maxHp, STR_CONV_MODE_LEFT_ALIGN, 3);
    *ptr = EOS;
}

static void TcgHandUi_DestroyIcons(void)
{
    u8 i;

    for (i = 0; i < TCG_HAND_VISIBLE; i++)
    {
        if (sHandUi.iconSpriteIds[i] < MAX_SPRITES)
            TcgCardIcon_DestroySprite(sHandUi.iconSpriteIds[i]);
        sHandUi.iconSpriteIds[i] = MAX_SPRITES;
    }
}

static void TcgHandUi_CreateIcons(void)
{
    u8 i;

    for (i = 0; i < TCG_HAND_VISIBLE; i++)
    {
        u8 index = gTcgHand.scroll + i;
        s16 x, y;
        u16 cardId;

        if (index >= gTcgHand.count)
            break;

        cardId = TcgHand_GetCard(index);
        x = 10 + (i & 1) * 112;
        y = 10 + (i / 2) * 40;
        sHandUi.iconSpriteIds[i] = TcgCardIcon_CreateSprite(cardId, x, y, 2);
    }

    sHandUi.iconScroll = gTcgHand.scroll;
    sHandUi.iconCount = gTcgHand.count;
}

static void TcgHandUi_DrawList(void)
{
    u8 i;

    if (sHandUi.iconScroll != gTcgHand.scroll || sHandUi.iconCount != gTcgHand.count)
    {
        TcgHandUi_DestroyIcons();
        TcgHandUi_CreateIcons();
    }

    FillWindowPixelRect(TCGHAND_WIN_LIST, PIXEL_FILL(0), 8, 8, 224, 122);

    for (i = 0; i < TCG_HAND_VISIBLE; i++)
    {
        u8 index = gTcgHand.scroll + i;
        u16 cardId;
        const struct TcgCardInfo *info;
        u8 name[16];
        u8 subtitle[24];
        u8 color;
        u8 x, y;

        if (index >= gTcgHand.count)
            break;

        cardId = TcgHand_GetCard(index);
        info = GetTcgCardInfo(cardId);
        if (info == NULL)
            continue;

        color = (index == sHandUi.cursor) ? 1 : 0;
        x = 8 + (i & 1) * 112;
        y = 8 + (i / 2) * 40;

        StringCopyN(name, info->name, 11);
        name[11] = EOS;
        TcgHandUi_FormatSubtitle(cardId, subtitle);

        AddTextPrinterParameterized3(TCGHAND_WIN_LIST, FONT_SMALL_NARROW,
                                     x + 38, y + 6, sTcgHandTextColors[color],
                                     TEXT_SKIP_DRAW, name);
        AddTextPrinterParameterized3(TCGHAND_WIN_LIST, FONT_SMALL_NARROW,
                                     x + 38, y + 20, sTcgHandTextColors[color],
                                     TEXT_SKIP_DRAW, subtitle);
    }

    CopyWindowToVram(TCGHAND_WIN_LIST, COPYWIN_FULL);
}

static void TcgHandUi_DrawActions(void)
{
    u8 i;

    FillWindowPixelRect(TCGHAND_WIN_ACTION, PIXEL_FILL(2), 8, 8, 112, 64);
    for (i = 0; i < sHandUi.actionCount; i++)
    {
        u8 color = (i == sHandUi.actionCursor) ? 1 : 0;
        AddTextPrinterParameterized3(TCGHAND_WIN_ACTION, FONT_SMALL_NARROW,
                                     10, 10 + i * 14, sTcgHandTextColors[color],
                                     TEXT_SKIP_DRAW, sActionNames[sHandUi.actions[i]]);
    }
    CopyWindowToVram(TCGHAND_WIN_ACTION, COPYWIN_FULL);
}

static void TcgHandUi_SetMessage(const u8 *text)
{
    FillWindowPixelRect(TCGHAND_WIN_MSG, PIXEL_FILL(2), 8, 8, 224, 8);
    AddTextPrinterParameterized3(TCGHAND_WIN_MSG, FONT_SMALL_NARROW,
                                 6, 9, sTcgHandTextColors[0], TEXT_SKIP_DRAW, text);
    CopyWindowToVram(TCGHAND_WIN_MSG, COPYWIN_FULL);
}

static void TcgHandUi_AddAction(u8 action)
{
    if (sHandUi.actionCount >= ARRAY_COUNT(sHandUi.actions))
        return;
    sHandUi.actions[sHandUi.actionCount++] = action;
}

static void TcgHandUi_BuildActions(void)
{
    u16 cardId = TcgHand_GetCard(sHandUi.cursor);
    const struct TcgCardInfo *info = GetTcgCardInfo(cardId);

    sHandUi.actionCount = 0;
    sHandUi.actionCursor = 0;

    if (info == NULL)
    {
        TcgHandUi_AddAction(TCGHAND_ACT_CANCEL);
        return;
    }

    if (info->cardType == CARD_TYPE_TRAINER_ITEM || info->cardType == CARD_TYPE_TRAINER_SUPPORTER)
    {
        // Trainer cards cannot be used before the opening Active is placed.
        if (sHandUi.mode != TCG_HAND_CHOOSE_ACTIVE || gTcgBattleState.activeMonPlaced)
            TcgHandUi_AddAction(TCGHAND_ACT_USE);
    }
    else if (!gTcgBattleState.activeMonPlaced)
    {
        if (info->cardType == CARD_TYPE_POKEMON_BASIC
         && TcgField_CanPlayBasic(B_SIDE_PLAYER, 0))
            TcgHandUi_AddAction(TCGHAND_ACT_PLAY_ACTIVE);
    }
    else if (info->cardType == CARD_TYPE_POKEMON_BASIC)
    {
        if (TcgField_FindBenchSlot(B_SIDE_PLAYER) != 0xFF)
            TcgHandUi_AddAction(TCGHAND_ACT_PLAY_BENCH);
    }
    else if (info->cardType == CARD_TYPE_POKEMON_STAGE1 || info->cardType == CARD_TYPE_POKEMON_STAGE2)
    {
        if (TcgField_FindEvolveSlot(B_SIDE_PLAYER, info) != 0xFF)
            TcgHandUi_AddAction(TCGHAND_ACT_EVOLVE);
    }

    TcgHandUi_AddAction(TCGHAND_ACT_SUMMARY);
    TcgHandUi_AddAction(TCGHAND_ACT_CANCEL);
}

static void TcgHandUi_ClampCursor(void)
{
    if (gTcgHand.count == 0)
    {
        sHandUi.cursor = 0;
        gTcgHand.scroll = 0;
        return;
    }

    if (sHandUi.cursor >= gTcgHand.count)
        sHandUi.cursor = gTcgHand.count - 1;

    if (sHandUi.cursor < gTcgHand.scroll)
        gTcgHand.scroll = sHandUi.cursor;
    else if (sHandUi.cursor >= gTcgHand.scroll + TCG_HAND_VISIBLE)
        gTcgHand.scroll = sHandUi.cursor - TCG_HAND_VISIBLE + 1;

    TcgHand_ClampScroll();
}

static void TcgHandUi_OpenSummary(void)
{
    u16 cardId = TcgHand_GetCard(sHandUi.cursor);
    const struct TcgCardInfo *info = GetTcgCardInfo(cardId);

    if (info == NULL)
        return;

    if (sHandUi.taskId < NUM_TASKS && gTasks[sHandUi.taskId].isActive
     && gTasks[sHandUi.taskId].func == Task_TcgHandUi)
        DestroyTask(sHandUi.taskId);
    sHandUi.taskId = TASK_NONE;

    TcgHandUi_FreeGraphics();
    sHandUi.iconScroll = 0xFF;
    sHandUi.iconCount = 0xFF;

    CreateTempMonFromCardId(&sSummaryMon, cardId);
    ShowPokemonSummaryScreen(SUMMARY_MODE_NORMAL, &sSummaryMon, 0, 0,
                             TcgHandUi_ReopenAfterSummary);
}

static void TcgHandUi_ExecuteAction(void)
{
    u16 cardId = TcgHand_GetCard(sHandUi.cursor);
    u8 action = sHandUi.actions[sHandUi.actionCursor];
    u8 slot;

    switch (action)
    {
    case TCGHAND_ACT_PLAY_ACTIVE:
        if (TcgField_PlayBasic(B_SIDE_PLAYER, cardId, 0))
        {
            TcgHand_RemoveAt(sHandUi.cursor);
            TcgHandUi_ClampCursor();
            TcgHandUi_Close();
        }
        break;
    case TCGHAND_ACT_PLAY_BENCH:
        slot = TcgField_FindBenchSlot(B_SIDE_PLAYER);
        if (slot != 0xFF && TcgField_PlayBasic(B_SIDE_PLAYER, cardId, slot))
        {
            TcgHand_RemoveAt(sHandUi.cursor);
            TcgHandUi_ClampCursor();
            TcgHandUi_Close();
        }
        break;
    case TCGHAND_ACT_EVOLVE:
    {
        const struct TcgCardInfo *info = GetTcgCardInfo(cardId);
        slot = TcgField_FindEvolveSlot(B_SIDE_PLAYER, info);
        if (slot != 0xFF && TcgField_Evolve(B_SIDE_PLAYER, slot, cardId))
        {
            TcgHand_RemoveAt(sHandUi.cursor);
            TcgHandUi_ClampCursor();
            TcgHandUi_Close();
        }
        break;
    }
    case TCGHAND_ACT_USE:
        gTcgBattleState.pendingTrainerCard = cardId;
        gTcgBattleState.pendingTrainerTarget = 0;
        TcgHand_RemoveAt(sHandUi.cursor);
        TcgHandUi_ClampCursor();
        TcgHandUi_Close();
        break;
    case TCGHAND_ACT_SUMMARY:
        TcgHandUi_OpenSummary();
        break;
    case TCGHAND_ACT_CANCEL:
        sHandUi.state = TCGHAND_STATE_LIST;
        TcgHandUi_DrawList();
        TcgHandUi_SetMessage(COMPOUND_STRING("A: SELECT  B: BACK"));
        break;
    }
}

static void TcgHandUi_Close(void)
{
    if (sHandUi.state == TCGHAND_STATE_CLOSING)
        return;

    sHandUi.state = TCGHAND_STATE_CLOSING;
    BeginNormalPaletteFade(PALETTES_ALL, 0, 0, 16, RGB_BLACK);

    if (sHandUi.taskId < NUM_TASKS && gTasks[sHandUi.taskId].isActive
     && gTasks[sHandUi.taskId].func == Task_TcgHandUi)
        gTasks[sHandUi.taskId].func = Task_TcgHandUiClose;
}

static void Task_TcgHandUi(u8 taskId)
{
    u8 count;
    s8 delta = 0;

    if (sHandUi.fadeIn)
    {
        if (!gPaletteFade.active)
            sHandUi.fadeIn = FALSE;
        return;
    }

    if (sHandUi.state == TCGHAND_STATE_CLOSING)
        return;

    if (JOY_NEW(B_BUTTON))
    {
        if (sHandUi.state == TCGHAND_STATE_ACTION)
        {
            sHandUi.state = TCGHAND_STATE_LIST;
            TcgHandUi_DrawList();
            TcgHandUi_SetMessage(COMPOUND_STRING("A: SELECT  B: BACK"));
        }
        else if (sHandUi.mode == TCG_HAND_CHOOSE_ACTIVE && !gTcgBattleState.activeMonPlaced)
        {
            PlaySE(SE_FAILURE);
        }
        else
        {
            PlaySE(SE_SELECT);
            TcgHandUi_Close();
        }
        return;
    }

    if (JOY_NEW(A_BUTTON))
    {
        PlaySE(SE_SELECT);
        if (sHandUi.state == TCGHAND_STATE_LIST)
        {
            TcgHandUi_BuildActions();
            sHandUi.state = TCGHAND_STATE_ACTION;
            TcgHandUi_DrawActions();
        }
        else
        {
            TcgHandUi_ExecuteAction();
        }
        return;
    }

    if (JOY_NEW(START_BUTTON))
    {
        PlaySE(SE_SELECT);
        TcgHandUi_OpenSummary();
        return;
    }

    count = TcgHand_GetCount();
    if (count == 0)
        return;

    if (sHandUi.state == TCGHAND_STATE_ACTION)
    {
        if (JOY_NEW(DPAD_UP) && sHandUi.actionCursor > 0)
        {
            PlaySE(SE_SELECT);
            sHandUi.actionCursor--;
            TcgHandUi_DrawActions();
        }
        else if (JOY_NEW(DPAD_DOWN) && sHandUi.actionCursor + 1 < sHandUi.actionCount)
        {
            PlaySE(SE_SELECT);
            sHandUi.actionCursor++;
            TcgHandUi_DrawActions();
        }
        return;
    }

    if (JOY_NEW(DPAD_UP))
        delta = -2;
    else if (JOY_NEW(DPAD_DOWN))
        delta = 2;
    else if (JOY_NEW(DPAD_LEFT))
        delta = -1;
    else if (JOY_NEW(DPAD_RIGHT))
        delta = 1;

    if (delta != 0)
    {
        s16 newCursor = (s16)sHandUi.cursor + delta;

        if (newCursor < 0)
            newCursor = 0;
        if (newCursor >= count)
            newCursor = count - 1;

        if (newCursor != sHandUi.cursor)
        {
            PlaySE(SE_SELECT);
            sHandUi.cursor = newCursor;
            TcgHandUi_ClampCursor();
            TcgHandUi_DrawList();
        }
    }
}

static void Task_TcgHandUiClose(u8 taskId)
{
    if (!gPaletteFade.active)
    {
        TcgHandUi_FreeGraphics();
        sHandUi.opened = FALSE;
        sHandUi.taskId = TASK_NONE;
        DestroyTask(taskId);
        SetMainCallback2(CB2_SetUpReshowBattleScreenAfterMenu);
    }
}

static void CB2_TcgHandUi(void)
{
    RunTasks();
    AnimateSprites();
    BuildOamBuffer();
    DoScheduledBgTilemapCopiesToVram();
    UpdatePaletteFade();
}

static void VBlankCB_TcgHandUi(void)
{
    LoadOam();
    ProcessSpriteCopyRequests();
    TransferPlttBuffer();
}

static void TcgHandUi_InitGraphics(void)
{
    u8 i;

    ResetSpriteData();
    FreeAllSpritePalettes();
    TcgCardIcon_Reset();

    SetHBlankCallback(NULL);
    ScanlineEffect_Stop();
    ResetBgsAndClearDma3BusyFlags(0);
    InitBgsFromTemplates(0, sTcgHandBgTemplates, ARRAY_COUNT(sTcgHandBgTemplates));
    ResetAllBgsCoordinates();
    SetGpuReg(REG_OFFSET_DISPCNT, DISPCNT_OBJ_ON | DISPCNT_OBJ_1D_MAP);
    SetGpuReg(REG_OFFSET_BLDCNT, 0);
    ShowBg(0);

    InitWindows(sTcgHandWindowTemplates);
    DeactivateAllTextPrinters();

    for (i = 0; i < 3; i++)
        FillWindowPixelBuffer(i, PIXEL_FILL(0));

    LoadUserWindowBorderGfx(0, 0x4F, BG_PLTT_ID(13));
    LoadPalette(GetOverworldTextboxPalettePtr(), BG_PLTT_ID(14), PLTT_SIZE_4BPP);
    LoadPalette(gStandardMenuPalette, BG_PLTT_ID(15), PLTT_SIZE_4BPP);

    for (i = 0; i < 3; i++)
    {
        DrawStdFrameWithCustomTileAndPalette(i, FALSE, 0x4F, 13);
        PutWindowTilemap(i);
        CopyWindowToVram(i, COPYWIN_FULL);
    }

    FillWindowPixelRect(TCGHAND_WIN_ACTION, PIXEL_FILL(2), 8, 8, 112, 64);
    FillWindowPixelRect(TCGHAND_WIN_MSG, PIXEL_FILL(2), 8, 8, 224, 8);
}

static void TcgHandUi_FreeGraphics(void)
{
    TcgHandUi_DestroyIcons();
    FreeAllWindowBuffers();
    TcgCardIcon_Free();
    ResetSpriteData();
    FreeAllSpritePalettes();
    gReservedSpritePaletteCount = MAX_BATTLERS_COUNT;
    SetHBlankCallback(NULL);
    SetVBlankCallback(NULL);
}

static void TcgHandUi_OpenInternal(enum TcgHandUiMode mode, bool8 reset)
{
    u8 i;

    TcgField_SyncAllFromParty();

    if (sHandUi.opened)
        TcgHandUi_FreeGraphics();

    if (reset)
    {
        sHandUi.cursor = 0;
        gTcgHand.scroll = 0;
    }

    sHandUi.mode = mode;
    sHandUi.state = TCGHAND_STATE_LIST;
    sHandUi.actionCursor = 0;
    sHandUi.actionCount = 0;
    sHandUi.opened = TRUE;
    sHandUi.fadeIn = TRUE;
    sHandUi.iconScroll = 0xFF;
    sHandUi.iconCount = 0xFF;

    for (i = 0; i < TCG_HAND_VISIBLE; i++)
        sHandUi.iconSpriteIds[i] = MAX_SPRITES;

    TcgHand_ClampScroll();
    TcgHandUi_ClampCursor();
    TcgHandUi_InitGraphics();
    TcgHandUi_DrawList();
    TcgHandUi_SetMessage(COMPOUND_STRING("A: SELECT  B: BACK"));

    sHandUi.taskId = CreateTask(Task_TcgHandUi, 0);
    if (!gTasks[sHandUi.taskId].isActive || gTasks[sHandUi.taskId].func != Task_TcgHandUi)
    {
        // CreateTask() returns 0 when the task table is full. Do not hijack
        // task 0; fail closed and let the caller rebuild the battle screen.
        sHandUi.taskId = TASK_NONE;
        sHandUi.opened = FALSE;
        if (mode == TCG_HAND_CHOOSE_ACTIVE && !gTcgBattleState.activeMonPlaced)
            gTcgBattleState.phase = TCG_PHASE_INTRO;
        TcgHandUi_FreeGraphics();
        SetMainCallback2(CB2_SetUpReshowBattleScreenAfterMenu);
        return;
    }

    SetVBlankCallback(VBlankCB_TcgHandUi);
    SetMainCallback2(CB2_TcgHandUi);
    ResetPaletteFade();
    BeginNormalPaletteFade(PALETTES_ALL, 0, 16, 0, RGB_BLACK);
}

void TcgHandUi_Open(enum TcgHandUiMode mode)
{
    TcgHandUi_OpenInternal(mode, TRUE);
}

bool8 TcgHandUi_IsOpen(void)
{
    return sHandUi.opened;
}

void TcgHandUi_CloseFromBattle(void)
{
    if (!sHandUi.opened)
        return;

    if (sHandUi.taskId < NUM_TASKS && gTasks[sHandUi.taskId].isActive
     && gTasks[sHandUi.taskId].func == Task_TcgHandUi)
        DestroyTask(sHandUi.taskId);

    sHandUi.taskId = TASK_NONE;
    TcgHandUi_FreeGraphics();
    sHandUi.opened = FALSE;
}

static void TcgHandUi_ReopenAfterSummary(void)
{
    TcgHandUi_OpenInternal(sHandUi.mode, FALSE);
}
