#include "global.h"
#include "tcg_visual.h"
#include "tcg.h"
#include "battle.h"
#include "battle_anim.h"
#include "battle_main.h"
#include "battle_gfx_sfx_util.h"
#include "battle_interface.h"
#include "main.h"
#include "pokemon.h"
#include "reshow_battle_screen.h"
#include "sprite.h"
#include "task.h"
#include "gba/io_reg.h"
#include "gpu_regs.h"
#include "constants/battle_anim.h"

#define TCG_ANIM_QUEUE_SIZE 8
#define TCG_ANIM_MAX_FRAMES 600

struct TcgAnimRequest
{
    enum BattlerId attacker;
    enum BattlerId target;
    u16 animId;
    u16 argument;
    u16 frames;
};

static EWRAM_DATA struct TcgAnimRequest sTcgAnimQueue[TCG_ANIM_QUEUE_SIZE];
static EWRAM_DATA u8 sTcgAnimHead;
static EWRAM_DATA u8 sTcgAnimTail;
static EWRAM_DATA u8 sTcgAnimCount;
static EWRAM_DATA u8 sTcgAnimTaskId;
static EWRAM_DATA u16 sTcgAnimWaitFrames;

#define TCG_VISUAL_SETTLE_FRAMES 2
static EWRAM_DATA u8 sTcgVisualSettleMask;
static EWRAM_DATA u8 sTcgVisualSettleTaskId;
static EWRAM_DATA u8 sTcgVisualSettleFrames;

#define TCG_ENERGY_SETTLE_MAX_FRAMES 180
static EWRAM_DATA u8 sTcgEnergySettleMask;
static EWRAM_DATA u8 sTcgEnergySettleTaskId;
static EWRAM_DATA u16 sTcgEnergySettleFrames;

#define TCG_SWITCH_SMOKE_FRAMES 20
#define TCG_SWITCH_SMOKE_MAX_FRAMES 180
static EWRAM_DATA u8 sTcgSwitchSmokeMask;
static EWRAM_DATA u8 sTcgSwitchSmokeTaskId;
static EWRAM_DATA u16 sTcgSwitchSmokeFrames;

static void Task_TcgAnimQueue(u8 taskId);
static void Task_TcgVisualSettle(u8 taskId);
static void Task_TcgEnergySettle(u8 taskId);
static void Task_TcgSwitchSmoke(u8 taskId);
static bool32 TcgBattlerSpriteOwnsSlot(enum BattlerId battler);
static bool32 TcgBattlerSpriteIsValid(enum BattlerId battler);
static void TcgBattlerVisual_EnsureBattler(enum BattlerId battler);

static void TcgBattlerVisual_ForceVisible(u8 side)
{
    enum BattlerId battler;
    u8 spriteId;

    if (side >= NUM_BATTLE_SIDES)
        return;

    battler = GetBattlerAtPosition(side == B_SIDE_PLAYER
        ? B_POSITION_PLAYER_LEFT : B_POSITION_OPPONENT_LEFT);
    if (battler >= gBattlersCount)
        return;

    spriteId = gBattlerSpriteIds[battler];
    if (spriteId < MAX_SPRITES && gSprites[spriteId].inUse)
        gSprites[spriteId].invisible = FALSE;
}

