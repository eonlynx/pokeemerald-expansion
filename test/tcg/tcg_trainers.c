#include "global.h"
#include "battle.h"
#include "battle_interface.h"
#include "main.h"
#include "malloc.h"
#include "palette.h"
#include "pokemon.h"
#include "random.h"
#include "string_util.h"
#include "task.h"
#include "test/test.h"
#include "tcg.h"
#include "tcg_field.h"
#include "tcg_hand.h"
#include "tcg_message.h"
#include "tcg_trainer_rules.h"
#include "tcg_turn.h"
#include "tcg_visual.h"
#include "constants/battle.h"
#include "constants/battle_anim.h"
#include "constants/rgb.h"
#include "constants/species.h"
#include "constants/tcg_cards.h"

#define TRAINER_TEST_DECK_SIZE 20
#define TRAINER_TEST_PICKER_MAX 20

struct TrainerTestSide
{
    u16 hand[10];
    u8 handCount;
    u16 deck[DECK_SIZE];
    u8 deckCount;
    u16 discard[DECK_SIZE];
    u8 discardCount;
    u16 field[MAX_FIELD_POKEMON][3];
    u8 fieldDepth[MAX_FIELD_POKEMON];
};

static struct BattleStruct *sTrainerSavedBattleStruct;
static struct BattleStruct *sTrainerBattleStruct;

static void Trainer_BeginBattleStruct(void)
{
    sTrainerSavedBattleStruct = gBattleStruct;
    sTrainerBattleStruct = AllocZeroed(sizeof(*sTrainerBattleStruct));
    gBattleStruct = sTrainerBattleStruct;
}

static void Trainer_EndBattleStruct(void)
{
    gBattleStruct = sTrainerSavedBattleStruct;
    if (sTrainerBattleStruct != NULL)
    {
        Free(sTrainerBattleStruct);
        sTrainerBattleStruct = NULL;
    }
}

static void Trainer_ResetContext(void)
{
    gBattleStruct = NULL;
    sTrainerBattleStruct = NULL;
    sTrainerSavedBattleStruct = NULL;
    gBattleTypeFlags = 0;
    TcgBattle_ResetAllRuntimeState();
    gBattleTypeFlags = BATTLE_TYPE_TCG | BATTLE_TYPE_TRAINER;
    FreeAllSpritePalettes();
    TcgMessage_Reset();
    TcgTurn_Reset();
    TcgHand_Reset();
    TcgField_Reset();
    ResetPaletteFade();
    memset(&gTcgBattleState, 0, sizeof(gTcgBattleState));
    memset(gParties, 0, sizeof(gParties));
    memset(gPartiesCount, 0, sizeof(gPartiesCount));
    memset(gBattleMons, 0, sizeof(gBattleMons));
    memset(gBattlerPartyIndexes, 0, sizeof(gBattlerPartyIndexes));
    gBattlersCount = 2;
    gBattleTurnCounter = 2;
    gBattleOutcome = 0;
    gAbsentBattlerFlags = 0;
    gBattleControllerExecFlags = 0;
    gBattlerPositions[B_BATTLER_0] = B_POSITION_PLAYER_LEFT;
    gBattlerPositions[B_BATTLER_1] = B_POSITION_OPPONENT_LEFT;
    gBattlerPositions[B_BATTLER_2] = B_POSITION_PLAYER_RIGHT;
    gBattlerPositions[B_BATTLER_3] = B_POSITION_OPPONENT_RIGHT;
    for (u8 b = 0; b < MAX_BATTLERS_COUNT; b++)
    {
        gHealthboxSpriteIds[b] = MAX_SPRITES;
        gBattlerSpriteIds[b] = MAX_SPRITES;
        gBattleMons[b].species = SPECIES_NONE;
        gBattleMons[b].hp = 0;
        gBattleMons[b].maxHP = 0;
    }
    gTcgBattleState.phase = TCG_PHASE_BATTLE;
    gTcgBattleState.activeMonPlaced = TRUE;
    gTcgBattleState.currentTurnSide = B_SIDE_PLAYER;
    gTcgBattleState.turnStarted = TRUE;
    gTcgBattleState.firstTurnFirstPlayer = FALSE;
    gTcgBattleState.pendingPromotionSide = 0xFF;
    gTcgBattleState.pendingPowerTargetSlot = 0xFF;
    gTcgBattleState.pendingBenchSniperSide = 0xFF;
    gTcgBattleState.pendingBenchSniperTarget = 0xFF;
    gTcgBattleState.energyAttachedSide = 0xFF;
    gTcgBattleState.lastGeneratedEnergyType[B_SIDE_PLAYER] = NUM_ENERGY_TYPES;
    gTcgBattleState.lastGeneratedEnergyType[B_SIDE_OPPONENT] = NUM_ENERGY_TYPES;
    TcgTest_SetCoinOverride(-1);
}

static u16 Trainer_FindChoiceCard(u8 kind)
{
    for (u32 c = 1; c <= NUM_TCG_CARDS; c++)
    {
        const struct TcgCardInfo *info = &gTcgCards[c];

        if (kind == 0)
        {
            if ((info->cardType == CARD_TYPE_POKEMON_STAGE1
              || info->cardType == CARD_TYPE_POKEMON_STAGE2)
             && info->energyType == ENERGY_COLORLESS)
                return c;
        }
        else if (kind == 1)
        {
            if ((info->cardType == CARD_TYPE_POKEMON_STAGE1
              || info->cardType == CARD_TYPE_POKEMON_STAGE2)
             && info->name != NULL
             && info->name[0] == 'D' && info->name[1] == 'a'
             && info->name[2] == 'r' && info->name[3] == 'k'
             && info->name[4] == ' ')
                return c;
        }
        else if (kind == 2)
        {
            if (info->cardType == CARD_TYPE_POKEMON_STAGE1
             && info->preEvoSpecies == GetTcgCardInfo(CARD_BULBASAUR_LV12)->species)
                return c;
        }
    }
    return 0;
}

static u16 Trainer_FindStage2ForBasic(u16 basicCardId)
{
    const struct TcgCardInfo *basic = GetTcgCardInfo(basicCardId);
    u16 stage1Species = SPECIES_NONE;

    for (u32 c = 1; c <= NUM_TCG_CARDS; c++)
    {
        const struct TcgCardInfo *info = &gTcgCards[c];
        if (info->cardType == CARD_TYPE_POKEMON_STAGE1
         && info->preEvoSpecies == basic->species)
        {
            stage1Species = info->species;
            break;
        }
    }
    if (stage1Species == SPECIES_NONE)
        return 0;
    for (u32 c = 1; c <= NUM_TCG_CARDS; c++)
    {
        const struct TcgCardInfo *info = &gTcgCards[c];
        if (info->cardType == CARD_TYPE_POKEMON_STAGE2
         && info->preEvoSpecies == stage1Species)
            return c;
    }
    return 0;
}

static u16 Trainer_FindBasicCardForSpecies(u16 species)
{
    for (u32 c = 1; c <= NUM_TCG_CARDS; c++)
    {
        const struct TcgCardInfo *info = &gTcgCards[c];
        if (info->cardType == CARD_TYPE_POKEMON_BASIC
         && info->species == species)
            return c;
    }
    return 0;
}

