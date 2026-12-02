#include "global.h"
#include "tcg.h"
#include "item.h"
#include "pokemon.h"
#include "data.h"
#include "battle.h"
#include "battle_message.h"
#include "battle_setup.h"
#include "random.h"
#include "event_data.h"
#include "pokemon_storage_system.h"
#include "string_util.h"
#include "constants/items.h"
#include "constants/species.h"
#include "constants/moves.h"
#include "constants/tcg_cards.h"
#include "constants/battle.h"
#include "constants/trainers.h"
#include "constants/flags.h"
#include "constants/opponents.h"
#include "constants/characters.h"

#include "data/tcg_cards.h"
#include "data/tcg_decks.h"
#include "data/trainer_tcg_decks.h"
#include "data/trainer_variant_decks.h"

EWRAM_DATA struct TcgBattleState gTcgBattleState = {0};

const struct TcgCardInfo *GetTcgCardInfo(u16 cardId)
{
    if (cardId == 0 || cardId > gTcgCardCount)
        return NULL;
    return &gTcgCards[cardId];
}

u8 *TcgFormatCardNumber(u16 cardId, u8 *dest)
{
    const struct TcgCardInfo *info = GetTcgCardInfo(cardId);
    if (info == NULL)
    {
        *dest++ = CHAR_HYPHEN;
        *dest++ = CHAR_HYPHEN;
        *dest++ = CHAR_HYPHEN;
        *dest = EOS;
        return dest;
    }
    u8 setCode = info->setCode;
    if (setCode >= 'A' && setCode <= 'Z')
        *dest++ = CHAR_A + (setCode - 'A');
    else
        *dest++ = CHAR_QUESTION_MARK;
    dest = ConvertIntToDecimalStringN(dest, info->setNumber, STR_CONV_MODE_LEADING_ZEROS, 2);
    *dest = EOS;
    return dest;
}

u16 GetMonCardId(const struct Pokemon *mon)
{
    return (u16)(GetMonData((struct Pokemon *)mon, MON_DATA_EXP) & 0xFFFF);
}

void SetMonCardId(struct Pokemon *mon, u16 cardId)
{
    u32 val = cardId;
    SetMonData(mon, MON_DATA_EXP, &val);
}

void CreateTempMonFromCardId(struct Pokemon *mon, u16 cardId)
{
    const struct TcgCardInfo *info = GetTcgCardInfo(cardId);
    ZeroMonData(mon);
    if (!info)
        return;

    u16 species;
    if (info->cardType == CARD_TYPE_TRAINER_ITEM || info->cardType == CARD_TYPE_TRAINER_SUPPORTER)
        species = SPECIES_UNOWN;
    else
        species = info->species != SPECIES_NONE ? info->species : SPECIES_BULBASAUR;

    CreateMon(mon, species, 1, 0, (struct OriginalTrainerId){0});

    u8 nickname[POKEMON_NAME_LENGTH + 1];
    StringCopyN(nickname, info->name, POKEMON_NAME_LENGTH);
    nickname[POKEMON_NAME_LENGTH] = EOS;
    SetMonData(mon, MON_DATA_NICKNAME, nickname);

    u16 hp = info->maxHp > 0 ? info->maxHp : 50;
    SetMonData(mon, MON_DATA_MAX_HP, &hp);
    SetMonData(mon, MON_DATA_HP, &hp);
    SetMonCardId(mon, cardId);

    if (info->isRareShiny)
    {
        bool32 isShiny = TRUE;
        SetMonData(mon, MON_DATA_IS_SHINY, &isShiny);
    }

    if (info->cardType == CARD_TYPE_TRAINER_ITEM || info->cardType == CARD_TYPE_TRAINER_SUPPORTER)
    {
        u16 none = MOVE_NONE;
        SetMonData(mon, MON_DATA_MOVE1, &none);
        SetMonData(mon, MON_DATA_MOVE2, &none);
        SetMonData(mon, MON_DATA_MOVE3, &none);
        SetMonData(mon, MON_DATA_MOVE4, &none);
        return;
    }

    // Populate combat moves from TCG Card
    u16 m1 = MOVE_NONE;
    u16 m2 = MOVE_NONE;
    u16 m3 = MOVE_NONE;
    u16 m4 = MOVE_RETREAT;
    if (info->pokemonPowerId != 0)
    {
        // Pokémon Power occupies Slot 1 (MOVE_HELPING_HAND marker)
        m1 = MOVE_HELPING_HAND;
        m2 = info->move1 != MOVE_NONE ? info->move1 : MOVE_TACKLE;
        m3 = info->move2;
    }
    else
    {
        m1 = info->move1 != MOVE_NONE ? info->move1 : MOVE_TACKLE;
        m2 = info->move2;
        m3 = MOVE_NONE;
    }

    SetMonData(mon, MON_DATA_MOVE1, &m1);
    SetMonData(mon, MON_DATA_MOVE2, &m2);
    SetMonData(mon, MON_DATA_MOVE3, &m3);
    SetMonData(mon, MON_DATA_MOVE4, &m4);

    u8 maxPp = 99;
    SetMonData(mon, MON_DATA_PP1, &maxPp);
    SetMonData(mon, MON_DATA_PP2, &maxPp);
    SetMonData(mon, MON_DATA_PP3, &maxPp);
    SetMonData(mon, MON_DATA_PP4, &maxPp);
}

u16 GetCardIdFromItemId(u16 itemId)
{
    if (itemId == ITEM_NONE)
        return 0;

    // The card table is the source of truth for 1:1 item equivalence. The
    // switch below only covers legacy items that have no explicit mapping.
    for (u16 i = 1; i <= gTcgCardCount; i++)
    {
        if (gTcgCards[i].equivItemId == itemId)
            return i;
    }

    switch (itemId)
    {
    case ITEM_POKE_DOLL:
        return CARD_CLEFAIRY_DOLL;
    case ITEM_ESCAPE_ROPE:
        return CARD_SWITCH;
    case ITEM_ITEMFINDER:
        return CARD_ITEM_FINDER;
    case ITEM_X_ATTACK:
        return CARD_PLUSPOWER;
    case ITEM_X_DEFEND:
    case ITEM_GUARD_SPEC:
        return CARD_DEFENDER;
    case ITEM_HELIX_FOSSIL:
    case ITEM_DOME_FOSSIL:
    case ITEM_OLD_AMBER:
        return CARD_MYSTERIOUS_FOSSIL;
    case ITEM_MAX_POTION:
    case ITEM_FULL_RESTORE:
        return CARD_POKEMON_CENTER;
    case ITEM_HYPER_POTION:
    case ITEM_ENERGY_ROOT:
        return CARD_SUPER_POTION;
    case ITEM_ENERGYPOWDER:
        return CARD_POTION;
    case ITEM_HEAL_POWDER:
        return CARD_FULL_HEAL;
    case ITEM_REVIVAL_HERB:
        return CARD_REVIVE;
    case ITEM_MAX_REVIVE:
        return CARD_MAX_REVIVE;
    case ITEM_ETHER:
    case ITEM_MAX_ETHER:
        return CARD_RECYCLE;
    case ITEM_ELIXIR:
    case ITEM_MAX_ELIXIR:
        return CARD_NIGHTLY_GARBAGE_RUN;
    default:
        return 0;
    }
}

u16 GetCardQuantityInBag(u16 cardId)
{
    const struct TcgCardInfo *info = GetTcgCardInfo(cardId);
    if (!info)
        return 0;

    u8 pocketId = POCKET_TCG_POKEMON;
    if (info->cardType == CARD_TYPE_TRAINER_ITEM)
        pocketId = POCKET_TCG_ITEMS;
    else if (info->cardType == CARD_TYPE_TRAINER_SUPPORTER)
        pocketId = POCKET_TCG_SUPPORTERS;

    struct BagPocket *pocket = &gBagPockets[pocketId];
    u16 total = 0;
    for (u32 i = 0; i < pocket->capacity; i++)
    {
        struct ItemSlot slot = BagPocket_GetSlotData(pocket, i);
        if (slot.itemId == (enum Item)cardId)
            total += slot.quantity;
    }
    return total;
}

u16 CountCardIdInDeck(const struct TcgDeck *deck, u16 cardId)
{
    if (!deck || cardId == 0)
        return 0;

    u16 count = 0;
    for (u32 i = 0; i < DECK_SIZE; i++)
    {
        if (deck->cards[i] == cardId)
            count++;
    }
    return count;
}

bool8 ValidateDeck(const struct TcgDeck *deck)
{
    if (!deck)
        return FALSE;

    u16 totalCards = 0;
    bool8 hasBasic = FALSE;

    for (u32 i = 0; i < DECK_SIZE; i++)
    {
        u16 cid = deck->cards[i];
        if (cid != 0)
        {
            totalCards++;
            const struct TcgCardInfo *info = GetTcgCardInfo(cid);
            if (info && info->cardType == CARD_TYPE_POKEMON_BASIC)
            {
                // TCG Pocket: Fossils are items that become basics on field, but DO NOT count as valid basic for deck building or opening hand
                if (info->species != SPECIES_NONE && cid != CARD_MYSTERIOUS_FOSSIL)
                    hasBasic = TRUE;
            }
        }
    }

    // Condition 1: Exactly 20 cards
    if (totalCards != DECK_SIZE)
        return FALSE;

    // Condition 2: Has at least 1 Basic Pokémon
    if (!hasBasic)
        return FALSE;

    // Condition 3 & 4: Sufficient bag quantity and Max 2 copies per species/name
    for (u32 i = 0; i < DECK_SIZE; i++)
    {
        u16 cid = deck->cards[i];
        if (cid == 0)
            continue;

        const struct TcgCardInfo *info = GetTcgCardInfo(cid);
        if (!info)
            return FALSE;

        // Check bag quantity
        u16 countInDeck = CountCardIdInDeck(deck, cid);
        if (countInDeck > GetCardQuantityInBag(cid))
            return FALSE;

        // Max 2 copies of the same card, including Trainer Item/Supporter cards.
        if (countInDeck > 2)
            return FALSE;

        // Check max 2 per species
        if (info->species != SPECIES_NONE)
        {
            u16 speciesCount = 0;
            for (u32 j = 0; j < DECK_SIZE; j++)
            {
                const struct TcgCardInfo *otherInfo = GetTcgCardInfo(deck->cards[j]);
                if (otherInfo && otherInfo->species == info->species)
                    speciesCount++;
            }
            if (speciesCount > 2)
                return FALSE;
        }
    }

    return TRUE;
}

void InitTcgSaveData(void)
{
    gSaveBlock1Ptr->isCurrentDeckDefault = TRUE;
    gSaveBlock1Ptr->currentDeckIndex = 0;
    gSaveBlock1Ptr->unlockedDefaultDecksMask = 0; // unlocked when the starter deck is received

    for (u32 i = 0; i < MAX_CUSTOM_DECKS; i++)
    {
        gSaveBlock1Ptr->customDecks[i].name[0] = CHAR_D;
        gSaveBlock1Ptr->customDecks[i].name[1] = CHAR_E;
        gSaveBlock1Ptr->customDecks[i].name[2] = CHAR_C;
        gSaveBlock1Ptr->customDecks[i].name[3] = CHAR_K;
        gSaveBlock1Ptr->customDecks[i].name[4] = CHAR_SPACE;
        if (i < 9)
        {
            gSaveBlock1Ptr->customDecks[i].name[5] = CHAR_1 + i;
            gSaveBlock1Ptr->customDecks[i].name[6] = EOS;
        }
        else
        {
            gSaveBlock1Ptr->customDecks[i].name[5] = CHAR_1;
            gSaveBlock1Ptr->customDecks[i].name[6] = CHAR_0 + (i - 9);
            gSaveBlock1Ptr->customDecks[i].name[7] = EOS;
        }
        gSaveBlock1Ptr->customDecks[i].wallpaper = 0;
        for (u32 j = 0; j < DECK_SIZE; j++)
            gSaveBlock1Ptr->customDecks[i].cards[j] = 0;
    }
}

u16 GetCardIdFromSpecies(u16 species)
{
    if (species == SPECIES_NONE)
        return 0;

    u16 fallbackId = 0;
    for (u16 i = 1; i <= gTcgCardCount; i++)
    {
        if (gTcgCards[i].species == species)
        {
            if (gTcgCards[i].cardType == CARD_TYPE_POKEMON_BASIC)
                return i;
            if (fallbackId == 0)
                fallbackId = i;
        }
    }
    return fallbackId;
}

u16 GetRandomCardIdFromSpecies(u16 species)
{
    if (species == SPECIES_NONE)
        return 0;

    u32 totalWeight = 0;
    for (u16 i = 1; i <= gTcgCardCount; i++)
    {
        if (gTcgCards[i].species == species && gTcgCards[i].encounterWeight > 0)
            totalWeight += gTcgCards[i].encounterWeight;
    }

    if (totalWeight == 0)
        return GetCardIdFromSpecies(species);

    u32 roll = Random() % totalWeight;
    for (u16 i = 1; i <= gTcgCardCount; i++)
    {
        if (gTcgCards[i].species != species || gTcgCards[i].encounterWeight == 0)
            continue;
        if (roll < gTcgCards[i].encounterWeight)
            return i;
        roll -= gTcgCards[i].encounterWeight;
    }

    return GetCardIdFromSpecies(species);
}

void GiveStarterDeck(u8 starterNum)
{
    u8 deckIndex;
    // FireRed PLAYER_STARTER_NUM / VAR_STARTER_MON:
    // 0 = Bulbasaur, 1 = Squirtle, 2 = Charmander.
    if (starterNum == 0)
        deckIndex = DEFAULT_DECK_BULBASAUR;
    else if (starterNum == 1)
        deckIndex = DEFAULT_DECK_SQUIRTLE;
    else
        deckIndex = DEFAULT_DECK_CHARMANDER;

    gSaveBlock1Ptr->isCurrentDeckDefault = TRUE;
    gSaveBlock1Ptr->currentDeckIndex = deckIndex;
    gSaveBlock1Ptr->unlockedDefaultDecksMask |= (1 << deckIndex);

    const struct TcgDeck *deck = &gDefaultDecks[deckIndex];
    for (u32 i = 0; i < DECK_SIZE; i++)
    {
        u16 cid = deck->cards[i];
        if (cid != 0)
            AddCardToBag(cid, 1);
    }

    // TCG Pocket has no RPG party: the deck and the Bag are the only storage.
    // Story/HM scripts read the active deck through ScrCmd_checkfieldmove().
    for (u32 i = 0; i < PARTY_SIZE; i++)
    {
        ZeroMonData(&gParties[B_TRAINER_PLAYER][i]);
        ZeroMonData(&gSaveBlock1Ptr->playerParty[i]);
    }
    gPartiesCount[B_TRAINER_PLAYER] = 0;
    gSaveBlock1Ptr->playerPartyCount = 0;

    FlagSet(FLAG_SYS_POKEMON_GET);
}