void TcgAnim_Reset(void)
{
    if (sTcgAnimTaskId < NUM_TASKS
     && gTasks[sTcgAnimTaskId].isActive
     && gTasks[sTcgAnimTaskId].func == Task_TcgAnimQueue)
        DestroyTask(sTcgAnimTaskId);

    if (sTcgVisualSettleTaskId < NUM_TASKS
     && gTasks[sTcgVisualSettleTaskId].isActive
     && gTasks[sTcgVisualSettleTaskId].func == Task_TcgVisualSettle)
        DestroyTask(sTcgVisualSettleTaskId);

    if (sTcgEnergySettleTaskId < NUM_TASKS
     && gTasks[sTcgEnergySettleTaskId].isActive
     && gTasks[sTcgEnergySettleTaskId].func == Task_TcgEnergySettle)
        DestroyTask(sTcgEnergySettleTaskId);

    if (sTcgSwitchSmokeTaskId < NUM_TASKS
     && gTasks[sTcgSwitchSmokeTaskId].isActive
     && gTasks[sTcgSwitchSmokeTaskId].func == Task_TcgSwitchSmoke)
        DestroyTask(sTcgSwitchSmokeTaskId);

    // If a reset interrupts the smoke, commit any switch it was covering.
    // Otherwise the outgoing sprite would remain visible forever.
    for (u8 side = 0; side < NUM_BATTLE_SIDES; side++)
    {
        if (sTcgSwitchSmokeMask & (1u << side))
        {
            TcgBattlerVisual_SwitchChange(side);
            TcgBattlerVisual_ForceVisible(side);
        }
    }

    sTcgSwitchSmokeTaskId = TASK_NONE;
    sTcgSwitchSmokeMask = 0;
    sTcgSwitchSmokeFrames = 0;
    sTcgAnimTaskId = TASK_NONE;
    sTcgAnimHead = 0;
    sTcgAnimTail = 0;
    sTcgAnimCount = 0;
    sTcgAnimWaitFrames = 0;
    sTcgVisualSettleTaskId = TASK_NONE;
    sTcgVisualSettleMask = 0;
    sTcgVisualSettleFrames = 0;
    sTcgEnergySettleTaskId = TASK_NONE;
    sTcgEnergySettleMask = 0;
    sTcgEnergySettleFrames = 0;

    // The queue watchdog must also release a battle animation whose owner
    // task was lost; otherwise gAnimScriptActive can block the engine forever.
    // Reset the full script stack and deferred monbg trackers. Also clear the
    // per-battler table-animation sentinels: if Task_ClearBitWhenBattleTableAnimDone
    // was lost, animFromTableActive stayed 1 and every AI turn-driver step
    // waited forever after "drew cards".
    BattleAnim_ResetAll();

    if (gBattleSpritesDataPtr != NULL)
    {
        for (u8 b = 0; b < gBattlersCount; b++)
        {
            gBattleSpritesDataPtr->healthBoxesData[b].animFromTableActive = FALSE;
            gBattleSpritesDataPtr->healthBoxesData[b].specialAnimActive = FALSE;
        }
    }

    // Every reset is a safe boundary: restore a battler slot that a Safari
    // throw, Minimize/Transform or another script may have repurposed.
    TcgBattlerVisual_EnsureValid(B_SIDE_PLAYER);
    TcgBattlerVisual_EnsureValid(B_SIDE_OPPONENT);
    UpdateTcgBenchHealthboxes();
}

void TcgAnim_RestoreBattleVisuals(void)
{
    gBattle_BG0_X = 0;
    gBattle_BG0_Y = 0;

    if (gMain.callback2 != BattleMainCB2)
        return;

    // Clear blend effects only. Window registers belong to the battle UI and
    // must not be disabled here. The caller owns the textbox reload and must
    // perform it after the message queue/printers are idle; doing it here was
    // the Attach Energy / Drew Cards softlock regression.
    SetGpuReg(REG_OFFSET_BLDCNT, 0);
    SetGpuReg(REG_OFFSET_BLDALPHA, 0);
    SetGpuReg(REG_OFFSET_BLDY, 0);

    // Universal post-animation sprite proof. Safari/Pokeblock, Minimize,
    // Transform and similar scripts can replace the battler slot or install a
    // non-neutral callback; restore both Actives before the next message/UI.
    TcgBattlerVisual_EnsureValid(B_SIDE_PLAYER);
    TcgBattlerVisual_EnsureValid(B_SIDE_OPPONENT);
    // The bench group lives on its own lower-healthbox layer. A full-screen
    // move animation may have hidden or freed its icons/palettes; rebuild the
    // complete group as soon as the animation layer is idle.
    UpdateTcgBenchHealthboxes();
}

bool32 TcgAnim_IsBusy(void)
{
    if (sTcgAnimCount != 0)
        return TRUE;
    if (sTcgAnimTaskId < NUM_TASKS
     && gTasks[sTcgAnimTaskId].isActive
     && gTasks[sTcgAnimTaskId].func == Task_TcgAnimQueue)
        return TRUE;
    return FALSE;
}

bool32 TcgAnim_Request(enum BattlerId battler, u16 animId)
{
    return TcgAnim_RequestPairWithArg(battler, battler, animId, 0);
}

bool32 TcgAnim_RequestPair(enum BattlerId attacker, enum BattlerId target, u16 animId)
{
    return TcgAnim_RequestPairWithArg(attacker, target, animId, 0);
}