static u8 Trainer_SideTotal(const struct TrainerTestSide *side)
{
    u8 total = side->handCount + side->deckCount + side->discardCount;

    for (u8 slot = 0; slot < MAX_FIELD_POKEMON; slot++)
        total += side->fieldDepth[slot];
    return total;
}

static void Trainer_AddHand(struct TrainerTestSide *side, u16 cardId)
{
    if (side->handCount < ARRAY_COUNT(side->hand))
        side->hand[side->handCount++] = cardId;
}

static void Trainer_AddDeck(struct TrainerTestSide *side, u16 cardId)
{
    if (side->deckCount < ARRAY_COUNT(side->deck))
        side->deck[side->deckCount++] = cardId;
}

static void Trainer_AddDiscard(struct TrainerTestSide *side, u16 cardId)
{
    if (side->discardCount < ARRAY_COUNT(side->discard))
        side->discard[side->discardCount++] = cardId;
}

static void Trainer_AddField(struct TrainerTestSide *side, u8 slot, u16 cardId)
{
    u8 depth = side->fieldDepth[slot];

    if (slot < MAX_FIELD_POKEMON && depth < 3)
    {
        side->field[slot][depth] = cardId;
        side->fieldDepth[slot] = depth + 1;
    }
}

static void Trainer_CompleteDeck(struct TrainerTestSide *side)
{
    u16 fillCard = CARD_BULBASAUR_LV12;

    while (Trainer_SideTotal(side) < TRAINER_TEST_DECK_SIZE)
    {
        if (side->deckCount < DECK_SIZE)
            Trainer_AddDeck(side, fillCard);
        else if (side->discardCount < DECK_SIZE)
            Trainer_AddDiscard(side, fillCard);
        else
            break;
    }
}

static void Trainer_BuildSide(u8 side, u16 actingCard, bool8 acting,
                              struct TrainerTestSide *out)
{
    u16 stage1Card = Trainer_FindChoiceCard(2);
    u16 stage2Card = Trainer_FindStage2ForBasic(CARD_BULBASAUR_LV12);
    u16 colorlessEvo = Trainer_FindChoiceCard(0);
    u16 darkEvo = Trainer_FindChoiceCard(1);
    u16 evoCard = (colorlessEvo != 0) ? colorlessEvo : darkEvo;

    if (stage2Card == 0)
        stage2Card = CARD_VENUSAUR_LV64;
    if (colorlessEvo == 0)
        colorlessEvo = CARD_VENUSAUR_LV64;
    if (darkEvo == 0)
        darkEvo = CARD_DARK_CHARIZARD;
    if (evoCard == 0)
        evoCard = CARD_IVYSAUR_LV20;
    (void)side;

    memset(out, 0, sizeof(*out));

    if (acting && actingCard == CARD_DEVOLUTION_SPRAY && stage1Card != 0)
    {
        u16 basicCard = Trainer_FindBasicCardForSpecies(
            GetTcgCardInfo(stage1Card)->preEvoSpecies);
        if (basicCard == 0)
            basicCard = CARD_BULBASAUR_LV12;
        Trainer_AddField(out, 0, basicCard);
        Trainer_AddField(out, 0, stage1Card);
    }
    else
    {
        Trainer_AddField(out, 0, CARD_BULBASAUR_LV12);
    }
    Trainer_AddField(out, 1, CARD_SQUIRTLE_LV14);

    if (acting)
    {
        Trainer_AddHand(out, actingCard);
        Trainer_AddHand(out, CARD_POTION);
        Trainer_AddHand(out, CARD_SQUIRTLE_LV14);
        Trainer_AddHand(out, CARD_BILL);
        Trainer_AddHand(out, stage2Card);
    }
    else
    {
        Trainer_AddHand(out, CARD_POTION);
        Trainer_AddHand(out, CARD_BILL);
        Trainer_AddHand(out, CARD_SQUIRTLE_LV14);
        Trainer_AddHand(out, CARD_BULBASAUR_LV12);
    }

    Trainer_AddDiscard(out, CARD_POTION);
    Trainer_AddDiscard(out, CARD_SQUIRTLE_LV14);
    Trainer_AddDiscard(out, evoCard);
    Trainer_AddDiscard(out, CARD_MYSTERIOUS_FOSSIL);

    // Deck targets first so Master Ball's top-7 window contains Pokemon.
    Trainer_AddDeck(out, CARD_SQUIRTLE_LV14);
    Trainer_AddDeck(out, CARD_BULBASAUR_LV12);
    Trainer_AddDeck(out, colorlessEvo);
    Trainer_AddDeck(out, darkEvo);
    Trainer_AddDeck(out, stage2Card);
    Trainer_AddDeck(out, stage1Card != 0 ? stage1Card : evoCard);
    Trainer_CompleteDeck(out);
}

static void Trainer_ApplySide(u8 side, const struct TrainerTestSide *spec)
{
    u8 trainer = (side == B_SIDE_PLAYER) ? B_TRAINER_PLAYER : B_TRAINER_OPPONENT_A;
    enum BattlerId activeBattler = (side == B_SIDE_PLAYER) ? B_BATTLER_0 : B_BATTLER_1;

    memset(gParties[trainer], 0, sizeof(gParties[trainer]));
    gPartiesCount[trainer] = 0;
    memset(gTcgBattleState.fieldCardStack[side], 0,
           sizeof(gTcgBattleState.fieldCardStack[side]));
    memset(gTcgBattleState.fieldCardDepth[side], 0,
           sizeof(gTcgBattleState.fieldCardDepth[side]));

    for (u8 slot = 0; slot < MAX_FIELD_POKEMON; slot++)
    {
        u8 depth = spec->fieldDepth[slot];

        if (depth == 0)
            continue;
        for (u8 d = 0; d < depth; d++)
            gTcgBattleState.fieldCardStack[side][slot][d] = spec->field[slot][d];
        gTcgBattleState.fieldCardDepth[side][slot] = depth;
        CreateTempMonFromCardId(&gParties[trainer][slot], spec->field[slot][depth - 1]);
        if (slot == 0)
        {
            u16 maxHp = GetMonData(&gParties[trainer][slot], MON_DATA_MAX_HP);
            u16 hp = (maxHp > 10) ? maxHp - 10 : maxHp / 2;
            u32 status = STATUS1_POISON;

            TcgCard_SetHp(&gParties[trainer][slot], hp);
            SetMonData(&gParties[trainer][slot], MON_DATA_STATUS, &status);
        }
        TcgField_SyncSlotFromMon(side, slot);
    }
    gPartiesCount[trainer] = 2;

    if (side == B_SIDE_PLAYER)
    {
        TcgHand_Reset();
        for (u8 i = 0; i < spec->handCount; i++)
            TcgHand_AddCard(spec->hand[i]);
        memset(gTcgBattleState.playerDeckRemaining, 0,
               sizeof(gTcgBattleState.playerDeckRemaining));
        memset(gTcgBattleState.playerDiscardPile, 0,
               sizeof(gTcgBattleState.playerDiscardPile));
        for (u8 i = 0; i < spec->deckCount; i++)
            gTcgBattleState.playerDeckRemaining[i] = spec->deck[i];
        for (u8 i = 0; i < spec->discardCount; i++)
            gTcgBattleState.playerDiscardPile[i] = spec->discard[i];
        gTcgBattleState.playerDeckRemainingCount = spec->deckCount;
        gTcgBattleState.playerDiscardCount = spec->discardCount;
    }
    else
    {
        memset(gTcgBattleState.opponentHand, 0, sizeof(gTcgBattleState.opponentHand));
        memset(gTcgBattleState.opponentDeckRemaining, 0,
               sizeof(gTcgBattleState.opponentDeckRemaining));
        memset(gTcgBattleState.opponentDiscardPile, 0,
               sizeof(gTcgBattleState.opponentDiscardPile));
        for (u8 i = 0; i < spec->handCount; i++)
            gTcgBattleState.opponentHand[i] = spec->hand[i];
        for (u8 i = 0; i < spec->deckCount; i++)
            gTcgBattleState.opponentDeckRemaining[i] = spec->deck[i];
        for (u8 i = 0; i < spec->discardCount; i++)
            gTcgBattleState.opponentDiscardPile[i] = spec->discard[i];
        gTcgBattleState.opponentHandCount = spec->handCount;
        gTcgBattleState.opponentDeckRemainingCount = spec->deckCount;
        gTcgBattleState.opponentDiscardCount = spec->discardCount;
    }

    for (u8 slot = 0; slot < 2; slot++)
    {
        gTcgBattleState.slotEnergyCount[side][slot] = 1;
        gTcgBattleState.slotEnergyByType[side][slot][ENERGY_GRASS] = 1;
    }

    gBattleMons[activeBattler].species = GetMonData(&gParties[trainer][0], MON_DATA_SPECIES);
    gBattleMons[activeBattler].hp = GetMonData(&gParties[trainer][0], MON_DATA_HP);
    gBattleMons[activeBattler].maxHP = GetMonData(&gParties[trainer][0], MON_DATA_MAX_HP);
    gBattleMons[activeBattler].status1 = STATUS1_POISON;
    gBattleMons[activeBattler].volatiles.confusionTimer = 0;
}

