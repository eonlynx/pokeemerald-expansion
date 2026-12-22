#include "global.h"
#include "battle.h"
#include "battle_interface.h"
#include "main.h"
#include "malloc.h"
#include "palette.h"
#include "pokemon.h"
#include "pokemon_icon.h"
#include "sprite.h"
#include "tcg.h"
#include "tcg_bench_ui.h"
#include "tcg_cursor.h"
#include "tcg_message.h"
#include "tcg_visual.h"
#include "test/test.h"
#include "constants/battle.h"
#include "constants/pokemon_icon.h"
#include "constants/species.h"
#include "constants/tcg_cards.h"

static void RenderBaseline_ResetBattleContext(void)
{
    u8 b;

    gBattleTypeFlags = 0;
    TcgBattle_ResetAllRuntimeState();
    gBattleTypeFlags = BATTLE_TYPE_TCG | BATTLE_TYPE_TRAINER;
    // The real battle setup frees every OBJ palette before creating the TCG
    // healthboxes/icons. Without this the test runner's leftover palettes can
    // fill the 16 banks and the fail-closed icon path skips creation.
    FreeAllSpritePalettes();
    memset(&gTcgBattleState, 0, sizeof(gTcgBattleState));
    memset(gParties, 0, sizeof(gParties));
    memset(gPartiesCount, 0, sizeof(gPartiesCount));
    memset(gBattleMons, 0, sizeof(gBattleMons));
    gBattlersCount = 2;
    gBattleTurnCounter = 1;
    gTcgBattleState.phase = TCG_PHASE_BATTLE;

    for (b = 0; b < MAX_BATTLERS_COUNT; b++)
    {
        gHealthboxSpriteIds[b] = MAX_SPRITES;
        gBattlerSpriteIds[b] = MAX_SPRITES;
    }
    for (b = 0; b < MAX_BATTLERS_COUNT; b++)
    {
        gBattleMons[b].species = SPECIES_NONE;
        gBattleMons[b].hp = 37;
        gBattleMons[b].maxHP = 37;
    }
    CreateTempMonFromCardId(&gParties[B_TRAINER_PLAYER][0], CARD_BULBASAUR_LV12);
    gPartiesCount[B_TRAINER_PLAYER] = 1;
    gBattleMons[B_BATTLER_0].species = SPECIES_BULBASAUR;
    gBattlerPartyIndexes[B_BATTLER_0] = 0;
}

static u8 RenderBaseline_FindBenchIcon(u16 species, u32 personality)
{
    const struct SpriteFrameImage *images = (const struct SpriteFrameImage *)GetMonIconPtr(species, personality);
    u8 i;

    for (i = 0; i < MAX_SPRITES; i++)
    {
        if (gSprites[i].inUse
         && gSprites[i].images == images
         && gSprites[i].callback == SpriteCallbackDummy)
            return i;
    }
    return MAX_SPRITES;
}

static void RenderBaseline_ExpectBenchLayer(u8 frameLeft, u8 frameRight, u8 iconId,
                                            u8 hpId, u8 arrowId, u8 priority)
{
    EXPECT(gSprites[frameLeft].oam.priority == priority);
    EXPECT(gSprites[frameRight].oam.priority == priority);
    EXPECT(gSprites[iconId].oam.priority == priority);
    EXPECT(gSprites[hpId].oam.priority == priority);
    EXPECT(gSprites[arrowId].oam.priority == priority);

    EXPECT_EQ(gSprites[frameLeft].subpriority, TCG_BENCH_SUBPRIO_FRAME);
    EXPECT_EQ(gSprites[frameRight].subpriority, TCG_BENCH_SUBPRIO_FRAME);
    EXPECT_EQ(gSprites[iconId].subpriority, TCG_BENCH_SUBPRIO_ICON);
    EXPECT_EQ(gSprites[hpId].subpriority, TCG_BENCH_SUBPRIO_HP);
    EXPECT_EQ(gSprites[arrowId].subpriority, TCG_BENCH_SUBPRIO_ARROW);
    EXPECT(gSprites[hpId].subpriority < gSprites[iconId].subpriority);
    EXPECT(gSprites[arrowId].subpriority < gSprites[iconId].subpriority);
    EXPECT(gSprites[arrowId].subpriority < gSprites[hpId].subpriority);
    EXPECT(gSprites[iconId].subpriority < gSprites[frameLeft].subpriority);
}