bool32 TcgAnim_RequestPairWithArg(enum BattlerId attacker, enum BattlerId target, u16 animId, u16 argument)
{
    struct TcgAnimRequest *request;

    if (attacker >= MAX_BATTLERS_COUNT
     || target >= MAX_BATTLERS_COUNT
     || gBattleOutcome != 0
     || gBattleSpritesDataPtr == NULL)
        return FALSE;

    TCG_LOG("[TCG-ANIM] req atk=%d tgt=%d anim=%d arg=%d",
        attacker, target, animId, argument);

    if (sTcgAnimCount >= TCG_ANIM_QUEUE_SIZE)
    {
        sTcgAnimHead = (sTcgAnimHead + 1) % TCG_ANIM_QUEUE_SIZE;
        sTcgAnimCount--;
    }

    request = &sTcgAnimQueue[sTcgAnimTail];
    request->attacker = attacker;
    request->target = target;
    request->animId = animId;
    request->argument = argument;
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

    TryHandleLaunchBattleTableAnimation(request.target, request.attacker,
                                        request.target, request.animId, request.argument);
}

static void TcgSettleBattlerVisual(u8 side)
{
    enum BattlerId battler;

    if (side >= NUM_BATTLE_SIDES)
        return;

    battler = GetBattlerAtPosition(side == B_SIDE_PLAYER
        ? B_POSITION_PLAYER_LEFT : B_POSITION_OPPONENT_LEFT);
    if (battler >= gBattlersCount)
        return;

    TcgBattlerVisual_EnsureBattler(battler);
}

static void Task_TcgVisualSettle(u8 taskId)
{
    u8 side;

    if (gMain.callback2 != BattleMainCB2 || gMonSpritesGfxPtr == NULL)
    {
        sTcgVisualSettleTaskId = TASK_NONE;
        sTcgVisualSettleMask = 0;
        sTcgVisualSettleFrames = 0;
        DestroyTask(taskId);
        return;
    }

    if (++sTcgVisualSettleFrames < TCG_VISUAL_SETTLE_FRAMES)
        return;

    for (side = 0; side < NUM_BATTLE_SIDES; side++)
        if (sTcgVisualSettleMask & (1u << side))
            TcgSettleBattlerVisual(side);

    UpdateTcgBenchHealthboxes();
    sTcgVisualSettleTaskId = TASK_NONE;
    sTcgVisualSettleMask = 0;
    sTcgVisualSettleFrames = 0;
    DestroyTask(taskId);
}

void TcgBattlerVisual_Settle(u8 side)
{
    u8 taskId;

    if (side >= NUM_BATTLE_SIDES)
        return;
    if (gMain.callback2 != BattleMainCB2 || gMonSpritesGfxPtr == NULL)
        return;

    sTcgVisualSettleMask |= 1u << side;
    sTcgVisualSettleFrames = 0;

    if (sTcgVisualSettleTaskId < NUM_TASKS
     && gTasks[sTcgVisualSettleTaskId].isActive
     && gTasks[sTcgVisualSettleTaskId].func == Task_TcgVisualSettle)
        return;

    taskId = CreateTask(Task_TcgVisualSettle, 1);
    if (taskId >= NUM_TASKS
     || !gTasks[taskId].isActive
     || gTasks[taskId].func != Task_TcgVisualSettle)
    {
        // No task slot: settle immediately rather than waiting forever.
        for (side = 0; side < NUM_BATTLE_SIDES; side++)
        {
            if (sTcgVisualSettleMask & (1u << side))
                TcgSettleBattlerVisual(side);
        }
        sTcgVisualSettleMask = 0;
        sTcgVisualSettleFrames = 0;
        sTcgVisualSettleTaskId = TASK_NONE;
        return;
    }

    sTcgVisualSettleTaskId = taskId;
}

u8 TcgEnergy_GetAnimation(u8 energyType)
{
    // One self-contained type map for player and rival. It deliberately avoids
    // StatsChange, whose BG1/OBJ-window setup can outlive an AI action.
    static const u8 sEnergyAnimations[NUM_ENERGY_TYPES + 1] = {
        [ENERGY_GRASS]     = B_ANIM_INGRAIN_HEAL,
        [ENERGY_FIRE]      = B_ANIM_BEAK_BLAST_SETUP,
        [ENERGY_WATER]     = B_ANIM_AQUA_RING_HEAL,
        [ENERGY_LIGHTNING] = B_ANIM_TOTEM_FLARE,
        [ENERGY_PSYCHIC]   = B_ANIM_HELD_ITEM_EFFECT,
        [ENERGY_FIGHTING]  = B_ANIM_FOCUS_PUNCH_SETUP,
        [ENERGY_DARKNESS]  = B_ANIM_SMOKEBALL_ESCAPE,
        [ENERGY_METAL]     = B_ANIM_PROTECTED_ITSELF,
        [ENERGY_COLORLESS] = B_ANIM_SIMPLE_HEAL,
        [NUM_ENERGY_TYPES] = B_ANIM_SALT_CURE_DAMAGE, // Dragon visual (reserved)
    };

    if (energyType > NUM_ENERGY_TYPES)
        return B_ANIM_SIMPLE_HEAL;
    return sEnergyAnimations[energyType];
}