static void Trainer_SetupScenario(u16 cardId, u8 actingSide, bool8 heads)
{
    struct TrainerTestSide playerSpec;
    struct TrainerTestSide oppSpec;

    Trainer_ResetContext();
    Trainer_BeginBattleStruct();
    Trainer_BuildSide(B_SIDE_PLAYER, cardId, actingSide == B_SIDE_PLAYER, &playerSpec);
    Trainer_BuildSide(B_SIDE_OPPONENT, cardId, actingSide == B_SIDE_OPPONENT, &oppSpec);
    Trainer_ApplySide(B_SIDE_PLAYER, &playerSpec);
    Trainer_ApplySide(B_SIDE_OPPONENT, &oppSpec);
    TcgTest_SetCoinOverride(heads ? 1 : 0);
}

static void Trainer_PromoteBenchToEvolvedStack(u8 side, u8 slot)
{
    u8 trainer = (side == B_SIDE_PLAYER) ? B_TRAINER_PLAYER : B_TRAINER_OPPONENT_A;

    // Replace the one-card fixture bench with a two-card evolution stack by
    // consuming one filler from the deck, keeping the 20-card total unchanged.
    if (side == B_SIDE_PLAYER)
    {
        if (gTcgBattleState.playerDeckRemainingCount > 0)
            gTcgBattleState.playerDeckRemaining[--gTcgBattleState.playerDeckRemainingCount] = 0;
    }
    else
    {
        if (gTcgBattleState.opponentDeckRemainingCount > 0)
            gTcgBattleState.opponentDeckRemaining[--gTcgBattleState.opponentDeckRemainingCount] = 0;
    }
    memset(gTcgBattleState.fieldCardStack[side][slot], 0,
           sizeof(gTcgBattleState.fieldCardStack[side][slot]));
    gTcgBattleState.fieldCardStack[side][slot][0] = CARD_BULBASAUR_LV12;
    gTcgBattleState.fieldCardStack[side][slot][1] = CARD_IVYSAUR_LV20;
    gTcgBattleState.fieldCardDepth[side][slot] = 2;
    CreateTempMonFromCardId(&gParties[trainer][slot], CARD_IVYSAUR_LV20);
    TcgField_SyncSlotFromMon(side, slot);
}

static void Trainer_SortIds(u16 *ids, u8 count)
{
    for (u8 i = 1; i < count; i++)
    {
        u16 key = ids[i];
        s8 j = (s8)i - 1;

        while (j >= 0 && ids[j] > key)
        {
            ids[j + 1] = ids[j];
            j--;
        }
        ids[j + 1] = key;
    }
}

static u8 Trainer_CollectSideIds(u8 side, u16 *out)
{
    u8 count = 0;
    u8 trainer = (side == B_SIDE_PLAYER) ? B_TRAINER_PLAYER : B_TRAINER_OPPONENT_A;

    if (side == B_SIDE_PLAYER)
    {
        for (u8 i = 0; i < TcgHand_GetCount(); i++)
            out[count++] = TcgHand_GetCard(i);
        for (u8 i = 0; i < gTcgBattleState.playerDeckRemainingCount; i++)
            out[count++] = gTcgBattleState.playerDeckRemaining[i];
        for (u8 i = 0; i < gTcgBattleState.playerDiscardCount; i++)
            out[count++] = gTcgBattleState.playerDiscardPile[i];
    }
    else
    {
        for (u8 i = 0; i < gTcgBattleState.opponentHandCount; i++)
            out[count++] = gTcgBattleState.opponentHand[i];
        for (u8 i = 0; i < gTcgBattleState.opponentDeckRemainingCount; i++)
            out[count++] = gTcgBattleState.opponentDeckRemaining[i];
        for (u8 i = 0; i < gTcgBattleState.opponentDiscardCount; i++)
            out[count++] = gTcgBattleState.opponentDiscardPile[i];
    }

    for (u8 slot = 0; slot < MAX_FIELD_POKEMON; slot++)
    {
        u8 depth = gTcgBattleState.fieldCardDepth[side][slot];

        if (depth > 0)
        {
            for (u8 d = 0; d < depth; d++)
                out[count++] = gTcgBattleState.fieldCardStack[side][slot][d];
        }
        else if (GetMonData(&gParties[trainer][slot], MON_DATA_SPECIES) != SPECIES_NONE)
        {
            out[count++] = GetMonCardId(&gParties[trainer][slot]);
        }
    }
    return count;
}

static bool8 Trainer_HandZoneHasCard(u8 side, u16 cardId)
{
    if (side == B_SIDE_PLAYER)
    {
        for (u8 i = 0; i < TcgHand_GetCount(); i++)
            if (TcgHand_GetCard(i) == cardId)
                return TRUE;
    }
    else
    {
        for (u8 i = 0; i < gTcgBattleState.opponentHandCount; i++)
            if (gTcgBattleState.opponentHand[i] == cardId)
                return TRUE;
    }
    return FALSE;
}

static bool8 Trainer_DiscardZoneHasCard(u8 side, u16 cardId)
{
    const u16 *pile = (side == B_SIDE_PLAYER)
        ? gTcgBattleState.playerDiscardPile
        : gTcgBattleState.opponentDiscardPile;
    u8 count = (side == B_SIDE_PLAYER)
        ? gTcgBattleState.playerDiscardCount
        : gTcgBattleState.opponentDiscardCount;

    for (u8 i = 0; i < count; i++)
        if (pile[i] == cardId)
            return TRUE;
    return FALSE;
}