void Script_GiveStarterDeck(void)
{
    GiveStarterDeck(VarGet(VAR_STARTER_MON));
}

EWRAM_DATA static struct Pokemon sSavedOverworldParty[PARTY_SIZE] = {0};
static u8 sSavedOverworldPartyCount = 0;
static bool8 sPartyIsBackedUp = FALSE;

void RestorePlayerPartyAfterBattle(void)
{
    ResetTcgPartyMenuState();
    if (sPartyIsBackedUp)
    {
        for (u32 i = 0; i < PARTY_SIZE; i++)
        {
            gParties[B_TRAINER_PLAYER][i] = sSavedOverworldParty[i];
            gSaveBlock1Ptr->playerParty[i] = sSavedOverworldParty[i];
        }
        gPartiesCount[B_TRAINER_PLAYER] = sSavedOverworldPartyCount;
        gSaveBlock1Ptr->playerPartyCount = sSavedOverworldPartyCount;
        sPartyIsBackedUp = FALSE;
    }
}

static void PopulateBoxWithDeck(u8 boxId, const struct TcgDeck *deck)
{
    if (gPokemonStoragePtr == NULL || boxId >= TOTAL_BOXES_COUNT)
        return;

    if (deck == NULL)
    {
        StringCopyN(gPokemonStoragePtr->boxNames[boxId], COMPOUND_STRING("LOCKED"), BOX_NAME_LENGTH);
        gPokemonStoragePtr->boxNames[boxId][BOX_NAME_LENGTH] = EOS;
        gPokemonStoragePtr->boxWallpapers[boxId] = 0;
        for (u32 i = 0; i < IN_BOX_COUNT; i++)
            ZeroBoxMonData(&gPokemonStoragePtr->boxes[boxId][i]);
        return;
    }

    StringCopyN(gPokemonStoragePtr->boxNames[boxId], deck->name, BOX_NAME_LENGTH);
    gPokemonStoragePtr->boxNames[boxId][BOX_NAME_LENGTH] = EOS;
    gPokemonStoragePtr->boxWallpapers[boxId] = deck->wallpaper;

    for (u32 i = 0; i < IN_BOX_COUNT; i++)
    {
        if (i < DECK_SIZE && deck->cards[i] != 0)
        {
            u16 cid = deck->cards[i];
            const struct TcgCardInfo *info = GetTcgCardInfo(cid);
            if (info)
            {
                struct Pokemon tempMon;
                CreateTempMonFromCardId(&tempMon, cid);
                if (info->species == SPECIES_NONE)
                {
                    u16 unownSpecies = SPECIES_UNOWN_B + (i % 26);
                    SetMonData(&tempMon, MON_DATA_SPECIES, &unownSpecies);
                }
                tempMon.box.isBadEgg = FALSE;
                tempMon.box.isEgg = FALSE;
                gPokemonStoragePtr->boxes[boxId][i] = tempMon.box;
            }
            else
            {
                ZeroBoxMonData(&gPokemonStoragePtr->boxes[boxId][i]);
            }
        }
        else
        {
            ZeroBoxMonData(&gPokemonStoragePtr->boxes[boxId][i]);
        }
    }
}

void SyncCurrentDeckToBox0(void)
{
    if (gPokemonStoragePtr == NULL)
        return;

    const struct TcgDeck *deck;
    if (gSaveBlock1Ptr->isCurrentDeckDefault)
    {
        if (gSaveBlock1Ptr->currentDeckIndex >= MAX_DEFAULT_DECKS)
            gSaveBlock1Ptr->currentDeckIndex = 0;
        deck = &gDefaultDecks[gSaveBlock1Ptr->currentDeckIndex];
    }
    else
    {
        if (gSaveBlock1Ptr->currentDeckIndex >= MAX_CUSTOM_DECKS)
            gSaveBlock1Ptr->currentDeckIndex = 0;
        deck = &gSaveBlock1Ptr->customDecks[gSaveBlock1Ptr->currentDeckIndex];
    }

    PopulateBoxWithDeck(0, deck);
}

u8 GetUnlockedDefaultDeckIndexForBox(u8 boxId)
{
    if (boxId >= TOTAL_BOXES_COUNT)
        return 0xFF;

    u8 found = 0;
    for (u8 idx = 0; idx < MAX_DEFAULT_DECKS; idx++)
    {
        if (gSaveBlock1Ptr->unlockedDefaultDecksMask & (1u << idx))
        {
            if (found == boxId)
                return idx;
            found++;
        }
    }
    return 0xFF;
}

void SyncDefaultDecksToBoxes(void)
{
    if (gPokemonStoragePtr == NULL)
        return;

    EnsureStarterDeckCardsInBag();
    for (u8 boxId = 0; boxId < TOTAL_BOXES_COUNT; boxId++)
    {
        u8 deckIdx = GetUnlockedDefaultDeckIndexForBox(boxId);
        if (deckIdx < MAX_DEFAULT_DECKS)
            PopulateBoxWithDeck(boxId, &gDefaultDecks[deckIdx]);
        else
            PopulateBoxWithDeck(boxId, NULL);
    }
}

void SyncCustomDecksToBoxes(void)
{
    if (gPokemonStoragePtr == NULL)
        return;

    for (u8 boxId = 0; boxId < TOTAL_BOXES_COUNT; boxId++)
    {
        if (boxId < MAX_CUSTOM_DECKS)
            PopulateBoxWithDeck(boxId, &gSaveBlock1Ptr->customDecks[boxId]);
        else
            PopulateBoxWithDeck(boxId, NULL);
    }
}

void SaveBoxesToCustomDecks(void)
{
    if (gPokemonStoragePtr == NULL)
        return;

    for (u8 boxId = 0; boxId < MAX_CUSTOM_DECKS && boxId < TOTAL_BOXES_COUNT; boxId++)
    {
        struct TcgDeck *deck = &gSaveBlock1Ptr->customDecks[boxId];
        StringCopyN(deck->name, gPokemonStoragePtr->boxNames[boxId], BOX_NAME_LENGTH);
        deck->name[BOX_NAME_LENGTH] = EOS;
        deck->wallpaper = gPokemonStoragePtr->boxWallpapers[boxId];

        u32 writeIdx = 0;
        for (u32 pos = 0; pos < IN_BOX_COUNT; pos++)
        {
            u16 species = GetBoxMonDataAt(boxId, pos, MON_DATA_SPECIES);
            u16 cid = (u16)(GetBoxMonDataAt(boxId, pos, MON_DATA_EXP) & 0xFFFF);
            if (species != SPECIES_NONE && cid != 0 && writeIdx < DECK_SIZE)
                deck->cards[writeIdx++] = cid;
        }
        while (writeIdx < DECK_SIZE)
            deck->cards[writeIdx++] = 0;
    }
}

bool8 CanBuildDefaultDeck(u8 deckIndex)
{
    if (deckIndex >= MAX_DEFAULT_DECKS)
        return FALSE;
    return ValidateDeck(&gDefaultDecks[deckIndex]);
}

bool8 CanBuildCustomDeck(const struct TcgDeck *deck)
{
    return ValidateDeck(deck);
}

bool8 TryAddCardToCustomDeckBox(u8 boxId, u16 cardId)
{
    if (boxId >= MAX_CUSTOM_DECKS || cardId == 0)
        return FALSE;

    const struct TcgCardInfo *info = GetTcgCardInfo(cardId);
    if (!info)
        return FALSE;

    SaveBoxesToCustomDecks();
    struct TcgDeck *deck = &gSaveBlock1Ptr->customDecks[boxId];

    // Check total cards in deck < 20
    u32 count = 0;
    u32 sameCardCount = 0;
    u32 sameSpeciesCount = 0;
    for (u32 i = 0; i < DECK_SIZE; i++)
    {
        u16 cid = deck->cards[i];
        if (cid != 0)
        {
            count++;
            if (cid == cardId)
                sameCardCount++;
            const struct TcgCardInfo *other = GetTcgCardInfo(cid);
            if (info->species != SPECIES_NONE && other && other->species == info->species)
                sameSpeciesCount++;
        }
    }

    if (count >= DECK_SIZE)
        return FALSE;
    if (sameCardCount >= 2)
        return FALSE;
    if (info->species != SPECIES_NONE && sameSpeciesCount >= 2)
        return FALSE;
    if (sameCardCount + 1 > GetCardQuantityInBag(cardId))
        return FALSE;

    for (u32 i = 0; i < DECK_SIZE; i++)
    {
        if (deck->cards[i] == 0)
        {
            deck->cards[i] = cardId;
            break;
        }
    }

    PopulateBoxWithDeck(boxId, deck);
    return TRUE;
}

void EnsureStarterDeckCardsInBag(void)
{
    struct BagPocket *legPocket = &gBagPockets[POCKET_ITEMS_LEG];
    bool8 cleaned = FALSE;
    for (u32 i = 0; i < legPocket->capacity; i++)
    {
        struct ItemSlot slot = BagPocket_GetSlotData(legPocket, i);
        if (slot.itemId > ITEM_NONE && slot.itemId <= 25)
        {
            struct ItemSlot emptySlot = { .itemId = ITEM_NONE, .quantity = 0 };
            BagPocket_SetSlotData(legPocket, i, emptySlot);
            cleaned = TRUE;
        }
    }
    if (cleaned)
    {
        CompactItemsInBagPocket(POCKET_ITEMS_LEG);
    }

    // Auto-heal legacy saves that used the old, incorrect starter-deck mapping.
    // New saves are created with the correct mapping in GiveStarterDeck.

    struct BagPocket *pokePocket = &gBagPockets[POCKET_TCG_POKEMON];
    u16 cardCount = 0;
    for (u32 i = 0; i < pokePocket->capacity; i++)
    {
        struct ItemSlot slot = BagPocket_GetSlotData(pokePocket, i);
        if (slot.itemId != ITEM_NONE && slot.quantity > 0)
            cardCount += slot.quantity;
    }

    if (cardCount == 0 && (FlagGet(FLAG_SYS_POKEMON_GET) || gSaveBlock1Ptr->unlockedDefaultDecksMask != 0))
    {
        u8 deckIndex = gSaveBlock1Ptr->currentDeckIndex;
        if (deckIndex >= MAX_DEFAULT_DECKS)
            deckIndex = 0;
        const struct TcgDeck *deck = &gDefaultDecks[deckIndex];
        for (u32 i = 0; i < DECK_SIZE; i++)
        {
            u16 cid = deck->cards[i];
            if (cid != 0)
                AddCardToBag(cid, 1);
        }
    }

    // TCG Pocket has no RPG party. Do not recreate a starter Pokémon here;
    // the player's collection and deck live in the Bag and SaveBlock1 decks.
}

// TCG Pocket is a one-Active-per-side game. The engine must always run as a
// two-battler singles battle; the Bench is TCG state, never engine battlers.
// This is the single format invariant of the port. Link and recorded battles
// use the vanilla protocol and are outside the TCG format.
void TcgBattle_NormalizeFormat(void)
{
    if (gBattleTypeFlags & (BATTLE_TYPE_LINK | BATTLE_TYPE_RECORDED_LINK | BATTLE_TYPE_RECORDED))
        return;

    gBattleTypeFlags &= ~(BATTLE_TYPE_DOUBLE
                        | BATTLE_TYPE_MULTI
                        | BATTLE_TYPE_INGAME_PARTNER
                        | BATTLE_TYPE_TWO_OPPONENTS);

    gBattlersCount = 2;
    gBattlerPositions[B_BATTLER_0] = B_POSITION_PLAYER_LEFT;
    gBattlerPositions[B_BATTLER_1] = B_POSITION_OPPONENT_LEFT;
    gBattlerPositions[B_BATTLER_2] = B_POSITION_ABSENT;
    gBattlerPositions[B_BATTLER_3] = B_POSITION_ABSENT;
    gBattlerPartyIndexes[B_BATTLER_0] = 0;
    gBattlerPartyIndexes[B_BATTLER_1] = 0;
    gBattlerPartyIndexes[B_BATTLER_2] = 0;
    gBattlerPartyIndexes[B_BATTLER_3] = 0;
    gAbsentBattlerFlags = 0;
}