TEST("Baseline H4.1: TcgAnim_Reset restores Active visibility, position and priority")
{
    u8 spriteId;

    ResetSpriteData();
    RenderBaseline_ResetBattleContext();
    spriteId = CreateSprite(&gDummySpriteTemplate, 0, 0, 1);
    EXPECT_NE(spriteId, MAX_SPRITES);
    if (spriteId == MAX_SPRITES)
        return;

    gBattlerSpriteIds[B_BATTLER_0] = spriteId;
    gSprites[spriteId].invisible = TRUE;
    gSprites[spriteId].x2 = 44;
    gSprites[spriteId].y2 = 19;
    gSprites[spriteId].oam.priority = 0;

    TcgAnim_Reset();

    EXPECT(!gSprites[spriteId].invisible);
    EXPECT(gSprites[spriteId].x2 == 0);
    EXPECT(gSprites[spriteId].y2 == 0);
    EXPECT(gSprites[spriteId].oam.priority == 1);
}

TEST("Phase 1 H4.1: TcgAnim_RestoreBattleVisuals normalizes Active across transition callbacks")
{
    MainCallback savedCallback = gMain.callback2;
    u8 spriteId;

    ResetSpriteData();
    RenderBaseline_ResetBattleContext();
    spriteId = CreateSprite(&gDummySpriteTemplate, 0, 0, 1);
    EXPECT_NE(spriteId, MAX_SPRITES);
    if (spriteId == MAX_SPRITES)
        return;

    gBattlerSpriteIds[B_BATTLER_0] = spriteId;
    gSprites[spriteId].invisible = TRUE;
    gSprites[spriteId].x2 = 32;
    gSprites[spriteId].y2 = 12;
    gSprites[spriteId].oam.priority = 0;
    gMain.callback2 = NULL;

    TcgAnim_RestoreBattleVisuals();

    EXPECT(!gSprites[spriteId].invisible);
    EXPECT(gSprites[spriteId].x2 == 0);
    EXPECT(gSprites[spriteId].y2 == 0);
    EXPECT(gSprites[spriteId].oam.priority == 1);
    gMain.callback2 = savedCallback;
}

TEST("Baseline H4.1: animation acquire/release is an exclusive owner")
{
    ResetSpriteData();
    RenderBaseline_ResetBattleContext();
    TcgAnim_Reset();

    EXPECT(TcgAnim_Acquire());
    EXPECT(!TcgAnim_Acquire());
    TcgAnim_Release();
    EXPECT(TcgAnim_Acquire());
    TcgAnim_Release();
    EXPECT(!TcgAnim_IsBusy());
}

TEST("Baseline H4.1: Bench icon palette reload must not bind a missing palette (0xFF)")
{
    static const u16 dummyColors[16] = {0};
    static struct SpritePalette dummyPalettes[32];
    u16 species = SPECIES_BULBASAUR;
    u32 personality;
    u8 iconId;
    u16 expectedTag;
    u32 loaded = 0;
    u32 i;

    ResetSpriteData();
    RenderBaseline_ResetBattleContext();
    CreateTempMonFromCardId(&gParties[B_TRAINER_PLAYER][1], CARD_BULBASAUR_LV12);
    gPartiesCount[B_TRAINER_PLAYER] = 2;
    personality = GetMonData(&gParties[B_TRAINER_PLAYER][1], MON_DATA_PERSONALITY);

    ResetTcgBenchIcons();
    UpdateTcgBenchHealthboxes();
    iconId = RenderBaseline_FindBenchIcon(species, personality);
    EXPECT_NE(iconId, MAX_SPRITES);
    if (iconId == MAX_SPRITES)
        return;

    gSprites[iconId].oam.paletteNum = 0;
    FreeMonIconPalettes();

    expectedTag = POKE_ICON_BASE_PAL_TAG + gSpeciesInfo[species].iconPalIndex;
    for (i = 0; i < ARRAY_COUNT(dummyPalettes); i++)
    {
        dummyPalettes[i].data = dummyColors;
        dummyPalettes[i].tag = 60000 + i;
        if (LoadSpritePalette(&dummyPalettes[i]) == 0xFF)
            break;
        loaded = i + 1;
    }
    EXPECT_EQ(IndexOfSpritePaletteTag(expectedTag), 0xFF);

    UpdateTcgBenchHealthboxes();
    // OAM paletteNum is a 4-bit field. Binding the failed 0xFF lookup would
    // truncate to bank 15 instead of keeping the previous valid bank 0.
    EXPECT(gSprites[iconId].oam.paletteNum != 0xF);
    EXPECT(gSprites[iconId].oam.paletteNum == 0);

    for (i = 0; i < loaded; i++)
        FreeSpritePaletteByTag(60000 + i);
}