static void Task_TcgEnergySettle(u8 taskId)
{
    u8 side;

    if (gMain.callback2 != BattleMainCB2 || gMonSpritesGfxPtr == NULL)
    {
        sTcgEnergySettleTaskId = TASK_NONE;
        sTcgEnergySettleMask = 0;
        sTcgEnergySettleFrames = 0;
        DestroyTask(taskId);
        return;
    }

    // Give the queued animation time to start before checking idle state.
    if (++sTcgEnergySettleFrames < 2)
        return;

    if (TcgAnim_IsBusy() || !IsBattleAnimScriptIdle())
    {
        if (sTcgEnergySettleFrames < TCG_ENERGY_SETTLE_MAX_FRAMES)
            return;

        // Timeout: clear the stuck animation and restore the palette anyway
        // instead of letting a foreign animation block the settle forever.
        BattleAnim_ClearMonBgTasks();
        gAnimScriptActive = FALSE;
        if (gBattleSpritesDataPtr != NULL)
        {
            for (u8 b = 0; b < gBattlersCount; b++)
                gBattleSpritesDataPtr->healthBoxesData[b].animFromTableActive = FALSE;
        }
    }

    for (side = 0; side < NUM_BATTLE_SIDES; side++)
    {
        if (sTcgEnergySettleMask & (1u << side))
        {
            TcgBattlerVisual_Settle(side);
            // Some Energy animations (notably the old SmokeBallEscape) could
            // leave the battler hidden; the attach must always end visible.
            TcgBattlerVisual_ForceVisible(side);
        }
    }

    UpdateTcgBenchHealthboxes();
    sTcgEnergySettleTaskId = TASK_NONE;
    sTcgEnergySettleMask = 0;
    sTcgEnergySettleFrames = 0;
    DestroyTask(taskId);
}

static void TcgEnergy_StartThemedAnimation(u8 side, u16 animationId, u16 argument)
{
    enum BattlerId battler;
    u8 taskId;

    if (side >= NUM_BATTLE_SIDES)
        return;

    battler = GetBattlerAtPosition(side == B_SIDE_PLAYER
        ? B_POSITION_PLAYER_LEFT : B_POSITION_OPPONENT_LEFT);
    if (battler >= gBattlersCount)
        return;

    if (!TcgAnim_RequestPairWithArg(battler, battler, animationId, argument))
    {
        TcgBattlerVisual_Settle(side);
        return;
    }

    sTcgEnergySettleMask |= 1u << side;
    sTcgEnergySettleFrames = 0;

    if (sTcgEnergySettleTaskId < NUM_TASKS
     && gTasks[sTcgEnergySettleTaskId].isActive
     && gTasks[sTcgEnergySettleTaskId].func == Task_TcgEnergySettle)
        return;

    taskId = CreateTask(Task_TcgEnergySettle, 1);
    if (taskId >= NUM_TASKS
     || !gTasks[taskId].isActive
     || gTasks[taskId].func != Task_TcgEnergySettle)
    {
        for (side = 0; side < NUM_BATTLE_SIDES; side++)
        {
            if (sTcgEnergySettleMask & (1u << side))
                TcgBattlerVisual_Settle(side);
        }
        sTcgEnergySettleMask = 0;
        sTcgEnergySettleFrames = 0;
        sTcgEnergySettleTaskId = TASK_NONE;
        return;
    }

    sTcgEnergySettleTaskId = taskId;
}

void TcgEnergy_PlayAttachAnimation(u8 side, u8 slot, u8 energyType)
{
    if (side >= NUM_BATTLE_SIDES)
        return;

    // Bench slots have no full battler sprite. Use only the shared bench
    // healthbox feedback; never animate the visible Active as if the Energy
    // had been attached there.
    if (slot > 0)
    {
        u8 healthboxId = gHealthboxSpriteIds[2 + side];

        if (healthboxId < MAX_SPRITES && gSprites[healthboxId].inUse)
            DoBounceEffect(2 + side, BOUNCE_HEALTHBOX, 7, 1);
        return;
    }

    TcgEnergy_StartThemedAnimation(side, TcgEnergy_GetAnimation(energyType), 0);
}

void TcgEnergy_PlayGenerateAnimation(u8 side, u8 energyType)
{
    // Use the same type-themed table as attachment. The old fixed TotemFlare
    // was queued before the turn message but was not a reliable visible
    // announcement on the active battler in every turn-start context.
    if (energyType >= NUM_ENERGY_TYPES)
        energyType = ENERGY_COLORLESS;
    TcgEnergy_StartThemedAnimation(side, TcgEnergy_GetAnimation(energyType), 0);
}