void InitTcgBattleState(void)
{
    memset(&gTcgBattleState, 0, sizeof(gTcgBattleState));
    ResetTcgPartyMenuState();
    ResetTcgBenchIcons();

    // Zeroed energy types would look like valid Grass energy. Use an explicit
    // "no energy generated yet" sentinel until the first Energy Zone roll.
    for (u32 i = 0; i < NUM_BATTLE_SIDES; i++)
        gTcgBattleState.lastGeneratedEnergyType[i] = NUM_ENERGY_TYPES;

    EnsureStarterDeckCardsInBag();

    if (!sPartyIsBackedUp)
    {
        for (u32 i = 0; i < PARTY_SIZE; i++)
            sSavedOverworldParty[i] = gParties[B_TRAINER_PLAYER][i];
        sSavedOverworldPartyCount = gPartiesCount[B_TRAINER_PLAYER];
        sPartyIsBackedUp = TRUE;
    }

    const struct TcgDeck *playerDeck;
    if (gSaveBlock1Ptr->isCurrentDeckDefault)
    {
        if (gSaveBlock1Ptr->currentDeckIndex >= MAX_DEFAULT_DECKS)
            gSaveBlock1Ptr->currentDeckIndex = 0;
        playerDeck = &gDefaultDecks[gSaveBlock1Ptr->currentDeckIndex];
    }
    else
    {
        if (gSaveBlock1Ptr->currentDeckIndex >= MAX_CUSTOM_DECKS)
            gSaveBlock1Ptr->currentDeckIndex = 0;
        playerDeck = &gSaveBlock1Ptr->customDecks[gSaveBlock1Ptr->currentDeckIndex];
        if (!ValidateDeck(playerDeck))
            playerDeck = &gDefaultDecks[0];
    }

    for (u32 i = 0; i < DECK_SIZE; i++)
    {
        u16 cid = playerDeck->cards[i];
        if (cid == 0)
            continue;

        const struct TcgCardInfo *info = GetTcgCardInfo(cid);
        if (!info)
            continue;

        for (u32 t = 0; t < NUM_ENERGY_TYPES; t++)
        {
            if (t != ENERGY_COLORLESS && (info->move1Cost.energyCount[t] > 0 || info->move2Cost.energyCount[t] > 0))
            {
                bool8 exists = FALSE;
                for (u32 k = 0; k < gTcgBattleState.numPlayerDeckEnergyTypes; k++)
                {
                    if (gTcgBattleState.playerDeckEnergyTypes[k] == t)
                    {
                        exists = TRUE;
                        break;
                    }
                }
                if (!exists && gTcgBattleState.numPlayerDeckEnergyTypes < NUM_ENERGY_TYPES)
                    gTcgBattleState.playerDeckEnergyTypes[gTcgBattleState.numPlayerDeckEnergyTypes++] = t;
            }
        }
    }

    if (gTcgBattleState.numPlayerDeckEnergyTypes == 0)
        gTcgBattleState.playerDeckEnergyTypes[gTcgBattleState.numPlayerDeckEnergyTypes++] = ENERGY_GRASS;

    u16 tempDeck[DECK_SIZE];
    for (u32 i = 0; i < DECK_SIZE; i++)
        tempDeck[i] = playerDeck->cards[i];

    for (s32 i = DECK_SIZE - 1; i > 0; i--)
    {
        u32 j = Random() % (i + 1);
        u16 tmp = tempDeck[i];
        tempDeck[i] = tempDeck[j];
        tempDeck[j] = tmp;
    }

    // Ensure at least one Basic Pokémon is within opening 5 cards (tempDeck[0..4])
    s32 basicIdx = -1;
    for (u32 i = 0; i < DECK_SIZE; i++)
    {
        const struct TcgCardInfo *info = GetTcgCardInfo(tempDeck[i]);
        if (info && info->cardType == CARD_TYPE_POKEMON_BASIC && info->species != SPECIES_NONE && info->cardId != CARD_MYSTERIOUS_FOSSIL && info->cardId != CARD_CLEFAIRY_DOLL)
        {
            basicIdx = i;
            break;
        }
    }

    if (basicIdx > 0)
    {
        u16 tmp = tempDeck[0];
        tempDeck[0] = tempDeck[basicIdx];
        tempDeck[basicIdx] = tmp;
    }

    // 5-card opening hand goes into playerHand[0..4]
    for (u32 i = 0; i < 5; i++)
        gTcgBattleState.playerHand[i] = tempDeck[i];
    gTcgBattleState.playerHandCount = 5;

    // Remaining 15 cards go into playerDeckRemaining[0..14]
    for (u32 i = 0; i < 15; i++)
        gTcgBattleState.playerDeckRemaining[i] = tempDeck[5 + i];
    gTcgBattleState.playerDeckRemainingCount = 15;

    // The player starts with no Pokémon on the field. During the battle intro
    // they choose the Active card from their opening hand, after the opponent's
    // send-out animation has finished.
    for (u32 i = 0; i < PARTY_SIZE; i++)
        ZeroMonData(&gParties[B_TRAINER_PLAYER][i]);
    gPartiesCount[B_TRAINER_PLAYER] = 0;
    gTcgBattleState.activeMonPlaced = FALSE;

    for (u32 i = 0; i < PARTY_SIZE; i++)
        ZeroMonData(&gTcgBattleState.playerFieldParty[i]);
    gTcgBattleState.playerFieldPartyCount = 0;

    // Coin flip determines who goes first (HEADS = player takes 1st turn)
    gTcgBattleState.firstTurnFirstPlayer = (Random() % 2 == 0);
    gTcgBattleState.currentTurnSide = gTcgBattleState.firstTurnFirstPlayer ? B_SIDE_PLAYER : B_SIDE_OPPONENT;
    gTcgBattleState.turnStarted = FALSE;
    gTcgBattleState.energyAttachedSide = 0xFF;
    gTcgBattleState.lastAttachedEnergyType[B_SIDE_PLAYER] = NUM_ENERGY_TYPES;
    gTcgBattleState.lastAttachedEnergyType[B_SIDE_OPPONENT] = NUM_ENERGY_TYPES;

    // Pre-generate preview of next energy type
    gTcgBattleState.nextGeneratedEnergyType[B_SIDE_PLAYER] =
        gTcgBattleState.playerDeckEnergyTypes[Random() % gTcgBattleState.numPlayerDeckEnergyTypes];

    if (gBattleTypeFlags & BATTLE_TYPE_TRAINER)
    {
        u8 oppCount = gPartiesCount[B_TRAINER_OPPONENT_A];
        if (oppCount == 0)
            oppCount = 1;

        for (u32 m = 0; m < oppCount; m++)
        {
            u16 oppSpecies = GetMonData(&gParties[B_TRAINER_OPPONENT_A][m], MON_DATA_SPECIES);
            u16 oppCardId = GetRandomCardIdFromSpecies(oppSpecies);
            if (oppCardId != 0)
            {
                CreateTempMonFromCardId(&gParties[B_TRAINER_OPPONENT_A][m], oppCardId);
                TcgSetFieldCardStack(B_SIDE_OPPONENT, m, oppCardId);
            }
        }

        // Also build the opponent's 20-card thematic deck for hand/deck interactions
        struct TcgDeck oppDeck;
        BuildTemporaryTrainerDeck(TRAINER_BATTLE_PARAM.opponentA, &oppDeck);

        for (s32 i = DECK_SIZE - 1; i > 0; i--)
        {
            u32 j = Random() % (i + 1);
            u16 tmp = oppDeck.cards[i];
            oppDeck.cards[i] = oppDeck.cards[j];
            oppDeck.cards[j] = tmp;
        }

        // Guarantee at least one real Basic Pokémon in the opponent's opening hand.
        s32 oppBasicIdx = -1;
        for (u32 i = 0; i < DECK_SIZE; i++)
        {
            const struct TcgCardInfo *info = GetTcgCardInfo(oppDeck.cards[i]);
            if (info && info->cardType == CARD_TYPE_POKEMON_BASIC && info->species != SPECIES_NONE
             && info->cardId != CARD_MYSTERIOUS_FOSSIL && info->cardId != CARD_CLEFAIRY_DOLL)
            {
                oppBasicIdx = i;
                break;
            }
        }
        if (oppBasicIdx > 0)
        {
            u16 tmp = oppDeck.cards[0];
            oppDeck.cards[0] = oppDeck.cards[oppBasicIdx];
            oppDeck.cards[oppBasicIdx] = tmp;
        }

        for (u32 i = 0; i < 5; i++)
            gTcgBattleState.opponentHand[i] = oppDeck.cards[i];
        gTcgBattleState.opponentHandCount = 5;
        for (u32 i = 0; i < 15; i++)
            gTcgBattleState.opponentDeckRemaining[i] = oppDeck.cards[5 + i];
        gTcgBattleState.opponentDeckRemainingCount = 15;

        for (u32 m = 0; m < oppCount; m++)
        {
            u16 cid = GetMonCardId(&gParties[B_TRAINER_OPPONENT_A][m]);
            const struct TcgCardInfo *info = GetTcgCardInfo(cid);
            if (!info) continue;
            for (u32 t = 0; t < NUM_ENERGY_TYPES; t++)
            {
                if (t != ENERGY_COLORLESS && (info->move1Cost.energyCount[t] > 0 || info->move2Cost.energyCount[t] > 0))
                {
                    bool8 exists = FALSE;
                    for (u32 k = 0; k < gTcgBattleState.numOpponentDeckEnergyTypes; k++)
                    {
                        if (gTcgBattleState.opponentDeckEnergyTypes[k] == t)
                        {
                            exists = TRUE;
                            break;
                        }
                    }
                    if (!exists && gTcgBattleState.numOpponentDeckEnergyTypes < NUM_ENERGY_TYPES)
                        gTcgBattleState.opponentDeckEnergyTypes[gTcgBattleState.numOpponentDeckEnergyTypes++] = t;
                }
            }
        }

        if (gTcgBattleState.numOpponentDeckEnergyTypes == 0)
            gTcgBattleState.opponentDeckEnergyTypes[gTcgBattleState.numOpponentDeckEnergyTypes++] = ENERGY_GRASS;

        gTcgBattleState.playerPrizeTarget = oppCount;
        // TCG Pocket asymmetric victory: the trainer must KO max(3, N) player
        // Pokémon, while the player only needs to KO the trainer's N cards.
        gTcgBattleState.opponentPrizeTarget = (oppCount > 3) ? oppCount : 3;
    }
    else
    {
        u16 wildSpecies = GetMonData(&gParties[B_TRAINER_OPPONENT_A][0], MON_DATA_SPECIES);
        u16 wildHeldItem = GetMonData(&gParties[B_TRAINER_OPPONENT_A][0], MON_DATA_HELD_ITEM);
        u16 cardId = GetRandomCardIdFromSpecies(wildSpecies);
        if (cardId != 0)
        {
            CreateTempMonFromCardId(&gParties[B_TRAINER_OPPONENT_A][0], cardId);
            TcgSetFieldCardStack(B_SIDE_OPPONENT, 0, cardId);
        }
        if (wildHeldItem != ITEM_NONE)
            SetMonData(&gParties[B_TRAINER_OPPONENT_A][0], MON_DATA_HELD_ITEM, &wildHeldItem);
        gPartiesCount[B_TRAINER_OPPONENT_A] = 1;

        const struct TcgCardInfo *info = GetTcgCardInfo(cardId);
        if (info && info->energyType != ENERGY_COLORLESS)
            gTcgBattleState.opponentDeckEnergyTypes[gTcgBattleState.numOpponentDeckEnergyTypes++] = info->energyType;
        else
            gTcgBattleState.opponentDeckEnergyTypes[gTcgBattleState.numOpponentDeckEnergyTypes++] = ENERGY_GRASS;

        gTcgBattleState.playerPrizeTarget = 1;
        gTcgBattleState.opponentPrizeTarget = 3;
    }

    gTcgBattleState.nextGeneratedEnergyType[B_SIDE_OPPONENT] =
        gTcgBattleState.opponentDeckEnergyTypes[Random() % gTcgBattleState.numOpponentDeckEnergyTypes];
}

void BeginTcgTurn(u8 side)
{
    if (side >= NUM_BATTLE_SIDES || gTcgBattleState.turnStarted)
        return;

    gTcgBattleState.turnStarted = TRUE;
    gTcgBattleState.energyAttachedSide = 0xFF;
    gTcgBattleState.retreatedThisTurn = FALSE;
    gTcgBattleState.supporterUsedBySide[side] = FALSE;

    // Goop Gas Attack blocks Pokémon Powers for one full round.
    if (gTcgBattleState.goopGasTurns > 0 && --gTcgBattleState.goopGasTurns == 0)
    {
        gTcgBattleState.goopGasActive[B_SIDE_PLAYER] = FALSE;
        gTcgBattleState.goopGasActive[B_SIDE_OPPONENT] = FALSE;
    }

    // TCG Pocket: draw one card at the start of every turn, including Turn 1.
    if (side == B_SIDE_PLAYER)
        DrawCardForPlayer();
    else
        DrawCardForOpponent();

    GenerateTurnEnergy(side);

    // The opponent always attaches its generated energy to its Active Pokémon.
    if (side == B_SIDE_OPPONENT && gTcgBattleState.energyAvailable[B_SIDE_OPPONENT])
        AttachTurnEnergyToSlot(B_SIDE_OPPONENT, 0);

    // Wild Pokémon use a miniature deck and need enough Energy to use their
    // cheapest attack on their first active turn. Trainers still use one
    // Energy per turn. If the wild Pokémon goes first, it gets no Energy.
    if (side == B_SIDE_OPPONENT
     && !(gBattleTypeFlags & BATTLE_TYPE_TRAINER)
     && !gTcgBattleState.wildOpeningEnergyDone
     && !(gBattleTurnCounter == 0 && !gTcgBattleState.firstTurnFirstPlayer))
    {
        gTcgBattleState.wildOpeningEnergyDone = TRUE;
        enum BattlerId opp = GetBattlerAtPosition(B_POSITION_OPPONENT_LEFT);
        const struct TcgCardInfo *info = GetTcgCardInfo(GetMonCardId(GetBattlerMon(opp)));
        if (info != NULL)
        {
            u8 moveSlot = (info->pokemonPowerId != 0) ? 1 : 0;
            const struct TcgAttackCost *cost = GetTcgMoveCost(info, moveSlot);
            if (cost != NULL)
            {
                u16 totalCost = 0;
                u8 dominantType = info->energyType;
                for (u8 t = 0; t < NUM_ENERGY_TYPES; t++)
                {
                    totalCost += cost->energyCount[t];
                    if (t != ENERGY_COLORLESS && cost->energyCount[t] > 0)
                        dominantType = t;
                }
                if (dominantType >= NUM_ENERGY_TYPES)
                    dominantType = ENERGY_COLORLESS;
                while (gTcgBattleState.slotEnergyCount[B_SIDE_OPPONENT][0] < totalCost)
                {
                    gTcgBattleState.slotEnergyByType[B_SIDE_OPPONENT][0][dominantType]++;
                    gTcgBattleState.slotEnergyCount[B_SIDE_OPPONENT][0]++;
                }
                gTcgBattleState.activeEnergyCount[opp] = gTcgBattleState.slotEnergyCount[B_SIDE_OPPONENT][0];
            }
        }
    }
}

