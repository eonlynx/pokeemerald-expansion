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

static struct BattleStruct *sPowSavedBattleStruct;
static struct BattleStruct *sPowBattleStruct;

static void Pow_Begin(void)
{
    sPowSavedBattleStruct = gBattleStruct;
    sPowBattleStruct = AllocZeroed(sizeof(*sPowBattleStruct));
    gBattleStruct = sPowBattleStruct;
}

static void Pow_End(void)
{
    TcgMessage_Reset();
    TcgTest_SetCoinOverride(-1);
    ResetTasks();
    gBattleStruct = sPowSavedBattleStruct;
    if (sPowBattleStruct != NULL)
    {
        Free(sPowBattleStruct);
        sPowBattleStruct = NULL;
    }
}

static void Pow_ResetBoard(void)
{
    TcgMessage_Reset();
    TcgTest_SetCoinOverride(-1);
    TcgHand_Reset();
    TcgTurn_Reset();
    TcgField_Reset();
    memset(&gTcgBattleState, 0, sizeof(gTcgBattleState));
    memset(gParties, 0, sizeof(gParties));
    memset(gPartiesCount, 0, sizeof(gPartiesCount));
    memset(gBattleMons, 0, sizeof(gBattleMons));
    memset(gBattlerPartyIndexes, 0, sizeof(gBattlerPartyIndexes));
    memset(gHealthboxSpriteIds, 0xFF, sizeof(gHealthboxSpriteIds));
    memset(gBattlerSpriteIds, 0xFF, sizeof(gBattlerSpriteIds));
    gBattlersCount = 2;
    gBattleTypeFlags = BATTLE_TYPE_TCG | BATTLE_TYPE_TRAINER;
    gBattleTurnCounter = 2;
    gBattleOutcome = 0;
    gAbsentBattlerFlags = 0;
    gBattlerPositions[B_BATTLER_0] = B_POSITION_PLAYER_LEFT;
    gBattlerPositions[B_BATTLER_1] = B_POSITION_OPPONENT_LEFT;
    gBattlerPositions[B_BATTLER_2] = B_POSITION_PLAYER_RIGHT;
    gBattlerPositions[B_BATTLER_3] = B_POSITION_OPPONENT_RIGHT;
    gTcgBattleState.phase = TCG_PHASE_BATTLE;
    gTcgBattleState.currentTurnSide = B_SIDE_PLAYER;
    gTcgBattleState.turnStarted = TRUE;
    gTcgBattleState.activeMonPlaced = TRUE;
    gTcgBattleState.pendingPromotionSide = 0xFF;
    gTcgBattleState.pendingPowerTargetSlot = 0xFF;
    gTcgBattleState.energyAttachedSide = 0xFF;
    gTcgBattleState.lastGeneratedEnergyType[B_SIDE_PLAYER] = NUM_ENERGY_TYPES;
    gTcgBattleState.lastGeneratedEnergyType[B_SIDE_OPPONENT] = NUM_ENERGY_TYPES;
}

static u8 Pow_Trainer(u8 side)
{
    return (side == B_SIDE_PLAYER) ? B_TRAINER_PLAYER : B_TRAINER_OPPONENT_A;
}

static void Pow_Sync(enum BattlerId battler, u8 side)
{
    struct Pokemon *mon = &gParties[Pow_Trainer(side)][0];

    gBattlerPartyIndexes[battler] = 0;
    gBattleMons[battler].species = GetMonData(mon, MON_DATA_SPECIES);
    gBattleMons[battler].hp = GetMonData(mon, MON_DATA_HP);
    gBattleMons[battler].maxHP = GetMonData(mon, MON_DATA_MAX_HP);
}

static void Pow_SetSlot(u8 side, u8 slot, u16 cardId, u16 hp)
{
    u8 trainer = Pow_Trainer(side);

    CreateTempMonFromCardId(&gParties[trainer][slot], cardId);
    TcgCard_SetHp(&gParties[trainer][slot], hp);
    if (slot + 1 > gPartiesCount[trainer])
        gPartiesCount[trainer] = slot + 1;
    TcgSetFieldCardStack(side, slot, cardId);
    TcgField_SyncSlotFromMon(side, slot);
}

static void Pow_Active(u8 side, u16 cardId, u16 hp)
{
    Pow_SetSlot(side, 0, cardId, hp);
    Pow_Sync(side == B_SIDE_PLAYER ? B_BATTLER_0 : B_BATTLER_1, side);
}

static u16 Pow_Hp(u8 side, u8 slot)
{
    return GetMonData(&gParties[Pow_Trainer(side)][slot], MON_DATA_HP);
}

TEST("TCG powers: 60 ids cover 26 manual, 8 on-play and 26 passive Powers")
{
    static const u8 manualExpected[] = {
        2, 3, 7, 8, 10, 13, 14, 17, 18, 19, 22, 23, 26, 30, 34,
        36, 37, 38, 41, 43, 44, 50, 52, 56, 58, 59,
    };
    static const u8 onPlayExpected[] = { 6, 16, 25, 27, 39, 42, 57, 60 };
    bool8 seen[61] = {0};
    u8 manualCount = 0, onPlayCount = 0;

    Pow_Begin();
    Pow_ResetBoard();
    for (u16 cardId = 1; cardId <= NUM_TCG_CARDS; cardId++)
    {
        const struct TcgCardInfo *info = GetTcgCardInfo(cardId);
        if (info != NULL && info->pokemonPowerId != 0 && info->pokemonPowerId <= 60)
            seen[info->pokemonPowerId] = TRUE;
    }
    for (u8 pid = 1; pid <= 60; pid++)
        EXPECT(seen[pid]);

    for (u8 pid = 1; pid <= 60; pid++)
    {
        bool8 expectedManual = FALSE;
        bool8 expectedOnPlay = FALSE;
        for (u32 i = 0; i < ARRAY_COUNT(manualExpected); i++)
            if (manualExpected[i] == pid)
                expectedManual = TRUE;
        for (u32 i = 0; i < ARRAY_COUNT(onPlayExpected); i++)
            if (onPlayExpected[i] == pid)
                expectedOnPlay = TRUE;
        EXPECT_EQ(TcgPowerIsManuallyActivatable(pid), expectedManual);
        EXPECT_EQ(TcgPower_NeedsFieldTarget(pid), pid == 8 || pid == 10 || pid == 17);
        if (expectedManual)
            manualCount++;
        if (expectedOnPlay)
            onPlayCount++;
    }
    EXPECT_EQ(manualCount, 26);
    EXPECT_EQ(onPlayCount, 8);
    EXPECT_EQ(60 - manualCount - onPlayCount, 26);
    EXPECT_EQ(TcgPowerAnimation(61), TcgPowerAnimation(0));
    for (u8 pid = 1; pid <= 60; pid++)
    {
        // B_ANIM_STATS_CHANGE is 0 and is the intended visual for Frenzy (31).
        if (pid == 31)
            EXPECT_EQ(TcgPowerAnimation(pid), B_ANIM_STATS_CHANGE);
        else
            EXPECT_NE(TcgPowerAnimation(pid), 0);
    }
    Pow_End();
}