static bool8 Trainer_HandHasCard(u16 cardId)
{
    return Trainer_HandZoneHasCard(B_SIDE_PLAYER, cardId);
}

static void Trainer_ExpectConservation(u8 side, const u16 *initial, u8 initialCount)
{
    u16 current[32];
    u16 before[32];
    u8 count = Trainer_CollectSideIds(side, current);

    EXPECT_EQ(count, initialCount);
    EXPECT_EQ(initialCount, TRAINER_TEST_DECK_SIZE);
    for (u8 i = 0; i < initialCount; i++)
        before[i] = initial[i];
    Trainer_SortIds(before, initialCount);
    Trainer_SortIds(current, count);
    for (u8 i = 0; i < initialCount && i < count; i++)
        EXPECT_EQ(current[i], before[i]);
}

static void Trainer_RemoveFromActingHand(u8 side, u16 cardId)
{
    if (side == B_SIDE_PLAYER)
    {
        EXPECT_EQ(TcgHand_GetCard(0), cardId);
        TcgHand_RemoveAt(0);
    }
    else
    {
        EXPECT_EQ(gTcgBattleState.opponentHand[0], cardId);
        for (u8 i = 0; i + 1 < gTcgBattleState.opponentHandCount; i++)
            gTcgBattleState.opponentHand[i] = gTcgBattleState.opponentHand[i + 1];
        gTcgBattleState.opponentHand[--gTcgBattleState.opponentHandCount] = 0;
    }
    gTcgBattleState.pendingTrainerCard = cardId;
}

static void Trainer_PickInteractiveChoices(u16 cardId, u8 side)
{
    u16 options[TRAINER_TEST_PICKER_MAX];
    u8 count;

    if (!TcgTrainerCards_SelectionRequired(cardId))
        return;

    memset(gTcgBattleState.pendingTrainerSelections, 0,
           sizeof(gTcgBattleState.pendingTrainerSelections));
    gTcgBattleState.pendingTrainerSelectionCount = 0;

    count = TcgTrainerCards_BuildSelectionList(cardId, side, 0, NULL, 0,
                                               options, TRAINER_TEST_PICKER_MAX);
    EXPECT(count > 0);
    if (count == 0)
        return;

    // Choose the last option (not the legacy first-legal fallback) to prove
    // the execution path honors the interactive selection.
    gTcgBattleState.pendingTrainerSelections[0] = options[count - 1];
    gTcgBattleState.pendingTrainerSelectionCount = 1;

    if (cardId == CARD_POKEMON_TRADER)
    {
        count = TcgTrainerCards_BuildSelectionList(cardId, side, 1, NULL, 0,
                                                   options, TRAINER_TEST_PICKER_MAX);
        EXPECT(count > 0);
        if (count > 0)
        {
            gTcgBattleState.pendingTrainerSelections[1] = options[count - 1];
            gTcgBattleState.pendingTrainerSelectionCount = 2;
        }
    }
    else if (cardId == CARD_NIGHTLY_GARBAGE_RUN)
    {
        u8 chosen = 1;
        while (chosen < TCG_TRAINER_MAX_SELECTIONS)
        {
            count = TcgTrainerCards_BuildSelectionList(cardId, side, chosen,
                gTcgBattleState.pendingTrainerSelections, chosen,
                options, TRAINER_TEST_PICKER_MAX);
            if (count == 0)
                break;
            gTcgBattleState.pendingTrainerSelections[chosen] = options[count - 1];
            chosen++;
        }
        gTcgBattleState.pendingTrainerSelectionCount = chosen;
    }
}

static void Trainer_RunScenario(u8 side, u16 cardId, bool8 heads)
{
    u16 playerBefore[32];
    u16 oppBefore[32];
    u8 playerBeforeCount;
    u8 oppBeforeCount;
    u8 targetSlot;
    bool8 success;
    bool8 consumed;

    Trainer_SetupScenario(cardId, side, heads);
    playerBeforeCount = Trainer_CollectSideIds(B_SIDE_PLAYER, playerBefore);
    oppBeforeCount = Trainer_CollectSideIds(B_SIDE_OPPONENT, oppBefore);
    EXPECT_EQ(playerBeforeCount, TRAINER_TEST_DECK_SIZE);
    EXPECT_EQ(oppBeforeCount, TRAINER_TEST_DECK_SIZE);
    EXPECT(TcgTrainerRules_CanUse(cardId, side));

    targetSlot = TcgTrainerRules_FindFirstTargetForSide(cardId, side);
    if (targetSlot == 0xFF)
        targetSlot = 0;

    Trainer_RemoveFromActingHand(side, cardId);
    Trainer_PickInteractiveChoices(cardId, side);

    if (side == B_SIDE_PLAYER)
        success = ExecuteTrainerCardEffect(cardId, B_BATTLER_0, targetSlot);
    else
        success = ExecuteOpponentTrainerCardEffect(cardId);
    (void)success;

    consumed = TcgTrainerRules_ShouldConsume(cardId, success);
    if (consumed)
        EXPECT(Trainer_DiscardZoneHasCard(side, cardId));
    else
        EXPECT(Trainer_HandZoneHasCard(side, cardId));

    Trainer_ExpectConservation(B_SIDE_PLAYER, playerBefore, playerBeforeCount);
    Trainer_ExpectConservation(B_SIDE_OPPONENT, oppBefore, oppBeforeCount);
    EXPECT(gTcgBattleState.pendingTrainerSelectionCount == 0);

    TcgTest_SetCoinOverride(-1);
    TcgMessage_Reset();
    Trainer_EndBattleStruct();
}

TEST("TCG trainers: all 48 rules exist and reject empty preconditions")
{
    Trainer_ResetContext();
    EXPECT_EQ(TcgTrainerRules_GetCount(), 48);

    for (u16 i = 0; i < TcgTrainerRules_GetCount(); i++)
    {
        const struct TcgTrainerRule *rule = TcgTrainerRules_GetByIndex(i);
        EXPECT_NE(rule, NULL);
        if (rule == NULL)
            continue;

        for (u8 side = 0; side < NUM_BATTLE_SIDES; side++)
        {
            bool8 usable = TcgTrainerRules_CanUse(rule->cardId, side);
            if (rule->cardId == CARD_GOOP_GAS_ATTACK)
                EXPECT(usable);
            else
                EXPECT(!usable);

            EXPECT(!TcgTrainerRules_IsValidTarget(rule->cardId, 0xFF));
            EXPECT(!TcgTrainerRules_IsValidTarget(rule->cardId, MAX_FIELD_POKEMON));
            EXPECT_EQ(TcgTrainerRules_FindFirstTargetForSide(rule->cardId, side), 0xFF);
        }
    }
    TcgMessage_Reset();
}

static void Trainer_RunAllForSideAndCoin(u8 side, bool8 heads)
{
    for (u16 i = 0; i < TcgTrainerRules_GetCount(); i++)
    {
        const struct TcgTrainerRule *rule = TcgTrainerRules_GetByIndex(i);
        if (rule == NULL)
            continue;
        Trainer_RunScenario(side, rule->cardId, heads);
    }
}