void GenerateTurnEnergy(u8 side)
{
    if (side >= NUM_BATTLE_SIDES)
        return;

    // Only the player going first misses the Energy Zone on the first turn.
    // The player going second has a normal first turn.
    if (gBattleTurnCounter == 0
     && ((side == B_SIDE_PLAYER) == (gTcgBattleState.firstTurnFirstPlayer != 0)))
        return;

    if (side == B_SIDE_PLAYER)
    {
        if (gTcgBattleState.numPlayerDeckEnergyTypes == 0)
            return;

        u8 chosenType = gTcgBattleState.nextGeneratedEnergyType[B_SIDE_PLAYER];
        if (chosenType >= NUM_ENERGY_TYPES)
            chosenType = gTcgBattleState.playerDeckEnergyTypes[Random() % gTcgBattleState.numPlayerDeckEnergyTypes];

        gTcgBattleState.lastGeneratedEnergyType[B_SIDE_PLAYER] = chosenType;
        gTcgBattleState.nextGeneratedEnergyType[B_SIDE_PLAYER] =
            gTcgBattleState.playerDeckEnergyTypes[Random() % gTcgBattleState.numPlayerDeckEnergyTypes];
        gTcgBattleState.energyAvailable[B_SIDE_PLAYER] = TRUE;
    }
    else
    {
        if (gTcgBattleState.numOpponentDeckEnergyTypes == 0)
            return;

        u8 chosenType = gTcgBattleState.nextGeneratedEnergyType[B_SIDE_OPPONENT];
        if (chosenType >= NUM_ENERGY_TYPES)
            chosenType = gTcgBattleState.opponentDeckEnergyTypes[Random() % gTcgBattleState.numOpponentDeckEnergyTypes];

        gTcgBattleState.lastGeneratedEnergyType[B_SIDE_OPPONENT] = chosenType;
        gTcgBattleState.nextGeneratedEnergyType[B_SIDE_OPPONENT] =
            gTcgBattleState.opponentDeckEnergyTypes[Random() % gTcgBattleState.numOpponentDeckEnergyTypes];
        gTcgBattleState.energyAvailable[B_SIDE_OPPONENT] = TRUE;
    }
}

void AttachTurnEnergyToSlot(u8 side, u8 slot)
{
    if (side >= NUM_BATTLE_SIDES || slot >= PARTY_SIZE)
        return;
    if (!gTcgBattleState.energyAvailable[side])
        return;

    u8 energyType = gTcgBattleState.lastGeneratedEnergyType[side];
    if (energyType >= NUM_ENERGY_TYPES)
        energyType = ENERGY_COLORLESS;

    gTcgBattleState.energyAvailable[side] = FALSE;
    gTcgBattleState.energyAttachedSide = side;
    gTcgBattleState.lastAttachedEnergyType[side] = energyType;

    gTcgBattleState.slotEnergyCount[side][slot]++;
    gTcgBattleState.slotEnergyByType[side][slot][energyType]++;

    if (slot == 0)
    {
        u8 battler = GetBattlerAtPosition(side == B_SIDE_PLAYER ? B_POSITION_PLAYER_LEFT : B_POSITION_OPPONENT_LEFT);
        if (battler < gBattlersCount)
            gTcgBattleState.activeEnergyCount[battler] = gTcgBattleState.slotEnergyCount[side][0];
    }
}

void DiscardEnergyFromSlot(u8 side, u8 slot, u8 count)
{
    if (side >= NUM_BATTLE_SIDES || slot >= PARTY_SIZE || count == 0)
        return;

    for (u8 c = 0; c < count; c++)
    {
        if (gTcgBattleState.slotEnergyCount[side][slot] == 0)
            break;

        gTcgBattleState.slotEnergyCount[side][slot]--;
        for (u8 t = 0; t < NUM_ENERGY_TYPES; t++)
        {
            if (gTcgBattleState.slotEnergyByType[side][slot][t] > 0)
            {
                gTcgBattleState.slotEnergyByType[side][slot][t]--;
                break;
            }
        }
    }

    if (slot == 0)
    {
        u8 battler = GetBattlerAtPosition(side == B_SIDE_PLAYER ? B_POSITION_PLAYER_LEFT : B_POSITION_OPPONENT_LEFT);
        if (battler < gBattlersCount)
            gTcgBattleState.activeEnergyCount[battler] = gTcgBattleState.slotEnergyCount[side][0];
    }
}

void TcgSetFieldCardStack(u8 side, u8 slot, u16 cardId)
{
    if (side >= NUM_BATTLE_SIDES || slot >= MAX_FIELD_POKEMON)
        return;
    memset(gTcgBattleState.fieldCardStack[side][slot], 0, sizeof(gTcgBattleState.fieldCardStack[side][slot]));
    gTcgBattleState.fieldCardStack[side][slot][0] = cardId;
    gTcgBattleState.fieldCardDepth[side][slot] = (cardId != 0) ? 1 : 0;
}

void TcgPushFieldCard(u8 side, u8 slot, u16 cardId)
{
    if (side >= NUM_BATTLE_SIDES || slot >= MAX_FIELD_POKEMON || cardId == 0)
        return;
    u8 depth = gTcgBattleState.fieldCardDepth[side][slot];
    if (depth == 0)
    {
        TcgSetFieldCardStack(side, slot, cardId);
        return;
    }
    if (depth >= 3)
        depth = 2;
    gTcgBattleState.fieldCardStack[side][slot][depth] = cardId;
    gTcgBattleState.fieldCardDepth[side][slot] = depth + 1;
}

u16 TcgPopFieldCard(u8 side, u8 slot)
{
    if (side >= NUM_BATTLE_SIDES || slot >= MAX_FIELD_POKEMON)
        return 0;
    u8 depth = gTcgBattleState.fieldCardDepth[side][slot];
    if (depth == 0)
        return 0;
    u16 cardId = gTcgBattleState.fieldCardStack[side][slot][depth - 1];
    gTcgBattleState.fieldCardDepth[side][slot] = depth - 1;
    return cardId;
}

u16 TcgPeekFieldUnderCard(u8 side, u8 slot)
{
    if (side >= NUM_BATTLE_SIDES || slot >= MAX_FIELD_POKEMON)
        return 0;
    u8 depth = gTcgBattleState.fieldCardDepth[side][slot];
    if (depth < 2)
        return 0;
    return gTcgBattleState.fieldCardStack[side][slot][depth - 2];
}

void TcgClearFieldCardStack(u8 side, u8 slot)
{
    if (side >= NUM_BATTLE_SIDES || slot >= MAX_FIELD_POKEMON)
        return;
    memset(gTcgBattleState.fieldCardStack[side][slot], 0, sizeof(gTcgBattleState.fieldCardStack[side][slot]));
    gTcgBattleState.fieldCardDepth[side][slot] = 0;
}

void SwapSlotEnergies(u8 side, u8 slotA, u8 slotB)
{
    if (side >= NUM_BATTLE_SIDES || slotA >= PARTY_SIZE || slotB >= PARTY_SIZE || slotA == slotB)
        return;

    u8 tmpCount = gTcgBattleState.slotEnergyCount[side][slotA];
    gTcgBattleState.slotEnergyCount[side][slotA] = gTcgBattleState.slotEnergyCount[side][slotB];
    gTcgBattleState.slotEnergyCount[side][slotB] = tmpCount;

    for (u8 t = 0; t < NUM_ENERGY_TYPES; t++)
    {
        u8 tmpType = gTcgBattleState.slotEnergyByType[side][slotA][t];
        gTcgBattleState.slotEnergyByType[side][slotA][t] = gTcgBattleState.slotEnergyByType[side][slotB][t];
        gTcgBattleState.slotEnergyByType[side][slotB][t] = tmpType;
    }

    for (u8 c = 0; c < 3; c++)
    {
        u16 tmpCard = gTcgBattleState.fieldCardStack[side][slotA][c];
        gTcgBattleState.fieldCardStack[side][slotA][c] = gTcgBattleState.fieldCardStack[side][slotB][c];
        gTcgBattleState.fieldCardStack[side][slotB][c] = tmpCard;
    }
    u8 tmpDepth = gTcgBattleState.fieldCardDepth[side][slotA];
    gTcgBattleState.fieldCardDepth[side][slotA] = gTcgBattleState.fieldCardDepth[side][slotB];
    gTcgBattleState.fieldCardDepth[side][slotB] = tmpDepth;

    if (side == B_SIDE_PLAYER)
    {
        u8 tmpPlaced = gTcgBattleState.turnMonPlaced[slotA];
        gTcgBattleState.turnMonPlaced[slotA] = gTcgBattleState.turnMonPlaced[slotB];
        gTcgBattleState.turnMonPlaced[slotB] = tmpPlaced;

        u8 tmpEvolved = gTcgBattleState.turnMonEvolved[slotA];
        gTcgBattleState.turnMonEvolved[slotA] = gTcgBattleState.turnMonEvolved[slotB];
        gTcgBattleState.turnMonEvolved[slotB] = tmpEvolved;
    }

    u8 battler = GetBattlerAtPosition(side == B_SIDE_PLAYER ? B_POSITION_PLAYER_LEFT : B_POSITION_OPPONENT_LEFT);
    if (battler < gBattlersCount)
        gTcgBattleState.activeEnergyCount[battler] = gTcgBattleState.slotEnergyCount[side][0];
}

bool8 HasEnoughEnergyForAttack(u8 side, u8 slot, const struct TcgAttackCost *cost)
{
    if (!cost || side >= NUM_BATTLE_SIDES || slot >= PARTY_SIZE)
        return TRUE;

    u8 totalRequired = 0;
    for (u32 t = 0; t < NUM_ENERGY_TYPES; t++)
    {
        u8 req = cost->energyCount[t];
        totalRequired += req;
        if (t != ENERGY_COLORLESS && req > 0)
        {
            // Charizard Energy Burn allows all energies to count as Fire
            u16 activeCid = (side == B_SIDE_PLAYER) ? GetMonCardId(&gParties[B_TRAINER_PLAYER][slot]) : GetMonCardId(&gParties[B_TRAINER_OPPONENT_A][slot]);
            if (activeCid == CARD_CHARIZARD && t == ENERGY_FIRE)
                continue;
            if (gTcgBattleState.slotEnergyByType[side][slot][t] < req)
                return FALSE;
        }
    }

    return (gTcgBattleState.slotEnergyCount[side][slot] >= totalRequired);
}

const struct TcgAttackCost *GetTcgMoveCost(const struct TcgCardInfo *info, u8 moveSlot)
{
    if (info == NULL)
        return NULL;

    if (info->pokemonPowerId != 0)
    {
        if (moveSlot == 1 && info->move1 != MOVE_NONE)
            return &info->move1Cost;
        if (moveSlot == 2 && info->move2 != MOVE_NONE)
            return &info->move2Cost;
        return NULL;
    }

    if (moveSlot == 0 && info->move1 != MOVE_NONE)
        return &info->move1Cost;
    if (moveSlot == 1 && info->move2 != MOVE_NONE)
        return &info->move2Cost;
    return NULL;
}

u8 GetTcgBestAffordableMove(u8 side, u8 slot, u16 *outDamage)
{
    if (outDamage != NULL)
        *outDamage = 0;
    if (side >= NUM_BATTLE_SIDES || slot >= PARTY_SIZE)
        return 0xFF;

    struct Pokemon *mon = (side == B_SIDE_PLAYER) ? &gParties[B_TRAINER_PLAYER][slot] : &gParties[B_TRAINER_OPPONENT_A][slot];
    u16 cardId = GetMonCardId(mon);
    const struct TcgCardInfo *info = GetTcgCardInfo(cardId);
    if (info == NULL)
        return 0xFF;

    u8 bestSlot = 0xFF;
    u16 bestDamage = 0;
    for (u8 moveSlot = 0; moveSlot < MAX_MON_MOVES; moveSlot++)
    {
        const struct TcgAttackCost *cost = GetTcgMoveCost(info, moveSlot);
        if (cost == NULL)
            continue;
        if (!HasEnoughEnergyForAttack(side, slot, cost))
            continue;

        u16 damage;
        if (info->pokemonPowerId != 0)
            damage = (moveSlot == 1) ? info->move1Damage : info->move2Damage;
        else
            damage = (moveSlot == 0) ? info->move1Damage : info->move2Damage;

        if (bestSlot == 0xFF || damage > bestDamage)
        {
            bestSlot = moveSlot;
            bestDamage = damage;
        }
    }

    if (outDamage != NULL)
        *outDamage = bestDamage;
    return bestSlot;
}

void RecordDiscardedCard(u8 side, u16 cardId)
{
    if (cardId == 0)
        return;

    if (side == B_SIDE_PLAYER)
    {
        if (gTcgBattleState.playerDiscardCount < DECK_SIZE)
            gTcgBattleState.playerDiscardPile[gTcgBattleState.playerDiscardCount++] = cardId;
    }
    else
    {
        if (gTcgBattleState.opponentDiscardCount < DECK_SIZE)
            gTcgBattleState.opponentDiscardPile[gTcgBattleState.opponentDiscardCount++] = cardId;
    }
}

static void TcgDiscardFaintedSlot(u8 side, u8 slot, struct Pokemon *party)
{
    u16 cardId = GetMonCardId(&party[slot]);
    const struct TcgCardInfo *info = GetTcgCardInfo(cardId);
    u8 points = (cardId == CARD_CLEFAIRY_DOLL) ? 0 : ((info != NULL && info->isRareShiny) ? 2 : 1);

    // Discard the whole evolution stack, not only the top card.
    u8 depth = gTcgBattleState.fieldCardDepth[side][slot];
    if (depth > 0)
    {
        for (u8 i = 0; i < depth; i++)
            RecordDiscardedCard(side, gTcgBattleState.fieldCardStack[side][slot][i]);
    }
    else
    {
        RecordDiscardedCard(side, cardId);
    }
    TcgClearFieldCardStack(side, slot);
    DiscardEnergyFromSlot(side, slot, 99);

    if (points > 0)
    {
        if (side == B_SIDE_PLAYER)
            gTcgBattleState.opponentPrizePoints += points;
        else
            gTcgBattleState.playerPrizePoints += points;
    }

    ZeroMonData(&party[slot]);
}