TEST("TCG powers: H4.4 Shift, Peek, Trickery, Matter Exchange, Reel In, Special Delivery")
{
    Pow_Begin();

    // Shift changes Venomoth's effective type to a selected non-Colorless mon.
    Pow_ResetBoard();
    Pow_Active(B_SIDE_PLAYER, CARD_VENOMOTH_LV28, 70);
    Pow_SetSlot(B_SIDE_PLAYER, 1, CARD_SQUIRTLE_LV14, 50);
    gTcgBattleState.pendingPowerSourceSlot = 0;
    gTcgBattleState.pendingPowerTargetSlot = 1;
    EXPECT(ExecutePokemonPower(CARD_VENOMOTH_LV28, 0, B_BATTLER_0));
    EXPECT_EQ(TcgSlotEffectiveType(B_SIDE_PLAYER, 0), ENERGY_WATER);
    EXPECT(!TcgPower_IsValidTarget(B_SIDE_PLAYER, 0, 10));

    // Peek reveals the top card: a Basic goes to the Bench; otherwise the
    // card is sent to the bottom of the deck.
    Pow_ResetBoard();
    Pow_Active(B_SIDE_PLAYER, CARD_MANKEY_LV7, 40);
    Pow_Active(B_SIDE_OPPONENT, CARD_SQUIRTLE_LV14, 50);
    gTcgBattleState.playerDeckRemaining[0] = CARD_POTION;
    gTcgBattleState.playerDeckRemaining[1] = CARD_BILL;
    gTcgBattleState.playerDeckRemainingCount = 2;
    EXPECT(ExecutePokemonPower(CARD_MANKEY_LV7, 0, B_BATTLER_0));
    EXPECT(gTcgBattleState.powerUsedThisTurn[0]);
    EXPECT_EQ(gTcgBattleState.playerDeckRemaining[0], CARD_BILL);
    EXPECT_EQ(gTcgBattleState.playerDeckRemaining[1], CARD_POTION);

    Pow_ResetBoard();
    Pow_Active(B_SIDE_PLAYER, CARD_MANKEY_LV7, 40);
    Pow_Active(B_SIDE_OPPONENT, CARD_SQUIRTLE_LV14, 50);
    gTcgBattleState.playerDeckRemaining[0] = CARD_BULBASAUR_LV12;
    gTcgBattleState.playerDeckRemainingCount = 1;
    EXPECT(ExecutePokemonPower(CARD_MANKEY_LV7, 0, B_BATTLER_0));
    EXPECT_EQ(GetMonCardId(&gParties[B_TRAINER_PLAYER][1]), CARD_BULBASAUR_LV12);
    EXPECT_EQ(gTcgBattleState.playerDeckRemainingCount, 0);

    // Trickery reveals the top two cards: a Trainer goes to hand, the other
    // revealed card goes to the bottom, and no healing happens.
    Pow_ResetBoard();
    Pow_Active(B_SIDE_PLAYER, CARD_RATTATA_LV12, 30);
    Pow_Active(B_SIDE_OPPONENT, CARD_SQUIRTLE_LV14, 50);
    TcgCard_SetHp(&gParties[B_TRAINER_PLAYER][0], 20);
    gBattleMons[B_BATTLER_0].hp = 20;
    gTcgBattleState.playerDeckRemaining[0] = CARD_BULBASAUR_LV12;
    gTcgBattleState.playerDeckRemaining[1] = CARD_POTION;
    gTcgBattleState.playerDeckRemaining[2] = CARD_CHARMANDER_LV9;
    gTcgBattleState.playerDeckRemainingCount = 3;
    EXPECT(ExecutePokemonPower(CARD_RATTATA_LV12, 0, B_BATTLER_0));
    EXPECT_EQ(TcgHand_GetCount(), 1);
    EXPECT_EQ(TcgHand_GetCard(0), CARD_POTION);
    EXPECT_EQ(gTcgBattleState.playerDeckRemaining[0], CARD_CHARMANDER_LV9);
    EXPECT_EQ(gTcgBattleState.playerDeckRemaining[1], CARD_BULBASAUR_LV12);
    EXPECT_EQ(gTcgBattleState.playerDeckRemainingCount, 2);
    EXPECT_EQ(Pow_Hp(B_SIDE_PLAYER, 0), 20);

    Pow_ResetBoard();
    Pow_Active(B_SIDE_PLAYER, CARD_RATTATA_LV12, 30);
    Pow_Active(B_SIDE_OPPONENT, CARD_SQUIRTLE_LV14, 50);
    gTcgBattleState.playerDeckRemaining[0] = CARD_BULBASAUR_LV12;
    gTcgBattleState.playerDeckRemaining[1] = CARD_SQUIRTLE_LV14;
    gTcgBattleState.playerDeckRemainingCount = 2;
    EXPECT(ExecutePokemonPower(CARD_RATTATA_LV12, 0, B_BATTLER_0));
    EXPECT_EQ(TcgHand_GetCount(), 0);
    EXPECT_EQ(gTcgBattleState.playerDeckRemaining[0], CARD_BULBASAUR_LV12);
    EXPECT_EQ(gTcgBattleState.playerDeckRemainingCount, 2);

    // Matter Exchange discards the chosen hand card; a discarded Pokemon
    // draws 2 cards, while another card type draws only 1.
    Pow_ResetBoard();
    Pow_Active(B_SIDE_PLAYER, CARD_DARK_KADABRA, 60);
    Pow_Active(B_SIDE_OPPONENT, CARD_SQUIRTLE_LV14, 50);
    TcgHand_AddCard(CARD_POTION);
    TcgHand_AddCard(CARD_BULBASAUR_LV12);
    TcgHand_AddCard(CARD_BILL);
    gTcgBattleState.playerDeckRemaining[0] = CARD_SQUIRTLE_LV14;
    gTcgBattleState.playerDeckRemaining[1] = CARD_CHARMANDER_LV9;
    gTcgBattleState.playerDeckRemainingCount = 2;
    gTcgBattleState.pendingPowerSelections[0] = CARD_BULBASAUR_LV12;
    gTcgBattleState.pendingPowerSelectionCount = 1;
    EXPECT(ExecutePokemonPower(CARD_DARK_KADABRA, 0, B_BATTLER_0));
    EXPECT_EQ(gTcgBattleState.playerDiscardCount, 1);
    EXPECT_EQ(gTcgBattleState.playerDiscardPile[0], CARD_BULBASAUR_LV12);
    EXPECT_EQ(TcgHand_GetCount(), 4);
    EXPECT_EQ(gTcgBattleState.playerDeckRemainingCount, 0);
    EXPECT_EQ(gTcgBattleState.pendingPowerSelectionCount, 0);

    Pow_ResetBoard();
    Pow_Active(B_SIDE_PLAYER, CARD_DARK_KADABRA, 60);
    Pow_Active(B_SIDE_OPPONENT, CARD_SQUIRTLE_LV14, 50);
    TcgHand_AddCard(CARD_POTION);
    TcgHand_AddCard(CARD_BULBASAUR_LV12);
    gTcgBattleState.playerDeckRemaining[0] = CARD_SQUIRTLE_LV14;
    gTcgBattleState.playerDeckRemaining[1] = CARD_CHARMANDER_LV9;
    gTcgBattleState.playerDeckRemainingCount = 2;
    gTcgBattleState.pendingPowerSelections[0] = CARD_POTION;
    gTcgBattleState.pendingPowerSelectionCount = 1;
    EXPECT(ExecutePokemonPower(CARD_DARK_KADABRA, 0, B_BATTLER_0));
    EXPECT_EQ(gTcgBattleState.playerDiscardPile[0], CARD_POTION);
    EXPECT_EQ(TcgHand_GetCount(), 2);
    EXPECT_EQ(gTcgBattleState.playerDeckRemainingCount, 1);

    // Reel In recovers the selected Pokemon cards from discard.
    Pow_ResetBoard();
    Pow_Active(B_SIDE_PLAYER, CARD_DARK_SLOWBRO, 80);
    Pow_Active(B_SIDE_OPPONENT, CARD_SQUIRTLE_LV14, 50);
    gTcgBattleState.playerDiscardPile[0] = CARD_SQUIRTLE_LV14;
    gTcgBattleState.playerDiscardPile[1] = CARD_POTION;
    gTcgBattleState.playerDiscardPile[2] = CARD_BULBASAUR_LV12;
    gTcgBattleState.playerDiscardCount = 3;
    gTcgBattleState.pendingPowerSelections[0] = CARD_BULBASAUR_LV12;
    gTcgBattleState.pendingPowerSelections[1] = CARD_SQUIRTLE_LV14;
    gTcgBattleState.pendingPowerSelectionCount = 2;
    EXPECT(ExecutePokemonPower(CARD_DARK_SLOWBRO, 0, B_BATTLER_0));
    EXPECT_EQ(TcgHand_GetCount(), 2);
    EXPECT_EQ(gTcgBattleState.playerDiscardCount, 1);
    EXPECT_EQ(gTcgBattleState.playerDiscardPile[0], CARD_POTION);

    // Special Delivery puts the selected hand card on top of the deck, then
    // draws 2 cards (the delivered card can be drawn again).
    Pow_ResetBoard();
    Pow_Active(B_SIDE_PLAYER, CARD_DRAGONITE_LV43, 100);
    Pow_Active(B_SIDE_OPPONENT, CARD_SQUIRTLE_LV14, 50);
    TcgHand_AddCard(CARD_POTION);
    TcgHand_AddCard(CARD_BILL);
    gTcgBattleState.playerDeckRemaining[0] = CARD_SQUIRTLE_LV14;
    gTcgBattleState.playerDeckRemainingCount = 1;
    gTcgBattleState.pendingPowerSelections[0] = CARD_POTION;
    gTcgBattleState.pendingPowerSelectionCount = 1;
    EXPECT(ExecutePokemonPower(CARD_DRAGONITE_LV43, 0, B_BATTLER_0));
    EXPECT_EQ(gTcgBattleState.playerDeckRemainingCount, 0);
    EXPECT_EQ(TcgHand_GetCount(), 3);
    EXPECT_EQ(TcgHand_GetCard(0), CARD_BILL);
    EXPECT_EQ(TcgHand_GetCard(1), CARD_POTION);
    EXPECT_EQ(TcgHand_GetCard(2), CARD_SQUIRTLE_LV14);
    EXPECT_EQ(gTcgBattleState.pendingPowerSelectionCount, 0);

    // Selection list/cancel helpers used by the interactive Power picker.
    EXPECT(TcgPower_SelectionRequired(36));
    EXPECT(TcgPower_SelectionRequired(39));
    EXPECT(TcgPower_SelectionRequired(58));
    EXPECT(!TcgPower_SelectionRequired(10));
    EXPECT(!TcgPower_SelectionRequired(30));
    EXPECT_EQ(TcgPower_GetSelectionStageCount(36), 1);
    EXPECT_EQ(TcgPower_GetSelectionStageCount(58), 1);
    EXPECT_EQ(TcgPower_GetSelectionStageCount(39), TCG_TRAINER_MAX_SELECTIONS);
    Pow_ResetBoard();
    TcgHand_AddCard(CARD_POTION);
    TcgHand_AddCard(CARD_BULBASAUR_LV12);
    {
        u16 out[8];
        EXPECT_EQ(TcgPower_BuildSelectionList(36, B_SIDE_PLAYER, 0, NULL, 0, out, 8), 2);
        EXPECT_EQ(TcgPower_BuildSelectionList(58, B_SIDE_PLAYER, 0, NULL, 0, out, 8), 2);
    }
    gTcgBattleState.pendingPowerSelections[0] = CARD_POTION;
    gTcgBattleState.pendingPowerSelectionCount = 1;
    gTcgBattleState.pendingPowerTargetSlot = 2;
    TcgPower_CancelPendingUse(B_SIDE_PLAYER);
    EXPECT_EQ(gTcgBattleState.pendingPowerSelectionCount, 0);
    EXPECT_EQ(gTcgBattleState.pendingPowerSelections[0], 0);
    EXPECT_EQ(gTcgBattleState.pendingPowerTargetSlot, 0xFF);

    Pow_End();
}

