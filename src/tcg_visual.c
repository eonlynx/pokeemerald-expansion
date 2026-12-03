#include "global.h"
#include "tcg_visual.h"
#include "tcg.h"
#include "battle.h"
#include "battle_anim.h"
#include "battle_gfx_sfx_util.h"
#include "battle_interface.h"
#include "main.h"
#include "sprite.h"
#include "task.h"
#include "constants/battle_anim.h"

#define TCG_ANIM_QUEUE_SIZE 8
#define TCG_ANIM_MAX_FRAMES 600

struct TcgAnimRequest
{
    enum BattlerId battler;
    u16 animId;
    u16 frames;
};

static EWRAM_DATA struct TcgAnimRequest sTcgAnimQueue[TCG_ANIM_QUEUE_SIZE];
static EWRAM_DATA u8 sTcgAnimHead;
static EWRAM_DATA u8 sTcgAnimTail;
static EWRAM_DATA u8 sTcgAnimCount;
static EWRAM_DATA u8 sTcgAnimTaskId;
static EWRAM_DATA u16 sTcgAnimWaitFrames;

static void Task_TcgAnimQueue(u8 taskId);

void TcgAnim_Reset(void)
{
    if (sTcgAnimTaskId < NUM_TASKS
     && gTasks[sTcgAnimTaskId].isActive
     && gTasks[sTcgAnimTaskId].func == Task_TcgAnimQueue)
        DestroyTask(sTcgAnimTaskId);

    sTcgAnimTaskId = TASK_NONE;
    sTcgAnimHead = 0;
    sTcgAnimTail = 0;
    sTcgAnimCount = 0;
    sTcgAnimWaitFrames = 0;
}

bool32 TcgAnim_Request(enum BattlerId battler, u16 animId)
{
    struct TcgAnimRequest *request;

    if (battler >= MAX_BATTLERS_COUNT
     || gTcgBattleState.phase != TCG_PHASE_BATTLE
     || gBattleOutcome != 0
     || gBattleSpritesDataPtr == NULL)
        return FALSE;

    if (sTcgAnimCount >= TCG_ANIM_QUEUE_SIZE)
    {
        sTcgAnimHead = (sTcgAnimHead + 1) % TCG_ANIM_QUEUE_SIZE;
        sTcgAnimCount--;
    }

    request = &sTcgAnimQueue[sTcgAnimTail];
    request->battler = battler;
    request->animId = animId;
    request->frames = 0;
    sTcgAnimTail = (sTcgAnimTail + 1) % TCG_ANIM_QUEUE_SIZE;
    sTcgAnimCount++;

    if (sTcgAnimTaskId < NUM_TASKS
     && gTasks[sTcgAnimTaskId].isActive
     && gTasks[sTcgAnimTaskId].func == Task_TcgAnimQueue)
        return TRUE;

    {
        u8 taskId = CreateTask(Task_TcgAnimQueue, 1);

        if (taskId >= NUM_TASKS || !gTasks[taskId].isActive || gTasks[taskId].func != Task_TcgAnimQueue)
        {
            sTcgAnimTail = (sTcgAnimTail + TCG_ANIM_QUEUE_SIZE - 1) % TCG_ANIM_QUEUE_SIZE;
            sTcgAnimCount--;
            return FALSE;
        }

        sTcgAnimTaskId = taskId;
        gTasks[taskId].data[0] = 0;
        gTasks[taskId].data[1] = 0;
    }

    return TRUE;
}

static void Task_TcgAnimQueue(u8 taskId)
{
    struct TcgAnimRequest request;

    if (sTcgAnimCount == 0)
    {
        sTcgAnimTaskId = TASK_NONE;
        DestroyTask(taskId);
        return;
    }

    if (gMain.callback2 != BattleMainCB2 || !IsBattleAnimScriptIdle())
    {
        sTcgAnimWaitFrames++;
        if (sTcgAnimWaitFrames < TCG_ANIM_MAX_FRAMES)
            return;

        // A broken/foreign animation owner must not block the TCG UI forever.
        // Clear only the queue; the battle engine owns the active animation.
        TcgAnim_Reset();
        return;
    }

    request = sTcgAnimQueue[sTcgAnimHead];
    sTcgAnimHead = (sTcgAnimHead + 1) % TCG_ANIM_QUEUE_SIZE;
    sTcgAnimCount--;
    sTcgAnimWaitFrames = 0;

    TryHandleLaunchBattleTableAnimation(request.battler, request.battler,
                                        request.battler, request.animId, 0);
}

void TcgBattlerVisual_Refresh(u8 side, u8 mode)
{
    enum BattlerId battler;
    u8 spriteId;

    if (side >= NUM_BATTLE_SIDES)
        return;

    battler = GetBattlerAtPosition(side == B_SIDE_PLAYER
        ? B_POSITION_PLAYER_LEFT : B_POSITION_OPPONENT_LEFT);
    if (battler >= gBattlersCount)
        return;

    SyncBattlerStructFromPartyMon(battler);

    // The hand/party menu frees the battle sprite buffers. If we are not on
    // the battle screen yet, only queue the animation; CompleteWhenUsedHand()
    // will reload the graphics when the battle screen returns.
    if (gMain.callback2 != BattleMainCB2 || gMonSpritesGfxPtr == NULL)
    {
        switch (mode)
        {
        case TCG_VISUAL_EVOLVE:
        case TCG_VISUAL_DEVOLVE:
            TcgAnim_Request(battler, B_ANIM_FORM_CHANGE);
            break;
        default:
            TcgAnim_Request(battler, B_ANIM_SMOKEBALL_ESCAPE);
            break;
        }
        return;
    }

    spriteId = gBattlerSpriteIds[battler];
    if (spriteId < MAX_SPRITES && gSprites[spriteId].inUse)
    {
        BattleLoadMonSpriteGfx(GetBattlerMon(battler), battler);
        gSprites[spriteId].invisible = FALSE;
        gSprites[spriteId].x2 = 0;
        gSprites[spriteId].y2 = 0;
        gSprites[spriteId].oam.paletteNum = battler;
    }

    if (gHealthboxSpriteIds[battler] < MAX_SPRITES
     && gSprites[gHealthboxSpriteIds[battler]].inUse)
    {
        UpdateNickInHealthbox(gHealthboxSpriteIds[battler], GetBattlerMon(battler));
        UpdateHealthboxAttribute(gHealthboxSpriteIds[battler], GetBattlerMon(battler), HEALTHBOX_ALL);
    }
    UpdateTcgBenchHealthboxes();

    switch (mode)
    {
    case TCG_VISUAL_EVOLVE:
    case TCG_VISUAL_DEVOLVE:
        TcgAnim_Request(battler, B_ANIM_FORM_CHANGE);
        break;
    case TCG_VISUAL_SWITCH:
    case TCG_VISUAL_PLACE:
    default:
        TcgAnim_Request(battler, B_ANIM_SMOKEBALL_ESCAPE);
        break;
    }
}