TEST("TCG trainers: player resolves all 48 on heads with 20-card conservation")
{
    Trainer_RunAllForSideAndCoin(B_SIDE_PLAYER, TRUE);
}

TEST("TCG trainers: player resolves all 48 on tails with 20-card conservation")
{
    Trainer_RunAllForSideAndCoin(B_SIDE_PLAYER, FALSE);
}

TEST("TCG trainers: rival resolves all 48 on heads with 20-card conservation")
{
    Trainer_RunAllForSideAndCoin(B_SIDE_OPPONENT, TRUE);
}

TEST("TCG trainers: rival resolves all 48 on tails with 20-card conservation")
{
    Trainer_RunAllForSideAndCoin(B_SIDE_OPPONENT, FALSE);
}

TEST("TCG trainers: target preconditions reject invalid field slots")
{
    for (u16 i = 0; i < TcgTrainerRules_GetCount(); i++)
    {
        const struct TcgTrainerRule *rule = TcgTrainerRules_GetByIndex(i);
        if (rule == NULL)
            continue;

        {
            struct TrainerTestSide playerSpec;
            struct TrainerTestSide oppSpec;

            Trainer_ResetContext();
            Trainer_BeginBattleStruct();
            // Build the player as the acting side so setup-dependent selector
            // cards (Devolution Spray, Pokemon Breeder) have a legal target.
            Trainer_BuildSide(B_SIDE_PLAYER, rule->cardId, TRUE, &playerSpec);
            Trainer_BuildSide(B_SIDE_OPPONENT, rule->cardId, FALSE, &oppSpec);
            Trainer_ApplySide(B_SIDE_PLAYER, &playerSpec);
            Trainer_ApplySide(B_SIDE_OPPONENT, &oppSpec);
        }

        {
            u8 targetType = TcgTrainerRules_TargetType(rule->cardId);
            u8 valid = TcgTrainerRules_FindFirstTargetForSide(rule->cardId, B_SIDE_PLAYER);

            if (targetType == TCG_TRAINER_TARGET_NONE
             || targetType == TCG_TRAINER_TARGET_DECK
             || targetType == TCG_TRAINER_TARGET_DISCARD
             || targetType == TCG_TRAINER_TARGET_HAND)
            {
                EXPECT_EQ(valid, 0xFF);
            }
            else
            {
                EXPECT(valid < MAX_FIELD_POKEMON);
                if (valid < MAX_FIELD_POKEMON)
                    EXPECT(TcgTrainerRules_IsValidTarget(rule->cardId, valid));
                EXPECT(!TcgTrainerRules_IsValidTarget(rule->cardId, 0xFF));
                EXPECT(!TcgTrainerRules_IsValidTarget(rule->cardId, MAX_FIELD_POKEMON));
                if (targetType == TCG_TRAINER_TARGET_OWN_BENCH
                 || targetType == TCG_TRAINER_TARGET_OPP_BENCH)
                    EXPECT(!TcgTrainerRules_IsValidTarget(rule->cardId, 0));
                EXPECT_NE(TcgTrainerRules_GetTargetFailureText(rule->cardId, B_SIDE_PLAYER, 0xFF),
                          NULL);
            }
        }
        Trainer_EndBattleStruct();
        TcgMessage_Reset();
    }
    TcgMessage_Reset();
}

TEST("TCG trainers: B cancel returns every card intact and clears pending state")
{
    for (u16 i = 0; i < TcgTrainerRules_GetCount(); i++)
    {
        const struct TcgTrainerRule *rule = TcgTrainerRules_GetByIndex(i);
        u16 before[32];
        u8 beforeCount;
        u8 handBefore;
        u8 cardCount;

        if (rule == NULL)
            continue;

        Trainer_SetupScenario(rule->cardId, B_SIDE_PLAYER, TRUE);
        beforeCount = Trainer_CollectSideIds(B_SIDE_PLAYER, before);
        EXPECT_EQ(beforeCount, TRAINER_TEST_DECK_SIZE);
        handBefore = TcgHand_GetCount();
        Trainer_RemoveFromActingHand(B_SIDE_PLAYER, rule->cardId);
        gTcgBattleState.pendingTrainerTarget = 2;
        gTcgBattleState.pendingFieldCard = rule->cardId;
        gTcgBattleState.pendingFieldAction = TCG_FIELD_ACTION_TRAINER_TARGET;
        gTcgBattleState.pendingTrainerSelections[0] = CARD_POTION;
        gTcgBattleState.pendingTrainerSelectionCount = 1;
        gTcgBattleState.supporterUsedBySide[B_SIDE_PLAYER] = FALSE;
        TcgTurn_SetBusy(TRUE);

        TcgTrainerCards_CancelPendingUse(B_SIDE_PLAYER);

        cardCount = TcgHand_GetCount();
        EXPECT(Trainer_HandHasCard(rule->cardId));
        EXPECT_EQ(cardCount, handBefore);
        EXPECT_EQ(gTcgBattleState.pendingTrainerCard, 0);
        EXPECT_EQ(gTcgBattleState.pendingTrainerTarget, 0);
        EXPECT_EQ(gTcgBattleState.pendingFieldCard, 0);
        EXPECT_EQ(gTcgBattleState.pendingFieldAction, TCG_FIELD_ACTION_NONE);
        EXPECT_EQ(gTcgBattleState.pendingTrainerSelectionCount, 0);
        EXPECT_EQ(gTcgBattleState.pendingTrainerSelections[0], 0);
        EXPECT(!TcgTurn_IsBusy());
        EXPECT(!gTcgBattleState.supporterUsedBySide[B_SIDE_PLAYER]);
        Trainer_ExpectConservation(B_SIDE_PLAYER, before, beforeCount);

        TcgMessage_Reset();
        Trainer_EndBattleStruct();
    }
    TcgMessage_Reset();
}

