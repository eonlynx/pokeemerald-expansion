#include "global.h"
#include "tcg_bench_ui.h"
#include "tcg.h"
#include "battle.h"
#include "palette.h"
#include "pokemon_icon.h"
#include "sprite.h"
#include "constants/battle.h"
#include "constants/rgb.h"

#define BENCH_SLOT_WIDTH            30
#define BENCH_SLOT_ORIGIN_OFFSET_X  (-16)
#define BENCH_SLOT_ORIGIN_OFFSET_Y  (-6)
#define BENCH_ICON_OFFSET_X         0
#define BENCH_ICON_OFFSET_Y         0
#define BENCH_HP_OFFSET_X           24
#define BENCH_HP_OFFSET_Y           10

#define TCG_BENCH_SLOTS         3

// The live bench healthbox pair is created lazily during TCG_PHASE_BATTLE.
// Selection arrows must still land on the correct slots during the opening
// Active choice, so fall back to the same base anchors used by
// CreateTcgBenchHealthboxPair() in battle_interface.c.
#define TCG_BENCH_PLAYER_BASE_X   171
#define TCG_BENCH_PLAYER_BASE_Y   101
#define TCG_BENCH_OPPONENT_BASE_X 32
#define TCG_BENCH_OPPONENT_BASE_Y 44

#define TAG_TCG_BENCH_ARROW_TILE 55233
#define TAG_TCG_BENCH_ARROW_PAL  55234

static const struct OamData sTcgBenchArrowOam =
{
    .y = 0,
    .affineMode = ST_OAM_AFFINE_OFF,
    .objMode = ST_OAM_OBJ_NORMAL,
    .mosaic = FALSE,
    .bpp = ST_OAM_4BPP,
    .shape = SPRITE_SHAPE(8x16),
    .x = 0,
    .matrixNum = 0,
    .size = SPRITE_SIZE(8x16),
    .tileNum = 0,
    .priority = 1,
    .paletteNum = 0,
    .affineParam = 0,
};

static const struct SpriteTemplate sTcgBenchArrowTemplate =
{
    .tileTag = TAG_TCG_BENCH_ARROW_TILE,
    .paletteTag = TAG_TCG_BENCH_ARROW_PAL,
    .oam = &sTcgBenchArrowOam,
    .anims = NULL,
    .images = NULL,
    .affineAnims = gDummySpriteAffineAnimTable,
    .callback = SpriteCallbackDummy,
};

// Static 8x16 arrow asset derived from the battle textbox cursor tile with
// colour index 1 remapped to transparent. Keeping it in ROM avoids cloning a
// live BG0 VRAM tile that may already hold a window or animation graphic.
static const u8 sTcgBenchArrowGfx[0x40] =
{
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x90, 0x09, 0x00, 0x00, 0x90, 0x99, 0x00, 0x00,
    0x90, 0x99, 0x09, 0x00, 0x90, 0x99, 0x99, 0x00,
    0x90, 0x99, 0x99, 0x07, 0x90, 0x99, 0x99, 0x07,
    0x90, 0x99, 0x79, 0x07, 0x90, 0x99, 0x77, 0x00,
    0x90, 0x79, 0x07, 0x00, 0x00, 0x77, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
};

static EWRAM_DATA u16 sTcgBenchArrowPalette[16];
static EWRAM_DATA bool8 sTcgBenchInitialized;
static EWRAM_DATA u8 sTcgBenchArrowSpriteId;
static EWRAM_DATA u8 sTcgBenchSelectedSide;
static EWRAM_DATA u8 sTcgBenchSelectedSlot;

