#include "global.h"
#include "tcg.h"
#include "tcg_card_icons.h"
#include "decompress.h"
#include "item.h"
#include "item_icon.h"
#include "palette.h"
#include "pokemon.h"
#include "pokemon_icon.h"
#include "sprite.h"
#include "constants/items.h"
#include "constants/pokemon_icon.h"

// One shared OBJ palette for every Trainer item icon. Item icons are remapped
// into this palette at copy time, so 20-card decks cannot exhaust the GBA's 16
// OBJ palette slots or make icons change color when a palette slot is evicted.
#define TAG_TCG_ITEM_PAL 55200
#define TCG_ITEM_PALETTE_COLORS 16
#define TCG_ITEM_PALETTE_OPAQUE_COLORS (TCG_ITEM_PALETTE_COLORS - 1)
#define TCG_ITEM_PALETTE_MAX_SAMPLES (64 * 16)

#define TCG_RGB15(r, g, b) ((u16)((r) | ((g) << 5) | ((b) << 10)))

// Trainer item icons use a bare 32x32 sprite. Creating them through
// CreateMonIconIsEgg() queued an Unown frame copy that overwrote the item art,
// and clearing that queue also dropped pending copies for the other party
// icons created in the same frame. Allocating the tiles directly avoids both.
static const struct OamData sTcgItemIconOamData =
{
    .y = 0,
    .affineMode = ST_OAM_AFFINE_OFF,
    .objMode = ST_OAM_OBJ_NORMAL,
    .bpp = ST_OAM_4BPP,
    .shape = SPRITE_SHAPE(32x32),
    .x = 0,
    .size = SPRITE_SIZE(32x32),
    .tileNum = 0,
    .priority = 1,
    .paletteNum = 0,
};

static const struct SpriteFrameImage sTcgItemIconFrame = { NULL, 0x200 };

static const struct SpriteTemplate sTcgItemIconSpriteTemplate =
{
    .tileTag = TAG_NONE,
    .paletteTag = TAG_NONE,
    .oam = &sTcgItemIconOamData,
    .anims = gDummySpriteAnimTable,
    .images = &sTcgItemIconFrame,
    .affineAnims = gDummySpriteAffineAnimTable,
    .callback = SpriteCallbackDummy,
};

struct TcgPaletteBox
{
    u16 start;
    u16 count;
    u8 rMin, rMax;
    u8 gMin, gMax;
    u8 bMin, bMax;
};

EWRAM_DATA static u16 sSharedItemPalette[TCG_ITEM_PALETTE_COLORS];
EWRAM_DATA static u16 sPaletteSamples[TCG_ITEM_PALETTE_MAX_SAMPLES];
static struct TcgPaletteBox sPaletteBoxes[TCG_ITEM_PALETTE_COLORS];
static bool8 sSharedPaletteBuilt;

static u8 TcgPaletteChannel(u16 color, u8 axis)
{
    if (axis == 0)
        return color & 0x1F;
    if (axis == 1)
        return (color >> 5) & 0x1F;
    return (color >> 10) & 0x1F;
}

static void TcgPaletteBoxUpdateBounds(struct TcgPaletteBox *box)
{
    u16 i;

    box->rMin = box->gMin = box->bMin = 31;
    box->rMax = box->gMax = box->bMax = 0;

    for (i = 0; i < box->count; i++)
    {
        u16 color = sPaletteSamples[box->start + i];
        u8 r = TcgPaletteChannel(color, 0);
        u8 g = TcgPaletteChannel(color, 1);
        u8 b = TcgPaletteChannel(color, 2);

        if (r < box->rMin) box->rMin = r;
        if (r > box->rMax) box->rMax = r;
        if (g < box->gMin) box->gMin = g;
        if (g > box->gMax) box->gMax = g;
        if (b < box->bMin) box->bMin = b;
        if (b > box->bMax) box->bMax = b;
    }
}

static u8 TcgPaletteBoxLongestAxis(const struct TcgPaletteBox *box)
{
    u8 rRange = box->rMax - box->rMin;
    u8 gRange = box->gMax - box->gMin;
    u8 bRange = box->bMax - box->bMin;

    if (rRange >= gRange && rRange >= bRange)
        return 0;
    if (gRange >= bRange)
        return 1;
    return 2;
}

static u32 TcgPaletteBoxScore(const struct TcgPaletteBox *box)
{
    u8 rRange = box->rMax - box->rMin;
    u8 gRange = box->gMax - box->gMin;
    u8 bRange = box->bMax - box->bMin;
    u8 maxRange = rRange;

    if (gRange > maxRange) maxRange = gRange;
    if (bRange > maxRange) maxRange = bRange;

    return (u32)maxRange * box->count;
}