TEST("Baseline H4.1: unchanged Bench HP label skips the VRAM clear/redraw")
{
    struct Pokemon *benchMon;
    u16 hp = 10;
    u16 tileStart;
    u8 hpSpriteId = MAX_SPRITES;
    volatile u16 *marker;

    ResetSpriteData();
    RenderBaseline_ResetBattleContext();
    CreateTempMonFromCardId(&gParties[B_TRAINER_PLAYER][1], CARD_BULBASAUR_LV12);
    benchMon = &gParties[B_TRAINER_PLAYER][1];
    gPartiesCount[B_TRAINER_PLAYER] = 2;
    SetMonData(benchMon, MON_DATA_HP, &hp);

    ResetTcgBenchIcons();
    UpdateTcgBenchHealthboxes();

    tileStart = GetSpriteTileStartByTag(0xD7C8);
    EXPECT_NE(tileStart, 0xFFFF);
    for (u8 i = 0; i < MAX_SPRITES; i++)
    {
        if (gSprites[i].inUse
         && gSprites[i].oam.tileNum == tileStart
         && gSprites[i].oam.shape == SPRITE_SHAPE(32x16)
         && gSprites[i].oam.size == SPRITE_SIZE(32x16))
        {
            hpSpriteId = i;
            break;
        }
    }
    EXPECT_NE(hpSpriteId, MAX_SPRITES);
    if (hpSpriteId == MAX_SPRITES)
        return;

    // GBA VRAM only accepts 16/32-bit stores; use the last halfword of the
    // 8-tile HP sheet as the sentinel for the synchronous CpuFill32 clear.
    marker = (volatile u16 *)(OBJ_VRAM0 + gSprites[hpSpriteId].oam.tileNum * TILE_SIZE_4BPP) + (8 * TILE_SIZE_4BPP / sizeof(u16)) - 1;
    *marker = 0x5A5A;

    // Same label on the next animation-driven refresh: the cache must skip
    // CpuFill32 + AddSpriteTextPrinterParameterized6 so digit pixels survive.
    UpdateTcgBenchHealthboxes();
    EXPECT_EQ(*marker, 0x5A5A);

    // A real HP change still invalidates the cache and redraws the label.
    hp = 20;
    SetMonData(benchMon, MON_DATA_HP, &hp);
    UpdateTcgBenchHealthboxes();
    EXPECT_EQ(*marker, 0x0000);
}

