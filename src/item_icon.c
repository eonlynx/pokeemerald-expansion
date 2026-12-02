#include "global.h"
#include "battle_main.h"
#include "decompress.h"
#include "graphics.h"
#include "item.h"
#include "item_icon.h"
#include "malloc.h"
#include "move.h"
#include "sprite.h"
#include "constants/items.h"

// EWRAM vars
EWRAM_DATA u8 *gItemIconDecompressionBuffer = NULL;
EWRAM_DATA u8 *gItemIcon4x4Buffer = NULL;
EWRAM_DATA static struct SpriteTemplate sItemIconTemplates[MAX_SPRITES];

static const struct OamData sOamData_ItemIcon =
{
    .y = 0,
    .affineMode = ST_OAM_AFFINE_OFF,
    .objMode = ST_OAM_OBJ_NORMAL,
    .mosaic = FALSE,
    .bpp = ST_OAM_4BPP,
    .shape = SPRITE_SHAPE(32x32),
    .x = 0,
    .matrixNum = 0,
    .size = SPRITE_SIZE(32x32),
    .tileNum = 0,
    .priority = 1,
    .paletteNum = 2,
    .affineParam = 0
};

static const union AnimCmd sSpriteAnim_ItemIcon[] =
{
    ANIMCMD_FRAME(0, 0),
    ANIMCMD_END
};

static const union AnimCmd *const sSpriteAnimTable_ItemIcon[] =
{
    sSpriteAnim_ItemIcon
};

const struct SpriteTemplate gItemIconSpriteTemplate =
{
    .tileTag = 0,
    .paletteTag = 0,
    .oam = &sOamData_ItemIcon,
    .anims = sSpriteAnimTable_ItemIcon,
};

// code
bool8 AllocItemIconTemporaryBuffers(void)
{
    gItemIconDecompressionBuffer = Alloc(0x120);
    if (gItemIconDecompressionBuffer == NULL)
        return FALSE;

    gItemIcon4x4Buffer = AllocZeroed(0x200);
    if (gItemIcon4x4Buffer == NULL)
    {
        Free(gItemIconDecompressionBuffer);
        return FALSE;
    }

    return TRUE;
}

void FreeItemIconTemporaryBuffers(void)
{
    Free(gItemIconDecompressionBuffer);
    Free(gItemIcon4x4Buffer);
}

void CopyItemIconPicTo4x4Buffer(const void *src, void *dest)
{
    u8 i;

    // The 24x24 source is expanded into a 32x32 destination in three strips.
    // Clear the full 0x200-byte tile buffer first; otherwise the rightmost
    // 8 pixels of every row keep whatever pixels were there before and show
    // up as noise around item icons in DECK/PC.
    memset(dest, 0, 0x200);

    for (i = 0; i < 3; i++)
        CpuCopy16(src + i * 96, dest + i * 128, 0x60);
}

u8 AddItemIconSprite(u16 tilesTag, u16 paletteTag, enum Item itemId)
{
    if (!AllocItemIconTemporaryBuffers())
    {
        return MAX_SPRITES;
    }
    else
    {
        u8 spriteId;
        struct SpriteSheet spriteSheet;
        struct SpritePalette spritePalette;
        struct SpriteTemplate spriteTemplate;

        DecompressDataWithHeaderWram(GetItemIconPic(itemId), gItemIconDecompressionBuffer);
        CopyItemIconPicTo4x4Buffer(gItemIconDecompressionBuffer, gItemIcon4x4Buffer);
        spriteSheet.data = gItemIcon4x4Buffer;
        spriteSheet.size = 0x200;
        spriteSheet.tag = tilesTag;
        LoadSpriteSheet(&spriteSheet);
        if (IndexOfSpriteTileTag(tilesTag) == 0xFF)
        {
            FreeItemIconTemporaryBuffers();
            return MAX_SPRITES;
        }

        spritePalette.data = GetItemIconPalette(itemId);
        spritePalette.tag = paletteTag;
        if (LoadSpritePalette(&spritePalette) == 0xFF)
        {
            FreeSpriteTilesByTag(tilesTag);
            FreeItemIconTemporaryBuffers();
            return MAX_SPRITES;
        }

        spriteTemplate = gItemIconSpriteTemplate;
        spriteTemplate.tileTag = tilesTag;
        spriteTemplate.paletteTag = paletteTag;
        spriteId = CreateSpriteUnchecked(&spriteTemplate, 0, 0, 0);
        if (spriteId < MAX_SPRITES)
        {
            sItemIconTemplates[spriteId] = spriteTemplate;
            gSprites[spriteId].template = &sItemIconTemplates[spriteId];
        }
        else
        {
            FreeSpriteTilesByTag(tilesTag);
            FreeSpritePaletteByTag(paletteTag);
        }

        FreeItemIconTemporaryBuffers();

        return spriteId;
    }
}