TEST("TCG powers: manual utility Powers resolve their printed effects")
{
    Pow_Begin();

    // Solar Power clears both Actives' printed conditions.
    Pow_ResetBoard();
    Pow_Active(B_SIDE_PLAYER, CARD_VENUSAUR_LV64, 100);
    Pow_Active(B_SIDE_OPPONENT, CARD_SQUIRTLE_LV14, 50);
    // Solar Power cannot be used while its user is Asleep/Confused/Paralyzed,
    // so only Poison may be present on the user; the foe Active can have any
    // combination of special conditions.
    gBattleMons[B_BATTLER_0].status1 = STATUS1_POISON;
    gBattleMons[B_BATTLER_1].status1 = STATUS1_PARALYSIS | STATUS1_POISON | STATUS1_SLEEP_TURN(2);
    gBattleMons[B_BATTLER_1].volatiles.confusionTimer = 2;
    EXPECT(ExecutePokemonPower(CARD_VENUSAUR_LV64, 0, B_BATTLER_0));
    EXPECT_EQ((u32)gBattleMons[B_BATTLER_0].status1, 0);
    EXPECT_EQ((u32)gBattleMons[B_BATTLER_1].status1, 0);
    EXPECT_EQ((u32)gBattleMons[B_BATTLER_1].volatiles.confusionTimer, 0);

    // Energy Trans moves one Grass Energy from Bench to Active.
    Pow_ResetBoard();
    Pow_Active(B_SIDE_PLAYER, CARD_VENUSAUR_LV67, 100);
    Pow_Active(B_SIDE_OPPONENT, CARD_SQUIRTLE_LV14, 50);
    Pow_SetSlot(B_SIDE_PLAYER, 1, CARD_SQUIRTLE_LV14, 50);
    gTcgBattleState.slotEnergyByType[B_SIDE_PLAYER][1][ENERGY_GRASS] = 1;
    gTcgBattleState.slotEnergyCount[B_SIDE_PLAYER][1] = 1;
    EXPECT(ExecutePokemonPower(CARD_VENUSAUR_LV67, 0, B_BATTLER_0));
    EXPECT_EQ(gTcgBattleState.slotEnergyByType[B_SIDE_PLAYER][0][ENERGY_GRASS], 1);
    EXPECT_EQ(gTcgBattleState.slotEnergyByType[B_SIDE_PLAYER][1][ENERGY_GRASS], 0);

    // Pollen Stench heads confuses the foe.
    Pow_ResetBoard();
    Pow_Active(B_SIDE_PLAYER, CARD_DARK_GLOOM, 60);
    Pow_Active(B_SIDE_OPPONENT, CARD_SQUIRTLE_LV14, 50);
    TcgTest_SetCoinOverride(1);
    EXPECT(ExecutePokemonPower(CARD_DARK_GLOOM, 0, B_BATTLER_0));
    EXPECT(gBattleMons[B_BATTLER_1].volatiles.confusionTimer > 0);

    // Heal restores 10 HP to the selected own Pokemon on heads.
    Pow_ResetBoard();
    Pow_Active(B_SIDE_PLAYER, CARD_VILEPLUME, 100);
    Pow_Active(B_SIDE_OPPONENT, CARD_SQUIRTLE_LV14, 50);
    Pow_SetSlot(B_SIDE_PLAYER, 1, CARD_SQUIRTLE_LV14, 30);
    gTcgBattleState.pendingPowerTargetSlot = 1;
    TcgTest_SetCoinOverride(1);
    EXPECT(ExecutePokemonPower(CARD_VILEPLUME, 0, B_BATTLER_0));
    EXPECT_EQ(Pow_Hp(B_SIDE_PLAYER, 1), 40);

    // Poison Mist turns on 20-damage poison for two turns on heads.
    Pow_ResetBoard();
    Pow_Active(B_SIDE_PLAYER, CARD_WEEZING_LV26, 70);
    Pow_Active(B_SIDE_OPPONENT, CARD_SQUIRTLE_LV14, 50);
    TcgTest_SetCoinOverride(1);
    EXPECT(ExecutePokemonPower(CARD_WEEZING_LV26, 0, B_BATTLER_0));
    EXPECT_EQ(gTcgBattleState.poisonMistTurns, 2);

    // Gather Fire moves Fire Energy from another own slot to Charmander.
    Pow_ResetBoard();
    Pow_Active(B_SIDE_PLAYER, CARD_CHARMANDER_LV9, 50);
    Pow_Active(B_SIDE_OPPONENT, CARD_SQUIRTLE_LV14, 50);
    Pow_SetSlot(B_SIDE_PLAYER, 1, CARD_SQUIRTLE_LV14, 50);
    gTcgBattleState.slotEnergyByType[B_SIDE_PLAYER][1][ENERGY_FIRE] = 1;
    gTcgBattleState.slotEnergyCount[B_SIDE_PLAYER][1] = 1;
    EXPECT(ExecutePokemonPower(CARD_CHARMANDER_LV9, 0, B_BATTLER_0));
    EXPECT_EQ(gTcgBattleState.slotEnergyByType[B_SIDE_PLAYER][0][ENERGY_FIRE], 1);

    // Rain Dance attaches Water Energy to the selected Water Pokemon.
    Pow_ResetBoard();
    Pow_Active(B_SIDE_PLAYER, CARD_BLASTOISE_LV52, 120);
    Pow_Active(B_SIDE_OPPONENT, CARD_SQUIRTLE_LV14, 50);
    Pow_SetSlot(B_SIDE_PLAYER, 1, CARD_SQUIRTLE_LV14, 50);
    gTcgBattleState.pendingPowerTargetSlot = 1;
    EXPECT(ExecutePokemonPower(CARD_BLASTOISE_LV52, 0, B_BATTLER_0));
    EXPECT_EQ(gTcgBattleState.slotEnergyByType[B_SIDE_PLAYER][1][ENERGY_WATER], 1);

    // Cowardice returns Tentacool to hand and promotes the Bench.
    Pow_ResetBoard();
    Pow_Active(B_SIDE_PLAYER, CARD_TENTACOOL, 40);
    Pow_Active(B_SIDE_OPPONENT, CARD_SQUIRTLE_LV14, 50);
    Pow_SetSlot(B_SIDE_PLAYER, 1, CARD_BULBASAUR_LV12, 40);
    EXPECT(ExecutePokemonPower(CARD_TENTACOOL, 0, B_BATTLER_0));
    EXPECT_EQ(TcgHand_GetCard(0), CARD_TENTACOOL);
    EXPECT_EQ(GetMonCardId(&gParties[B_TRAINER_PLAYER][0]), CARD_BULBASAUR_LV12);

    // Rebirth replaces Dark Starmie with a Staryu from the deck.
    Pow_ResetBoard();
    Pow_Active(B_SIDE_PLAYER, CARD_DARK_STARMIE, 70);
    Pow_Active(B_SIDE_OPPONENT, CARD_SQUIRTLE_LV14, 50);
    gTcgBattleState.playerDeckRemaining[0] = CARD_STARYU_LV15;
    gTcgBattleState.playerDeckRemainingCount = 1;
    EXPECT(ExecutePokemonPower(CARD_DARK_STARMIE, 0, B_BATTLER_0));
    EXPECT_EQ(GetMonCardId(&gParties[B_TRAINER_PLAYER][0]), CARD_STARYU_LV15);
    EXPECT_EQ(gTcgBattleState.playerDiscardCount, 1);
    EXPECT_EQ(gTcgBattleState.playerDiscardPile[0], CARD_DARK_STARMIE);

    // Prehistoric Dream gives the Fossil bonus on heads.
    Pow_ResetBoard();
    Pow_Active(B_SIDE_PLAYER, CARD_OMANYTE_LV20, 40);
    Pow_Active(B_SIDE_OPPONENT, CARD_SQUIRTLE_LV14, 50);
    TcgTest_SetCoinOverride(1);
    EXPECT(ExecutePokemonPower(CARD_OMANYTE_LV20, 0, B_BATTLER_0));
    EXPECT_EQ(gTcgBattleState.fossilBonus[B_SIDE_PLAYER], 10);

    // Fossil Guidance recovers Mysterious Fossil from discard on heads.
    Pow_ResetBoard();
    Pow_Active(B_SIDE_PLAYER, CARD_OMANYTE_LV22, 40);
    Pow_Active(B_SIDE_OPPONENT, CARD_SQUIRTLE_LV14, 50);
    gTcgBattleState.playerDiscardPile[0] = CARD_MYSTERIOUS_FOSSIL;
    gTcgBattleState.playerDiscardCount = 1;
    TcgTest_SetCoinOverride(1);
    EXPECT(ExecutePokemonPower(CARD_OMANYTE_LV22, 0, B_BATTLER_0));
    EXPECT_EQ(TcgHand_GetCount(), 1);
    EXPECT_EQ(TcgHand_GetCard(0), CARD_MYSTERIOUS_FOSSIL);
    EXPECT_EQ(gTcgBattleState.playerDiscardCount, 0);

    // Magnet puts a Basic Magnemite from deck onto the Bench on heads.
    Pow_ResetBoard();
    Pow_Active(B_SIDE_PLAYER, CARD_MAGNEMITE_LV15, 40);
    Pow_Active(B_SIDE_OPPONENT, CARD_SQUIRTLE_LV14, 50);
    gTcgBattleState.playerDeckRemaining[0] = CARD_MAGNEMITE_LV12;
    gTcgBattleState.playerDeckRemainingCount = 1;
    TcgTest_SetCoinOverride(1);
    EXPECT(ExecutePokemonPower(CARD_MAGNEMITE_LV15, 0, B_BATTLER_0));
    EXPECT_EQ(GetMonCardId(&gParties[B_TRAINER_PLAYER][1]), CARD_MAGNEMITE_LV12);

    // Fossilize returns the evolution card of a Fossil stack to hand.
    Pow_ResetBoard();
    Pow_Active(B_SIDE_PLAYER, CARD_KABUTO_LV22, 40);
    Pow_Active(B_SIDE_OPPONENT, CARD_SQUIRTLE_LV14, 50);
    TcgSetFieldCardStack(B_SIDE_PLAYER, 1, CARD_MYSTERIOUS_FOSSIL);
    TcgPushFieldCard(B_SIDE_PLAYER, 1, CARD_OMANYTE_LV19);
    {
        struct Pokemon *bench = &gParties[B_TRAINER_PLAYER][1];
        CreateTempMonFromCardId(bench, CARD_OMANYTE_LV19);
        TcgCard_SetHp(bench, 40);
        gPartiesCount[B_TRAINER_PLAYER] = 2;
        TcgField_SyncSlotFromMon(B_SIDE_PLAYER, 1);
    }
    TcgTest_SetCoinOverride(1);
    EXPECT(ExecutePokemonPower(CARD_KABUTO_LV22, 0, B_BATTLER_0));
    EXPECT_EQ(TcgHand_GetCount(), 1);
    EXPECT_EQ(TcgHand_GetCard(0), CARD_OMANYTE_LV19);

    // Damage Swap moves 10 damage from a damaged slot to another own slot.
    Pow_ResetBoard();
    Pow_Active(B_SIDE_PLAYER, CARD_ALAKAZAM_LV42, 80);
    Pow_Active(B_SIDE_OPPONENT, CARD_SQUIRTLE_LV14, 50);
    Pow_SetSlot(B_SIDE_PLAYER, 1, CARD_SQUIRTLE_LV14, 30);
    EXPECT(ExecutePokemonPower(CARD_ALAKAZAM_LV42, 0, B_BATTLER_0));
    EXPECT_EQ(Pow_Hp(B_SIDE_PLAYER, 1), 40);
    EXPECT_EQ(Pow_Hp(B_SIDE_PLAYER, 0), 70);

    // Strange Behavior transfers 10 damage from another own slot to Slowbro.
    Pow_ResetBoard();
    Pow_Active(B_SIDE_PLAYER, CARD_SLOWBRO_LV26, 80);
    Pow_Active(B_SIDE_OPPONENT, CARD_SQUIRTLE_LV14, 50);
    Pow_SetSlot(B_SIDE_PLAYER, 1, CARD_SQUIRTLE_LV14, 30);
    EXPECT(ExecutePokemonPower(CARD_SLOWBRO_LV26, 0, B_BATTLER_0));
    EXPECT_EQ(Pow_Hp(B_SIDE_PLAYER, 1), 40);
    EXPECT_EQ(Pow_Hp(B_SIDE_PLAYER, 0), 70);

    // Curse transfers 10 damage between two opponent Pokemon.
    Pow_ResetBoard();
    Pow_Active(B_SIDE_PLAYER, CARD_GENGAR_LV38, 100);
    Pow_Active(B_SIDE_OPPONENT, CARD_SQUIRTLE_LV14, 30);
    Pow_SetSlot(B_SIDE_OPPONENT, 1, CARD_BULBASAUR_LV12, 40);
    EXPECT(ExecutePokemonPower(CARD_GENGAR_LV38, 0, B_BATTLER_0));
    EXPECT_EQ(Pow_Hp(B_SIDE_OPPONENT, 0), 40);
    EXPECT_EQ(Pow_Hp(B_SIDE_OPPONENT, 1), 30);

    // Play Tricks redistributes damage without knocking anything out.
    Pow_ResetBoard();
    Pow_Active(B_SIDE_PLAYER, CARD_DARK_GENGAR, 100);
    Pow_Active(B_SIDE_OPPONENT, CARD_SQUIRTLE_LV14, 30);
    Pow_SetSlot(B_SIDE_OPPONENT, 1, CARD_BULBASAUR_LV12, 30);
    EXPECT(ExecutePokemonPower(CARD_DARK_GENGAR, 0, B_BATTLER_0));
    EXPECT(Pow_Hp(B_SIDE_OPPONENT, 0) > 0);
    EXPECT(Pow_Hp(B_SIDE_OPPONENT, 1) > 0);
    EXPECT_EQ((50 - Pow_Hp(B_SIDE_OPPONENT, 0)) + (40 - Pow_Hp(B_SIDE_OPPONENT, 1)), 30);

    // Long-Distance Hypnosis sleeps the foe on heads.
    Pow_ResetBoard();
    Pow_Active(B_SIDE_PLAYER, CARD_DROWZEE_LV10, 50);
    Pow_Active(B_SIDE_OPPONENT, CARD_SQUIRTLE_LV14, 50);
    TcgTest_SetCoinOverride(1);
    EXPECT(ExecutePokemonPower(CARD_DROWZEE_LV10, 0, B_BATTLER_0));
    EXPECT(gBattleMons[B_BATTLER_1].status1 & STATUS1_SLEEP);

    // Helping Hand cures the own Active from the Bench on heads.
    Pow_ResetBoard();
    Pow_Active(B_SIDE_PLAYER, CARD_SQUIRTLE_LV14, 50);
    Pow_Active(B_SIDE_OPPONENT, CARD_SQUIRTLE_LV14, 50);
    Pow_SetSlot(B_SIDE_PLAYER, 1, CARD_WIGGLYTUFF_LV40, 80);
    gBattleMons[B_BATTLER_0].status1 = STATUS1_POISON;
    TcgTest_SetCoinOverride(1);
    EXPECT(ExecutePokemonPower(CARD_WIGGLYTUFF_LV40, 1, B_BATTLER_0));
    EXPECT_EQ((u32)gBattleMons[B_BATTLER_0].status1, 0);

    // Evolutionary Light searches the deck for one Evolution card.
    Pow_ResetBoard();
    Pow_Active(B_SIDE_PLAYER, CARD_DARK_DRAGONAIR, 80);
    Pow_Active(B_SIDE_OPPONENT, CARD_SQUIRTLE_LV14, 50);
    gTcgBattleState.playerDeckRemaining[0] = CARD_SQUIRTLE_LV14;
    gTcgBattleState.playerDeckRemaining[1] = CARD_IVYSAUR_LV20;
    gTcgBattleState.playerDeckRemainingCount = 2;
    EXPECT(ExecutePokemonPower(CARD_DARK_DRAGONAIR, 0, B_BATTLER_0));
    EXPECT_EQ(TcgHand_GetCount(), 1);
    EXPECT_EQ(TcgHand_GetCard(0), CARD_IVYSAUR_LV20);

    // Step In switches the Benched Dragonite into the Active spot.
    Pow_ResetBoard();
    Pow_Active(B_SIDE_PLAYER, CARD_SQUIRTLE_LV14, 50);
    Pow_Active(B_SIDE_OPPONENT, CARD_SQUIRTLE_LV14, 50);
    Pow_SetSlot(B_SIDE_PLAYER, 1, CARD_DRAGONITE_LV45, 100);
    EXPECT(ExecutePokemonPower(CARD_DRAGONITE_LV45, 1, B_BATTLER_0));
    EXPECT_EQ(GetMonCardId(&gParties[B_TRAINER_PLAYER][0]), CARD_DRAGONITE_LV45);

    Pow_End();
}