TEST("Baseline H4.1: Bench HP follows frame priority and blinks with its icon")
{
    struct Pokemon *benchMon;
    u16 hp = 10;
    u16 tileStart;
    u8 hpSpriteId = MAX_SPRITES;
    u8 iconId;
    u8 frameId;

    ResetSpriteData();
    RenderBaseline_ResetBattleContext();
    CreateTempMonFromCardId(&gParties[B_TRAINER_PLAYER][1], CARD_BULBASAUR_LV12);
    benchMon = &gParties[B_TRAINER_PLAYER][1];
    gPartiesCount[B_TRAINER_PLAYER] = 2;
    SetMonData(benchMon, MON_DATA_HP, &hp);

    ResetTcgBenchIcons();
    UpdateTcgBenchHealthboxes();

    frameId = gHealthboxSpriteIds[2];
    tileStart = GetSpriteTileStartByTag(0xD7C8);
    EXPECT_NE(frameId, MAX_SPRITES);
    EXPECT_NE(tileStart, 0xFFFF);
    for (u8 i = 0; i < MAX_SPRITES; i++)
    {
        if (gSprites[i].inUse
         && gSprites[i].oam.tileNum == tileStart
         && gSprites[i].oam.shape == SPRITE_SHAPE(32x16)
         && gSprites[i].oam.size == SPRITE_SIZE(32x16))
        {
            hpSpriteId = i;
            break;
        }
    }
    iconId = RenderBaseline_FindBenchIcon(SPECIES_BULBASAUR,
        GetMonData(benchMon, MON_DATA_PERSONALITY));
    EXPECT_NE(hpSpriteId, MAX_SPRITES);
    EXPECT_NE(iconId, MAX_SPRITES);
    if (frameId == MAX_SPRITES || hpSpriteId == MAX_SPRITES || iconId == MAX_SPRITES)
        return;

    // Move animations drop the Bench frame to priority 0. The HP label must
    // follow it so an opaque frame cannot cover the digits.
    gSprites[frameId].oam.priority = 0;
    UpdateTcgBenchHealthboxes();
    EXPECT(gSprites[hpSpriteId].oam.priority == 0);

    gSprites[frameId].oam.priority = 1;
    UpdateTcgBenchHealthboxes();
    EXPECT(gSprites[hpSpriteId].oam.priority == 1);

    // Selecting a Bench target blinks icon + HP together, then restores both.
    gTcgBattleState.selectedFieldSide = B_SIDE_PLAYER;
    gTcgBattleState.selectedFieldSlot = 1;
    gTcgBattleState.fieldTargetBlinkState = 1;
    UpdateTcgBenchHealthboxes();
    EXPECT(gSprites[iconId].invisible);
    EXPECT(gSprites[hpSpriteId].invisible);

    gTcgBattleState.fieldTargetBlinkState = 0;
    UpdateTcgBenchHealthboxes();
    EXPECT(!gSprites[iconId].invisible);
    EXPECT(!gSprites[hpSpriteId].invisible);
}

TEST("Baseline H4.5: battle-end message reset keeps faded palettes black")
{
    u32 i;
    bool32 restored = FALSE;

    ResetSpriteData();
    RenderBaseline_ResetBattleContext();
    TcgMessage_Reset();

    // After the battle fade reaches black, teardown must cancel TCG message
    // ownership without reloading the battle textbox/window palettes into the
    // faded buffer, which would flash "You got away safely!" on the black
    // screen before the map load clears VRAM.
    for (i = 0; i < PLTT_BUFFER_SIZE; i++)
    {
        gPlttBufferFaded[i] = 0x7FFF;
        gPlttBufferUnfaded[i] = 0x7FFF;
    }
    TcgMessage_ResetForBattleEnd();
    EXPECT_EQ(gPlttBufferFaded[BG_PLTT_ID(0)], 0x7FFF);
    EXPECT_EQ(gPlttBufferFaded[BG_PLTT_ID(1)], 0x7FFF);
    EXPECT_EQ(gPlttBufferFaded[BG_PLTT_ID(5)], 0x7FFF);
    EXPECT_EQ(gPlttBufferUnfaded[BG_PLTT_ID(0)], 0x7FFF);

    // The normal in-battle reset still restores the shared battle palettes.
    TcgMessage_Reset();
    for (i = 0; i <= BG_PLTT_ID(5); i++)
    {
        if (gPlttBufferFaded[i] != 0x7FFF)
        {
            restored = TRUE;
            break;
        }
    }
    EXPECT(restored);
}