static bool32 TcgBenchUi_EnsureArrowGraphics(void)
{
    struct SpriteSheet sheet;
    struct SpritePalette palette;
    u32 i;
    bool32 loadedTiles = FALSE;

    if (GetSpriteTileStartByTag(TAG_TCG_BENCH_ARROW_TILE) == TAG_NONE)
    {
        sheet.data = sTcgBenchArrowGfx;
        sheet.size = sizeof(sTcgBenchArrowGfx);
        sheet.tag = TAG_TCG_BENCH_ARROW_TILE;
        LoadSpriteSheet(&sheet);
        loadedTiles = TRUE;
    }

    if (IndexOfSpritePaletteTag(TAG_TCG_BENCH_ARROW_PAL) == 0xFF)
    {
        for (i = 0; i < 16; i++)
            sTcgBenchArrowPalette[i] = RGB(0, 0, 0);
        sTcgBenchArrowPalette[7] = RGB(26, 26, 26);
        sTcgBenchArrowPalette[9] = RGB(0, 0, 0);
        sTcgBenchArrowPalette[10] = RGB(16, 16, 16);

        palette.data = sTcgBenchArrowPalette;
        palette.tag = TAG_TCG_BENCH_ARROW_PAL;
        if (LoadSpritePalette(&palette) == 0xFF)
        {
            // OBJ palette banks are exhausted: do not leave orphan arrow tiles
            // or latch a successful load; hide cleanly and retry next time.
            if (loadedTiles)
                FreeSpriteTilesByTag(TAG_TCG_BENCH_ARROW_TILE);
            return FALSE;
        }
    }

    return GetSpriteTileStartByTag(TAG_TCG_BENCH_ARROW_TILE) != TAG_NONE
        && IndexOfSpritePaletteTag(TAG_TCG_BENCH_ARROW_PAL) != 0xFF;
}

void TcgBenchUi_Reset(void)
{
    // A menu/transition can free sprites without clearing the cached arrow id.
    // Always drop the stale id even when the old slot is no longer in use, or
    // a recycled sprite would later receive the arrow's layer writes.
    if (!sTcgBenchInitialized)
        sTcgBenchInitialized = TRUE;
    else if (sTcgBenchArrowSpriteId < MAX_SPRITES && gSprites[sTcgBenchArrowSpriteId].inUse)
        DestroySprite(&gSprites[sTcgBenchArrowSpriteId]);
    sTcgBenchArrowSpriteId = MAX_SPRITES;

    sTcgBenchSelectedSide = B_SIDE_PLAYER;
    sTcgBenchSelectedSlot = 0;

    FreeSpriteTilesByTag(TAG_TCG_BENCH_ARROW_TILE);
    FreeSpritePaletteByTag(TAG_TCG_BENCH_ARROW_PAL);
    FreeMonIconPalettes();
}

// All bench geometry is derived from the slot origin. The icon and HP anchors
// are independent: changing either offset (or the icon's visual centering)
// never moves the healthbox frame or the other element.
void TcgBenchUi_GetSlotLayout(u8 side, u8 slot, s16 boxX, s16 boxY, struct TcgBenchSlotLayout *layout)
{
    s16 originX = boxX + BENCH_SLOT_ORIGIN_OFFSET_X + (slot - 1) * BENCH_SLOT_WIDTH;
    s16 originY = boxY + BENCH_SLOT_ORIGIN_OFFSET_Y;

    // Wild battles replace the rival's three bench slots with two shortcut
    // icons (Berry Pouch and Escape Rope). Shift the two virtual slots right
    // so they are centred in the three-slot frame.
    if (Tcg_IsWildBattle() && side == B_SIDE_OPPONENT && slot >= 1 && slot <= 2)
        originX += 15;

    layout->originX = originX;
    layout->originY = originY;
    layout->iconX = originX + BENCH_ICON_OFFSET_X;
    layout->iconY = originY + BENCH_ICON_OFFSET_Y;
    layout->hpX = originX + BENCH_HP_OFFSET_X;
    layout->hpY = originY + BENCH_HP_OFFSET_Y;
}

void TcgBenchUi_SetPriority(u8 priority)
{
    if (sTcgBenchArrowSpriteId < MAX_SPRITES && gSprites[sTcgBenchArrowSpriteId].inUse)
    {
        gSprites[sTcgBenchArrowSpriteId].oam.priority = priority;
        // Selection must always render in front of the Bench icon/HP/frame.
        gSprites[sTcgBenchArrowSpriteId].subpriority = TCG_BENCH_SUBPRIO_ARROW;
    }
}