TEST("TCG powers: on-play Powers resolve and respect state")
{
    Pow_Begin();

    // Sneak Attack deals 10 to the weakest opposing Pokemon.
    Pow_ResetBoard();
    Pow_Active(B_SIDE_PLAYER, CARD_DARK_GOLBAT, 60);
    Pow_Active(B_SIDE_OPPONENT, CARD_SQUIRTLE_LV14, 50);
    Pow_SetSlot(B_SIDE_OPPONENT, 1, CARD_BULBASAUR_LV12, 10);
    EXPECT(ExecutePokemonPower(CARD_DARK_GOLBAT, 0, B_BATTLER_0));
    EXPECT_EQ(Pow_Hp(B_SIDE_OPPONENT, 1), 0);

    // Firegiver attaches one Fire Energy; heads also Burns the foe Active.
    Pow_ResetBoard();
    Pow_Active(B_SIDE_PLAYER, CARD_MOLTRES_LV40, 80);
    Pow_Active(B_SIDE_OPPONENT, CARD_SQUIRTLE_LV14, 50);
    gTcgBattleState.slotEnergyByType[B_SIDE_PLAYER][0][ENERGY_FIRE] = 1;
    gTcgBattleState.slotEnergyCount[B_SIDE_PLAYER][0] = 1;
    TcgTest_SetCoinOverride(1);
    EXPECT(ExecutePokemonPower(CARD_MOLTRES_LV40, 0, B_BATTLER_0));
    EXPECT_EQ(gTcgBattleState.slotEnergyByType[B_SIDE_PLAYER][0][ENERGY_FIRE], 2);
    EXPECT(gBattleMons[B_BATTLER_1].status1 & STATUS1_BURN);
    Pow_ResetBoard();
    Pow_Active(B_SIDE_PLAYER, CARD_MOLTRES_LV40, 80);
    Pow_Active(B_SIDE_OPPONENT, CARD_SQUIRTLE_LV14, 50);
    TcgTest_SetCoinOverride(0);
    EXPECT(ExecutePokemonPower(CARD_MOLTRES_LV40, 0, B_BATTLER_0));
    EXPECT_EQ(gTcgBattleState.slotEnergyByType[B_SIDE_PLAYER][0][ENERGY_FIRE], 1);
    EXPECT_EQ((u32)gBattleMons[B_BATTLER_1].status1, 0);

    // Quickfreeze paralyzes the Defending Pokemon on heads.
    Pow_ResetBoard();
    Pow_Active(B_SIDE_PLAYER, CARD_ARTICUNO_LV37, 80);
    Pow_Active(B_SIDE_OPPONENT, CARD_SQUIRTLE_LV14, 50);
    TcgTest_SetCoinOverride(1);
    EXPECT(ExecutePokemonPower(CARD_ARTICUNO_LV37, 0, B_BATTLER_0));
    EXPECT(gBattleMons[B_BATTLER_1].status1 & STATUS1_PARALYSIS);

    // Peal of Thunder hits one random Pokemon other than Zapdos for 30.
    Pow_ResetBoard();
    Pow_Active(B_SIDE_PLAYER, CARD_ZAPDOS_LV68, 80);
    Pow_Active(B_SIDE_OPPONENT, CARD_SQUIRTLE_LV14, 80);
    Pow_SetSlot(B_SIDE_PLAYER, 1, CARD_BULBASAUR_LV12, 80);
    {
        u16 before = Pow_Hp(B_SIDE_PLAYER, 0) + Pow_Hp(B_SIDE_PLAYER, 1)
                   + Pow_Hp(B_SIDE_OPPONENT, 0);
        EXPECT(ExecutePokemonPower(CARD_ZAPDOS_LV68, 0, B_BATTLER_0));
        EXPECT_EQ(Pow_Hp(B_SIDE_PLAYER, 0) + Pow_Hp(B_SIDE_PLAYER, 1)
                + Pow_Hp(B_SIDE_OPPONENT, 0), before - 30);
    }

    // Power of Darkness returns one opposing Pokemon to hand on heads.
    Pow_ResetBoard();
    Pow_Active(B_SIDE_PLAYER, CARD_GENGAR_LV40, 80);
    Pow_Active(B_SIDE_OPPONENT, CARD_SQUIRTLE_LV14, 50);
    Pow_SetSlot(B_SIDE_OPPONENT, 1, CARD_BULBASAUR_LV12, 40);
    TcgTest_SetCoinOverride(1);
    TcgTriggerOnPlayPower(B_SIDE_PLAYER, 0, CARD_GENGAR_LV40);
    EXPECT(gTcgBattleState.opponentHandCount > 0);

    // Healing Wind heals 20 from each own Pokemon when Dragonite is played.
    Pow_ResetBoard();
    Pow_Active(B_SIDE_PLAYER, CARD_DRAGONITE_LV41, 80);
    Pow_Active(B_SIDE_OPPONENT, CARD_SQUIRTLE_LV14, 50);
    Pow_SetSlot(B_SIDE_PLAYER, 1, CARD_SQUIRTLE_LV14, 40);
    TcgCard_SetHp(&gParties[B_TRAINER_PLAYER][0], 50);
    gBattleMons[B_BATTLER_0].hp = 50;
    TcgTriggerOnPlayPower(B_SIDE_PLAYER, 0, CARD_DRAGONITE_LV41);
    EXPECT_EQ(Pow_Hp(B_SIDE_PLAYER, 0), 70);
    EXPECT_EQ(Pow_Hp(B_SIDE_PLAYER, 1), 50); // Squirtle caps at its 50 max HP

    // Summon Minions places up to two Basic Pokemon from the deck on Bench.
    Pow_ResetBoard();
    Pow_Active(B_SIDE_PLAYER, CARD_DARK_DRAGONITE, 100);
    Pow_Active(B_SIDE_OPPONENT, CARD_SQUIRTLE_LV14, 50);
    gTcgBattleState.playerDeckRemaining[0] = CARD_BULBASAUR_LV12;
    gTcgBattleState.playerDeckRemaining[1] = CARD_SQUIRTLE_LV14;
    gTcgBattleState.playerDeckRemainingCount = 2;
    TcgTriggerOnPlayPower(B_SIDE_PLAYER, 0, CARD_DARK_DRAGONITE);
    EXPECT_EQ(GetMonCardId(&gParties[B_TRAINER_PLAYER][1]), CARD_BULBASAUR_LV12);
    EXPECT_EQ(GetMonCardId(&gParties[B_TRAINER_PLAYER][2]), CARD_SQUIRTLE_LV14);
    EXPECT_EQ(gTcgBattleState.playerDeckRemainingCount, 0);

    Pow_End();
}

