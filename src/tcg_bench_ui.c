#include "global.h"
#include "tcg_bench_ui.h"
#include "tcg.h"
#include "tcg_card_icons.h"
#include "battle.h"
#include "palette.h"
#include "pokemon.h"
#include "pokemon_icon.h"
#include "sprite.h"
#include "string_util.h"
#include "text.h"
#include "constants/battle.h"
#include "constants/characters.h"
#include "constants/rgb.h"

#define BENCH_SLOT_WIDTH            30
#define BENCH_SLOT_ORIGIN_OFFSET_X  (-16)
#define BENCH_SLOT_ORIGIN_OFFSET_Y  (-6)
#define BENCH_ICON_OFFSET_X         0
#define BENCH_ICON_OFFSET_Y         0
#define BENCH_HP_OFFSET_X           24
#define BENCH_HP_OFFSET_Y           10

#define TCG_BENCH_SLOTS         3
#define TCG_BENCH_SLOT_WIDTH    40
#define TCG_BENCH_PANEL_WIDTH   40
#define TCG_BENCH_PANEL_HEIGHT  32
#define TCG_BENCH_PANEL_GFX     (64 * TCG_BENCH_PANEL_HEIGHT / 2)

#define TCG_BENCH_PLAYER_X      8
#define TCG_BENCH_PLAYER_Y      88
#define TCG_BENCH_OPPONENT_X    112
#define TCG_BENCH_OPPONENT_Y    0

// The live bench healthbox pair is created lazily during TCG_PHASE_BATTLE.
// Selection arrows must still land on the correct slots during the opening
// Active choice, so fall back to the same base anchors used by
// CreateTcgBenchHealthboxPair() in battle_interface.c.
#define TCG_BENCH_PLAYER_BASE_X   171
#define TCG_BENCH_PLAYER_BASE_Y   101
#define TCG_BENCH_OPPONENT_BASE_X 32
#define TCG_BENCH_OPPONENT_BASE_Y 44

#define TAG_TCG_BENCH_PANEL_TILE 55230
#define TAG_TCG_BENCH_PANEL_PAL  55231
#define TAG_TCG_BENCH_HP_PAL     55232
#define TAG_TCG_BENCH_ARROW_TILE 55233
#define TAG_TCG_BENCH_ARROW_PAL  55234

#define TCG_BENCH_HP_SPRITE_SIZE 0x40 // 16x8 4bpp

static const struct OamData sTcgBenchPanelOam =
{
    .y = 0,
    .affineMode = ST_OAM_AFFINE_OFF,
    .objMode = ST_OAM_OBJ_NORMAL,
    .mosaic = FALSE,
    .bpp = ST_OAM_4BPP,
    .shape = SPRITE_SHAPE(64x32),
    .x = 0,
    .matrixNum = 0,
    .size = SPRITE_SIZE(64x32),
    .tileNum = 0,
    .priority = 0,
    .paletteNum = 0,
    .affineParam = 0,
};

static const struct OamData sTcgBenchHpOam =
{
    .y = 0,
    .affineMode = ST_OAM_AFFINE_OFF,
    .objMode = ST_OAM_OBJ_NORMAL,
    .mosaic = FALSE,
    .bpp = ST_OAM_4BPP,
    .shape = SPRITE_SHAPE(16x8),
    .x = 0,
    .matrixNum = 0,
    .size = SPRITE_SIZE(16x8),
    .tileNum = 0,
    .priority = 0,
    .paletteNum = 0,
    .affineParam = 0,
};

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

static const u16 sTcgBenchPanelPalette[16] =
{
    [0] = RGB(0, 0, 0),
    [1] = RGB(30, 30, 20),
    [2] = RGB(4, 12, 4),
    [3] = RGB(18, 20, 12),
};

static const u16 sTcgBenchHpPalette[16] =
{
    [0] = RGB(0, 0, 0),
    [1] = RGB(31, 31, 31),
    [3] = RGB(4, 8, 4),
};