u8 AddCustomItemIconSprite(const struct SpriteTemplate *customSpriteTemplate, u16 tilesTag, u16 paletteTag, enum Item itemId)
{
    if (!AllocItemIconTemporaryBuffers())
    {
        return MAX_SPRITES;
    }
    else
    {
        u8 spriteId;
        struct SpriteSheet spriteSheet;
        struct SpritePalette spritePalette;
        struct SpriteTemplate spriteTemplate;

        DecompressDataWithHeaderWram(GetItemIconPic(itemId), gItemIconDecompressionBuffer);
        CopyItemIconPicTo4x4Buffer(gItemIconDecompressionBuffer, gItemIcon4x4Buffer);
        spriteSheet.data = gItemIcon4x4Buffer;
        spriteSheet.size = 0x200;
        spriteSheet.tag = tilesTag;
        LoadSpriteSheet(&spriteSheet);
        if (IndexOfSpriteTileTag(tilesTag) == 0xFF)
        {
            FreeItemIconTemporaryBuffers();
            return MAX_SPRITES;
        }

        spritePalette.data = GetItemIconPalette(itemId);
        spritePalette.tag = paletteTag;
        if (LoadSpritePalette(&spritePalette) == 0xFF)
        {
            FreeSpriteTilesByTag(tilesTag);
            FreeItemIconTemporaryBuffers();
            return MAX_SPRITES;
        }

        spriteTemplate = *customSpriteTemplate;
        spriteTemplate.tileTag = tilesTag;
        spriteTemplate.paletteTag = paletteTag;
        spriteId = CreateSpriteUnchecked(&spriteTemplate, 0, 0, 0);
        if (spriteId < MAX_SPRITES)
        {
            sItemIconTemplates[spriteId] = spriteTemplate;
            gSprites[spriteId].template = &sItemIconTemplates[spriteId];
        }
        else
        {
            FreeSpriteTilesByTag(tilesTag);
            FreeSpritePaletteByTag(paletteTag);
        }

        FreeItemIconTemporaryBuffers();

        return spriteId;
    }
}

const void *GetItemIconPic(enum Item itemId)
{
    if (itemId == ITEM_LIST_END)
        return gItemIcon_ReturnToFieldArrow; // Use last icon, the "return to field" arrow
    if (itemId >= ITEMS_COUNT)
        return gItemsInfo[0].iconPic;
    if (gItemsInfo[itemId].pocket == POCKET_TM_HM)
    {
        if (GetItemTMHMIndex(itemId) > NUM_TECHNICAL_MACHINES)
            return gItemIcon_HM;
        return gItemIcon_TM;
    }

    return gItemsInfo[itemId].iconPic;
}

const u16 *GetItemIconPalette(enum Item itemId)
{
    if (itemId == ITEM_LIST_END)
        return gItemIconPalette_ReturnToFieldArrow;
    if (itemId >= ITEMS_COUNT)
        return gItemsInfo[0].iconPalette;
    if (gItemsInfo[itemId].pocket == POCKET_TM_HM)
        return gTypesInfo[GetMoveType(GetItemTMHMMoveId(itemId))].paletteTMHM;

    return gItemsInfo[itemId].iconPalette;
}