TEST("TCG trainers: evolved field stacks are conserved by Scoop Up, Super Scoop Up and Mr. Fuji")
{
    static const u16 cards[] = { CARD_SCOOP_UP, CARD_SUPER_SCOOP_UP, CARD_MR_FUJI };

    for (u8 side = 0; side < NUM_BATTLE_SIDES; side++)
    {
        for (u32 c = 0; c < ARRAY_COUNT(cards); c++)
        {
            u16 before[32];
            u8 beforeCount;
            bool8 success;

            Trainer_SetupScenario(cards[c], side, TRUE);
            Trainer_PromoteBenchToEvolvedStack(side, 1);
            beforeCount = Trainer_CollectSideIds(side, before);
            EXPECT_EQ(beforeCount, TRAINER_TEST_DECK_SIZE);
            Trainer_RemoveFromActingHand(side, cards[c]);

            if (side == B_SIDE_PLAYER)
                success = ExecuteTrainerCardEffect(cards[c], B_BATTLER_0, 1);
            else
                success = ExecuteOpponentTrainerCardEffect(cards[c]);
            EXPECT(success);
            EXPECT_EQ(gTcgBattleState.fieldCardDepth[side][1], 0);
            Trainer_ExpectConservation(side, before, beforeCount);
            EXPECT_EQ(gTcgBattleState.pendingTrainerSelectionCount, 0);
            TcgMessage_Reset();
            Trainer_EndBattleStruct();
        }
    }

    // Full hand must reject Scoop Up before touching the evolution stack.
    {
        u16 before[32];
        u8 beforeCount;

        Trainer_SetupScenario(CARD_SCOOP_UP, B_SIDE_PLAYER, TRUE);
        Trainer_PromoteBenchToEvolvedStack(B_SIDE_PLAYER, 1);
        beforeCount = Trainer_CollectSideIds(B_SIDE_PLAYER, before);
        Trainer_RemoveFromActingHand(B_SIDE_PLAYER, CARD_SCOOP_UP);
        while (TcgHand_GetCount() < TCG_HAND_MAX
            && gTcgBattleState.playerDeckRemainingCount > 0)
        {
            u16 cardId = gTcgBattleState.playerDeckRemaining[--gTcgBattleState.playerDeckRemainingCount];
            gTcgBattleState.playerDeckRemaining[gTcgBattleState.playerDeckRemainingCount] = 0;
            TcgHand_AddCard(cardId);
        }
        EXPECT_EQ(TcgHand_GetCount(), TCG_HAND_MAX);
        EXPECT(!ExecuteTrainerCardEffect(CARD_SCOOP_UP, B_BATTLER_0, 1));
        EXPECT_EQ(gTcgBattleState.fieldCardDepth[B_SIDE_PLAYER][1], 2);
        Trainer_ExpectConservation(B_SIDE_PLAYER, before, beforeCount);
        TcgMessage_Reset();
        Trainer_EndBattleStruct();
    }
}

TEST("TCG trainers: interactive choice lists cover search and recovery selectors")
{
    static const u16 selectorCards[] = {
        CARD_ITEM_FINDER,
        CARD_COMPUTER_SEARCH,
        CARD_POKEMON_TRADER,
        CARD_MASTER_BALL,
        CARD_POKEMON_RECALL,
        CARD_BILLS_PC,
        CARD_MOON_STONE,
        CARD_THE_BOSSS_WAY,
        CARD_FOSSIL_EXCAVATION,
        CARD_REVIVE,
        CARD_MAX_REVIVE,
        CARD_POKEMON_FLUTE,
        CARD_NIGHTLY_GARBAGE_RUN,
    };
    u16 options[TRAINER_TEST_PICKER_MAX];

    for (u32 i = 0; i < ARRAY_COUNT(selectorCards); i++)
    {
        u8 count;

        Trainer_SetupScenario(selectorCards[i], B_SIDE_PLAYER, TRUE);
        EXPECT(TcgTrainerCards_SelectionRequired(selectorCards[i]));
        EXPECT(TcgTrainerCards_GetSelectionStageCount(selectorCards[i]) > 0);
        count = TcgTrainerCards_BuildSelectionList(selectorCards[i], B_SIDE_PLAYER, 0,
                                                   NULL, 0, options, TRAINER_TEST_PICKER_MAX);
        EXPECT(count > 0);
        if (selectorCards[i] == CARD_POKEMON_TRADER)
        {
            EXPECT_EQ(TcgTrainerCards_GetSelectionStageCount(selectorCards[i]), 2);
            count = TcgTrainerCards_BuildSelectionList(selectorCards[i], B_SIDE_PLAYER, 1,
                                                       NULL, 0, options, TRAINER_TEST_PICKER_MAX);
            EXPECT(count > 0);
        }
        if (selectorCards[i] == CARD_NIGHTLY_GARBAGE_RUN)
            EXPECT_EQ(TcgTrainerCards_GetSelectionStageCount(selectorCards[i]), 3);
        TcgMessage_Reset();
        Trainer_EndBattleStruct();
    }

    for (u16 cardId = 1; cardId <= NUM_TCG_CARDS; cardId++)
    {
        bool8 expected = FALSE;
        for (u32 i = 0; i < ARRAY_COUNT(selectorCards); i++)
            if (selectorCards[i] == cardId)
                expected = TRUE;
        EXPECT_EQ(TcgTrainerCards_SelectionRequired(cardId), expected);
    }
}

TEST("TCG trainers: chosen discard, deck and hand cards are honored")
{
    u16 options[TRAINER_TEST_PICKER_MAX];
    u8 count;
    u16 chosen;
    u16 before[32];
    u8 beforeCount;

    // Recycle: heads puts the chosen discard card on top of the deck.
    Trainer_SetupScenario(CARD_RECYCLE, B_SIDE_PLAYER, TRUE);
    beforeCount = Trainer_CollectSideIds(B_SIDE_PLAYER, before);
    Trainer_RemoveFromActingHand(B_SIDE_PLAYER, CARD_RECYCLE);
    count = TcgTrainerCards_BuildSelectionList(CARD_RECYCLE, B_SIDE_PLAYER, 0,
                                               NULL, 0, options, TRAINER_TEST_PICKER_MAX);
    EXPECT_EQ(count, 4);
    chosen = options[0];
    gTcgBattleState.pendingTrainerSelections[0] = chosen;
    gTcgBattleState.pendingTrainerSelectionCount = 1;
    ExecuteTrainerCardEffect(CARD_RECYCLE, B_BATTLER_0, 0);
    EXPECT_EQ(gTcgBattleState.playerDeckRemainingCount > 0 ? gTcgBattleState.playerDeckRemaining[0] : 0,
              chosen);
    Trainer_ExpectConservation(B_SIDE_PLAYER, before, beforeCount);
    TcgMessage_Reset();
    Trainer_EndBattleStruct();

    // Master Ball: takes the selected Pokemon from the top seven.
    Trainer_SetupScenario(CARD_MASTER_BALL, B_SIDE_PLAYER, TRUE);
    beforeCount = Trainer_CollectSideIds(B_SIDE_PLAYER, before);
    Trainer_RemoveFromActingHand(B_SIDE_PLAYER, CARD_MASTER_BALL);
    count = TcgTrainerCards_BuildSelectionList(CARD_MASTER_BALL, B_SIDE_PLAYER, 0,
                                               NULL, 0, options, TRAINER_TEST_PICKER_MAX);
    EXPECT(count >= 2);
    chosen = options[count - 1];
    gTcgBattleState.pendingTrainerSelections[0] = chosen;
    gTcgBattleState.pendingTrainerSelectionCount = 1;
    EXPECT(ExecuteTrainerCardEffect(CARD_MASTER_BALL, B_BATTLER_0, 0));
    EXPECT(Trainer_HandHasCard(chosen));
    Trainer_ExpectConservation(B_SIDE_PLAYER, before, beforeCount);
    TcgMessage_Reset();
    Trainer_EndBattleStruct();

    // Computer Search: discards two then takes the selected deck card.
    Trainer_SetupScenario(CARD_COMPUTER_SEARCH, B_SIDE_PLAYER, TRUE);
    beforeCount = Trainer_CollectSideIds(B_SIDE_PLAYER, before);
    Trainer_RemoveFromActingHand(B_SIDE_PLAYER, CARD_COMPUTER_SEARCH);
    count = TcgTrainerCards_BuildSelectionList(CARD_COMPUTER_SEARCH, B_SIDE_PLAYER, 0,
                                               NULL, 0, options, TRAINER_TEST_PICKER_MAX);
    EXPECT(count > 0);
    chosen = options[count - 1];
    gTcgBattleState.pendingTrainerSelections[0] = chosen;
    gTcgBattleState.pendingTrainerSelectionCount = 1;
    EXPECT(ExecuteTrainerCardEffect(CARD_COMPUTER_SEARCH, B_BATTLER_0, 0));
    EXPECT(Trainer_HandHasCard(chosen));
    Trainer_ExpectConservation(B_SIDE_PLAYER, before, beforeCount);
    TcgMessage_Reset();
    Trainer_EndBattleStruct();

    // Pokemon Trader: exchanges the selected hand Pokemon with the selected
    // deck Pokemon.
    Trainer_SetupScenario(CARD_POKEMON_TRADER, B_SIDE_PLAYER, TRUE);
    beforeCount = Trainer_CollectSideIds(B_SIDE_PLAYER, before);
    Trainer_RemoveFromActingHand(B_SIDE_PLAYER, CARD_POKEMON_TRADER);
    count = TcgTrainerCards_BuildSelectionList(CARD_POKEMON_TRADER, B_SIDE_PLAYER, 0,
                                               NULL, 0, options, TRAINER_TEST_PICKER_MAX);
    EXPECT(count > 0);
    u16 chosenHand = options[count - 1];
    count = TcgTrainerCards_BuildSelectionList(CARD_POKEMON_TRADER, B_SIDE_PLAYER, 1,
                                               NULL, 0, options, TRAINER_TEST_PICKER_MAX);
    EXPECT(count > 0);
    u16 chosenDeck = options[count - 1];
    gTcgBattleState.pendingTrainerSelections[0] = chosenHand;
    gTcgBattleState.pendingTrainerSelections[1] = chosenDeck;
    gTcgBattleState.pendingTrainerSelectionCount = 2;
    EXPECT(ExecuteTrainerCardEffect(CARD_POKEMON_TRADER, B_BATTLER_0, 0));
    EXPECT(Trainer_HandHasCard(chosenDeck));
    Trainer_ExpectConservation(B_SIDE_PLAYER, before, beforeCount);
    TcgMessage_Reset();
    Trainer_EndBattleStruct();
}