bool32 TcgAnim_ChangesBackground(u16 animId)
{
    switch (animId)
    {
    case B_ANIM_RAIN_CONTINUES:
    case B_ANIM_SUN_CONTINUES:
    case B_ANIM_SANDSTORM_CONTINUES:
    case B_ANIM_HAIL_CONTINUES:
    case B_ANIM_SNOW_CONTINUES:
    case B_ANIM_FOG_CONTINUES:
    case B_ANIM_RESTORE_BG:
    case B_ANIM_TRICK_ROOM:
    case B_ANIM_WONDER_ROOM:
    case B_ANIM_MAGIC_ROOM:
    case B_ANIM_SWAMP:
    case B_ANIM_SEA_OF_FIRE:
    case B_ANIM_RAINBOW:
    case B_ANIM_ULTRA_BURST:
    case B_ANIM_MAX_SET_WEATHER:
    case B_ANIM_TOTEM_FLARE:
    case B_ANIM_BEAK_BLAST_SETUP:
    case B_ANIM_MEGA_EVOLUTION:
    case B_ANIM_PRIMAL_REVERSION:
        return TRUE;
    default:
        return FALSE;
    }
}

static bool32 TcgBattlerSpriteOwnsSlot(enum BattlerId battler)
{
    u8 spriteId;
    enum BattlerPosition position;

    if (gMonSpritesGfxPtr == NULL)
        return FALSE;

    spriteId = gBattlerSpriteIds[battler];
    if (spriteId >= MAX_SPRITES || !gSprites[spriteId].inUse)
        return FALSE;

    // A stale gBattlerSpriteIds slot can be reused by a trainer, an animation
    // or a healthbox. Copying a 64x64 mon picture into that sprite would
    // overwrite neighbouring OBJ tiles (the black fire/trainer corruption).
    if (gSprites[spriteId].data[0] != battler)
        return FALSE;

    position = GetBattlerPosition(battler);
    if (gSprites[spriteId].images != gMonSpritesGfxPtr->frameImages[position])
        return FALSE;

    return gSprites[spriteId].oam.paletteNum == battler;
}

static bool32 TcgBattlerSpriteIsValid(enum BattlerId battler)
{
    u8 spriteId;

    if (!TcgBattlerSpriteOwnsSlot(battler))
        return FALSE;

    spriteId = gBattlerSpriteIds[battler];

    // A 64x64 battler OAM is part of the contract. Minimize, Transform,
    // Substitute and the Safari throw scripts can leave a different shape/size.
    if (gSprites[spriteId].oam.shape != SPRITE_SHAPE(64x64)
     || gSprites[spriteId].oam.size != SPRITE_SIZE(64x64))
        return FALSE;

    // Safari animations install SpriteCB_TrainerThrowObject on the battler.
    // Only the two neutral battle callbacks are valid after an animation.
    return gSprites[spriteId].callback == SpriteCallbackDummy
        || gSprites[spriteId].callback == SpriteCallbackDummy_2;
}

