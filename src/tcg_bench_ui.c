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
    .priority = 0,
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

static EWRAM_DATA u8 sTcgBenchArrowGfx[0x40];
static EWRAM_DATA u16 sTcgBenchArrowPalette[16];
static EWRAM_DATA bool8 sTcgBenchInitialized;
static EWRAM_DATA bool8 sTcgBenchArrowSheetLoaded;
static EWRAM_DATA u8 sTcgBenchArrowSpriteId;
static EWRAM_DATA u8 sTcgBenchSelectedSide;
static EWRAM_DATA u8 sTcgBenchSelectedSlot;

static bool32 TcgBenchUi_EnsureArrowGraphics(void)
{
    struct SpriteSheet sheet;
    struct SpritePalette palette;
    u32 i;

    if (!sTcgBenchArrowSheetLoaded)
    {
        // The selector uses the original BG cursor arrow shape, but its white
        // background (colour index 1) is remapped to transparent for the OBJ
        // sprite, and a private black/grey palette replaces the bluish BG one.
        memcpy(sTcgBenchArrowGfx, (const void *)(BG_CHAR_ADDR(0) + 1 * 32), sizeof(sTcgBenchArrowGfx));
        for (i = 0; i < sizeof(sTcgBenchArrowGfx); i++)
        {
            if ((sTcgBenchArrowGfx[i] & 0x0F) == 1)
                sTcgBenchArrowGfx[i] &= 0xF0;
            if ((sTcgBenchArrowGfx[i] >> 4) == 1)
                sTcgBenchArrowGfx[i] &= 0x0F;
        }
        for (i = 0; i < 16; i++)
            sTcgBenchArrowPalette[i] = RGB(0, 0, 0);
        sTcgBenchArrowPalette[7] = RGB(26, 26, 26);
        sTcgBenchArrowPalette[9] = RGB(0, 0, 0);
        sTcgBenchArrowPalette[10] = RGB(16, 16, 16);

        sheet.data = sTcgBenchArrowGfx;
        sheet.size = sizeof(sTcgBenchArrowGfx);
        sheet.tag = TAG_TCG_BENCH_ARROW_TILE;
        LoadSpriteSheet(&sheet);

        palette.data = sTcgBenchArrowPalette;
        palette.tag = TAG_TCG_BENCH_ARROW_PAL;
        LoadSpritePalette(&palette);

        sTcgBenchArrowSheetLoaded = TRUE;
    }

    return GetSpriteTileStartByTag(TAG_TCG_BENCH_ARROW_TILE) != TAG_NONE
        && IndexOfSpritePaletteTag(TAG_TCG_BENCH_ARROW_PAL) != 0xFF;
}

void TcgBenchUi_Reset(void)
{
    if (!sTcgBenchInitialized)
    {
        sTcgBenchArrowSpriteId = MAX_SPRITES;
        sTcgBenchInitialized = TRUE;
    }
    else if (sTcgBenchArrowSpriteId < MAX_SPRITES && gSprites[sTcgBenchArrowSpriteId].inUse)
    {
        DestroySprite(&gSprites[sTcgBenchArrowSpriteId]);
        sTcgBenchArrowSpriteId = MAX_SPRITES;
    }

    sTcgBenchSelectedSide = B_SIDE_PLAYER;
    sTcgBenchSelectedSlot = 0;

    FreeSpriteTilesByTag(TAG_TCG_BENCH_ARROW_TILE);
    FreeSpritePaletteByTag(TAG_TCG_BENCH_ARROW_PAL);
    FreeMonIconPalettes();
    sTcgBenchArrowSheetLoaded = FALSE;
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
        return;

    if (sTcgBenchArrowSpriteId >= MAX_SPRITES || !gSprites[sTcgBenchArrowSpriteId].inUse)
        sTcgBenchArrowSpriteId = CreateSprite(&sTcgBenchArrowTemplate, 0, 0, 0);

    if (sTcgBenchArrowSpriteId >= MAX_SPRITES)
        return;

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
    gSprites[sTcgBenchArrowSpriteId].oam.priority = 0;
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