static void TcgBenchUi_UpdateArrow(void)
{
    u8 side = sTcgBenchSelectedSide;
    u8 slot = sTcgBenchSelectedSlot;
    u8 boxId;
    s16 baseX, baseY;
    struct TcgBenchSlotLayout layout;

    if (slot < 1 || slot > TCG_BENCH_SLOTS || side >= NUM_BATTLE_SIDES)
    {
        if (sTcgBenchArrowSpriteId < MAX_SPRITES && gSprites[sTcgBenchArrowSpriteId].inUse)
            gSprites[sTcgBenchArrowSpriteId].invisible = TRUE;
        return;
    }

    if (!TcgBenchUi_EnsureArrowGraphics())
    {
        if (sTcgBenchArrowSpriteId < MAX_SPRITES && gSprites[sTcgBenchArrowSpriteId].inUse)
            gSprites[sTcgBenchArrowSpriteId].invisible = TRUE;
        return;
    }

    if (sTcgBenchArrowSpriteId >= MAX_SPRITES || !gSprites[sTcgBenchArrowSpriteId].inUse)
        sTcgBenchArrowSpriteId = CreateSprite(&sTcgBenchArrowTemplate, 0, 0, 0);

    if (sTcgBenchArrowSpriteId >= MAX_SPRITES)
        return;

    {
        u16 tileStart = GetSpriteTileStartByTag(TAG_TCG_BENCH_ARROW_TILE);
        u8 palNum = IndexOfSpritePaletteTag(TAG_TCG_BENCH_ARROW_PAL);

        if (tileStart == TAG_NONE || palNum == 0xFF)
        {
            gSprites[sTcgBenchArrowSpriteId].invisible = TRUE;
            return;
        }
        // A full-screen animation may free/reload the sheet in another VRAM
        // slot or reassign its OBJ palette bank; rebind both explicitly.
        gSprites[sTcgBenchArrowSpriteId].oam.tileNum = tileStart;
        gSprites[sTcgBenchArrowSpriteId].oam.paletteNum = palNum;
    }

    // Position the selector from the live bench healthbox when it exists.
    // During the opening Active choice the pair has not been created yet, so
    // use the fixed screen anchors to keep the Bench 1..3 arrows visible.
    boxId = gHealthboxSpriteIds[2 + side];
    if (boxId < MAX_SPRITES && gSprites[boxId].inUse)
    {
        baseX = gSprites[boxId].x;
        baseY = gSprites[boxId].y;
    }
    else if (side == B_SIDE_PLAYER)
    {
        baseX = TCG_BENCH_PLAYER_BASE_X;
        baseY = TCG_BENCH_PLAYER_BASE_Y;
    }
    else
    {
        baseX = TCG_BENCH_OPPONENT_BASE_X;
        baseY = TCG_BENCH_OPPONENT_BASE_Y;
    }

    TcgBenchUi_GetSlotLayout(side, slot, baseX, baseY, &layout);
    gSprites[sTcgBenchArrowSpriteId].x = layout.iconX - 6;
    gSprites[sTcgBenchArrowSpriteId].y = layout.iconY + 8;
    // Follow the Bench group's current OAM priority (0 during move animations,
    // canonical 1 otherwise) instead of a separate hardcoded layer.
    {
        u8 priority = 1;
        u8 benchFrameId = gHealthboxSpriteIds[2 + side];

        if (benchFrameId < MAX_SPRITES && gSprites[benchFrameId].inUse)
            priority = gSprites[benchFrameId].oam.priority;
        TcgBenchUi_SetPriority(priority);
    }
    gSprites[sTcgBenchArrowSpriteId].invisible = FALSE;
}

void TcgBenchUi_SetSelection(u8 side, u8 slot)
{
    sTcgBenchSelectedSide = side;
    sTcgBenchSelectedSlot = slot;
    TcgBenchUi_UpdateArrow();
}

void TcgBenchUi_HideSelection(void)
{
    sTcgBenchSelectedSlot = 0;
    TcgBenchUi_UpdateArrow();
}

void TcgBenchUi_HideActionCursor(void)
{
    if (sTcgBenchArrowSpriteId < MAX_SPRITES && gSprites[sTcgBenchArrowSpriteId].inUse)
        gSprites[sTcgBenchArrowSpriteId].invisible = TRUE;
}