static void TcgBattlerVisual_EnsureBattler(enum BattlerId battler)
{
    struct Pokemon *mon;
    u8 spriteId;
    bool32 owns;
    bool32 idle;

    if (battler >= gBattlersCount)
        return;
    if (gMain.callback2 != BattleMainCB2 || gMonSpritesGfxPtr == NULL)
        return;
    if (gBattlerPartyIndexes[battler] >= PARTY_SIZE)
        return;

    SyncBattlerStructFromPartyMon(battler);
    mon = GetBattlerMon(battler);
    if (mon == NULL
     || GetMonData(mon, MON_DATA_SPECIES) == SPECIES_NONE
     || GetMonData(mon, MON_DATA_HP) == 0)
        return;
    if (gBattleStruct->battlerState[battler].notOnField)
        return;

    spriteId = gBattlerSpriteIds[battler];
    if (spriteId < MAX_SPRITES
     && spriteId == gBattleStruct->trainerSlideSpriteIds[battler])
        return; // Never overwrite the rival/player Trainer portrait.

    owns = TcgBattlerSpriteOwnsSlot(battler);
    idle = !TcgAnim_IsBusy() && !gAnimScriptActive && IsBattleAnimScriptIdle();

    if (owns && TcgBattlerSpriteIsValid(battler))
    {
        // Slot still belongs to this battler: refresh the frame buffer, copy
        // frame 0 to the OAM tiles and reload the palette. This repairs an
        // animation that overwrote tiles/palette without touching the slot.
        BattleLoadMonSpriteGfx(mon, battler);
        HandleSpeciesGfxDataChange(battler, battler, SPECIES_GFX_CHANGE_FORM_CHANGE_INSTANT);
        gSprites[spriteId].data[2] = GetMonData(mon, MON_DATA_SPECIES);
        gSprites[spriteId].invisible = FALSE;
        gSprites[spriteId].x2 = 0;
        gSprites[spriteId].y2 = 0;
        gSprites[spriteId].callback = SpriteCallbackDummy;
    }
    else if (!idle)
    {
        // An animation still owns the callback/size (or the whole slot). Do not
        // rebuild under it; the turn-start hook retries once the animation
        // engine is idle.
        if (owns)
        {
            gSprites[spriteId].invisible = FALSE;
            gSprites[spriteId].x2 = 0;
            gSprites[spriteId].y2 = 0;
        }
        return;
    }
    else
    {
        // The slot is stale: the old battler sprite was repurposed or a
        // particle (for example the Safari Pokeblock) reused the freed index.
        // idle is true here, so no animation owns it. Hide the leftover unless
        // the slot actually belongs to a healthbox or another UI sprite.
        bool32 isUiSprite = FALSE;

        if (spriteId < MAX_SPRITES && gSprites[spriteId].inUse)
        {
            for (u8 b = 0; b < gBattlersCount; b++)
            {
                if (spriteId == gHealthboxSpriteIds[b])
                {
                    isUiSprite = TRUE;
                    break;
                }
            }
            if (!isUiSprite)
                gSprites[spriteId].invisible = TRUE;
        }

        TCG_LOG(
            "[TCG-VIS] rebuild b=%d old=%d d0=%d cb=%08X shape=%d size=%d species=%d idle=%d",
            battler, spriteId,
            (spriteId < MAX_SPRITES && gSprites[spriteId].inUse) ? gSprites[spriteId].data[0] : -1,
            (spriteId < MAX_SPRITES) ? (u32)gSprites[spriteId].callback : 0,
            (spriteId < MAX_SPRITES) ? gSprites[spriteId].oam.shape : -1,
            (spriteId < MAX_SPRITES) ? gSprites[spriteId].oam.size : -1,
            GetMonData(mon, MON_DATA_SPECIES), idle);

        gBattlerSpriteIds[battler] = MAX_SPRITES;
        BattleLoadMonSpriteGfx(mon, battler);
        CreateBattlerSprite(battler);
        spriteId = gBattlerSpriteIds[battler];
        if (spriteId < MAX_SPRITES && gSprites[spriteId].inUse)
        {
            gSprites[spriteId].data[0] = battler;
            gSprites[spriteId].data[2] = GetMonData(mon, MON_DATA_SPECIES);
            gSprites[spriteId].oam.paletteNum = battler;
            gSprites[spriteId].x2 = 0;
            gSprites[spriteId].y2 = 0;
            gSprites[spriteId].callback = SpriteCallbackDummy;
            StartSpriteAnim(&gSprites[spriteId], 0);
            HandleSpeciesGfxDataChange(battler, battler, SPECIES_GFX_CHANGE_FORM_CHANGE_INSTANT);
            gSprites[spriteId].invisible = FALSE;
        }
    }

    if (gHealthboxSpriteIds[battler] < MAX_SPRITES
     && gSprites[gHealthboxSpriteIds[battler]].inUse)
    {
        UpdateNickInHealthbox(gHealthboxSpriteIds[battler], mon);
        UpdateHealthboxAttribute(gHealthboxSpriteIds[battler], mon, HEALTHBOX_ALL);
    }
}

void TcgBattlerVisual_EnsureValid(u8 side)
{
    enum BattlerId battler;

    if (side >= NUM_BATTLE_SIDES)
        return;

    battler = GetBattlerAtPosition(side == B_SIDE_PLAYER
        ? B_POSITION_PLAYER_LEFT : B_POSITION_OPPONENT_LEFT);
    if (battler >= gBattlersCount)
        return;

    TcgBattlerVisual_EnsureBattler(battler);
}

