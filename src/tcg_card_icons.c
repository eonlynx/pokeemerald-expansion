#include "global.h"
#include "tcg.h"
#include "tcg_hand.h"
#include "tcg_card_icons.h"
#include "decompress.h"
#include "item.h"
#include "item_icon.h"
#include "palette.h"
#include "pokemon_icon.h"
#include "sprite.h"
#include "constants/items.h"

#define TAG_TCG_ITEM_PAL 55200

static EWRAM_DATA enum Item sItemPaletteItems[TCG_HAND_VISIBLE] = {0};

static u8 GetItemPalette(enum Item itemId)
{
    const u16 *pal = GetItemIconPalette(itemId);
    u8 i;

    for (i = 0; i < TCG_HAND_VISIBLE; i++)
    {
        if (sItemPaletteItems[i] == itemId
         || (sItemPaletteItems[i] != ITEM_NONE
          && memcmp(GetItemIconPalette(sItemPaletteItems[i]), pal, PLTT_SIZE_4BPP) == 0))
        {
            u8 palNum = IndexOfSpritePaletteTag(TAG_TCG_ITEM_PAL + i);
            if (palNum != 0xFF)
                return palNum;
        }
    }

    for (i = 0; i < TCG_HAND_VISIBLE; i++)
    {
        if (IndexOfSpritePaletteTag(TAG_TCG_ITEM_PAL + i) == 0xFF)
        {
            struct SpritePalette spritePalette = { pal, TAG_TCG_ITEM_PAL + i };
            u8 palNum = LoadSpritePalette(&spritePalette);
            sItemPaletteItems[i] = itemId;
            if (palNum != 0xFF)
                return palNum;
        }
    }

    // All item palette slots are busy. Reuse the closest loaded palette rather
    // than failing or corrupting another slot.
    u32 bestIndex = 0;
    u32 bestDistance = 0xFFFFFFFF;
    for (i = 0; i < TCG_HAND_VISIBLE; i++)
    {
        const u16 *other;
        u32 distance = 0;
        u32 c;

        if (sItemPaletteItems[i] == ITEM_NONE)
            continue;

        other = GetItemIconPalette(sItemPaletteItems[i]);
        for (c = 0; c < 16; c++)
        {
            s32 r1 = pal[c] & 0x1F;
            s32 g1 = (pal[c] >> 5) & 0x1F;
            s32 b1 = (pal[c] >> 10) & 0x1F;
            s32 r2 = other[c] & 0x1F;
            s32 g2 = (other[c] >> 5) & 0x1F;
            s32 b2 = (other[c] >> 10) & 0x1F;
            distance += (r1 - r2) * (r1 - r2) + (g1 - g2) * (g1 - g2) + (b1 - b2) * (b1 - b2);
        }
        if (distance < bestDistance)
        {
            bestDistance = distance;
            bestIndex = i;
        }
    }

    {
        u8 fallback = IndexOfSpritePaletteTag(TAG_TCG_ITEM_PAL + bestIndex);
        if (fallback != 0xFF)
            return fallback;
    }
    return 0;
}

void TcgCardIcon_Reset(void)
{
    u8 i;
    for (i = 0; i < TCG_HAND_VISIBLE; i++)
        sItemPaletteItems[i] = ITEM_NONE;
}

void TcgCardIcon_Free(void)
{
    u8 i;
    for (i = 0; i < TCG_HAND_VISIBLE; i++)
    {
        FreeSpritePaletteByTag(TAG_TCG_ITEM_PAL + i);
        sItemPaletteItems[i] = ITEM_NONE;
    }
    FreeMonIconPalettes();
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

        spriteId = CreateMonIconIsEgg(SPECIES_UNOWN, SpriteCallbackDummy, x, y, 1, 0, FALSE);
        if (spriteId >= MAX_SPRITES)
            return MAX_SPRITES;

        gSprites[spriteId].invisible = TRUE;
        DecompressDataWithHeaderWram(GetItemIconPic(itemId), decompBuffer);
        CopyItemIconPicTo4x4Buffer(decompBuffer, iconBuffer);
        CpuCopy32(iconBuffer, (void *)OBJ_VRAM0 + gSprites[spriteId].oam.tileNum * TILE_SIZE_4BPP, 0x200);
        gSprites[spriteId].oam.paletteNum = GetItemPalette(itemId);
        gSprites[spriteId].oam.priority = priority;
        gSprites[spriteId].invisible = FALSE;
        return spriteId;
    }

    LoadMonIconPalette(info->species);
    spriteId = CreateMonIcon(info->species, SpriteCallbackDummy, x, y, 1, 0);
    if (spriteId < MAX_SPRITES)
        gSprites[spriteId].oam.priority = priority;
    return spriteId;
}

void TcgCardIcon_DestroySprite(u8 spriteId)
{
    if (spriteId < MAX_SPRITES && gSprites[spriteId].inUse)
        FreeAndDestroyMonIconSprite(&gSprites[spriteId]);
}