TEST("TCG powers: passive queries respect Go Underground, Aurora Veil and statuses")
{
    Pow_Begin();

    // Go Underground protects a Benched Dugtrio from attack bench targeting.
    Pow_ResetBoard();
    Pow_Active(B_SIDE_PLAYER, CARD_SQUIRTLE_LV14, 50);
    Pow_Active(B_SIDE_OPPONENT, CARD_SQUIRTLE_LV14, 50);
    Pow_SetSlot(B_SIDE_OPPONENT, 1, CARD_DUGTRIO_LV40, 70);
    EXPECT(!TcgBenchSniper_IsValidTarget(B_SIDE_OPPONENT, 1));
    EXPECT(TcgBenchSniper_IsValidTarget(B_SIDE_OPPONENT, 0) == FALSE);

    // Aurora Veil on the Active protects the whole Bench from attacks.
    Pow_ResetBoard();
    Pow_Active(B_SIDE_PLAYER, CARD_SQUIRTLE_LV14, 50);
    Pow_Active(B_SIDE_OPPONENT, CARD_ARTICUNO_LV34, 80);
    Pow_SetSlot(B_SIDE_OPPONENT, 1, CARD_BULBASAUR_LV12, 40);
    EXPECT(!TcgBenchSniper_IsValidTarget(B_SIDE_OPPONENT, 1));

    // Thick Skinned blocks status while the Power is active.
    Pow_ResetBoard();
    Pow_Active(B_SIDE_PLAYER, CARD_SQUIRTLE_LV14, 50);
    Pow_Active(B_SIDE_OPPONENT, CARD_SNORLAX_LV20, 80);
    EXPECT(!TcgSideCanReceiveStatus(B_SIDE_OPPONENT, 0));
    EXPECT(TcgSideCanReceiveStatus(B_SIDE_PLAYER, 0));
    EXPECT(!TcgTrainerRules_CanUse(CARD_SLEEP, B_SIDE_PLAYER));

    // Goop Gas Attack nullifies passive Powers such as Thick Skinned/Guard.
    gTcgBattleState.goopGasActive[B_SIDE_PLAYER] = TRUE;
    EXPECT(TcgSideCanReceiveStatus(B_SIDE_OPPONENT, 0));

    // Energy Burn is a continuous query for Charizard.
    Pow_ResetBoard();
    Pow_Active(B_SIDE_PLAYER, CARD_CHARIZARD_LV76, 120);
    Pow_Active(B_SIDE_OPPONENT, CARD_SQUIRTLE_LV14, 50);
    gTcgBattleState.slotEnergyByType[B_SIDE_PLAYER][0][ENERGY_WATER] = 1;
    gTcgBattleState.slotEnergyCount[B_SIDE_PLAYER][0] = 1;
    EXPECT(TcgSlotHasEnergyBurn(B_SIDE_PLAYER, 0));
    EXPECT(!TcgPowerIsManuallyActivatable(15));

    // Statuses on the Active stop its passive Power from running.
    Pow_ResetBoard();
    Pow_Active(B_SIDE_PLAYER, CARD_SQUIRTLE_LV14, 50);
    Pow_Active(B_SIDE_OPPONENT, CARD_SNORLAX_LV35, 80);
    EXPECT(TcgSideActiveHasPower(B_SIDE_OPPONENT, 55));
    gBattleMons[B_BATTLER_1].status1 = STATUS1_PARALYSIS;
    EXPECT(!TcgSideActiveHasPower(B_SIDE_OPPONENT, 55));

    // Clairvoyance (Omanyte): draws an extra card at turn start when the
    // opponent holds 5 or more cards.
    Pow_ResetBoard();
    Pow_Active(B_SIDE_PLAYER, CARD_OMANYTE_LV19, 40);
    Pow_Active(B_SIDE_OPPONENT, CARD_SQUIRTLE_LV14, 50);
    for (u8 i = 0; i < 5; i++)
        gTcgBattleState.opponentHand[i] = CARD_SQUIRTLE_LV14;
    gTcgBattleState.opponentHandCount = 5;
    gTcgBattleState.playerDeckRemaining[0] = CARD_BULBASAUR_LV12;
    gTcgBattleState.playerDeckRemaining[1] = CARD_SQUIRTLE_LV14;
    gTcgBattleState.playerDeckRemaining[2] = CARD_CHARMANDER_LV9;
    gTcgBattleState.playerDeckRemainingCount = 3;
    gTcgBattleState.turnStarted = FALSE;
    gBattleTurnCounter = 2;
    BeginTcgTurn(B_SIDE_PLAYER);
    EXPECT_EQ(TcgHand_GetCount(), 2);
    EXPECT_EQ(gTcgBattleState.playerDeckRemainingCount, 1);

    Pow_End();
}