TEST("Baseline H4.5: hiding the Move Info hint cleans the sprite and tolerates absence")
{
    struct BattleStruct *savedBattleStruct = gBattleStruct;
    struct BattleStruct *battleStruct;
    u8 savedCategoryIcon = gCategoryIconSpriteId;
    u8 spriteId;

    ResetSpriteData();
    RenderBaseline_ResetBattleContext();
    FreeAllSpritePalettes();
    battleStruct = AllocZeroed(sizeof(*battleStruct));
    EXPECT(battleStruct != NULL);
    if (battleStruct == NULL)
        return;
    gBattleStruct = battleStruct;
    gBattleStruct->moveInfoSpriteId = MAX_SPRITES;
    gBattleStruct->gimmick.triggerSpriteId = 0xFF;
    gCategoryIconSpriteId = 0xFF;

    TryToAddMoveInfoWindow();
    spriteId = gBattleStruct->moveInfoSpriteId;
    EXPECT_NE(spriteId, MAX_SPRITES);
    if (spriteId != MAX_SPRITES)
    {
        EXPECT(!gSprites[spriteId].data[0]);
        TryToHideMoveInfoWindow();
        EXPECT(gSprites[spriteId].data[0]);

        // One step before the off-screen X destroys the hint and clears the id.
        gSprites[spriteId].x = -13;
        gSprites[spriteId].callback(&gSprites[spriteId]);
        EXPECT_EQ(gBattleStruct->moveInfoSpriteId, MAX_SPRITES);
        EXPECT(!gSprites[spriteId].inUse);
    }

    // Hiding an absent window is a safe no-op (no sentinel write/OOB).
    TryToHideMoveInfoWindow();
    EXPECT_EQ(gBattleStruct->moveInfoSpriteId, MAX_SPRITES);

    gBattleStruct = savedBattleStruct;
    gCategoryIconSpriteId = savedCategoryIcon;
    Free(battleStruct);
}

#define RENDER_CARDNO_TILE_TAG 0xD7E0
static const u8 sRenderCardNoTestGfx[8 * 32] = {0};
static const struct OamData sRenderCardNoTestOam =
{
    .y = 0,
    .affineMode = ST_OAM_AFFINE_OFF,
    .objMode = ST_OAM_OBJ_NORMAL,
    .mosaic = FALSE,
    .bpp = ST_OAM_4BPP,
    .shape = SPRITE_SHAPE(32x16),
    .x = 0,
    .size = SPRITE_SIZE(32x16),
    .tileNum = 0,
    .priority = 1,
    .paletteNum = 0,
    .affineParam = 0,
};
static const struct SpriteTemplate sRenderCardNoTestTemplate =
{
    .tileTag = RENDER_CARDNO_TILE_TAG,
    .paletteTag = TAG_NONE,
    .oam = &sRenderCardNoTestOam,
    .anims = NULL,
    .images = NULL,
    .affineAnims = NULL,
    .callback = SpriteCallbackDummy,
};