TEST("TCG trainers: H4.5 redesigned Challenge, Team Rocket!, Pokedex and Retransfer")
{
    u16 before[32];
    u8 beforeCount;

    // Challenge!: discards 1 Energy from the foe Active when present.
    Trainer_SetupScenario(CARD_CHALLENGE, B_SIDE_PLAYER, TRUE);
    beforeCount = Trainer_CollectSideIds(B_SIDE_PLAYER, before);
    Trainer_RemoveFromActingHand(B_SIDE_PLAYER, CARD_CHALLENGE);
    EXPECT_EQ(gTcgBattleState.slotEnergyCount[B_SIDE_OPPONENT][0], 1);
    EXPECT(ExecuteTrainerCardEffect(CARD_CHALLENGE, B_BATTLER_0, 0));
    EXPECT_EQ(gTcgBattleState.slotEnergyCount[B_SIDE_OPPONENT][0], 0);
    Trainer_ExpectConservation(B_SIDE_PLAYER, before, beforeCount);
    TcgMessage_Reset();
    Trainer_EndBattleStruct();

    // Challenge! fallback: no foe Energy means drawing 2 cards instead.
    Trainer_SetupScenario(CARD_CHALLENGE, B_SIDE_PLAYER, TRUE);
    beforeCount = Trainer_CollectSideIds(B_SIDE_PLAYER, before);
    gTcgBattleState.slotEnergyCount[B_SIDE_OPPONENT][0] = 0;
    Trainer_RemoveFromActingHand(B_SIDE_PLAYER, CARD_CHALLENGE);
    EXPECT(ExecuteTrainerCardEffect(CARD_CHALLENGE, B_BATTLER_0, 0));
    EXPECT_EQ(TcgHand_GetCount(), 6);
    EXPECT_EQ(gTcgBattleState.playerDeckRemainingCount, 7);
    Trainer_ExpectConservation(B_SIDE_PLAYER, before, beforeCount);
    TcgMessage_Reset();
    Trainer_EndBattleStruct();

    // Team Rocket!: draws 1 per living Dark Pokemon in play (minimum 1).
    Trainer_SetupScenario(CARD_HERE_COMES_TEAM_ROCKET, B_SIDE_PLAYER, TRUE);
    beforeCount = Trainer_CollectSideIds(B_SIDE_PLAYER, before);
    Trainer_RemoveFromActingHand(B_SIDE_PLAYER, CARD_HERE_COMES_TEAM_ROCKET);
    EXPECT(ExecuteTrainerCardEffect(CARD_HERE_COMES_TEAM_ROCKET, B_BATTLER_0, 0));
    EXPECT_EQ(TcgHand_GetCount(), 5);
    EXPECT_EQ(gTcgBattleState.playerDeckRemainingCount, 8);
    Trainer_ExpectConservation(B_SIDE_PLAYER, before, beforeCount);
    TcgMessage_Reset();
    Trainer_EndBattleStruct();

    Trainer_SetupScenario(CARD_HERE_COMES_TEAM_ROCKET, B_SIDE_PLAYER, TRUE);
    beforeCount = Trainer_CollectSideIds(B_SIDE_PLAYER, before);
    CreateTempMonFromCardId(&gParties[B_TRAINER_PLAYER][0], CARD_DARK_ARBOK);
    CreateTempMonFromCardId(&gParties[B_TRAINER_PLAYER][1], CARD_DARK_GOLBAT);
    TcgField_SyncSlotFromMon(B_SIDE_PLAYER, 0);
    TcgField_SyncSlotFromMon(B_SIDE_PLAYER, 1);
    Trainer_RemoveFromActingHand(B_SIDE_PLAYER, CARD_HERE_COMES_TEAM_ROCKET);
    EXPECT(ExecuteTrainerCardEffect(CARD_HERE_COMES_TEAM_ROCKET, B_BATTLER_0, 0));
    EXPECT_EQ(TcgHand_GetCount(), 6);
    EXPECT_EQ(gTcgBattleState.playerDeckRemainingCount, 7);
    Trainer_ExpectConservation(B_SIDE_PLAYER, before, beforeCount);
    TcgMessage_Reset();
    Trainer_EndBattleStruct();

    // Pokedex: takes the first Basic among the top 4 and bottoms the rest.
    Trainer_SetupScenario(CARD_POKEDEX, B_SIDE_PLAYER, TRUE);
    beforeCount = Trainer_CollectSideIds(B_SIDE_PLAYER, before);
    Trainer_RemoveFromActingHand(B_SIDE_PLAYER, CARD_POKEDEX);
    EXPECT(ExecuteTrainerCardEffect(CARD_POKEDEX, B_BATTLER_0, 0));
    EXPECT_EQ(TcgHand_GetCount(), 5);
    EXPECT_EQ(gTcgBattleState.playerDeckRemainingCount, 8);
    EXPECT_EQ(gTcgBattleState.playerDeckRemaining[5], CARD_BULBASAUR_LV12);
    EXPECT(Trainer_HandZoneHasCard(B_SIDE_PLAYER, CARD_SQUIRTLE_LV14));
    Trainer_ExpectConservation(B_SIDE_PLAYER, before, beforeCount);
    TcgMessage_Reset();
    Trainer_EndBattleStruct();

    // Pokemon Retransfer: shuffles an Evolution from discard into deck, draws 1.
    Trainer_SetupScenario(CARD_POKEMON_RETRANSFER, B_SIDE_PLAYER, TRUE);
    beforeCount = Trainer_CollectSideIds(B_SIDE_PLAYER, before);
    Trainer_RemoveFromActingHand(B_SIDE_PLAYER, CARD_POKEMON_RETRANSFER);
    EXPECT(ExecuteTrainerCardEffect(CARD_POKEMON_RETRANSFER, B_BATTLER_0, 0));
    EXPECT_EQ(TcgHand_GetCount(), 5);
    EXPECT_EQ(gTcgBattleState.playerDeckRemainingCount, 9);
    EXPECT_EQ(gTcgBattleState.playerDiscardCount, 4);
    Trainer_ExpectConservation(B_SIDE_PLAYER, before, beforeCount);
    TcgMessage_Reset();
    Trainer_EndBattleStruct();
}