// Trainer cards and Pokémon Powers can deal damage outside a move script. The
// normal faint handler only runs at end of turn / before the first turn, so a
// 0-HP Active would otherwise leave the action menu stuck. Resolve those faints
// immediately, award prizes and promote the first living Bench Pokémon.
void TcgHandleDirectFaints(void)
{
    for (u8 side = 0; side < NUM_BATTLE_SIDES; side++)
    {
        struct Pokemon *party = (side == B_SIDE_PLAYER) ? gParties[B_TRAINER_PLAYER] : gParties[B_TRAINER_OPPONENT_A];
        u8 *partyCount = (side == B_SIDE_PLAYER) ? &gPartiesCount[B_TRAINER_PLAYER] : &gPartiesCount[B_TRAINER_OPPONENT_A];

        for (u8 slot = 0; slot < MAX_FIELD_POKEMON; slot++)
        {
            if (GetMonData(&party[slot], MON_DATA_SPECIES) == SPECIES_NONE
             || GetMonData(&party[slot], MON_DATA_HP) != 0)
                continue;

            u8 promote = 0xFF;
            if (slot == 0)
            {
                for (u8 bench = 1; bench < MAX_FIELD_POKEMON; bench++)
                {
                    if (GetMonData(&party[bench], MON_DATA_SPECIES) != SPECIES_NONE
                     && GetMonData(&party[bench], MON_DATA_HP) > 0)
                    {
                        promote = bench;
                        break;
                    }
                }
            }

            TcgDiscardFaintedSlot(side, slot, party);

            if (slot == 0)
            {
                if (promote != 0xFF)
                {
                    struct Pokemon promoted = party[promote];
                    ZeroMonData(&party[promote]);
                    party[0] = promoted;
                    SwapSlotEnergies(side, 0, promote);

                    // Keep the engine's battler struct in sync with the promoted
                    // card so the end-of-turn faint handler does not replay the
                    // faint and ask for a replacement that is already in play.
                    enum BattlerId activeBattler = (side == B_SIDE_PLAYER)
                        ? GetBattlerAtPosition(B_POSITION_PLAYER_LEFT)
                        : GetBattlerAtPosition(B_POSITION_OPPONENT_LEFT);
                    if (activeBattler < gBattlersCount)
                    {
                        PokemonToBattleMon(&party[0], &gBattleMons[activeBattler]);
                        gBattleStruct->battlerState[activeBattler].hpOnSwitchout = gBattleMons[activeBattler].hp;
                        gAbsentBattlerFlags &= ~(1u << activeBattler);
                    }
                }
                else
                {
                    gBattleOutcome |= (side == B_SIDE_PLAYER) ? B_OUTCOME_LOST : B_OUTCOME_WON;
                }
            }
        }

        u8 count = 0;
        for (u8 slot = 0; slot < MAX_FIELD_POKEMON; slot++)
        {
            if (GetMonData(&party[slot], MON_DATA_SPECIES) != SPECIES_NONE)
                count = slot + 1;
        }
        *partyCount = count;
    }

    if (gTcgBattleState.playerPrizePoints >= gTcgBattleState.playerPrizeTarget)
        gBattleOutcome |= B_OUTCOME_WON;
    if (gTcgBattleState.opponentPrizePoints >= gTcgBattleState.opponentPrizeTarget)
        gBattleOutcome |= B_OUTCOME_LOST;
}

bool8 TcgRestoreInitialActive(void)
{
    if (gTcgBattleState.activeMonPlaced || gTcgBattleState.initialActiveCardId == 0)
        return FALSE;

    u16 cardId = gTcgBattleState.initialActiveCardId;
    const struct TcgCardInfo *info = GetTcgCardInfo(cardId);
    if (info == NULL || info->cardType != CARD_TYPE_POKEMON_BASIC
     || cardId == CARD_MYSTERIOUS_FOSSIL || cardId == CARD_CLEFAIRY_DOLL)
        return FALSE;

    CreateTempMonFromCardId(&gParties[B_TRAINER_PLAYER][0], cardId);
    CreateTempMonFromCardId(&gTcgBattleState.playerFieldParty[0], cardId);
    TcgSetFieldCardStack(B_SIDE_PLAYER, 0, cardId);
    gPartiesCount[B_TRAINER_PLAYER] = 1;
    gTcgBattleState.playerFieldPartyCount = 1;
    gTcgBattleState.activeMonPlaced = TRUE;
    return TRUE;
}

void TcgApplyPendingSwitchDamage(void)
{
    u8 side = gTcgBattleState.pendingSwitchDamageSide;
    u8 slot = gTcgBattleState.pendingSwitchDamageSlot;
    u8 amount = gTcgBattleState.pendingSwitchDamageAmount;

    if (amount == 0)
        return;

    gTcgBattleState.pendingSwitchDamageSide = 0;
    gTcgBattleState.pendingSwitchDamageSlot = 0;
    gTcgBattleState.pendingSwitchDamageAmount = 0;

    if (side >= NUM_BATTLE_SIDES || slot >= MAX_FIELD_POKEMON)
        return;

    struct Pokemon *party = (side == B_SIDE_PLAYER) ? gParties[B_TRAINER_PLAYER] : gParties[B_TRAINER_OPPONENT_A];
    u16 hp = GetMonData(&party[slot], MON_DATA_HP);
    if (GetMonData(&party[slot], MON_DATA_SPECIES) == SPECIES_NONE || hp == 0)
        return;

    hp = (hp > amount) ? (hp - amount) : 0;
    SetMonData(&party[slot], MON_DATA_HP, &hp);
    if (slot == 0)
    {
        enum BattlerId battler = GetBattlerAtPosition(side == B_SIDE_PLAYER
            ? B_POSITION_PLAYER_LEFT : B_POSITION_OPPONENT_LEFT);
        if (battler < gBattlersCount)
            gBattleMons[battler].hp = hp;
    }

    BattlePutTextOnWindow(COMPOUND_STRING("Sinkhole: 20 damage!"), B_WIN_MSG);
    TcgHandleDirectFaints();
}

bool8 DrawCardForPlayer(void)
{
    if (gTcgBattleState.playerDeckRemainingCount == 0)
        return FALSE; // TCG Pocket: no deck-out loss
    if (gTcgBattleState.playerHandCount >= 10)
        return FALSE; // Cards stay in the deck when the hand is full

    u16 drawn = gTcgBattleState.playerDeckRemaining[0];
    for (u32 i = 0; i + 1 < gTcgBattleState.playerDeckRemainingCount; i++)
        gTcgBattleState.playerDeckRemaining[i] = gTcgBattleState.playerDeckRemaining[i + 1];
    gTcgBattleState.playerDeckRemaining[gTcgBattleState.playerDeckRemainingCount - 1] = 0;
    gTcgBattleState.playerDeckRemainingCount--;

    gTcgBattleState.playerHand[gTcgBattleState.playerHandCount++] = drawn;
    return TRUE;
}

bool8 DrawCardForOpponent(void)
{
    if (gTcgBattleState.opponentDeckRemainingCount == 0)
        return FALSE;
    if (gTcgBattleState.opponentHandCount >= 10)
        return FALSE;

    u16 drawn = gTcgBattleState.opponentDeckRemaining[0];
    for (u32 i = 0; i + 1 < gTcgBattleState.opponentDeckRemainingCount; i++)
        gTcgBattleState.opponentDeckRemaining[i] = gTcgBattleState.opponentDeckRemaining[i + 1];
    gTcgBattleState.opponentDeckRemaining[gTcgBattleState.opponentDeckRemainingCount - 1] = 0;
    gTcgBattleState.opponentDeckRemainingCount--;

    gTcgBattleState.opponentHand[gTcgBattleState.opponentHandCount++] = drawn;
    return TRUE;
}

void RemoveCardFromPlayerHandAt(u8 handIndex)
{
    if (handIndex >= gTcgBattleState.playerHandCount)
        return;

    for (u32 i = handIndex; i + 1 < gTcgBattleState.playerHandCount; i++)
        gTcgBattleState.playerHand[i] = gTcgBattleState.playerHand[i + 1];
    gTcgBattleState.playerHand[gTcgBattleState.playerHandCount - 1] = 0;
    gTcgBattleState.playerHandCount--;

    if (gTcgBattleState.handScrollOffset > 0 && gTcgBattleState.handScrollOffset + 6 > gTcgBattleState.playerHandCount)
        gTcgBattleState.handScrollOffset--;
}

static void TcgHealFieldParty(struct Pokemon *party, u16 amount, bool8 updateBattleMons)
{
    for (u8 slot = 0; slot < MAX_FIELD_POKEMON; slot++)
    {
        u16 species = GetMonData(&party[slot], MON_DATA_SPECIES);
        u16 hp = GetMonData(&party[slot], MON_DATA_HP);
        if (species == SPECIES_NONE || hp == 0)
            continue;
        u16 maxHp = GetMonData(&party[slot], MON_DATA_MAX_HP);
        u16 newHp = (hp + amount > maxHp) ? maxHp : hp + amount;
        if (newHp == hp)
            continue;
        SetMonData(&party[slot], MON_DATA_HP, &newHp);
        if (slot == 0 && updateBattleMons)
        {
            enum BattlerId battler = GetBattlerAtPosition(B_POSITION_PLAYER_LEFT);
            if (battler < gBattlersCount)
                gBattleMons[battler].hp = newHp;
        }
    }
}

bool8 TryPlaceOrEvolveFromHand(u8 handIndex, u8 *outFieldSlot, bool8 *outEvolved)
{
    if (handIndex >= gTcgBattleState.playerHandCount)
        return FALSE;

    u16 cardId = gTcgBattleState.playerHand[handIndex];
    const struct TcgCardInfo *info = GetTcgCardInfo(cardId);
    if (!info)
        return FALSE;

    if (outEvolved)
        *outEvolved = FALSE;

    struct Pokemon *fieldParty = gTcgBattleState.viewingHandInPartyMenu ? gTcgBattleState.playerFieldParty : gParties[B_TRAINER_PLAYER];
    u8 *fieldPartyCount = gTcgBattleState.viewingHandInPartyMenu ? &gTcgBattleState.playerFieldPartyCount : &gPartiesCount[B_TRAINER_PLAYER];

    // 1. Basic Pokémon (or Mysterious Fossil / Clefairy Doll)
    if (info->cardType == CARD_TYPE_POKEMON_BASIC || cardId == CARD_MYSTERIOUS_FOSSIL || cardId == CARD_CLEFAIRY_DOLL)
    {
        if (!gTcgBattleState.activeMonPlaced)
        {
            if (cardId == CARD_MYSTERIOUS_FOSSIL || cardId == CARD_CLEFAIRY_DOLL)
                return FALSE; // Cannot start battle with a fossil/doll as initial Active
            CreateTempMonFromCardId(&fieldParty[0], cardId);
            TcgSetFieldCardStack(B_SIDE_PLAYER, 0, cardId);
            *fieldPartyCount = 1;
            gTcgBattleState.activeMonPlaced = TRUE;
            gTcgBattleState.initialActiveCardId = cardId;
            MarkMonPlaced(0);
            if (info->pokemonPowerId == 57) // Healing Wind: heal each own Pokémon when played
                TcgHealFieldParty(fieldParty, 20, TRUE);
            RemoveCardFromPlayerHandAt(handIndex);
            if (outFieldSlot)
                *outFieldSlot = 0;
            return TRUE;
        }

        // Otherwise place onto the first open Bench slot (1..3, max 4 Field Pokémon total)
        for (u8 slot = 1; slot < MAX_FIELD_POKEMON; slot++)
        {
            if (GetMonData(&fieldParty[slot], MON_DATA_SPECIES) == SPECIES_NONE
             || GetMonData(&fieldParty[slot], MON_DATA_HP) == 0)
            {
                CreateTempMonFromCardId(&fieldParty[slot], cardId);
                TcgSetFieldCardStack(B_SIDE_PLAYER, slot, cardId);
                if (slot >= *fieldPartyCount)
                    *fieldPartyCount = slot + 1;
                MarkMonPlaced(slot);
                if (info->pokemonPowerId == 57) // Healing Wind
                    TcgHealFieldParty(fieldParty, 20, TRUE);
                RemoveCardFromPlayerHandAt(handIndex);
                if (outFieldSlot)
                    *outFieldSlot = slot;
                return TRUE;
            }
        }
        return FALSE;
    }

    // 2. Stage 1 / Stage 2 Evolution
    if ((info->cardType == CARD_TYPE_POKEMON_STAGE1 || info->cardType == CARD_TYPE_POKEMON_STAGE2)
        && info->preEvoSpecies != SPECIES_NONE)
    {
        // Aerodactyl: Prehistoric Power blocks Evolution cards while Active.
        if (TcgSideActiveHasPower(B_SIDE_OPPONENT, 35))
            return FALSE;

        for (u8 slot = 0; slot < MAX_FIELD_POKEMON; slot++)
        {
            struct Pokemon *fieldMon = &fieldParty[slot];
            u16 fieldSpecies = GetMonData(fieldMon, MON_DATA_SPECIES);
            u16 fieldHp = GetMonData(fieldMon, MON_DATA_HP);
            u16 fieldMaxHp = GetMonData(fieldMon, MON_DATA_MAX_HP);
            u16 fieldCid = GetMonCardId(fieldMon);

            bool8 matchesPreEvo = (fieldSpecies == info->preEvoSpecies)
                && fieldCid != CARD_MYSTERIOUS_FOSSIL
                && fieldCid != CARD_CLEFAIRY_DOLL;
            if (fieldCid == CARD_MYSTERIOUS_FOSSIL && (info->species == SPECIES_OMANYTE || info->species == SPECIES_KABUTO || info->species == SPECIES_AERODACTYL))
                matchesPreEvo = TRUE;

            if (fieldHp > 0 && matchesPreEvo && CanMonEvolveThisTurn(slot))
            {
                u16 damageTaken = (fieldMaxHp > fieldHp) ? (fieldMaxHp - fieldHp) : 0;
                CreateTempMonFromCardId(fieldMon, cardId);
                TcgPushFieldCard(B_SIDE_PLAYER, slot, cardId);
                u16 newMaxHp = GetMonData(fieldMon, MON_DATA_MAX_HP);
                u16 newHp = (newMaxHp > damageTaken) ? (newMaxHp - damageTaken) : 10;
                SetMonData(fieldMon, MON_DATA_HP, &newHp);

                // Evolution cures all status conditions on Active Pokémon
                u32 zeroStatus = 0;
                SetMonData(fieldMon, MON_DATA_STATUS, &zeroStatus);
                if (slot == 0)
                {
                    u8 playerBattler = GetBattlerAtPosition(B_POSITION_PLAYER_LEFT);
                    if (playerBattler < gBattlersCount)
                    {
                        gBattleMons[playerBattler].species = GetMonData(fieldMon, MON_DATA_SPECIES);
                        gBattleMons[playerBattler].maxHP = newMaxHp;
                        gBattleMons[playerBattler].hp = newHp;
                        gBattleMons[playerBattler].status1 = 0;
                        gBattleMons[playerBattler].volatiles.confusionTimer = 0;
                        for (u8 m = 0; m < MAX_MON_MOVES; m++)
                            gBattleMons[playerBattler].moves[m] = GetMonData(fieldMon, MON_DATA_MOVE1 + m);
                    }
                }

                MarkMonEvolved(slot);
                if (info->pokemonPowerId == 57) // Healing Wind
                    TcgHealFieldParty(fieldParty, 20, TRUE);
                RemoveCardFromPlayerHandAt(handIndex);
                if (outFieldSlot)
                    *outFieldSlot = slot;
                if (outEvolved)
                    *outEvolved = TRUE;
                return TRUE;
            }
        }
    }

    return FALSE;
}