static void TcgPaletteSortBox(const struct TcgPaletteBox *box, u8 axis)
{
    u16 i;

    for (i = 1; i < box->count; i++)
    {
        u16 value = sPaletteSamples[box->start + i];
        u8 key = TcgPaletteChannel(value, axis);
        s16 j = (s16)i - 1;

        while (j >= 0 && TcgPaletteChannel(sPaletteSamples[box->start + j], axis) > key)
        {
            sPaletteSamples[box->start + j + 1] = sPaletteSamples[box->start + j];
            j--;
        }
        sPaletteSamples[box->start + j + 1] = value;
    }
}

static void TcgCardIcon_BuildSharedPalette(void)
{
    u16 cardId;
    u32 sampleCount = 0;
    u16 boxCount = 1;
    u16 i;

    if (sSharedPaletteBuilt)
        return;

    for (cardId = 1; cardId <= gTcgCardCount && sampleCount + 15 <= TCG_ITEM_PALETTE_MAX_SAMPLES; cardId++)
    {
        const struct TcgCardInfo *info = GetTcgCardInfo(cardId);
        const u16 *pal;
        u8 c;

        if (info == NULL || info->equivItemId == ITEM_NONE)
            continue;
        if (info->cardType != CARD_TYPE_TRAINER_ITEM && info->cardType != CARD_TYPE_TRAINER_SUPPORTER)
            continue;

        pal = GetItemIconPalette(info->equivItemId);
        if (pal == NULL)
            continue;

        for (c = 1; c < TCG_ITEM_PALETTE_COLORS; c++)
            sPaletteSamples[sampleCount++] = pal[c] & 0x7FFF;
    }

    if (sampleCount == 0)
    {
        // Safe grayscale fallback if the card table is unavailable.
        sSharedItemPalette[0] = 0;
        for (i = 1; i < TCG_ITEM_PALETTE_COLORS; i++)
            sSharedItemPalette[i] = TCG_RGB15(i * 2, i * 2, i * 2);
        sSharedPaletteBuilt = TRUE;
        return;
    }

    sPaletteBoxes[0].start = 0;
    sPaletteBoxes[0].count = sampleCount;
    TcgPaletteBoxUpdateBounds(&sPaletteBoxes[0]);

    while (boxCount < TCG_ITEM_PALETTE_OPAQUE_COLORS)
    {
        u16 bestBox = 0xFFFF;
        u32 bestScore = 0;
        u16 b;

        for (b = 0; b < boxCount; b++)
        {
            u32 score;

            if (sPaletteBoxes[b].count < 2)
                continue;

            score = TcgPaletteBoxScore(&sPaletteBoxes[b]);
            if (score > bestScore)
            {
                bestScore = score;
                bestBox = b;
            }
        }

        if (bestBox == 0xFFFF)
            break;

        {
            struct TcgPaletteBox *box = &sPaletteBoxes[bestBox];
            u8 axis = TcgPaletteBoxLongestAxis(box);
            u16 mid;

            TcgPaletteSortBox(box, axis);
            mid = box->count / 2;
            if (mid == 0 || mid >= box->count)
                break;

            sPaletteBoxes[boxCount].start = box->start + mid;
            sPaletteBoxes[boxCount].count = box->count - mid;
            box->count = mid;
            TcgPaletteBoxUpdateBounds(box);
            TcgPaletteBoxUpdateBounds(&sPaletteBoxes[boxCount]);
            boxCount++;
        }
    }

    sSharedItemPalette[0] = 0;
    for (i = 0; i < TCG_ITEM_PALETTE_OPAQUE_COLORS; i++)
    {
        u32 r = 0, g = 0, b = 0;
        u16 j;

        if (i < boxCount)
        {
            for (j = 0; j < sPaletteBoxes[i].count; j++)
            {
                u16 color = sPaletteSamples[sPaletteBoxes[i].start + j];
                r += color & 0x1F;
                g += (color >> 5) & 0x1F;
                b += (color >> 10) & 0x1F;
            }
            r /= sPaletteBoxes[i].count;
            g /= sPaletteBoxes[i].count;
            b /= sPaletteBoxes[i].count;
        }

        sSharedItemPalette[i + 1] = TCG_RGB15(r, g, b);
    }

    sSharedPaletteBuilt = TRUE;
}

u8 TcgCardIcon_GetSharedItemPalette(void)
{
    u8 palNum;

    TcgCardIcon_BuildSharedPalette();

    palNum = IndexOfSpritePaletteTag(TAG_TCG_ITEM_PAL);
    if (palNum != 0xFF)
        return palNum;

    {
        struct SpritePalette spritePalette = { sSharedItemPalette, TAG_TCG_ITEM_PAL };

        palNum = LoadSpritePalette(&spritePalette);
        if (palNum == 0xFF)
            return 0xFF;
        return IndexOfSpritePaletteTag(TAG_TCG_ITEM_PAL);
    }
}