void TcgBattlerVisual_SwitchChange(u8 side)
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

    // TCG invariant shared by every caller: the Active is party[0]. This also
    // protects the direct TcgField_PlayBasic() path.
    gBattlerPartyIndexes[battler] = 0;
    SyncBattlerStructFromPartyMon(battler);
    mon = GetBattlerMon(battler);

    // The hand/party menu frees the battle sprite buffers. The reshow path
    // rebuilds the sprite from the swapped party, so there is nothing to
    // commit while the battle screen is not running.
    if (gMain.callback2 != BattleMainCB2 || gMonSpritesGfxPtr == NULL)
        return;

    if (TcgBattlerSpriteIsValid(battler))
    {
        // Use the exact evolution path: decompress the new species into the
        // EWRAM frame buffer, copy frame 0 to the existing OAM tiles, load the
        // OBJ palette and restart the sprite animation at frame 0. This is the
        // operation that already works for B_ANIM_FORM_CHANGE. It never writes
        // paletteNum or another sprite's palette bank.
        BattleLoadMonSpriteGfx(mon, battler);
        HandleSpeciesGfxDataChange(battler, battler, SPECIES_GFX_CHANGE_FORM_CHANGE_INSTANT);

        // A switch is not a Transform. Do not leave transform state behind.
        if (gBattleSpritesDataPtr != NULL)
            gBattleSpritesDataPtr->battlerData[battler].transformSpecies = SPECIES_NONE;

        spriteId = gBattlerSpriteIds[battler];
        if (spriteId < MAX_SPRITES && gSprites[spriteId].inUse)
        {
            gSprites[spriteId].data[2] = GetMonData(mon, MON_DATA_SPECIES);
            gSprites[spriteId].invisible = FALSE;
            gSprites[spriteId].x2 = 0;
            gSprites[spriteId].y2 = 0;
        }
    }
    else
    {
        // Never DMA into a stale/reused sprite. If the slot still holds the
        // battler's own 64x64 image (only the palette binding is wrong), free
        // that sprite; otherwise leave the trainer/animation sprite untouched.
        spriteId = gBattlerSpriteIds[battler];
        if (spriteId < MAX_SPRITES
         && gSprites[spriteId].inUse
         && gSprites[spriteId].data[0] == battler
         && gSprites[spriteId].images == gMonSpritesGfxPtr->frameImages[GetBattlerPosition(battler)])
        {
            FreeSpriteOamMatrix(&gSprites[spriteId]);
            DestroySprite(&gSprites[spriteId]);
        }

        gBattlerSpriteIds[battler] = MAX_SPRITES;
        CreateBattlerSprite(battler);
        spriteId = gBattlerSpriteIds[battler];
        if (spriteId < MAX_SPRITES && gSprites[spriteId].inUse)
            gSprites[spriteId].invisible = FALSE;
    }

    if (gHealthboxSpriteIds[battler] < MAX_SPRITES
     && gSprites[gHealthboxSpriteIds[battler]].inUse)
    {
        UpdateNickInHealthbox(gHealthboxSpriteIds[battler], mon);
        UpdateHealthboxAttribute(gHealthboxSpriteIds[battler], mon, HEALTHBOX_ALL);
    }
    UpdateTcgBenchHealthboxes();

    // B_ANIM_SMOKEBALL_ESCAPE ends with `invisible ANIM_ATTACKER`. Any path
    // that commits the switch must leave the incoming Pokémon visible.
    TcgBattlerVisual_ForceVisible(side);
}

void TcgBattlerVisual_PlaySwitchTransition(u8 side)
{
    u8 taskId;

    if (side >= NUM_BATTLE_SIDES)
        return;

    if (gMain.callback2 != BattleMainCB2 || gMonSpritesGfxPtr == NULL)
    {
        // No battle screen to animate; the reshow path owns the sprite. Commit
        // anyway so the current battle state and healthbox are already new.
        TcgBattlerVisual_SwitchChange(side);
        TcgBattlerVisual_ForceVisible(side);
        return;
    }

    sTcgSwitchSmokeMask |= 1u << side;
    if (sTcgSwitchSmokeTaskId < NUM_TASKS
     && gTasks[sTcgSwitchSmokeTaskId].isActive
     && gTasks[sTcgSwitchSmokeTaskId].func == Task_TcgSwitchSmoke)
        return;

    sTcgSwitchSmokeFrames = 0;
    taskId = CreateTask(Task_TcgSwitchSmoke, 1);
    if (taskId >= NUM_TASKS
     || !gTasks[taskId].isActive
     || gTasks[taskId].func != Task_TcgSwitchSmoke)
    {
        // Task table exhausted: never leave the old sprite because the smoke
        // could not be scheduled. Commit every pending side immediately.
        for (side = 0; side < NUM_BATTLE_SIDES; side++)
        {
            if (sTcgSwitchSmokeMask & (1u << side))
            {
                TcgBattlerVisual_SwitchChange(side);
                TcgBattlerVisual_ForceVisible(side);
            }
        }
        sTcgSwitchSmokeTaskId = TASK_NONE;
        sTcgSwitchSmokeMask = 0;
        sTcgSwitchSmokeFrames = 0;
        return;
    }

    sTcgSwitchSmokeTaskId = taskId;
}

