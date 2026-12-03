#include "global.h"
#include "tcg_visual.h"
#include "tcg.h"
#include "battle.h"
#include "battle_anim.h"
#include "battle_gfx_sfx_util.h"
#include "battle_interface.h"
#include "main.h"
#include "pokemon.h"
#include "reshow_battle_screen.h"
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

static void TcgRecreateBattlerSprite(enum BattlerId battler, struct Pokemon *mon)
{
    enum Species species = GetMonData(mon, MON_DATA_SPECIES);
    u8 oldSpriteId = gBattlerSpriteIds[battler];
    u8 spriteId;

    if (species == SPECIES_NONE)
        return;

    if (oldSpriteId < MAX_SPRITES && gSprites[oldSpriteId].inUse)
    {
        ReshowBattleScreen_ClearBattlerSpriteMark(battler);
        FreeSpriteOamMatrix(&gSprites[oldSpriteId]);
        DestroySprite(&gSprites[oldSpriteId]);
    }

    gBattlerSpriteIds[battler] = MAX_SPRITES;
    BattleLoadMonSpriteGfx(mon, battler);
    SetMultiuseSpriteTemplateToPokemon(species, GetBattlerPosition(battler));
    spriteId = CreateSprite(&gMultiuseSpriteTemplate,
                            GetBattlerSpriteCoord(battler, BATTLER_COORD_X_2),
                            GetBattlerSpriteDefault_Y(battler),
                            GetBattlerSpriteSubpriority(battler));
    gBattlerSpriteIds[battler] = spriteId;
    if (spriteId >= MAX_SPRITES || !gSprites[spriteId].inUse)
        return;

    gSprites[spriteId].data[0] = battler;
    gSprites[spriteId].data[2] = species;
    gSprites[spriteId].oam.paletteNum = battler;
    gSprites[spriteId].callback = SpriteCallbackDummy;
    gSprites[spriteId].invisible = FALSE;
    gSprites[spriteId].x2 = 0;
    gSprites[spriteId].y2 = 0;
    StartSpriteAnim(&gSprites[spriteId], 0);
    SetBattlerShadowSpriteCallback(battler, species);
}

void TcgBattlerVisual_Refresh(u8 side, u8 mode)
{
    enum BattlerId battler;
    struct Pokemon *mon;
    u8 spriteId;

    if (side >= NUM_BATTLE_SIDES)
        return;

    battler = GetBattlerAtPosition(side == B_SIDE_PLAYER
        ? B_POSITION_PLAYER_LEFT : B_POSITION_OPPONENT_LEFT);
    if (battler >= gBattlersCount)
        return;

    SyncBattlerStructFromPartyMon(battler);
    mon = GetBattlerMon(battler);

    // The hand/party menu frees the battle sprite buffers. If we are not on
    // the battle screen yet, only the evolution animation is meaningful;
    // CompleteWhenUsedHand()/reshow rebuild the sprite from the swapped party.
    if (gMain.callback2 != BattleMainCB2 || gMonSpritesGfxPtr == NULL)
    {
        if (mode == TCG_VISUAL_EVOLVE || mode == TCG_VISUAL_DEVOLVE)
            TcgAnim_Request(battler, B_ANIM_FORM_CHANGE);
        return;
    }

    if (mode == TCG_VISUAL_SWITCH || mode == TCG_VISUAL_PLACE)
    {
        // A switch changes the species/template. Reusing the old OAM sprite
        // can keep the previous graphics after BattleLoadMonSpriteGfx(), and
        // the old SMOKEBALL animation could leave the new sprite hidden.
        TcgRecreateBattlerSprite(battler, mon);
    }
    else
    {
        spriteId = gBattlerSpriteIds[battler];
        if (spriteId < MAX_SPRITES && gSprites[spriteId].inUse)
        {
            BattleLoadMonSpriteGfx(mon, battler);
            gSprites[spriteId].invisible = FALSE;
            gSprites[spriteId].x2 = 0;
            gSprites[spriteId].y2 = 0;
            gSprites[spriteId].oam.paletteNum = battler;
        }
    }

    if (gHealthboxSpriteIds[battler] < MAX_SPRITES
     && gSprites[gHealthboxSpriteIds[battler]].inUse)
    {
        UpdateNickInHealthbox(gHealthboxSpriteIds[battler], mon);
        UpdateHealthboxAttribute(gHealthboxSpriteIds[battler], mon, HEALTHBOX_ALL);
    }
    UpdateTcgBenchHealthboxes();

    if (mode == TCG_VISUAL_EVOLVE || mode == TCG_VISUAL_DEVOLVE)
        TcgAnim_Request(battler, B_ANIM_FORM_CHANGE);
}