static void TcgPowerHealSlot(u8 side, u8 slot, u16 amount)
{
    struct Pokemon *party = (side == B_SIDE_PLAYER) ? gParties[B_TRAINER_PLAYER] : gParties[B_TRAINER_OPPONENT_A];
    u16 hp = GetMonData(&party[slot], MON_DATA_HP);
    u16 maxHp = GetMonData(&party[slot], MON_DATA_MAX_HP);

    if (hp == 0 || hp >= maxHp)
        return;
    hp += amount;
    if (hp > maxHp)
        hp = maxHp;
    SetMonData(&party[slot], MON_DATA_HP, &hp);
    if (slot == 0)
    {
        enum BattlerId b = (side == B_SIDE_PLAYER) ? GetBattlerAtPosition(B_POSITION_PLAYER_LEFT) : GetBattlerAtPosition(B_POSITION_OPPONENT_LEFT);
        gBattleMons[b].hp = hp;
    }
}

static void TcgPowerDamageSlot(u8 side, u8 slot, u16 amount)
{
    struct Pokemon *party = (side == B_SIDE_PLAYER) ? gParties[B_TRAINER_PLAYER] : gParties[B_TRAINER_OPPONENT_A];
    u16 hp = GetMonData(&party[slot], MON_DATA_HP);

    // Diglett/Dugtrio: Go Underground prevents all attack damage while on
    // the Bench.
    if (slot > 0)
    {
        const struct TcgCardInfo *info = GetTcgCardInfo(GetMonCardId(&party[slot]));
        if (info != NULL && info->pokemonPowerId == 28)
            return;
    }

    if (hp == 0)
        return;
    hp = (hp > amount) ? (hp - amount) : 0;
    SetMonData(&party[slot], MON_DATA_HP, &hp);
    if (slot == 0)
    {
        enum BattlerId b = (side == B_SIDE_PLAYER) ? GetBattlerAtPosition(B_POSITION_PLAYER_LEFT) : GetBattlerAtPosition(B_POSITION_OPPONENT_LEFT);
        gBattleMons[b].hp = hp;
    }
}

static void TcgPowerSetStatus(u8 side, u32 status)
{
    enum BattlerId b = (side == B_SIDE_PLAYER) ? GetBattlerAtPosition(B_POSITION_PLAYER_LEFT) : GetBattlerAtPosition(B_POSITION_OPPONENT_LEFT);
    gBattleMons[b].status1 = status;
    SetMonData(GetBattlerMon(b), MON_DATA_STATUS, &status);
}

static bool8 TcgPowerDrawMatching(u8 cardType, u16 species)
{
    for (u32 i = 0; i < gTcgBattleState.playerDeckRemainingCount; i++)
    {
        u16 cid = gTcgBattleState.playerDeckRemaining[i];
        const struct TcgCardInfo *info = GetTcgCardInfo(cid);
        if (info == NULL)
            continue;
        if (cardType != 0xFF && info->cardType != cardType)
            continue;
        if (species != SPECIES_NONE && info->species != species)
            continue;
        if (gTcgBattleState.playerHandCount >= 10)
            return FALSE;
        for (u32 j = i; j + 1 < gTcgBattleState.playerDeckRemainingCount; j++)
            gTcgBattleState.playerDeckRemaining[j] = gTcgBattleState.playerDeckRemaining[j + 1];
        gTcgBattleState.playerDeckRemaining[gTcgBattleState.playerDeckRemainingCount - 1] = 0;
        gTcgBattleState.playerDeckRemainingCount--;
        gTcgBattleState.playerHand[gTcgBattleState.playerHandCount++] = cid;
        return TRUE;
    }
    return FALSE;
}

bool8 TcgSideActiveHasPower(u8 side, u16 powerId)
{
    enum BattlerId battler = GetBattlerAtPosition(side == B_SIDE_PLAYER
        ? B_POSITION_PLAYER_LEFT : B_POSITION_OPPONENT_LEFT);
    if (battler >= gBattlersCount)
        return FALSE;
    const struct TcgCardInfo *info = GetTcgCardInfo(GetMonCardId(GetBattlerMon(battler)));
    return info != NULL && info->pokemonPowerId == powerId;
}

u8 GetTcgPlayerRetreatCost(void)
{
    const struct TcgCardInfo *info = GetTcgCardInfo(GetMonCardId(GetBattlerMon(B_BATTLER_0)));
    if (info == NULL)
        return 0;

    s16 cost = info->retreatCost;
    if (TcgSideActiveHasPower(B_SIDE_OPPONENT, 12)) // Sticky Goo
        cost += 2;
    if (TcgSideActiveHasPower(B_SIDE_PLAYER, 53)) // Retreat Aid
        cost -= 1;
    if (cost < 0)
        cost = 0;
    return cost;
}

s8 GetTcgPuppetMasterHypnoSlot(u8 side)
{
    struct Pokemon *party = (side == B_SIDE_PLAYER) ? gParties[B_TRAINER_PLAYER] : gParties[B_TRAINER_OPPONENT_A];
    for (u8 slot = 0; slot < MAX_FIELD_POKEMON; slot++)
    {
        if (GetMonData(&party[slot], MON_DATA_SPECIES) == SPECIES_NONE
         || GetMonData(&party[slot], MON_DATA_HP) == 0)
            continue;
        const struct TcgCardInfo *info = GetTcgCardInfo(GetMonCardId(&party[slot]));
        if (info != NULL && info->pokemonPowerId == 45)
            return slot;
    }
    return -1;
}

const struct TcgCardInfo *GetTcgEffectiveBattleCard(u8 battler)
{
    const struct TcgCardInfo *info = GetTcgCardInfo(GetMonCardId(GetBattlerMon(battler)));
    if (info == NULL || info->cardId != CARD_CLEFAIRY_DOLL)
        return info;

    u8 side = GetBattlerSide(battler);
    s8 hypnoSlot = GetTcgPuppetMasterHypnoSlot(side);
    if (hypnoSlot < 0)
        return info;

    struct Pokemon *party = (side == B_SIDE_PLAYER) ? gParties[B_TRAINER_PLAYER] : gParties[B_TRAINER_OPPONENT_A];
    const struct TcgCardInfo *hypno = GetTcgCardInfo(GetMonCardId(&party[hypnoSlot]));
    return (hypno != NULL) ? hypno : info;
}

void TcgRefreshPuppetMasterMoves(void)
{
    enum BattlerId battler = GetBattlerAtPosition(B_POSITION_PLAYER_LEFT);
    if (battler >= gBattlersCount)
        return;

    struct Pokemon *active = &gParties[B_TRAINER_PLAYER][0];
    for (u8 i = 0; i < MAX_MON_MOVES; i++)
        gBattleMons[battler].moves[i] = GetMonData(active, MON_DATA_MOVE1 + i);

    const struct TcgCardInfo *doll = GetTcgCardInfo(GetMonCardId(active));
    if (doll == NULL || doll->cardId != CARD_CLEFAIRY_DOLL)
        return;

    s8 hypnoSlot = GetTcgPuppetMasterHypnoSlot(B_SIDE_PLAYER);
    if (hypnoSlot < 0)
        return;

    const struct TcgCardInfo *hypno = GetTcgCardInfo(GetMonCardId(&gParties[B_TRAINER_PLAYER][hypnoSlot]));
    if (hypno == NULL)
        return;

    gBattleMons[battler].moves[0] = hypno->move1;
    gBattleMons[battler].moves[1] = hypno->move2;
    gBattleMons[battler].moves[2] = MOVE_RETREAT;
    gBattleMons[battler].moves[3] = MOVE_NONE;
}

static void TcgApplyCardPreservingDamage(struct Pokemon *mon, u16 cardId)
{
    u16 hp = GetMonData(mon, MON_DATA_HP);
    u16 maxHp = GetMonData(mon, MON_DATA_MAX_HP);
    u16 damage = (maxHp > hp) ? (maxHp - hp) : 0;

    CreateTempMonFromCardId(mon, cardId);

    u16 newMaxHp = GetMonData(mon, MON_DATA_MAX_HP);
    u16 newHp = (newMaxHp > damage) ? (newMaxHp - damage) : 10;
    SetMonData(mon, MON_DATA_HP, &newHp);
    u32 zeroStatus = 0;
    SetMonData(mon, MON_DATA_STATUS, &zeroStatus);
}

bool8 TcgPowerIsManuallyActivatable(u16 powerId)
{
    switch (powerId)
    {
    case 2:  // Solar Power
    case 3:  // Energy Trans
    case 6:  // Sneak Attack
    case 7:  // Pollen Stench
    case 8:  // Heal
    case 13: // Poison Mist
    case 14: // Gather Fire
    case 15: // Energy Burn
    case 16: // Firegiver
    case 17: // Rain Dance
    case 19: // Rebirth
    case 22: // Prehistoric Dream
    case 23: // Fossil Guidance
    case 25: // Quickfreeze
    case 26: // Magnet
    case 27: // Peal of Thunder
    case 34: // Fossilize
    case 36: // Matter Exchange
    case 43: // Play Tricks
    case 37: // Damage Swap
    case 38: // Strange Behavior
    case 39: // Reel In
    case 41: // Curse
    case 44: // Long-Distance Hypnosis
    case 50: // Trickery
    case 52: // Helping Hand
    case 56: // Evolutionary Light
    case 58: // Special Delivery
    case 60: // Summon Minions
        return TRUE;
    default:
        return FALSE;
    }
}