static const union TextColor sTcgBenchHpTextColor =
{
    .background = 0,
    .foreground = 1,
    .shadow = 3,
    .accent = 0,
};

static const struct SpriteTemplate sTcgBenchPanelTemplate =
{
    .tileTag = TAG_TCG_BENCH_PANEL_TILE,
    .paletteTag = TAG_TCG_BENCH_PANEL_PAL,
    .oam = &sTcgBenchPanelOam,
    .anims = NULL,
    .images = NULL,
    .affineAnims = gDummySpriteAffineAnimTable,
    .callback = SpriteCallbackDummy,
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

static EWRAM_DATA u8 sTcgBenchPanelGfx[TCG_BENCH_PANEL_GFX];
static EWRAM_DATA u8 sTcgBenchHpGfx[TCG_BENCH_HP_SPRITE_SIZE];
static EWRAM_DATA u8 sTcgBenchArrowGfx[0x40];
static EWRAM_DATA u16 sTcgBenchArrowPalette[16];

static const struct SpriteFrameImage sTcgBenchHpFrame =
{
    .data = sTcgBenchHpGfx,
    .size = TCG_BENCH_HP_SPRITE_SIZE,
};

static const struct SpriteTemplate sTcgBenchHpTemplate =
{
    .tileTag = TAG_NONE,
    .paletteTag = TAG_TCG_BENCH_HP_PAL,
    .oam = &sTcgBenchHpOam,
    .anims = NULL,
    .images = &sTcgBenchHpFrame,
    .affineAnims = gDummySpriteAffineAnimTable,
    .callback = SpriteCallbackDummy,
};

static EWRAM_DATA u8 sTcgBenchPanelSpriteIds[NUM_BATTLE_SIDES][TCG_BENCH_SLOTS];
static EWRAM_DATA u8 sTcgBenchIconSpriteIds[NUM_BATTLE_SIDES][TCG_BENCH_SLOTS];
static EWRAM_DATA u8 sTcgBenchHpSpriteIds[NUM_BATTLE_SIDES][TCG_BENCH_SLOTS];
static EWRAM_DATA u16 sTcgBenchIconCardIds[NUM_BATTLE_SIDES][TCG_BENCH_SLOTS];
static EWRAM_DATA u16 sTcgBenchIconHp[NUM_BATTLE_SIDES][TCG_BENCH_SLOTS];
static EWRAM_DATA bool8 sTcgBenchSideCreated[NUM_BATTLE_SIDES];
static EWRAM_DATA bool8 sTcgBenchPanelsCreated[NUM_BATTLE_SIDES];
static EWRAM_DATA bool8 sTcgBenchPanelsDirty[NUM_BATTLE_SIDES];
static EWRAM_DATA bool8 sTcgBenchInitialized;
static EWRAM_DATA bool8 sTcgBenchPanelSheetLoaded;
static EWRAM_DATA bool8 sTcgBenchArrowSheetLoaded;
static EWRAM_DATA bool8 sTcgBenchGraphicsReady;
static EWRAM_DATA u8 sTcgBenchArrowSpriteId;
static EWRAM_DATA u8 sTcgBenchSelectedSide;
static EWRAM_DATA u8 sTcgBenchSelectedSlot;

static void TcgBenchUi_BuildPanelGfx(void)
{
    u32 x, y;

    memset(sTcgBenchPanelGfx, 0, sizeof(sTcgBenchPanelGfx));

    for (y = 0; y < TCG_BENCH_PANEL_HEIGHT; y++)
    {
        for (x = 0; x < TCG_BENCH_PANEL_WIDTH; x++)
        {
            u8 color;
            u8 *pixel = &sTcgBenchPanelGfx[(y * 64 + x) / 2];

            if ((x < 2 || x >= TCG_BENCH_PANEL_WIDTH - 2)
             && (y < 4 || y >= TCG_BENCH_PANEL_HEIGHT - 4))
                color = 0; // rounded corners
            else if (x < 2 || x >= TCG_BENCH_PANEL_WIDTH - 2)
                color = 2;
            else
                color = 1;

            if (x & 1)
                *pixel = (*pixel & 0x0F) | (color << 4);
            else
                *pixel = (*pixel & 0xF0) | color;
        }
    }
}

static void TcgBenchUi_DestroySide(u8 side)
{
    u8 slot;

    for (slot = 0; slot < TCG_BENCH_SLOTS; slot++)
    {
        if (sTcgBenchSideCreated[side])
        {
            if (sTcgBenchPanelSpriteIds[side][slot] < MAX_SPRITES
             && gSprites[sTcgBenchPanelSpriteIds[side][slot]].inUse)
                DestroySprite(&gSprites[sTcgBenchPanelSpriteIds[side][slot]]);
            TcgCardIcon_DestroySprite(sTcgBenchIconSpriteIds[side][slot]);
            if (sTcgBenchHpSpriteIds[side][slot] < MAX_SPRITES
             && gSprites[sTcgBenchHpSpriteIds[side][slot]].inUse)
                DestroySprite(&gSprites[sTcgBenchHpSpriteIds[side][slot]]);
        }

        sTcgBenchPanelSpriteIds[side][slot] = MAX_SPRITES;
        sTcgBenchIconSpriteIds[side][slot] = MAX_SPRITES;
        sTcgBenchHpSpriteIds[side][slot] = MAX_SPRITES;
        sTcgBenchIconCardIds[side][slot] = 0;
        sTcgBenchIconHp[side][slot] = 0;
    }

    sTcgBenchSideCreated[side] = FALSE;
    sTcgBenchPanelsCreated[side] = FALSE;
    sTcgBenchPanelsDirty[side] = FALSE;
}

static void TcgBenchUi_FreeGraphics(void)
{
    FreeSpriteTilesByTag(TAG_TCG_BENCH_PANEL_TILE);
    FreeSpriteTilesByTag(TAG_TCG_BENCH_ARROW_TILE);
    FreeSpritePaletteByTag(TAG_TCG_BENCH_PANEL_PAL);
    FreeSpritePaletteByTag(TAG_TCG_BENCH_HP_PAL);
    FreeSpritePaletteByTag(TAG_TCG_BENCH_ARROW_PAL);
    FreeMonIconPalettes();

    sTcgBenchPanelSheetLoaded = FALSE;
    sTcgBenchArrowSheetLoaded = FALSE;
    sTcgBenchGraphicsReady = FALSE;
}

void TcgBenchUi_Reset(void)
{
    u8 side;

    if (!sTcgBenchInitialized)
    {
        // EWRAM starts as zero, but sprite 0 may already belong to the battle.
        // Mark every slot invalid before the first update touches them.
        for (side = 0; side < NUM_BATTLE_SIDES; side++)
            TcgBenchUi_DestroySide(side);
        sTcgBenchArrowSpriteId = MAX_SPRITES;
        sTcgBenchInitialized = TRUE;
    }
    else
    {
        for (side = 0; side < NUM_BATTLE_SIDES; side++)
            TcgBenchUi_DestroySide(side);

        if (sTcgBenchArrowSpriteId < MAX_SPRITES && gSprites[sTcgBenchArrowSpriteId].inUse)
            DestroySprite(&gSprites[sTcgBenchArrowSpriteId]);
        sTcgBenchArrowSpriteId = MAX_SPRITES;
    }

    sTcgBenchSelectedSide = B_SIDE_PLAYER;
    sTcgBenchSelectedSlot = 0;
    TcgBenchUi_FreeGraphics();
}

static bool32 TcgBenchUi_ActiveHealthboxVisible(u8 side)
{
    // The lower healthbox (bench pair) is the owner of the whole bench group.
    // The active healthbox is hidden by move animations and must not control
    // the bench panels or card icons.
    u8 id = gHealthboxSpriteIds[2 + side];

    return id < MAX_SPRITES && gSprites[id].inUse && !gSprites[id].invisible;
}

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

static bool32 TcgBenchUi_EnsureGraphics(void)
{
    struct SpriteSheet sheet;
    struct SpritePalette palette;
    bool32 arrowReady;

    if (!sTcgBenchPanelSheetLoaded)
    {
        TcgBenchUi_BuildPanelGfx();
        sheet.data = sTcgBenchPanelGfx;
        sheet.size = sizeof(sTcgBenchPanelGfx);
        sheet.tag = TAG_TCG_BENCH_PANEL_TILE;
        LoadSpriteSheet(&sheet);

        palette.data = sTcgBenchPanelPalette;
        palette.tag = TAG_TCG_BENCH_PANEL_PAL;
        LoadSpritePalette(&palette);

        palette.data = sTcgBenchHpPalette;
        palette.tag = TAG_TCG_BENCH_HP_PAL;
        LoadSpritePalette(&palette);

        sTcgBenchPanelSheetLoaded = TRUE;
    }

    arrowReady = TcgBenchUi_EnsureArrowGraphics();

    sTcgBenchGraphicsReady = GetSpriteTileStartByTag(TAG_TCG_BENCH_PANEL_TILE) != TAG_NONE
                          && IndexOfSpritePaletteTag(TAG_TCG_BENCH_PANEL_PAL) != 0xFF
                          && IndexOfSpritePaletteTag(TAG_TCG_BENCH_HP_PAL) != 0xFF
                          && arrowReady;
    return sTcgBenchGraphicsReady;
}

static u8 TcgBenchUi_SlotX(u8 side, u8 slot)
{
    u8 base = (side == B_SIDE_PLAYER) ? TCG_BENCH_PLAYER_X : TCG_BENCH_OPPONENT_X;

    return base + (slot - 1) * TCG_BENCH_SLOT_WIDTH;
}

static u8 TcgBenchUi_SlotY(u8 side)
{
    return (side == B_SIDE_PLAYER) ? TCG_BENCH_PLAYER_Y : TCG_BENCH_OPPONENT_Y;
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

static void TcgBenchUi_CreateSide(u8 side)
{
    u8 slot;

    if (sTcgBenchSideCreated[side] || !TcgBenchUi_EnsureGraphics())
        return;

    for (slot = 1; slot <= TCG_BENCH_SLOTS; slot++)
    {
        u8 x = TcgBenchUi_SlotX(side, slot);
        u8 y = TcgBenchUi_SlotY(side);
        u8 hpId;

        // HP text is created before the icon and the panel. Equal OAM
        // priorities draw in creation order, so this keeps HP in front of the
        // icon and the opaque panel behind both.
        hpId = CreateSprite(&sTcgBenchHpTemplate, x + 28, y + 28, 0);
        sTcgBenchHpSpriteIds[side][slot - 1] = hpId;
        if (hpId < MAX_SPRITES)
        {
            gSprites[hpId].invisible = TRUE;
            CpuFastFill8(0, (void *)(OBJ_VRAM0 + gSprites[hpId].oam.tileNum * TILE_SIZE_4BPP),
                         TCG_BENCH_HP_SPRITE_SIZE);
        }

        sTcgBenchIconSpriteIds[side][slot - 1] = MAX_SPRITES;
        sTcgBenchIconCardIds[side][slot - 1] = 0;
        sTcgBenchIconHp[side][slot - 1] = 0;
        sTcgBenchPanelSpriteIds[side][slot - 1] = MAX_SPRITES;
    }

    if (sTcgBenchArrowSpriteId >= MAX_SPRITES)
    {
        sTcgBenchArrowSpriteId = CreateSprite(&sTcgBenchArrowTemplate, 0, 0, 0);
        if (sTcgBenchArrowSpriteId < MAX_SPRITES)
            gSprites[sTcgBenchArrowSpriteId].invisible = TRUE;
    }

    sTcgBenchSideCreated[side] = TRUE;
    sTcgBenchPanelsCreated[side] = FALSE;
    sTcgBenchPanelsDirty[side] = TRUE;
}

static void TcgBenchUi_CreatePanels(u8 side, bool32 visible)
{
    u8 slot;

    if (sTcgBenchPanelsCreated[side] && !sTcgBenchPanelsDirty[side])
    {
        for (slot = 0; slot < TCG_BENCH_SLOTS; slot++)
            if (sTcgBenchPanelSpriteIds[side][slot] < MAX_SPRITES)
                gSprites[sTcgBenchPanelSpriteIds[side][slot]].invisible = !visible;
        return;
    }

    for (slot = 1; slot <= TCG_BENCH_SLOTS; slot++)
    {
        u8 x = TcgBenchUi_SlotX(side, slot);
        u8 y = TcgBenchUi_SlotY(side);
        u8 panelId = sTcgBenchPanelSpriteIds[side][slot - 1];

        if (panelId < MAX_SPRITES && gSprites[panelId].inUse)
            DestroySprite(&gSprites[panelId]);

        // Panels are created after the icons so equal-priority OAM entries
        // keep the icons in front while the opaque panel still covers the
        // active healthbox behind it.
        panelId = CreateSprite(&sTcgBenchPanelTemplate, x + 32, y + 16, 0);
        sTcgBenchPanelSpriteIds[side][slot - 1] = panelId;
        if (panelId < MAX_SPRITES)
            gSprites[panelId].invisible = !visible;
    }

    sTcgBenchPanelsCreated[side] = TRUE;
    sTcgBenchPanelsDirty[side] = FALSE;
}

static void TcgBenchUi_DrawHp(u8 side, u8 slot, u16 hp)
{
    u8 spriteId = sTcgBenchHpSpriteIds[side][slot - 1];
    u8 text[8];

    if (spriteId >= MAX_SPRITES || !gSprites[spriteId].inUse)
        return;

    CpuFastFill8(0, (void *)(OBJ_VRAM0 + gSprites[spriteId].oam.tileNum * TILE_SIZE_4BPP),
                 TCG_BENCH_HP_SPRITE_SIZE);

    if (hp == 0)
        return;

    ConvertIntToDecimalStringN(text, hp, STR_CONV_MODE_LEFT_ALIGN, 3);
    AddSpriteTextPrinterParameterized6(spriteId, FONT_SMALL_NARROWER, 2, 1, 0, 0,
                                       sTcgBenchHpTextColor, 0, text);
}

static void TcgBenchUi_UpdateSide(u8 side, bool32 visible)
{
    u8 slot;
    u8 trainer = (side == B_SIDE_PLAYER) ? B_TRAINER_PLAYER : B_TRAINER_OPPONENT_A;

    for (slot = 1; slot <= TCG_BENCH_SLOTS; slot++)
    {
        struct Pokemon *mon = &gParties[trainer][slot];
        u16 species = GetMonData(mon, MON_DATA_SPECIES);
        u16 hp = GetMonData(mon, MON_DATA_HP);
        u16 cardId;
        u8 panelId = sTcgBenchPanelSpriteIds[side][slot - 1];
        u8 hpId = sTcgBenchHpSpriteIds[side][slot - 1];
        u8 iconId = sTcgBenchIconSpriteIds[side][slot - 1];

        if (panelId < MAX_SPRITES && gSprites[panelId].inUse)
            gSprites[panelId].invisible = !visible;
        if (hpId < MAX_SPRITES && gSprites[hpId].inUse)
            gSprites[hpId].invisible = !visible;

        if (!visible)
        {
            // Visibility is a group property. Keep the card icon and its
            // cached card ID alive so the next show pass is instantaneous and
            // cannot lose the bench after a full-screen animation.
            if (iconId < MAX_SPRITES && gSprites[iconId].inUse)
                gSprites[iconId].invisible = TRUE;
            if (hpId < MAX_SPRITES && gSprites[hpId].inUse)
                gSprites[hpId].invisible = TRUE;
            continue;
        }

        if (species == SPECIES_NONE || hp == 0)
        {
            if (iconId < MAX_SPRITES && gSprites[iconId].inUse)
            {
                TcgCardIcon_DestroySprite(iconId);
                sTcgBenchPanelsDirty[side] = TRUE;
            }
            sTcgBenchIconSpriteIds[side][slot - 1] = MAX_SPRITES;
            sTcgBenchIconCardIds[side][slot - 1] = 0;
            sTcgBenchIconHp[side][slot - 1] = 0;
            if (hpId < MAX_SPRITES)
                TcgBenchUi_DrawHp(side, slot, 0);
            continue;
        }

        cardId = GetMonCardId(mon);
        if (cardId == 0)
            cardId = GetCardIdFromSpecies(species);

        if (cardId == 0)
        {
            if (iconId < MAX_SPRITES && gSprites[iconId].inUse)
            {
                TcgCardIcon_DestroySprite(iconId);
                sTcgBenchPanelsDirty[side] = TRUE;
            }
            sTcgBenchIconSpriteIds[side][slot - 1] = MAX_SPRITES;
            sTcgBenchIconCardIds[side][slot - 1] = 0;
            if (sTcgBenchIconHp[side][slot - 1] != hp)
            {
                sTcgBenchIconHp[side][slot - 1] = hp;
                TcgBenchUi_DrawHp(side, slot, hp);
            }
            continue;
        }

        if (iconId >= MAX_SPRITES
          || !gSprites[iconId].inUse
          || sTcgBenchIconCardIds[side][slot - 1] != cardId)
        {
            if (iconId < MAX_SPRITES && gSprites[iconId].inUse)
                TcgCardIcon_DestroySprite(iconId);

            iconId = TcgCardIcon_CreateSprite(cardId,
                                              TcgBenchUi_SlotX(side, slot) + 20,
                                              TcgBenchUi_SlotY(side) + 16,
                                              0);
            if (iconId < MAX_SPRITES)
            {
                const struct TcgCardInfo *info = GetTcgCardInfo(cardId);

                // Item art is 24x24 in a 32x32 slot; align it with the
                // full-size Pokémon icons in the bench panels.
                if (info != NULL
                 && (info->cardType == CARD_TYPE_TRAINER_ITEM || info->cardType == CARD_TYPE_TRAINER_SUPPORTER))
                {
                    gSprites[iconId].x += TCG_ITEM_ICON_OFFSET_X;
                    gSprites[iconId].y += TCG_ITEM_ICON_OFFSET_Y;
                }
            }
            sTcgBenchIconSpriteIds[side][slot - 1] = iconId;
            sTcgBenchIconCardIds[side][slot - 1] = cardId;
            sTcgBenchIconHp[side][slot - 1] = 0;
            sTcgBenchPanelsDirty[side] = TRUE;
        }

        if (iconId < MAX_SPRITES && gSprites[iconId].inUse)
        {
            gSprites[iconId].invisible = !visible;
            gSprites[iconId].oam.priority = 0;
        }

        if (sTcgBenchIconHp[side][slot - 1] != hp)
        {
            sTcgBenchIconHp[side][slot - 1] = hp;
            TcgBenchUi_DrawHp(side, slot, hp);
        }
    }

    TcgBenchUi_CreatePanels(side, visible);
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

void TcgBenchUi_Update(void)
{
    u8 side;

    if (!(gBattleTypeFlags & BATTLE_TYPE_TCG) || IsDoubleBattle())
        return;

    for (side = 0; side < NUM_BATTLE_SIDES; side++)
    {
        bool32 allowed = gTcgBattleState.phase == TCG_PHASE_CHOOSE_ACTIVE
                      || gTcgBattleState.phase == TCG_PHASE_BATTLE;
        bool32 visible = allowed && TcgBenchUi_ActiveHealthboxVisible(side);

        if (allowed)
            TcgBenchUi_CreateSide(side);

        if (sTcgBenchSideCreated[side])
            TcgBenchUi_UpdateSide(side, visible);
    }

    TcgBenchUi_UpdateArrow();
}