static bool8 Trainer_IsBasicNotSpecial(u16 cardId)
{
    const struct TcgCardInfo *info = GetTcgCardInfo(cardId);

    if (info == NULL || info->cardType != CARD_TYPE_POKEMON_BASIC || info->species == SPECIES_NONE)
        return FALSE;
    return cardId != CARD_MYSTERIOUS_FOSSIL && cardId != CARD_CLEFAIRY_DOLL;
}

TEST("TCG trainers: Poke Receiver and Recycle resolve coin-first without a selector")
{
    static const u16 cards[] = { CARD_POKE_RECEIVER, CARD_RECYCLE };
    u16 before[32];
    u8 beforeCount;

    for (u32 c = 0; c < ARRAY_COUNT(cards); c++)
    {
        u16 cardId = cards[c];

        // Tails: no selector was opened, the effect fails, and the card is
        // still conserved in discard.
        Trainer_SetupScenario(cardId, B_SIDE_PLAYER, FALSE);
        beforeCount = Trainer_CollectSideIds(B_SIDE_PLAYER, before);
        Trainer_RemoveFromActingHand(B_SIDE_PLAYER, cardId);
        EXPECT(!TcgTrainerCards_SelectionRequired(cardId));
        EXPECT_EQ(TcgTrainerCards_GetSelectionStageCount(cardId), 0);
        EXPECT(!ExecuteTrainerCardEffect(cardId, B_BATTLER_0, 0));
        EXPECT_EQ(gTcgBattleState.pendingTrainerSelectionCount, 0);
        Trainer_ExpectConservation(B_SIDE_PLAYER, before, beforeCount);
        TcgMessage_Reset();
        Trainer_EndBattleStruct();

        // Heads: with no pending selection, the first Basic / newest discard
        // is chosen deterministically after the coin flip.
        Trainer_SetupScenario(cardId, B_SIDE_PLAYER, TRUE);
        beforeCount = Trainer_CollectSideIds(B_SIDE_PLAYER, before);
        u8 deckBefore = gTcgBattleState.playerDeckRemainingCount;
        u8 discardBefore = gTcgBattleState.playerDiscardCount;
        u8 handBefore = TcgHand_GetCount();
        u16 expected = 0;

        if (cardId == CARD_POKE_RECEIVER)
        {
            for (u8 i = 0; i < deckBefore; i++)
            {
                if (Trainer_IsBasicNotSpecial(gTcgBattleState.playerDeckRemaining[i]))
                {
                    expected = gTcgBattleState.playerDeckRemaining[i];
                    break;
                }
            }
        }
        else if (discardBefore > 0)
        {
            expected = gTcgBattleState.playerDiscardPile[discardBefore - 1];
        }
        EXPECT(expected != 0);

        Trainer_RemoveFromActingHand(B_SIDE_PLAYER, cardId);
        EXPECT(!TcgTrainerCards_SelectionRequired(cardId));
        EXPECT(ExecuteTrainerCardEffect(cardId, B_BATTLER_0, 0));
        EXPECT_EQ(gTcgBattleState.pendingTrainerSelectionCount, 0);

        if (cardId == CARD_POKE_RECEIVER)
        {
            EXPECT_EQ(gTcgBattleState.playerDeckRemainingCount, deckBefore - 1);
            EXPECT_EQ(TcgHand_GetCount(), handBefore);
            EXPECT(Trainer_HandZoneHasCard(B_SIDE_PLAYER, expected));
        }
        else
        {
            EXPECT_EQ(gTcgBattleState.playerDeckRemainingCount, deckBefore + 1);
            EXPECT_EQ(gTcgBattleState.playerDeckRemaining[0], expected);
            EXPECT_EQ(TcgHand_GetCount(), handBefore - 1);
        }
        Trainer_ExpectConservation(B_SIDE_PLAYER, before, beforeCount);
        TcgMessage_Reset();
        Trainer_EndBattleStruct();
    }
}

TEST("TCG trainers: only PlusPower uses the stat-change animation")
{
    static const u16 nonStatCards[] =
    {
        CARD_IMAKUNI_CARD,
        CARD_PROFESSOR_OAK,
        CARD_COMPUTER_SEARCH,
        CARD_POKEMON_FLUTE,
        CARD_BILL,
        CARD_POKE_RECEIVER,
        CARD_HERE_COMES_TEAM_ROCKET,
    };

    // PlusPower really adds damage to the Active, so the attack-rose stat-up
    // visual stays reserved for it.
    EXPECT_EQ(TcgTrainerRules_GetAnimation(CARD_PLUS_POWER), B_ANIM_STATS_CHANGE);

    for (u32 i = 0; i < ARRAY_COUNT(nonStatCards); i++)
    {
        u8 anim = TcgTrainerRules_GetAnimation(nonStatCards[i]);
        EXPECT(anim != B_ANIM_STATS_CHANGE);
        EXPECT(anim != B_ANIM_SNATCH_MOVE);
    }

    EXPECT_EQ(TcgTrainerRules_GetAnimation(CARD_BILL), B_ANIM_HELD_ITEM_EFFECT);
    EXPECT_EQ(TcgTrainerRules_GetAnimation(CARD_PROFESSOR_OAK), B_ANIM_RAINBOW);
    EXPECT_EQ(TcgTrainerRules_GetAnimation(CARD_COMPUTER_SEARCH), B_ANIM_ITEM_STEAL);
    EXPECT_EQ(TcgTrainerRules_GetAnimation(CARD_POKE_RECEIVER), B_ANIM_ITEM_STEAL);
    EXPECT_EQ(TcgTrainerRules_GetAnimation(CARD_POKEMON_FLUTE), B_ANIM_AQUA_RING_HEAL);
    EXPECT_EQ(TcgTrainerRules_GetAnimation(CARD_IMAKUNI_CARD), B_ANIM_MON_SCARED);
    EXPECT_EQ(TcgTrainerRules_GetAnimation(CARD_HERE_COMES_TEAM_ROCKET), B_ANIM_FOG_CONTINUES);

    // Unknown Trainer ids must not fall back to the attack-rose animation.
    EXPECT(TcgTrainerRules_GetAnimation(0xFFFF) != B_ANIM_STATS_CHANGE);
}