bool8 ExecutePokemonPower(u16 cardId, u8 slot, u8 battler)
{
    const struct TcgCardInfo *info = GetTcgCardInfo(cardId);
    if (!info || info->pokemonPowerId == 0 || slot >= PARTY_SIZE)
        return FALSE;

    u8 side = GetBattlerSide(battler);
    if (gTcgBattleState.goopGasActive[side] || gTcgBattleState.goopGasActive[side ^ 1])
        return FALSE;

    // Check Muk's Toxic Gas on either Active Pokémon
    for (u8 b = 0; b < gBattlersCount; b++)
    {
        if (IsBattlerAlive(b) && GetMonCardId(GetBattlerMon(b)) == CARD_MUK)
            return FALSE;
    }

    // Active Pokémon cannot use Pokémon Powers while Asleep, Paralyzed, or Confused
    if (slot == 0)
    {
        if ((gBattleMons[battler].status1 & (STATUS1_SLEEP | STATUS1_PARALYSIS))
         || gBattleMons[battler].volatiles.confusionTimer > 0)
            return FALSE;
    }

    if (gTcgBattleState.powerUsedThisTurn[slot])
        return FALSE;

    gTcgBattleState.powerUsedThisTurn[slot] = TRUE;
    u8 oppBattler = GetBattlerAtPosition(B_POSITION_OPPONENT_LEFT);

    switch (info->pokemonPowerId)
    {
    case 2: // Solar Power: remove special conditions from both Active Pokémon
        for (u8 b = 0; b < gBattlersCount; b++)
        {
            gBattleMons[b].status1 = 0;
            gBattleMons[b].volatiles.confusionTimer = 0;
            u32 zeroStatus = 0;
            SetMonData(GetBattlerMon(b), MON_DATA_STATUS, &zeroStatus);
        }
        return TRUE;
    case 3: // Energy Trans: move 1 Grass Energy from the Bench to the Active
        for (u8 b = 1; b < MAX_FIELD_POKEMON; b++)
        {
            if (gTcgBattleState.slotEnergyByType[B_SIDE_PLAYER][b][ENERGY_GRASS] > 0)
            {
                gTcgBattleState.slotEnergyByType[B_SIDE_PLAYER][b][ENERGY_GRASS]--;
                gTcgBattleState.slotEnergyCount[B_SIDE_PLAYER][b]--;
                gTcgBattleState.slotEnergyByType[B_SIDE_PLAYER][0][ENERGY_GRASS]++;
                gTcgBattleState.slotEnergyCount[B_SIDE_PLAYER][0]++;
                gTcgBattleState.activeEnergyCount[battler] = gTcgBattleState.slotEnergyCount[B_SIDE_PLAYER][0];
                break;
            }
        }
        return TRUE;
    case 6: // Sneak Attack: 10 damage to 1 of the foe's Benched Pokémon
        {
            u8 best = 0xFF;
            u16 bestHp = 0;
            for (u8 s = 1; s < MAX_FIELD_POKEMON; s++)
            {
                u16 hp = GetMonData(&gParties[B_TRAINER_OPPONENT_A][s], MON_DATA_HP);
                if (GetMonData(&gParties[B_TRAINER_OPPONENT_A][s], MON_DATA_SPECIES) != SPECIES_NONE && hp > bestHp)
                {
                    bestHp = hp;
                    best = s;
                }
            }
            if (best != 0xFF)
                TcgPowerDamageSlot(B_SIDE_OPPONENT, best, 10);
        }
        return TRUE;
    case 7: // Pollen Stench: heads confuses the foe, tails confuses this Pokémon
        if (Random() & 1)
            gBattleMons[oppBattler].volatiles.confusionTimer = 3;
        else
            gBattleMons[battler].volatiles.confusionTimer = 3;
        return TRUE;
    case 8: // Heal: heads heals 10 HP
        if (Random() & 1)
            TcgPowerHealSlot(B_SIDE_PLAYER, 0, 10);
        return TRUE;
    case 13: // Poison Mist: heads poisons the Defending Pokémon
        if ((Random() & 1) == 0)
            TcgPowerSetStatus(B_SIDE_OPPONENT, STATUS1_POISON);
        return TRUE;
    case 14: // Gather Fire: move 1 Fire Energy from the Bench to the Active
        for (u8 b = 1; b < MAX_FIELD_POKEMON; b++)
        {
            if (gTcgBattleState.slotEnergyByType[B_SIDE_PLAYER][b][ENERGY_FIRE] > 0)
            {
                gTcgBattleState.slotEnergyByType[B_SIDE_PLAYER][b][ENERGY_FIRE]--;
                gTcgBattleState.slotEnergyCount[B_SIDE_PLAYER][b]--;
                gTcgBattleState.slotEnergyByType[B_SIDE_PLAYER][0][ENERGY_FIRE]++;
                gTcgBattleState.slotEnergyCount[B_SIDE_PLAYER][0]++;
                gTcgBattleState.activeEnergyCount[battler] = gTcgBattleState.slotEnergyCount[B_SIDE_PLAYER][0];
                break;
            }
        }
        return TRUE;
    case 15: // Energy Burn: convert all attached Energy on this Pokémon to Fire
        {
            u8 total = gTcgBattleState.slotEnergyCount[B_SIDE_PLAYER][slot];
            for (u8 t = 0; t < NUM_ENERGY_TYPES; t++)
                gTcgBattleState.slotEnergyByType[B_SIDE_PLAYER][slot][t] = 0;
            gTcgBattleState.slotEnergyByType[B_SIDE_PLAYER][slot][ENERGY_FIRE] = total;
        }
        return TRUE;
    case 16: // Firegiver: attach 1 Fire Energy to the Active Pokémon
        gTcgBattleState.slotEnergyByType[B_SIDE_PLAYER][0][ENERGY_FIRE]++;
        gTcgBattleState.slotEnergyCount[B_SIDE_PLAYER][0]++;
        gTcgBattleState.activeEnergyCount[battler] = gTcgBattleState.slotEnergyCount[B_SIDE_PLAYER][0];
        return TRUE;
    case 17: // Rain Dance: attach 1 Water Energy to the Active Pokémon
        gTcgBattleState.slotEnergyByType[B_SIDE_PLAYER][0][ENERGY_WATER]++;
        gTcgBattleState.slotEnergyCount[B_SIDE_PLAYER][0]++;
        gTcgBattleState.activeEnergyCount[battler] = gTcgBattleState.slotEnergyCount[B_SIDE_PLAYER][0];
        return TRUE;
    case 19: // Rebirth: heal all damage by discarding attached Energy
        TcgPowerHealSlot(B_SIDE_PLAYER, 0, 999);
        DiscardEnergyFromSlot(B_SIDE_PLAYER, 0, 99);
        return TRUE;
    case 22: // Prehistoric Dream: heads gives Fossil Pokémon +10 damage
        if (Random() & 1)
            gTcgBattleState.plusPowerBonus[battler] += 10;
        return TRUE;
    case 23: // Fossil Guidance: heads recovers a Fossil card from the discard
        if (Random() & 1)
        {
            for (u32 i = gTcgBattleState.playerDiscardCount; i > 0 && gTcgBattleState.playerHandCount < 10; i--)
            {
                if (gTcgBattleState.playerDiscardPile[i - 1] == CARD_MYSTERIOUS_FOSSIL)
                {
                    for (u32 j = i - 1; j + 1 < gTcgBattleState.playerDiscardCount; j++)
                        gTcgBattleState.playerDiscardPile[j] = gTcgBattleState.playerDiscardPile[j + 1];
                    gTcgBattleState.playerDiscardCount--;
                    gTcgBattleState.playerHand[gTcgBattleState.playerHandCount++] = CARD_MYSTERIOUS_FOSSIL;
                    break;
                }
            }
        }
        return TRUE;
    case 25: // Quickfreeze: heads paralyzes the Defending Pokémon
        if ((Random() & 1) == 0)
            TcgPowerSetStatus(B_SIDE_OPPONENT, STATUS1_PARALYSIS);
        return TRUE;
    case 26: // Magnet: heads searches the deck for a Magnemite
        if ((Random() & 1) == 0)
        {
            if (!TcgPowerDrawMatching(0xFF, SPECIES_MAGNEMITE))
                DrawCardForPlayer();
        }
        return TRUE;
    case 27: // Peal of Thunder: 30 damage to a random foe Pokémon
        {
            u8 slots[MAX_FIELD_POKEMON];
            u8 count = 0;
            for (u8 s = 0; s < MAX_FIELD_POKEMON; s++)
            {
                if (GetMonData(&gParties[B_TRAINER_OPPONENT_A][s], MON_DATA_SPECIES) != SPECIES_NONE
                 && GetMonData(&gParties[B_TRAINER_OPPONENT_A][s], MON_DATA_HP) > 0)
                    slots[count++] = s;
            }
            if (count > 0)
                TcgPowerDamageSlot(B_SIDE_OPPONENT, slots[Random() % count], 30);
        }
        return TRUE;
    case 34: // Fossilize: heads returns all Fossil evolution cards to hand
        if (Random() & 1)
        {
            for (u8 s = 0; s < MAX_FIELD_POKEMON; s++)
            {
                if (GetMonData(&gParties[B_TRAINER_PLAYER][s], MON_DATA_SPECIES) == SPECIES_NONE)
                    continue;

                u16 topCard = GetMonCardId(&gParties[B_TRAINER_PLAYER][s]);
                const struct TcgCardInfo *topInfo = GetTcgCardInfo(topCard);
                u16 bottomCard = gTcgBattleState.fieldCardStack[B_SIDE_PLAYER][s][0];
                bool8 fossil = (bottomCard == CARD_MYSTERIOUS_FOSSIL);

                if (!fossil && topInfo != NULL)
                {
                    switch (topInfo->species)
                    {
                    case SPECIES_OMANYTE:
                    case SPECIES_OMASTAR:
                    case SPECIES_KABUTO:
                    case SPECIES_KABUTOPS:
                    case SPECIES_AERODACTYL:
                        fossil = TRUE;
                        break;
                    default:
                        break;
                    }
                }

                u8 depth = gTcgBattleState.fieldCardDepth[B_SIDE_PLAYER][s];
                if (!fossil || depth < 2)
                    continue;
                if (gTcgBattleState.playerHandCount + (depth - 1) > 10)
                    continue;

                while (gTcgBattleState.fieldCardDepth[B_SIDE_PLAYER][s] > 1)
                {
                    u16 curCard = GetMonCardId(&gParties[B_TRAINER_PLAYER][s]);
                    u16 preCard = TcgPeekFieldUnderCard(B_SIDE_PLAYER, s);
                    TcgPopFieldCard(B_SIDE_PLAYER, s);
                    TcgApplyCardPreservingDamage(&gParties[B_TRAINER_PLAYER][s], preCard);
                    gTcgBattleState.playerHand[gTcgBattleState.playerHandCount++] = curCard;
                }
                if (s == 0)
                    SyncBattlerStructFromPartyMon(GetBattlerAtPosition(B_POSITION_PLAYER_LEFT));
                break;
            }
        }
        return TRUE;
    case 36: // Matter Exchange: discard 1 card to draw 1 card
        if (gTcgBattleState.playerHandCount > 0)
        {
            RecordDiscardedCard(B_SIDE_PLAYER, gTcgBattleState.playerHand[gTcgBattleState.playerHandCount - 1]);
            gTcgBattleState.playerHand[--gTcgBattleState.playerHandCount] = 0;
            DrawCardForPlayer();
        }
        return TRUE;
    case 37: // Damage Swap: move 10 damage from the Active to a Benched Pokémon
        {
            u16 hp = GetMonData(&gParties[B_TRAINER_PLAYER][0], MON_DATA_HP);
            u16 maxHp = GetMonData(&gParties[B_TRAINER_PLAYER][0], MON_DATA_MAX_HP);
            if (hp < maxHp)
            {
                for (u8 s = 1; s < MAX_FIELD_POKEMON; s++)
                {
                    if (GetMonData(&gParties[B_TRAINER_PLAYER][s], MON_DATA_SPECIES) != SPECIES_NONE
                     && GetMonData(&gParties[B_TRAINER_PLAYER][s], MON_DATA_HP) > 0)
                    {
                        TcgPowerHealSlot(B_SIDE_PLAYER, 0, 10);
                        TcgPowerDamageSlot(B_SIDE_PLAYER, s, 10);
                        break;
                    }
                }
            }
        }
        return TRUE;
    case 38: // Strange Behavior: transfer 10 damage from a Benched Pokémon to this one
        for (u8 s = 1; s < MAX_FIELD_POKEMON; s++)
        {
            u16 hp = GetMonData(&gParties[B_TRAINER_PLAYER][s], MON_DATA_HP);
            u16 maxHp = GetMonData(&gParties[B_TRAINER_PLAYER][s], MON_DATA_MAX_HP);
            if (GetMonData(&gParties[B_TRAINER_PLAYER][s], MON_DATA_SPECIES) != SPECIES_NONE && hp > 0 && hp < maxHp)
            {
                TcgPowerHealSlot(B_SIDE_PLAYER, s, 10);
                TcgPowerDamageSlot(B_SIDE_PLAYER, 0, 10);
                break;
            }
        }
        return TRUE;
    case 39: // Reel In: recover up to 3 Pokémon from the discard
        for (u32 i = gTcgBattleState.playerDiscardCount; i > 0 && gTcgBattleState.playerHandCount < 10;)
        {
            u16 cid = gTcgBattleState.playerDiscardPile[i - 1];
            const struct TcgCardInfo *discInfo = GetTcgCardInfo(cid);
            if (discInfo == NULL || discInfo->species == SPECIES_NONE)
            {
                i--;
                continue;
            }
            for (u32 j = i - 1; j + 1 < gTcgBattleState.playerDiscardCount; j++)
                gTcgBattleState.playerDiscardPile[j] = gTcgBattleState.playerDiscardPile[j + 1];
            gTcgBattleState.playerDiscardCount--;
            gTcgBattleState.playerHand[gTcgBattleState.playerHandCount++] = cid;
            i = gTcgBattleState.playerDiscardCount;
        }
        return TRUE;
    case 41: // Curse: move 10 damage between 2 of the opponent's Pokémon
        {
            u16 hp = GetMonData(&gParties[B_TRAINER_OPPONENT_A][0], MON_DATA_HP);
            u16 maxHp = GetMonData(&gParties[B_TRAINER_OPPONENT_A][0], MON_DATA_MAX_HP);
            if (hp < maxHp)
            {
                for (u8 s = 1; s < MAX_FIELD_POKEMON; s++)
                {
                    if (GetMonData(&gParties[B_TRAINER_OPPONENT_A][s], MON_DATA_SPECIES) != SPECIES_NONE
                     && GetMonData(&gParties[B_TRAINER_OPPONENT_A][s], MON_DATA_HP) > 0)
                    {
                        TcgPowerHealSlot(B_SIDE_OPPONENT, 0, 10);
                        TcgPowerDamageSlot(B_SIDE_OPPONENT, s, 10);
                        break;
                    }
                }
            }
        }
        return TRUE;
    case 43: // Play Tricks: randomly redistribute damage on the foe's field
        {
            u8 slots[MAX_FIELD_POKEMON];
            u8 count = 0;
            u32 totalDamage = 0;
            for (u8 s = 0; s < MAX_FIELD_POKEMON; s++)
            {
                u16 hp = GetMonData(&gParties[B_TRAINER_OPPONENT_A][s], MON_DATA_HP);
                if (GetMonData(&gParties[B_TRAINER_OPPONENT_A][s], MON_DATA_SPECIES) == SPECIES_NONE || hp == 0)
                    continue;
                u16 maxHp = GetMonData(&gParties[B_TRAINER_OPPONENT_A][s], MON_DATA_MAX_HP);
                totalDamage += (maxHp > hp) ? (maxHp - hp) : 0;
                slots[count++] = s;
            }

            if (count > 0 && totalDamage > 0)
            {
                for (u8 i = 0; i < count; i++)
                {
                    u16 maxHp = GetMonData(&gParties[B_TRAINER_OPPONENT_A][slots[i]], MON_DATA_MAX_HP);
                    SetMonData(&gParties[B_TRAINER_OPPONENT_A][slots[i]], MON_DATA_HP, &maxHp);
                }

                for (u8 i = 0; i < count && totalDamage > 0; i++)
                {
                    u16 maxHp = GetMonData(&gParties[B_TRAINER_OPPONENT_A][slots[i]], MON_DATA_MAX_HP);
                    u16 maxDamage = (maxHp > 0) ? (maxHp - 1) : 0;
                    u16 assign = 0;
                    if (maxDamage > 0)
                    {
                        u16 room = (totalDamage < maxDamage) ? totalDamage : maxDamage;
                        assign = (i == count - 1) ? room : (Random() % (room + 1));
                    }
                    u16 newHp = maxHp - assign;
                    SetMonData(&gParties[B_TRAINER_OPPONENT_A][slots[i]], MON_DATA_HP, &newHp);
                    totalDamage -= assign;
                }

                enum BattlerId opp = GetBattlerAtPosition(B_POSITION_OPPONENT_LEFT);
                if (opp < gBattlersCount)
                    gBattleMons[opp].hp = GetMonData(&gParties[B_TRAINER_OPPONENT_A][0], MON_DATA_HP);
            }
        }
        return TRUE;
    case 44: // Long-Distance Hypnosis: heads sleeps the foe, tails sleeps this Pokémon
        if ((Random() & 1) == 0)
            TcgPowerSetStatus(B_SIDE_OPPONENT, STATUS1_SLEEP);
        else
            TcgPowerSetStatus(B_SIDE_PLAYER, STATUS1_SLEEP);
        return TRUE;
    case 50: // Trickery: heal 10 HP and cycle the top card of the deck
        TcgPowerHealSlot(B_SIDE_PLAYER, 0, 10);
        if (DrawCardForPlayer() && gTcgBattleState.playerHandCount > 0)
        {
            u16 cid = gTcgBattleState.playerHand[gTcgBattleState.playerHandCount - 1];
            gTcgBattleState.playerHand[--gTcgBattleState.playerHandCount] = 0;
            if (gTcgBattleState.playerDeckRemainingCount < DECK_SIZE)
                gTcgBattleState.playerDeckRemaining[gTcgBattleState.playerDeckRemainingCount++] = cid;
        }
        return TRUE;
    case 52: // Helping Hand: heads cures the Active Pokémon's status
        if (Random() & 1)
        {
            gBattleMons[battler].status1 = 0;
            gBattleMons[battler].volatiles.confusionTimer = 0;
            u32 zeroStatus = 0;
            SetMonData(&gParties[B_TRAINER_PLAYER][0], MON_DATA_STATUS, &zeroStatus);
        }
        return TRUE;
    case 56: // Evolutionary Light: search the deck for 1 Evolution card
        if (!TcgPowerDrawMatching(CARD_TYPE_POKEMON_STAGE1, SPECIES_NONE))
            TcgPowerDrawMatching(CARD_TYPE_POKEMON_STAGE2, SPECIES_NONE);
        return TRUE;
    case 58: // Special Delivery: draw 1 card, then put 1 card on top of the deck
        if (DrawCardForPlayer() && gTcgBattleState.playerHandCount > 0)
        {
            u16 cid = gTcgBattleState.playerHand[gTcgBattleState.playerHandCount - 1];
            gTcgBattleState.playerHand[--gTcgBattleState.playerHandCount] = 0;
            if (gTcgBattleState.playerDeckRemainingCount < DECK_SIZE)
            {
                for (u32 i = gTcgBattleState.playerDeckRemainingCount; i > 0; i--)
                    gTcgBattleState.playerDeckRemaining[i] = gTcgBattleState.playerDeckRemaining[i - 1];
                gTcgBattleState.playerDeckRemaining[0] = cid;
                gTcgBattleState.playerDeckRemainingCount++;
            }
        }
        return TRUE;
    case 60: // Summon Minions: put up to 2 Basic Pokémon from the deck onto the Bench
        for (u8 placed = 0; placed < 2; placed++)
        {
            u8 benchSlot = 0xFF;
            for (u8 s = 1; s < MAX_FIELD_POKEMON; s++)
            {
                if (GetMonData(&gParties[B_TRAINER_PLAYER][s], MON_DATA_SPECIES) == SPECIES_NONE
                 || GetMonData(&gParties[B_TRAINER_PLAYER][s], MON_DATA_HP) == 0)
                {
                    benchSlot = s;
                    break;
                }
            }
            if (benchSlot == 0xFF)
                break;

            u8 deckIndex = 0xFF;
            for (u32 i = 0; i < gTcgBattleState.playerDeckRemainingCount; i++)
            {
                const struct TcgCardInfo *deckInfo = GetTcgCardInfo(gTcgBattleState.playerDeckRemaining[i]);
                if (deckInfo != NULL && deckInfo->cardType == CARD_TYPE_POKEMON_BASIC && deckInfo->species != SPECIES_NONE)
                {
                    deckIndex = i;
                    break;
                }
            }
            if (deckIndex == 0xFF)
                break;

            u16 cid = gTcgBattleState.playerDeckRemaining[deckIndex];
            for (u32 i = deckIndex; i + 1 < gTcgBattleState.playerDeckRemainingCount; i++)
                gTcgBattleState.playerDeckRemaining[i] = gTcgBattleState.playerDeckRemaining[i + 1];
            gTcgBattleState.playerDeckRemainingCount--;
            CreateTempMonFromCardId(&gParties[B_TRAINER_PLAYER][benchSlot], cid);
            if (benchSlot >= gPartiesCount[B_TRAINER_PLAYER])
                gPartiesCount[B_TRAINER_PLAYER] = benchSlot + 1;
        }
        return TRUE;
    default:
        // Default utility Pokémon Power: draw 1 card or grant +10 PlusPower bonus
        if (!DrawCardForPlayer())
            gTcgBattleState.plusPowerBonus[battler] += 10;
        return TRUE;
    }
}