void TcgCardIcon_RemapItemIconToSharedPalette(enum Item itemId, u8 *tiles)
{
    const u16 *pal;
    u8 map[TCG_ITEM_PALETTE_COLORS];
    u8 i, j;
    u16 p;

    if (tiles == NULL)
        return;

    TcgCardIcon_BuildSharedPalette();
    pal = GetItemIconPalette(itemId);
    if (pal == NULL)
        return;

    // Index 0 is transparent in 4bpp item icons. Keep it transparent and map
    // every opaque source index to the nearest shared-atlas color.
    map[0] = 0;
    for (i = 1; i < TCG_ITEM_PALETTE_COLORS; i++)
    {
        u16 color = pal[i] & 0x7FFF;
        s32 r1 = color & 0x1F;
        s32 g1 = (color >> 5) & 0x1F;
        s32 b1 = (color >> 10) & 0x1F;
        u32 bestDistance = 0xFFFFFFFF;
        u8 bestIndex = 1;

        for (j = 1; j < TCG_ITEM_PALETTE_COLORS; j++)
        {
            u16 target = sSharedItemPalette[j];
            s32 r2 = target & 0x1F;
            s32 g2 = (target >> 5) & 0x1F;
            s32 b2 = (target >> 10) & 0x1F;
            u32 distance = (r1 - r2) * (r1 - r2)
                         + (g1 - g2) * (g1 - g2)
                         + (b1 - b2) * (b1 - b2);

            if (distance < bestDistance)
            {
                bestDistance = distance;
                bestIndex = j;
            }
        }
        map[i] = bestIndex;
    }

    for (p = 0; p < 0x200; p++)
    {
        u8 packed = tiles[p];
        tiles[p] = map[packed & 0xF] | (map[packed >> 4] << 4);
    }
}

void TcgCardIcon_Reset(void)
{
    // The palette lookup checks the live sprite-palette tag after
    // FreeAllSpritePalettes(), so there is no cached tag state to clear.
}

void TcgCardIcon_FreeSharedItemPalette(void)
{
    FreeSpritePaletteByTag(TAG_TCG_ITEM_PAL);
}

u8 TcgCardIcon_CreateSprite(u16 cardId, s16 x, s16 y, u8 priority)
{
    const struct TcgCardInfo *info = GetTcgCardInfo(cardId);
    u8 spriteId;

    if (info == NULL)
        return MAX_SPRITES;

    if (info->cardType == CARD_TYPE_TRAINER_ITEM || info->cardType == CARD_TYPE_TRAINER_SUPPORTER)
    {
        ALIGNED(4) u8 decompBuffer[0x120];
        ALIGNED(4) u8 iconBuffer[0x200];
        enum Item itemId = (info->equivItemId != ITEM_NONE) ? info->equivItemId : ITEM_POKE_BALL;
        u8 palNum;

        spriteId = CreateSpriteUnchecked(&sTcgItemIconSpriteTemplate, x, y, priority);
        if (spriteId >= MAX_SPRITES)
            return MAX_SPRITES;

        palNum = TcgCardIcon_GetSharedItemPalette();
        if (palNum == 0xFF)
        {
            DestroySprite(&gSprites[spriteId]);
            return MAX_SPRITES;
        }

        DecompressDataWithHeaderWram(GetItemIconPic(itemId), decompBuffer);
        memset(iconBuffer, 0, sizeof(iconBuffer));
        CopyItemIconPicTo4x4Buffer(decompBuffer, iconBuffer);
        TcgCardIcon_RemapItemIconToSharedPalette(itemId, iconBuffer);
        CpuCopy32(iconBuffer, (void *)OBJ_VRAM0 + gSprites[spriteId].oam.tileNum * TILE_SIZE_4BPP, 0x200);
        gSprites[spriteId].oam.paletteNum = palNum;
        gSprites[spriteId].oam.priority = priority;
        return spriteId;
    }

    {
        enum Species species = SanitizeSpeciesId(info->species);

        LoadMonIconPalette(species);
        if (IndexOfSpritePaletteTag(POKE_ICON_BASE_PAL_TAG + gSpeciesInfo[species].iconPalIndex) == 0xFF)
            return MAX_SPRITES;

        spriteId = CreateMonIcon(species, SpriteCallbackDummy, x, y, 1, 0);
        if (spriteId >= MAX_SPRITES)
            return MAX_SPRITES;
        if (IndexOfSpritePaletteTag(POKE_ICON_BASE_PAL_TAG + gSpeciesInfo[species].iconPalIndex) == 0xFF)
        {
            FreeAndDestroyMonIconSprite(&gSprites[spriteId]);
            return MAX_SPRITES;
        }
        gSprites[spriteId].oam.priority = priority;
        return spriteId;
    }
}

void TcgCardIcon_DestroySprite(u8 spriteId)
{
    if (spriteId < MAX_SPRITES && gSprites[spriteId].inUse)
        FreeAndDestroyMonIconSprite(&gSprites[spriteId]);
}