TEST("Baseline H4.1: unchanged active card number skips the VRAM clear/redraw")
{
    struct BattleStruct *savedBattleStruct = gBattleStruct;
    struct BattleStruct *cardBattleStruct = AllocZeroed(sizeof(*cardBattleStruct));
    struct SpriteSheet sheet;
    u8 leftId, rightId;
    volatile u16 *marker;

    EXPECT_NE(cardBattleStruct, NULL);
    if (cardBattleStruct == NULL)
        return;
    gBattleStruct = cardBattleStruct;
    ResetSpriteData();
    RenderBaseline_ResetBattleContext();

    sheet.data = sRenderCardNoTestGfx;
    sheet.size = sizeof(sRenderCardNoTestGfx);
    sheet.tag = RENDER_CARDNO_TILE_TAG;
    LoadSpriteSheet(&sheet);

    leftId = CreateSprite(&sRenderCardNoTestTemplate, 0, 0, 1);
    rightId = CreateSprite(&sRenderCardNoTestTemplate, 0, 0, 1);
    EXPECT_NE(leftId, MAX_SPRITES);
    EXPECT_NE(rightId, MAX_SPRITES);
    if (leftId == MAX_SPRITES || rightId == MAX_SPRITES)
    {
        gBattleStruct = savedBattleStruct;
        Free(cardBattleStruct);
        return;
    }

    gSprites[leftId].data[6] = B_BATTLER_0; // hMain_Battler
    gSprites[leftId].oam.affineParam = rightId;
    gSprites[rightId].data[5] = leftId; // hOther_HealthBoxSpriteId

    UpdateHealthboxAttribute(leftId, &gParties[B_TRAINER_PLAYER][0], HEALTHBOX_LEVEL);

    marker = (volatile u16 *)(OBJ_VRAM0 + gSprites[rightId].oam.tileNum * TILE_SIZE_4BPP)
           + (8 * TILE_SIZE_4BPP / sizeof(u16)) - 1;
    *marker = 0x5A5A;

    UpdateHealthboxAttribute(leftId, &gParties[B_TRAINER_PLAYER][0], HEALTHBOX_LEVEL);
    EXPECT_EQ(*marker, 0x5A5A);

    SetMonCardId(&gParties[B_TRAINER_PLAYER][0], CARD_IVYSAUR_LV20);
    UpdateHealthboxAttribute(leftId, &gParties[B_TRAINER_PLAYER][0], HEALTHBOX_LEVEL);
    // FillSpriteRectColor() redraws the healthbox background colour index.
    EXPECT_EQ(*marker, 0x2222);

    gBattleStruct = savedBattleStruct;
    Free(cardBattleStruct);
}