static void Task_TcgSwitchSmoke(u8 taskId)
{
    u8 side;

    if (gMain.callback2 != BattleMainCB2 || gMonSpritesGfxPtr == NULL)
    {
        for (side = 0; side < NUM_BATTLE_SIDES; side++)
        {
            if (sTcgSwitchSmokeMask & (1u << side))
            {
                TcgBattlerVisual_SwitchChange(side);
                TcgBattlerVisual_ForceVisible(side);
            }
        }
        sTcgSwitchSmokeTaskId = TASK_NONE;
        sTcgSwitchSmokeMask = 0;
        sTcgSwitchSmokeFrames = 0;
        DestroyTask(taskId);
        return;
    }

    if (sTcgSwitchSmokeFrames == 0)
    {
        for (side = 0; side < NUM_BATTLE_SIDES; side++)
        {
            enum BattlerId battler;

            if (!(sTcgSwitchSmokeMask & (1u << side)))
                continue;

            battler = GetBattlerAtPosition(side == B_SIDE_PLAYER
                ? B_POSITION_PLAYER_LEFT : B_POSITION_OPPONENT_LEFT);
            if (battler < gBattlersCount)
                TcgAnim_RequestPair(battler, battler,
                    side == B_SIDE_PLAYER ? B_ANIM_SWITCH_OUT_PLAYER_MON : B_ANIM_SWITCH_OUT_OPPONENT_MON);
        }
        sTcgSwitchSmokeFrames = 1;
        return;
    }

    sTcgSwitchSmokeFrames++;
    if (sTcgSwitchSmokeFrames < TCG_SWITCH_SMOKE_FRAMES)
        return;
    if ((TcgAnim_IsBusy() || !IsBattleAnimScriptIdle())
     && sTcgSwitchSmokeFrames < TCG_SWITCH_SMOKE_MAX_FRAMES)
        return;
    if (TcgAnim_IsBusy() || !IsBattleAnimScriptIdle())
    {
        // The smoke script outlived its budget. Cancel it through the common
        // reset path, which also commits the pending switch and forces the
        // incoming sprite visible.
        TcgAnim_Reset();
        return;
    }

    for (side = 0; side < NUM_BATTLE_SIDES; side++)
    {
        enum BattlerId battler;

        if (!(sTcgSwitchSmokeMask & (1u << side)))
            continue;

        // The smoke script has finished (or timed out). Now commit the new
        // species/tiles/palette, force the sprite visible after the script's
        // trailing `invisible ANIM_ATTACKER`, and only then bounce.
        TcgBattlerVisual_SwitchChange(side);
        TcgBattlerVisual_ForceVisible(side);

        battler = GetBattlerAtPosition(side == B_SIDE_PLAYER
            ? B_POSITION_PLAYER_LEFT : B_POSITION_OPPONENT_LEFT);
        if (battler < gBattlersCount)
        {
            TcgAnim_RequestPair(battler, battler, B_ANIM_BALL_THROW);
            DoBounceEffect(battler, BOUNCE_MON, 7, 1);
        }
    }

    sTcgSwitchSmokeTaskId = TASK_NONE;
    sTcgSwitchSmokeMask = 0;
    sTcgSwitchSmokeFrames = 0;
    DestroyTask(taskId);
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
    if (mode == TCG_VISUAL_EVOLVE || mode == TCG_VISUAL_DEVOLVE)
        TcgClearBattlerEffects(battler);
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

    // Refresh the staged graphics/palette and visibility. A switch uses
    // TcgBattlerVisual_SwitchChange() instead, which also commits the OAM tiles
    // through the evolution routine; evolution commits them via its animation.
    spriteId = gBattlerSpriteIds[battler];
    if (spriteId < MAX_SPRITES && gSprites[spriteId].inUse)
    {
        BattleLoadMonSpriteGfx(mon, battler);
        // Load the palette and the OAM tiles synchronously. Waiting for
        // B_ANIM_FORM_CHANGE made the result race against the animation queue:
        // the palette could update while the old species tiles stayed visible.
        if (mode == TCG_VISUAL_EVOLVE || mode == TCG_VISUAL_DEVOLVE)
            HandleSpeciesGfxDataChange(battler, battler, SPECIES_GFX_CHANGE_FORM_CHANGE_INSTANT);
        gSprites[spriteId].invisible = FALSE;
        gSprites[spriteId].x2 = 0;
        gSprites[spriteId].y2 = 0;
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
