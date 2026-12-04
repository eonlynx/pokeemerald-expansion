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

#define TCG_SWITCH_COVER_FRAMES 20
#define TCG_SWITCH_MAX_FRAMES   180
static EWRAM_DATA u8 sTcgSwitchPendingMask;
static EWRAM_DATA u8 sTcgSwitchTaskId;
static EWRAM_DATA u16 sTcgSwitchFrames;

static void Task_TcgAnimQueue(u8 taskId);
static void Task_TcgVisualSettle(u8 taskId);
static void Task_TcgEnergySettle(u8 taskId);
static void Task_TcgSwitchTransition(u8 taskId);

void TcgAnim_Reset(void)
{
    if (sTcgAnimTaskId < NUM_TASKS
     && gTasks[sTcgAnimTaskId].isActive
     && gTasks[sTcgAnimTaskId].func == Task_TcgAnimQueue)
        DestroyTask(sTcgAnimTaskId);

    if (sTcgSwitchTaskId < NUM_TASKS
     && gTasks[sTcgSwitchTaskId].isActive
     && gTasks[sTcgSwitchTaskId].func == Task_TcgSwitchTransition)
        DestroyTask(sTcgSwitchTaskId);

    sTcgSwitchTaskId = TASK_NONE;
    sTcgSwitchPendingMask = 0;
    sTcgSwitchFrames = 0;
    if (sTcgVisualSettleTaskId < NUM_TASKS
     && gTasks[sTcgVisualSettleTaskId].isActive
     && gTasks[sTcgVisualSettleTaskId].func == Task_TcgVisualSettle)
        DestroyTask(sTcgVisualSettleTaskId);

    if (sTcgEnergySettleTaskId < NUM_TASKS
     && gTasks[sTcgEnergySettleTaskId].isActive
     && gTasks[sTcgEnergySettleTaskId].func == Task_TcgEnergySettle)
        DestroyTask(sTcgEnergySettleTaskId);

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
    gAnimScriptActive = FALSE;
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

static bool8 TcgRecreateBattlerSprite(enum BattlerId battler, struct Pokemon *mon)
{
    enum Species species = GetMonData(mon, MON_DATA_SPECIES);
    u8 oldSpriteId = gBattlerSpriteIds[battler];
    u8 spriteId;

    if (species == SPECIES_NONE)
        return FALSE;

    // Create the replacement before touching the old sprite. If the OAM or
    // tile allocator is exhausted, the current battler stays visible instead
    // of disappearing.
    SetMultiuseSpriteTemplateToPokemon(species, GetBattlerPosition(battler));
    spriteId = CreateSprite(&gMultiuseSpriteTemplate,
                            GetBattlerSpriteCoord(battler, BATTLER_COORD_X_2),
                            GetBattlerSpriteDefault_Y(battler),
                            GetBattlerSpriteSubpriority(battler));
    if (spriteId >= MAX_SPRITES || !gSprites[spriteId].inUse)
        return FALSE;

    gSprites[spriteId].data[0] = battler;
    gSprites[spriteId].data[2] = species;
    gSprites[spriteId].callback = SpriteCallbackDummy;
    gSprites[spriteId].invisible = TRUE;
    gSprites[spriteId].x2 = 0;
    gSprites[spriteId].y2 = 0;

    // Load the new graphics/palette while the old sprite still owns a valid
    // slot. Both sprites share the mon tile buffer only for this frame; the
    // old one is destroyed before the frame is rendered.
    BattleLoadMonSpriteGfx(mon, battler);
    gSprites[spriteId].oam.paletteNum = battler;
    StartSpriteAnim(&gSprites[spriteId], 0);

    if (oldSpriteId < MAX_SPRITES && gSprites[oldSpriteId].inUse)
    {
        ReshowBattleScreen_ClearBattlerSpriteMark(battler);
        FreeSpriteOamMatrix(&gSprites[oldSpriteId]);
        DestroySprite(&gSprites[oldSpriteId]);
    }

    gBattlerSpriteIds[battler] = spriteId;
    gSprites[spriteId].invisible = FALSE;
    SetBattlerShadowSpriteCallback(battler, species);
    return TRUE;
}

static void TcgSettleBattlerVisual(u8 side)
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
    if (GetMonData(mon, MON_DATA_SPECIES) == SPECIES_NONE)
        return;

    spriteId = gBattlerSpriteIds[battler];
    if (spriteId < MAX_SPRITES
     && spriteId == gBattleStruct->trainerSlideSpriteIds[battler])
        return; // Never overwrite the rival/player Trainer portrait.

    if (spriteId < MAX_SPRITES && gSprites[spriteId].inUse)
    {
        // Reload the palette only after the previous animation has fully
        // released its tags. This is the settle pass that prevents Gust of
        // Wind/switch from pointing the new sprite at a freed palette.
        BattleLoadMonSpriteGfx(mon, battler);
        gSprites[spriteId].oam.paletteNum = battler;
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
    // General animations only: they do not change weather, terrain or the
    // field state. Dragon is reserved after NUM_ENERGY_TYPES because the
    // current TCG data model folds Dragon Pokémon into Colorless Energy.
    static const u8 sEnergyAnimations[NUM_ENERGY_TYPES + 1] = {
        [ENERGY_GRASS]     = B_ANIM_INGRAIN_HEAL,
        [ENERGY_FIRE]      = B_ANIM_BEAK_BLAST_SETUP,
        [ENERGY_WATER]     = B_ANIM_AQUA_RING_HEAL,
        [ENERGY_LIGHTNING] = B_ANIM_TOTEM_FLARE,
        [ENERGY_PSYCHIC]   = B_ANIM_HELD_ITEM_EFFECT,
        [ENERGY_FIGHTING]  = B_ANIM_FOCUS_PUNCH_SETUP,
        [ENERGY_DARKNESS]  = B_ANIM_SMOKEBALL_ESCAPE,
        [ENERGY_METAL]     = B_ANIM_PROTECTED_ITSELF,
        [ENERGY_COLORLESS] = B_ANIM_STATS_CHANGE,
        [NUM_ENERGY_TYPES] = B_ANIM_SALT_CURE_DAMAGE, // Dragon visual (reserved)
    };

    if (energyType > NUM_ENERGY_TYPES)
        return B_ANIM_STATS_CHANGE;
    return sEnergyAnimations[energyType];
}

static u8 TcgEnergy_GetSafeAnimation(u8 energyType)
{
    // Rival attachment uses only self-contained general animations. In
    // particular it avoids StatsChange, whose multi-frame BG1/OBJ-window setup
    // can leave the AI action waiting.
    static const u8 sSafeEnergyAnimations[NUM_ENERGY_TYPES + 1] = {
        [ENERGY_GRASS]     = B_ANIM_INGRAIN_HEAL,
        [ENERGY_FIRE]      = B_ANIM_BEAK_BLAST_SETUP,
        [ENERGY_WATER]     = B_ANIM_AQUA_RING_HEAL,
        [ENERGY_LIGHTNING] = B_ANIM_TOTEM_FLARE,
        [ENERGY_PSYCHIC]   = B_ANIM_HELD_ITEM_EFFECT,
        [ENERGY_FIGHTING]  = B_ANIM_FOCUS_PUNCH_SETUP,
        [ENERGY_DARKNESS]  = B_ANIM_SMOKEBALL_ESCAPE,
        [ENERGY_METAL]     = B_ANIM_PROTECTED_ITSELF,
        [ENERGY_COLORLESS] = B_ANIM_SIMPLE_HEAL,
        [NUM_ENERGY_TYPES] = B_ANIM_SALT_CURE_DAMAGE,
    };

    if (energyType > NUM_ENERGY_TYPES)
        return B_ANIM_SIMPLE_HEAL;
    return sSafeEnergyAnimations[energyType];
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

    if (!IsBattleAnimScriptIdle())
    {
        if (sTcgEnergySettleFrames < TCG_ENERGY_SETTLE_MAX_FRAMES)
            return;

        // Timeout: clear the stuck animation and restore the palette anyway
        // instead of letting a foreign animation block the settle forever.
        gAnimScriptActive = FALSE;
    }

    for (side = 0; side < NUM_BATTLE_SIDES; side++)
    {
        if (sTcgEnergySettleMask & (1u << side))
            TcgBattlerVisual_Settle(side);
    }

    UpdateTcgBenchHealthboxes();
    sTcgEnergySettleTaskId = TASK_NONE;
    sTcgEnergySettleMask = 0;
    sTcgEnergySettleFrames = 0;
    DestroyTask(taskId);
}

static u16 TcgEnergy_GetAnimationArgument(u8 energyType)
{
    // StatsChange is a no-op with argument 0; Colorless uses a real stat
    // sparkle so the attachment is always visible.
    if (energyType == ENERGY_COLORLESS || energyType > NUM_ENERGY_TYPES)
        return STAT_ANIM_PLUS1 + STAT_SPEED;
    return 0;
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

    if (side == B_SIDE_OPPONENT)
    {
        // Keep a type-themed attachment animation, but only use the safe,
        // self-contained set and never StatsChange/BG1 tasks.
        TcgEnergy_StartThemedAnimation(side, TcgEnergy_GetSafeAnimation(energyType), 0);
        return;
    }

    TcgEnergy_StartThemedAnimation(side, TcgEnergy_GetAnimation(energyType),
                                   TcgEnergy_GetAnimationArgument(energyType));
}

void TcgEnergy_PlayGenerateAnimation(u8 side, u8 energyType)
{
    // Generation is announced from the Energy Zone. Totem Flare is a real,
    // self-contained general animation (StatsChange with no argument is a
    // no-op), so the announcement always has visible feedback.
    (void)energyType;
    TcgEnergy_StartThemedAnimation(side, B_ANIM_TOTEM_FLARE, 0);
}

void TcgBattlerVisual_SwitchTransition(u8 side)
{
    u8 taskId;

    if (side >= NUM_BATTLE_SIDES)
        return;

    if (gMain.callback2 != BattleMainCB2 || gMonSpritesGfxPtr == NULL)
    {
        TcgBattlerVisual_Refresh(side, TCG_VISUAL_SWITCH);
        return;
    }

    sTcgSwitchPendingMask |= 1u << side;
    if (sTcgSwitchTaskId < NUM_TASKS
     && gTasks[sTcgSwitchTaskId].isActive
     && gTasks[sTcgSwitchTaskId].func == Task_TcgSwitchTransition)
        return;

    sTcgSwitchFrames = 0;
    taskId = CreateTask(Task_TcgSwitchTransition, 1);
    if (taskId >= NUM_TASKS
     || !gTasks[taskId].isActive
     || gTasks[taskId].func != Task_TcgSwitchTransition)
    {
        sTcgSwitchPendingMask &= ~(1u << side);
        sTcgSwitchTaskId = TASK_NONE;
        TcgBattlerVisual_Refresh(side, TCG_VISUAL_SWITCH);
        return;
    }

    sTcgSwitchTaskId = taskId;
}

static void Task_TcgSwitchTransition(u8 taskId)
{
    u8 side;

    if (gMain.callback2 != BattleMainCB2 || gMonSpritesGfxPtr == NULL)
    {
        for (side = 0; side < NUM_BATTLE_SIDES; side++)
        {
            if (sTcgSwitchPendingMask & (1u << side))
                TcgBattlerVisual_Refresh(side, TCG_VISUAL_SWITCH);
        }
        sTcgSwitchPendingMask = 0;
        sTcgSwitchFrames = 0;
        sTcgSwitchTaskId = TASK_NONE;
        DestroyTask(taskId);
        return;
    }

    if (sTcgSwitchFrames == 0)
    {
        // Cover the swap with a smoke puff before the new sprite is built.
        for (side = 0; side < NUM_BATTLE_SIDES; side++)
        {
            enum BattlerId battler;

            if (!(sTcgSwitchPendingMask & (1u << side)))
                continue;

            battler = GetBattlerAtPosition(side == B_SIDE_PLAYER
                ? B_POSITION_PLAYER_LEFT : B_POSITION_OPPONENT_LEFT);
            if (battler < gBattlersCount)
                TcgAnim_RequestPair(battler, battler, B_ANIM_SMOKEBALL_ESCAPE);
        }
        sTcgSwitchFrames = 1;
        return;
    }

    sTcgSwitchFrames++;
    if (sTcgSwitchFrames < TCG_SWITCH_COVER_FRAMES)
        return;
    if (!IsBattleAnimScriptIdle() && sTcgSwitchFrames < TCG_SWITCH_MAX_FRAMES)
        return;

    for (side = 0; side < NUM_BATTLE_SIDES; side++)
    {
        enum BattlerId battler;
        u8 spriteId;

        if (!(sTcgSwitchPendingMask & (1u << side)))
            continue;

        battler = GetBattlerAtPosition(side == B_SIDE_PLAYER
            ? B_POSITION_PLAYER_LEFT : B_POSITION_OPPONENT_LEFT);
        if (battler >= gBattlersCount)
            continue;

        // The data already contains the incoming Pokémon. Keep the old sprite
        // hidden while the sprite is rebuilt, then let the settle pass restore
        // its palette and visibility.
        spriteId = gBattlerSpriteIds[battler];
        if (spriteId < MAX_SPRITES && gSprites[spriteId].inUse)
            gSprites[spriteId].invisible = TRUE;

        TcgBattlerVisual_Refresh(side, TCG_VISUAL_SWITCH);
        DoBounceEffect(battler, BOUNCE_MON, 7, 1);
    }

    sTcgSwitchPendingMask = 0;
    sTcgSwitchFrames = 0;
    sTcgSwitchTaskId = TASK_NONE;
    DestroyTask(taskId);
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
        return TRUE;
    default:
        return FALSE;
    }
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
        if (!TcgRecreateBattlerSprite(battler, mon))
        {
            // Creation failed (no OAM/tile slot). Keep the current sprite
            // visible and let the settle pass restore its palette rather than
            // leaving the battler blank.
            spriteId = gBattlerSpriteIds[battler];
            if (spriteId < MAX_SPRITES && gSprites[spriteId].inUse)
            {
                gSprites[spriteId].invisible = FALSE;
                gSprites[spriteId].oam.paletteNum = battler;
            }
        }
        TcgBattlerVisual_Settle(side);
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