TEST("Baseline H4.1: healthbox, BG window and Bench group priority invariants")
{
    u8 activeBoxId;
    u8 activeRightId;
    u8 activeBarId;
    u8 benchLeftId;
    u8 benchRightId;
    u8 iconId;
    u16 iconSpecies = SPECIES_BULBASAUR;
    u32 iconPersonality;

    ResetSpriteData();
    RenderBaseline_ResetBattleContext();

    // Active healthbox pair plus its healthbar.
    activeBoxId = CreateSprite(&gDummySpriteTemplate, 0, 0, 0);
    activeRightId = CreateSprite(&gDummySpriteTemplate, 0, 0, 0);
    activeBarId = CreateSprite(&gDummySpriteTemplate, 0, 0, 0);
    EXPECT_NE(activeBoxId, MAX_SPRITES);
    EXPECT_NE(activeRightId, MAX_SPRITES);
    EXPECT_NE(activeBarId, MAX_SPRITES);
    if (activeBoxId == MAX_SPRITES || activeRightId == MAX_SPRITES || activeBarId == MAX_SPRITES)
        return;

    gHealthboxSpriteIds[B_BATTLER_0] = activeBoxId;
    gSprites[activeBoxId].oam.priority = 0;
    gSprites[activeBoxId].oam.affineParam = activeRightId;
    gSprites[activeBoxId].data[5] = activeBarId; // hMain_HealthBarSpriteId
    gSprites[activeRightId].oam.priority = 0;
    gSprites[activeBarId].oam.priority = 0;

    // Bench healthbox pair and one visible icon.
    CreateTempMonFromCardId(&gParties[B_TRAINER_PLAYER][1], CARD_BULBASAUR_LV12);
    gPartiesCount[B_TRAINER_PLAYER] = 2;
    iconPersonality = GetMonData(&gParties[B_TRAINER_PLAYER][1], MON_DATA_PERSONALITY);
    ResetTcgBenchIcons();
    UpdateTcgBenchHealthboxes();

    benchLeftId = gHealthboxSpriteIds[2];
    EXPECT_NE(benchLeftId, MAX_SPRITES);
    if (benchLeftId == MAX_SPRITES)
        return;
    benchRightId = gSprites[benchLeftId].oam.affineParam;
    EXPECT_NE(benchRightId, MAX_SPRITES);
    iconId = RenderBaseline_FindBenchIcon(iconSpecies, iconPersonality);
    EXPECT_NE(iconId, MAX_SPRITES);
    if (benchRightId == MAX_SPRITES || iconId == MAX_SPRITES)
        return;

    gSprites[benchLeftId].oam.priority = 0;
    gSprites[benchRightId].oam.priority = 0;
    gSprites[iconId].oam.priority = 0;

    TcgBattle_EnsureHealthboxPriority();
    EXPECT(gSprites[activeBoxId].oam.priority == 1);
    EXPECT(gSprites[activeRightId].oam.priority == 1);
    EXPECT(gSprites[activeBarId].oam.priority == 1);
    EXPECT(gSprites[benchLeftId].oam.priority == 1);
    EXPECT(gSprites[benchRightId].oam.priority == 1);
    EXPECT(gSprites[iconId].oam.priority == 1);

    // YES/NO override: the whole Bench group shares one OAM priority; the
    // fixed subpriority order keeps frames behind digits behind the arrow.
    TcgBench_SetGroupPriority(1);
    EXPECT(gSprites[benchLeftId].oam.priority == 1);
    EXPECT(gSprites[benchLeftId].subpriority == TCG_BENCH_SUBPRIO_FRAME);
    EXPECT(gSprites[benchRightId].oam.priority == 1);
    EXPECT(gSprites[benchRightId].subpriority == TCG_BENCH_SUBPRIO_FRAME);
    EXPECT(gSprites[iconId].oam.priority == 1);
    EXPECT(gSprites[iconId].subpriority == TCG_BENCH_SUBPRIO_ICON);

    // The Bench selection arrow must stay in front of the icon/HP/frame.
    TcgBenchUi_SetSelection(B_SIDE_PLAYER, 1);
    {
        u16 tileStart = GetSpriteTileStartByTag(55233);
        u8 arrowId = MAX_SPRITES;

        for (u8 i = 0; i < MAX_SPRITES; i++)
        {
            if (gSprites[i].inUse
             && gSprites[i].oam.tileNum == tileStart
             && gSprites[i].oam.shape == SPRITE_SHAPE(8x16)
             && gSprites[i].oam.size == SPRITE_SIZE(8x16))
            {
                arrowId = i;
                break;
            }
        }
        EXPECT_NE(arrowId, MAX_SPRITES);
        if (arrowId != MAX_SPRITES)
        {
            EXPECT_EQ(gSprites[arrowId].subpriority, TCG_BENCH_SUBPRIO_ARROW);
            EXPECT(gSprites[arrowId].oam.priority == gSprites[iconId].oam.priority);
            TcgBench_SetGroupPriority(1);
            EXPECT_EQ(gSprites[arrowId].subpriority, TCG_BENCH_SUBPRIO_ARROW);
            TcgBench_RestoreGroupPriority();
            EXPECT_EQ(gSprites[arrowId].subpriority, TCG_BENCH_SUBPRIO_ARROW);
        }
        TcgBenchUi_HideSelection();
    }

    // Normal close restores the canonical priority 1 group with the same
    // fixed layer order for frames, icons, HP labels and the selection arrow.
    TcgBench_RestoreGroupPriority();
    EXPECT(gSprites[benchLeftId].oam.priority == 1);
    EXPECT(gSprites[benchLeftId].subpriority == TCG_BENCH_SUBPRIO_FRAME);
    EXPECT(gSprites[benchRightId].oam.priority == 1);
    EXPECT(gSprites[benchRightId].subpriority == TCG_BENCH_SUBPRIO_FRAME);
    EXPECT(gSprites[iconId].oam.priority == 1);
    EXPECT(gSprites[iconId].subpriority == TCG_BENCH_SUBPRIO_ICON);

    // The TCG BG cursor palette is private from the textbox palette.
    EXPECT(TcgCursor_GetPalette() == TCG_CURSOR_PALETTE);
}