void RunPokemonCheckup(void)
{
    for (u8 battler = 0; battler < gBattlersCount; battler++)
    {
        if (!IsBattlerAlive(battler))
            continue;

        // Poison (10 HP) and Burn (20 HP + coin flip cure) are executed via
        // HandleEndTurnPoison and HandleEndTurnBurn so healthbar animations and faint scripts run properly.

        // 3. Asleep: coin flip (Heads wakes up)
        if (gBattleMons[battler].status1 & STATUS1_SLEEP)
        {
            if (Random() & 1)
                gBattleMons[battler].status1 &= ~STATUS1_SLEEP;
        }

        // 4. Paralyzed: lasts through the owner's next turn, then cures at the end of that turn.
        if ((gBattleMons[battler].status1 & STATUS1_PARALYSIS)
         && GetBattlerSide(battler) == gTcgBattleState.currentTurnSide)
        {
            gBattleMons[battler].status1 &= ~STATUS1_PARALYSIS;
        }

        SetMonData(GetBattlerMon(battler), MON_DATA_HP, &gBattleMons[battler].hp);
        SetMonData(GetBattlerMon(battler), MON_DATA_STATUS, &gBattleMons[battler].status1);

        // Defender reduces damage during the opponent's next turn, then expires.
        if (GetBattlerSide(battler) != gTcgBattleState.currentTurnSide)
            gTcgBattleState.defenderBonus[battler] = 0;

        // PlusPower only applies to an attack made during the same turn.
        if (GetBattlerSide(battler) == gTcgBattleState.currentTurnSide)
            gTcgBattleState.plusPowerBonus[battler] = 0;
    }

    for (u8 i = 0; i < PARTY_SIZE; i++)
        gTcgBattleState.powerUsedThisTurn[i] = FALSE;

    gTcgBattleState.supporterUsedBySide[B_SIDE_PLAYER] = 0;
    gTcgBattleState.supporterUsedBySide[B_SIDE_OPPONENT] = 0;
    gTcgBattleState.retreatedThisTurn = 0;
    gTcgBattleState.energyAttachedSide = 0xFF;
    gTcgBattleState.energyAvailable[B_SIDE_PLAYER] = FALSE;
    gTcgBattleState.energyAvailable[B_SIDE_OPPONENT] = FALSE;
    gTcgBattleState.turnStarted = FALSE;
}

bool8 CanMonEvolveThisTurn(u8 partyIndex)
{
    if (gBattleTurnCounter <= 1)
        return FALSE; // Cannot evolve on either player's first turn

    if (gTcgBattleState.turnMonPlaced[partyIndex] == gBattleTurnCounter)
        return FALSE; // Cannot evolve on the turn placed

    if (gTcgBattleState.turnMonEvolved[partyIndex] == gBattleTurnCounter)
        return FALSE; // Max 1 evolution per mon per turn

    return TRUE;
}

void MarkMonEvolved(u8 partyIndex)
{
    if (partyIndex < ARRAY_COUNT(gTcgBattleState.turnMonEvolved))
        gTcgBattleState.turnMonEvolved[partyIndex] = gBattleTurnCounter;
}

void MarkMonPlaced(u8 partyIndex)
{
    if (partyIndex < ARRAY_COUNT(gTcgBattleState.turnMonPlaced))
        gTcgBattleState.turnMonPlaced[partyIndex] = gBattleTurnCounter;
}

bool8 CanPlayerRetreatThisTurn(void)
{
    if (gTcgBattleState.retreatedThisTurn)
        return FALSE;

    if (TcgSideActiveHasPower(B_SIDE_OPPONENT, 55)) // Snorlax: Guard
        return FALSE;

    // Must have at least 1 alive bench mon
    for (u32 i = 1; i < MAX_FIELD_POKEMON; i++)
    {
        if (GetMonData(&gParties[B_TRAINER_PLAYER][i], MON_DATA_SPECIES) != SPECIES_NONE
         && GetMonData(&gParties[B_TRAINER_PLAYER][i], MON_DATA_HP) > 0)
        {
            return TRUE;
        }
    }

    return FALSE;
}

void BuildTemporaryTrainerDeck(u16 trainerId, struct TcgDeck *destDeck)
{
    if (!destDeck)
        return;

    // Every FRLG trainer has its own unique 20-card variant deck. Keep the
    // thematic pool as a fallback for out-of-range/debug trainers.
    const struct TcgDeck *chosen;
    if (trainerId < 624)
        chosen = &gTrainerVariantDecks[gTrainerToDeckMap[trainerId]];
    else
        chosen = &gThematicDecks[0];
    for (u32 i = 0; i < DECK_SIZE; i++)
        destDeck->cards[i] = chosen->cards[i];
    for (u32 i = 0; i < 16; i++)
        destDeck->name[i] = chosen->name[i];
    destDeck->wallpaper = chosen->wallpaper;
}

void UnlockGymLeaderDeck(u16 trainerId)
{
    u8 deckIndex = 0xFF;
    switch (trainerId)
    {
    case TRAINER_LEADER_BROCK:
        deckIndex = 10; // Brock's Geodude / Onix deck
        break;
    case TRAINER_LEADER_MISTY:
        deckIndex = 4;  // Misty's Staryu / Starmie deck
        break;
    case TRAINER_LEADER_LT_SURGE:
        deckIndex = 8;  // Surge's Pikachu / Electabuzz deck
        break;
    case TRAINER_LEADER_ERIKA:
        deckIndex = 6;  // Erika's Oddish / Tangela deck
        break;
    case TRAINER_LEADER_KOGA:
        deckIndex = 12; // Koga's Koffing / Grimer deck
        break;
    case TRAINER_LEADER_SABRINA:
        deckIndex = 14; // Sabrina's Abra / Mr. Mime deck
        break;
    case TRAINER_LEADER_BLAINE:
        deckIndex = 3;  // Blaine's Vulpix / Magmar deck
        break;
    case TRAINER_LEADER_GIOVANNI:
    case TRAINER_BOSS_GIOVANNI:
    case TRAINER_BOSS_GIOVANNI_2:
        deckIndex = 16; // Giovanni's Rhyhorn /Kangaskhan deck
        break;
    case TRAINER_ELITE_FOUR_LORELEI:
    case TRAINER_ELITE_FOUR_LORELEI_2:
        deckIndex = 22;
        break;
    case TRAINER_ELITE_FOUR_BRUNO:
    case TRAINER_ELITE_FOUR_BRUNO_2:
        deckIndex = 24;
        break;
    case TRAINER_ELITE_FOUR_AGATHA:
    case TRAINER_ELITE_FOUR_AGATHA_2:
        deckIndex = 26;
        break;
    case TRAINER_ELITE_FOUR_LANCE:
    case TRAINER_ELITE_FOUR_LANCE_2:
        deckIndex = 28;
        break;
    case TRAINER_CHAMPION_FIRST_SQUIRTLE:
    case TRAINER_CHAMPION_FIRST_BULBASAUR:
    case TRAINER_CHAMPION_FIRST_CHARMANDER:
    case TRAINER_CHAMPION_REMATCH_SQUIRTLE:
    case TRAINER_CHAMPION_REMATCH_BULBASAUR:
    case TRAINER_CHAMPION_REMATCH_CHARMANDER:
        deckIndex = 30;
        break;
    default:
        return;
    }

    if (deckIndex < MAX_DEFAULT_DECKS)
        gSaveBlock1Ptr->unlockedDefaultDecksMask |= (1u << deckIndex);
}

void SyncBattlerStructFromPartyMon(u8 battler)
{
    if (battler >= MAX_BATTLERS_COUNT)
        return;

    struct Pokemon *mon = GetBattlerMon(battler);
    if (mon == NULL)
        return;

    enum Species species = GetMonData(mon, MON_DATA_SPECIES);
    gBattleMons[battler].species = species;
    gBattleMons[battler].item = GetMonData(mon, MON_DATA_HELD_ITEM);
    for (u32 i = 0; i < MAX_MON_MOVES; i++)
    {
        gBattleMons[battler].moves[i] = GetMonData(mon, MON_DATA_MOVE1 + i);
        gBattleMons[battler].pp[i] = GetMonData(mon, MON_DATA_PP1 + i);
    }
    gBattleMons[battler].ppBonuses = GetMonData(mon, MON_DATA_PP_BONUSES);
    gBattleMons[battler].friendship = GetMonData(mon, MON_DATA_FRIENDSHIP);
    gBattleMons[battler].experience = GetMonData(mon, MON_DATA_EXP);
    gBattleMons[battler].hpIV = GetMonData(mon, MON_DATA_HP_IV);
    gBattleMons[battler].attackIV = GetMonData(mon, MON_DATA_ATK_IV);
    gBattleMons[battler].defenseIV = GetMonData(mon, MON_DATA_DEF_IV);
    gBattleMons[battler].speedIV = GetMonData(mon, MON_DATA_SPEED_IV);
    gBattleMons[battler].spAttackIV = GetMonData(mon, MON_DATA_SPATK_IV);
    gBattleMons[battler].spDefenseIV = GetMonData(mon, MON_DATA_SPDEF_IV);
    gBattleMons[battler].personality = GetMonData(mon, MON_DATA_PERSONALITY);
    gBattleMons[battler].status1 = GetMonData(mon, MON_DATA_STATUS);
    gBattleMons[battler].level = GetMonData(mon, MON_DATA_LEVEL);
    gBattleMons[battler].hp = GetMonData(mon, MON_DATA_HP);
    gBattleMons[battler].maxHP = GetMonData(mon, MON_DATA_MAX_HP);
    gBattleMons[battler].attack = GetMonData(mon, MON_DATA_ATK);
    gBattleMons[battler].defense = GetMonData(mon, MON_DATA_DEF);
    gBattleMons[battler].speed = GetMonData(mon, MON_DATA_SPEED);
    gBattleMons[battler].spAttack = GetMonData(mon, MON_DATA_SPATK);
    gBattleMons[battler].spDefense = GetMonData(mon, MON_DATA_SPDEF);
    gBattleMons[battler].abilityNum = GetMonData(mon, MON_DATA_ABILITY_NUM);
    gBattleMons[battler].otId = GetMonData(mon, MON_DATA_OT_ID);
    GetMonData(mon, MON_DATA_NICKNAME, gBattleMons[battler].nickname);
    gBattleMons[battler].types[0] = GetSpeciesType(species, 0);
    gBattleMons[battler].types[1] = GetSpeciesType(species, 1);
    gBattleMons[battler].types[2] = TYPE_MYSTERY;
    gBattleMons[battler].ability = GetAbilityBySpecies(species, gBattleMons[battler].abilityNum);
    if (species != SPECIES_NONE && gBattleMons[battler].hp > 0)
        gAbsentBattlerFlags &= ~(1u << battler);
}