TEST("Baseline H4.5: Bench icon, HP and arrow keep one stable layer across priority transitions")
{
    u8 benchLeftId;
    u8 benchRightId;
    u8 iconId;
    u8 hpId = MAX_SPRITES;
    u8 arrowId = MAX_SPRITES;
    u16 hpTileStart;
    u16 arrowTileStart;
    u32 personality;

    ResetSpriteData();
    RenderBaseline_ResetBattleContext();
    CreateTempMonFromCardId(&gParties[B_TRAINER_PLAYER][1], CARD_LAPRAS_LV31);
    gPartiesCount[B_TRAINER_PLAYER] = 2;
    personality = GetMonData(&gParties[B_TRAINER_PLAYER][1], MON_DATA_PERSONALITY);
    ResetTcgBenchIcons();
    UpdateTcgBenchHealthboxes();

    benchLeftId = gHealthboxSpriteIds[2];
    EXPECT_NE(benchLeftId, MAX_SPRITES);
    if (benchLeftId == MAX_SPRITES)
        return;
    benchRightId = gSprites[benchLeftId].oam.affineParam;
    iconId = RenderBaseline_FindBenchIcon(SPECIES_LAPRAS, personality);
    hpTileStart = GetSpriteTileStartByTag(0xD7C8);
    TcgBenchUi_SetSelection(B_SIDE_PLAYER, 1);
    arrowTileStart = GetSpriteTileStartByTag(55233);
    EXPECT_NE(benchRightId, MAX_SPRITES);
    EXPECT_NE(iconId, MAX_SPRITES);
    EXPECT_NE(hpTileStart, 0xFFFF);
    EXPECT_NE(arrowTileStart, 0xFFFF);
    for (u8 i = 0; i < MAX_SPRITES; i++)
    {
        if (gSprites[i].inUse
         && gSprites[i].oam.tileNum == hpTileStart
         && gSprites[i].oam.shape == SPRITE_SHAPE(32x16)
         && gSprites[i].oam.size == SPRITE_SIZE(32x16))
            hpId = i;
    }
    for (u8 i = 0; i < MAX_SPRITES; i++)
    {
        if (gSprites[i].inUse
         && gSprites[i].oam.tileNum == arrowTileStart
         && gSprites[i].oam.shape == SPRITE_SHAPE(8x16)
         && gSprites[i].oam.size == SPRITE_SIZE(8x16))
            arrowId = i;
    }
    EXPECT_NE(hpId, MAX_SPRITES);
    EXPECT_NE(arrowId, MAX_SPRITES);
    if (benchRightId == MAX_SPRITES || iconId == MAX_SPRITES
     || hpId == MAX_SPRITES || arrowId == MAX_SPRITES)
        return;

    // Canonical refresh: all layers share the same priority; HP digit sprite
    // is in front of the Lapras icon and the arrow is in front of both.
    RenderBaseline_ExpectBenchLayer(benchLeftId, benchRightId, iconId, hpId, arrowId, 1);

    // Menu close/refresh cycles used to leave the icon and HP on different
    // priorities depending on update order.
    TcgBench_RestoreGroupPriority();
    UpdateTcgBenchHealthboxes();
    RenderBaseline_ExpectBenchLayer(benchLeftId, benchRightId, iconId, hpId, arrowId, 1);

    // Move animation start/end priority changes must carry the entire group.
    gSprites[benchLeftId].oam.priority = 0;
    gSprites[benchRightId].oam.priority = 0;
    UpdateTcgBenchHealthboxes();
    RenderBaseline_ExpectBenchLayer(benchLeftId, benchRightId, iconId, hpId, arrowId, 0);

    gSprites[benchLeftId].oam.priority = 1;
    gSprites[benchRightId].oam.priority = 1;
    UpdateTcgBenchHealthboxes();
    RenderBaseline_ExpectBenchLayer(benchLeftId, benchRightId, iconId, hpId, arrowId, 1);

    TcgBench_SetGroupPriority(1);
    UpdateTcgBenchHealthboxes();
    RenderBaseline_ExpectBenchLayer(benchLeftId, benchRightId, iconId, hpId, arrowId, 1);

    TcgBench_RestoreGroupPriority();
    UpdateTcgBenchHealthboxes();
    RenderBaseline_ExpectBenchLayer(benchLeftId, benchRightId, iconId, hpId, arrowId, 1);
    TcgBenchUi_HideSelection();
}
