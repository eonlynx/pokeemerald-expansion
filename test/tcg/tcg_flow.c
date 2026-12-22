#include "global.h"
#include "battle.h"
#include "battle_controllers.h"
#include "battle_interface.h"
#include "item.h"
#include "main.h"
#include "malloc.h"
#include "palette.h"
#include "party_menu.h"
#include "pokedex.h"
#include "pokemon.h"
#include "random.h"
#include "sprite.h"
#include "string_util.h"
#include "task.h"
#include "test/test.h"
#include "tcg.h"
#include "tcg_flow.h"
#include "tcg_field.h"
#include "tcg_hand.h"
#include "tcg_message.h"
#include "tcg_trainer_rules.h"
#include "tcg_turn.h"
#include "tcg_visual.h"
#include "constants/battle.h"
#include "constants/opponents.h"
#include "constants/rgb.h"
#include "constants/species.h"
#include "constants/tcg_cards.h"

static struct BattleStruct *sFlowSavedBattleStruct;
static struct BattleStruct *sFlowBattleStruct;

static void Flow_BeginBattleStruct(void)
{
    sFlowSavedBattleStruct = gBattleStruct;
    sFlowBattleStruct = AllocZeroed(sizeof(*sFlowBattleStruct));
    gBattleStruct = sFlowBattleStruct;
}

static void Flow_EndBattleStruct(void)
{
    gBattleStruct = sFlowSavedBattleStruct;
    if (sFlowBattleStruct != NULL)
    {
        Free(sFlowBattleStruct);
        sFlowBattleStruct = NULL;
    }
}

static void Flow_ResetBattleContext(void)
{
    u8 b;

    // Every function test starts with a freshly initialized heap. Drop any
    // stale pointer left by an earlier test that exited on a failed EXPECT.
    gBattleStruct = NULL;
    sFlowBattleStruct = NULL;
    sFlowSavedBattleStruct = NULL;
    gBattleTypeFlags = 0;
    TcgBattle_ResetAllRuntimeState();
    gBattleTypeFlags = BATTLE_TYPE_TCG | BATTLE_TYPE_TRAINER;
    // Match the real battle setup and RenderBaseline_ResetBattleContext():
    // release every OBJ palette bank so repeated tests never exhaust them.
    FreeAllSpritePalettes();
    TcgPlayerFlow_ResetWatchdog();
    TcgMessage_Reset();
    TcgAnim_Reset();
    TcgTurn_Reset();
    TcgHand_Reset();
    TcgField_Reset();
    TcgOpponent_CancelPendingTasks();
    ResetPaletteFade();
    UnfadePlttBuffer(PALETTES_ALL);
    memset(&gTcgBattleState, 0, sizeof(gTcgBattleState));
    memset(gParties, 0, sizeof(gParties));
    memset(gPartiesCount, 0, sizeof(gPartiesCount));
    memset(gBattleMons, 0, sizeof(gBattleMons));
    memset(gBattlerPartyIndexes, 0, sizeof(gBattlerPartyIndexes));
    gBattlerPositions[B_BATTLER_0] = B_POSITION_PLAYER_LEFT;
    gBattlerPositions[B_BATTLER_1] = B_POSITION_OPPONENT_LEFT;
    gBattlerPositions[B_BATTLER_2] = B_POSITION_PLAYER_RIGHT;
    gBattlerPositions[B_BATTLER_3] = B_POSITION_OPPONENT_RIGHT;
    gBattlersCount = 2;
    gBattleTurnCounter = 0;
    gBattleOutcome = 0;
    gBattleControllerExecFlags = 0;
    gAbsentBattlerFlags = 0;
    for (b = 0; b < MAX_BATTLERS_COUNT; b++)
    {
        gHealthboxSpriteIds[b] = MAX_SPRITES;
        gBattlerSpriteIds[b] = MAX_SPRITES;
        gBattleMons[b].species = SPECIES_NONE;
        gBattleMons[b].hp = 0;
        gBattleMons[b].maxHP = 0;
    }
    gTcgBattleState.phase = TCG_PHASE_BATTLE;
    gTcgBattleState.currentTurnSide = B_SIDE_PLAYER;
    gTcgBattleState.turnStarted = FALSE;
    gTcgBattleState.activeMonPlaced = TRUE;
    gTcgBattleState.pendingPromotionSide = 0xFF;
    gTcgBattleState.pendingPowerTargetSlot = 0xFF;
    gTcgBattleState.pendingBenchSniperSide = 0xFF;
    gTcgBattleState.pendingBenchSniperTarget = 0xFF;
    gTcgBattleState.energyAttachedSide = 0xFF;
    gTcgBattleState.lastGeneratedEnergyType[B_SIDE_PLAYER] = NUM_ENERGY_TYPES;
    gTcgBattleState.lastGeneratedEnergyType[B_SIDE_OPPONENT] = NUM_ENERGY_TYPES;
}

static void Flow_ResetTcgSave(void)
{
    memset(&gSaveBlock1Ptr->bag, 0, sizeof(gSaveBlock1Ptr->bag));
    memset(gSaveBlock1Ptr->dexSeen, 0, sizeof(gSaveBlock1Ptr->dexSeen));
    memset(gSaveBlock1Ptr->dexCaught, 0, sizeof(gSaveBlock1Ptr->dexCaught));
    gSaveBlock2Ptr->encryptionKey = 0;
    gSaveBlock1Ptr->isCurrentDeckDefault = TRUE;
    gSaveBlock1Ptr->currentDeckIndex = DEFAULT_DECK_SQUIRTLE;
    gSaveBlock1Ptr->unlockedDefaultDecksMask = 0;
    gSaveBlock1Ptr->tcgFollowerSpecies = SPECIES_SQUIRTLE;
    memset(gSaveBlock1Ptr->customDecks, 0, sizeof(gSaveBlock1Ptr->customDecks));
    SetBagItemsPointers();
}

static bool8 Flow_HandHasCard(u16 cardId)
{
    for (u8 i = 0; i < TcgHand_GetCount(); i++)
        if (TcgHand_GetCard(i) == cardId)
            return TRUE;
    return FALSE;
}

static void Flow_Cleanup(void)
{
    TcgPlayerFlow_ResetWatchdog();
    TcgMessage_Reset();
    TcgAnim_Reset();
    TcgOpponent_CancelPendingTasks();
    TcgTurn_Reset();
    ResetTasks();
    Flow_EndBattleStruct();
}

static void Flow_SetSlot(u8 side, u8 slot, u16 cardId, u16 hp)
{
    u8 trainer = (side == B_SIDE_PLAYER) ? B_TRAINER_PLAYER : B_TRAINER_OPPONENT_A;

    CreateTempMonFromCardId(&gParties[trainer][slot], cardId);
    TcgCard_SetHp(&gParties[trainer][slot], hp);
    if (slot + 1 > gPartiesCount[trainer])
        gPartiesCount[trainer] = slot + 1;
    TcgSetFieldCardStack(side, slot, cardId);
    TcgField_SyncSlotFromMon(side, slot);
}

static void Flow_SyncBattleMon(enum BattlerId battler, u8 side, u8 slot)
{
    u8 trainer = (side == B_SIDE_PLAYER) ? B_TRAINER_PLAYER : B_TRAINER_OPPONENT_A;

    gBattleMons[battler].species = GetMonData(&gParties[trainer][slot], MON_DATA_SPECIES);
    gBattleMons[battler].hp = GetMonData(&gParties[trainer][slot], MON_DATA_HP);
    gBattleMons[battler].maxHP = GetMonData(&gParties[trainer][slot], MON_DATA_MAX_HP);
}

static void Flow_SetupActivePair(u16 playerCard, u16 opponentCard)
{
    Flow_SetSlot(B_SIDE_PLAYER, 0, playerCard, GetTcgCardInfo(playerCard)->maxHp);
    Flow_SetSlot(B_SIDE_OPPONENT, 0, opponentCard, GetTcgCardInfo(opponentCard)->maxHp);
    Flow_SyncBattleMon(B_BATTLER_0, B_SIDE_PLAYER, 0);
    Flow_SyncBattleMon(B_BATTLER_1, B_SIDE_OPPONENT, 0);
    gTcgBattleState.activeMonPlaced = TRUE;
    gTcgBattleState.phase = TCG_PHASE_BATTLE;
    gTcgBattleState.pendingPromotionSide = 0xFF;
    gTcgBattleState.playerPrizeTarget = 10;
    gTcgBattleState.opponentPrizeTarget = 10;
}

static void Flow_SetCoinHeads(void)
{
    gRngValue.a = 0;
    gRngValue.b = 0;
    gRngValue.c = 0;
    gRngValue.ctr = 0;
}

static void Flow_RestoreMainCallback(MainCallback savedCallback, u16 savedState)
{
    gMain.callback2 = savedCallback;
    gMain.state = savedState;
}

TEST("TCG flow: rival-first intro arms the rival turn and hands off cleanly")
{
    Flow_ResetBattleContext();
    Flow_SetupActivePair(CARD_BULBASAUR_LV12, CARD_SNORLAX_LV20);
    gTcgBattleState.activeMonPlaced = FALSE;
    gTcgBattleState.phase = TCG_PHASE_INTRO;
    gTcgBattleState.firstTurnFirstPlayer = FALSE;
    gTcgBattleState.opponentOpeningTurnActive = FALSE;
    gTcgBattleState.opponentOpeningTurnDone = FALSE;
    gTcgBattleState.opponentActiveRevealed = FALSE;
    gTcgBattleState.currentTurnSide = B_SIDE_OPPONENT;

    TcgOpponent_StartOpeningTurn(B_BATTLER_1);
    EXPECT(gTcgBattleState.opponentOpeningTurnActive);
    EXPECT(gTcgBattleState.opponentActiveRevealed);
    EXPECT(gTcgBattleState.phase == TCG_PHASE_BATTLE);
    EXPECT(TcgTurn_IsBusy());
    EXPECT_EQ(gTcgBattleState.busyOwner, TCG_BUSY_OPPONENT);

    // The opening driver is cancellable at the side boundary and always
    // releases the busy owner before handing play to the player.
    TcgOpponent_CancelPendingTasks();
    TcgTurn_End();
    EXPECT(!TcgTurn_IsBusy());
    EXPECT_EQ(gTcgBattleState.busyOwner, TCG_BUSY_NONE);
    EXPECT_EQ(gTcgBattleState.currentTurnSide, B_SIDE_PLAYER);
    EXPECT_EQ(TcgPlayerFlow_GetStallFrames(), 0);
    Flow_Cleanup();
}

TEST("TCG flow: player and rival turns alternate and clear busy flags")
{
    Flow_ResetBattleContext();
    Flow_SetupActivePair(CARD_BULBASAUR_LV12, CARD_SNORLAX_LV20);
    EXPECT(TcgTurn_Begin(B_SIDE_PLAYER));
    EXPECT(TcgTurn_IsActiveSide(B_SIDE_PLAYER));
    EXPECT(!TcgTurn_IsBusy());
    EXPECT_EQ(gTcgBattleState.busyOwner, TCG_BUSY_NONE);

    TcgTurn_SetBusy(TRUE);
    EXPECT(TcgTurn_IsBusy());
    EXPECT_EQ(gTcgBattleState.busyOwner, TCG_BUSY_PLAYER);
    TcgTurn_End();
    EXPECT(!TcgTurn_IsBusy());
    EXPECT_EQ(gTcgBattleState.busyOwner, TCG_BUSY_NONE);
    EXPECT(!gTcgBattleState.turnStarted);
    EXPECT_EQ(gTcgBattleState.currentTurnSide, B_SIDE_OPPONENT);

    EXPECT(TcgTurn_Begin(B_SIDE_OPPONENT));
    EXPECT(TcgTurn_IsActiveSide(B_SIDE_OPPONENT));
    TcgTurn_SetBusy(TRUE);
    EXPECT_EQ(gTcgBattleState.busyOwner, TCG_BUSY_OPPONENT);
    TcgTurn_End();
    EXPECT(!TcgTurn_IsBusy());
    EXPECT_EQ(gTcgBattleState.busyOwner, TCG_BUSY_NONE);
    EXPECT_EQ(gTcgBattleState.currentTurnSide, B_SIDE_PLAYER);
    Flow_Cleanup();
}

TEST("TCG flow: ending the player turn emits a pass and clears energy flags")
{
    Flow_ResetBattleContext();
    Flow_SetupActivePair(CARD_BULBASAUR_LV12, CARD_SNORLAX_LV20);
    EXPECT(TcgTurn_Begin(B_SIDE_PLAYER));
    TcgTurn_SetBusy(TRUE);
    gTcgBattleState.energyAttachedSide = B_SIDE_PLAYER;
    gTcgBattleState.energyAvailable[B_SIDE_PLAYER] = TRUE;
    gTcgBattleState.energyAvailable[B_SIDE_OPPONENT] = TRUE;

    TcgTurn_End();
    EXPECT(!TcgTurn_IsBusy());
    EXPECT_EQ(gTcgBattleState.busyOwner, TCG_BUSY_NONE);
    EXPECT_EQ(gTcgBattleState.currentTurnSide, B_SIDE_OPPONENT);
    EXPECT_EQ(gTcgBattleState.energyAttachedSide, 0xFF);
    EXPECT(!gTcgBattleState.energyAvailable[B_SIDE_PLAYER]);
    EXPECT(!gTcgBattleState.energyAvailable[B_SIDE_OPPONENT]);

    // Cross-side attachment during the rival turn is rejected.
    gTcgBattleState.turnStarted = TRUE;
    gTcgBattleState.energyAvailable[B_SIDE_PLAYER] = TRUE;
    gTcgBattleState.lastGeneratedEnergyType[B_SIDE_PLAYER] = ENERGY_FIRE;
    AttachTurnEnergyToSlot(B_SIDE_PLAYER, 0);
    EXPECT_EQ(gTcgBattleState.slotEnergyCount[B_SIDE_PLAYER][0], 0);
    Flow_Cleanup();
}

TEST("TCG flow: KO promotion opens, confirms once and clears pending state")
{
    Flow_ResetBattleContext();
    Flow_BeginBattleStruct();
    Flow_SetupActivePair(CARD_BULBASAUR_LV12, CARD_SNORLAX_LV20);
    Flow_SetSlot(B_SIDE_PLAYER, 1, CARD_SQUIRTLE_LV14, GetTcgCardInfo(CARD_SQUIRTLE_LV14)->maxHp);
    TcgCard_SetHp(&gParties[B_TRAINER_PLAYER][0], 0);
    gBattleMons[B_BATTLER_0].hp = 0;

    EXPECT(Tcg_ResolveFaints(FALSE));
    EXPECT(TcgPromotion_IsPending());
    EXPECT_EQ(gTcgBattleState.pendingPromotionSide, B_SIDE_PLAYER);
    EXPECT_EQ(gTcgBattleState.opponentPrizePoints, 1);
    EXPECT_EQ(gTcgBattleState.pendingFaintAnimMask, 0);
    EXPECT_EQ(GetMonData(&gParties[B_TRAINER_PLAYER][0], MON_DATA_SPECIES), SPECIES_NONE);

    EXPECT(TcgPromotion_SelectBenchSlot(1));
    EXPECT(!TcgPromotion_IsPending());
    EXPECT_EQ(GetMonCardId(&gParties[B_TRAINER_PLAYER][0]), CARD_SQUIRTLE_LV14);
    EXPECT_EQ(GetMonData(&gParties[B_TRAINER_PLAYER][1], MON_DATA_SPECIES), SPECIES_NONE);
    EXPECT_EQ(gBattleMons[B_BATTLER_0].species, SPECIES_SQUIRTLE);
    EXPECT(gTcgBattleState.pendingFaintAnimMask & (1u << B_BATTLER_0));
    EXPECT(!TcgPromotion_SelectBenchSlot(1));
    EXPECT(!Tcg_ResolveFaints(FALSE));
    gTcgBattleState.pendingFaintAnimMask = 0;
    Flow_Cleanup();
}

TEST("TCG flow: chained KO Final Beam promotes once without double resolve")
{
    Flow_ResetBattleContext();
    Flow_BeginBattleStruct();
    Flow_SetupActivePair(CARD_DARK_GYARADOS, CARD_SNORLAX_LV20);
    Flow_SetSlot(B_SIDE_PLAYER, 1, CARD_BULBASAUR_LV12, GetTcgCardInfo(CARD_BULBASAUR_LV12)->maxHp);
    Flow_SetSlot(B_SIDE_OPPONENT, 1, CARD_SQUIRTLE_LV14, GetTcgCardInfo(CARD_SQUIRTLE_LV14)->maxHp);
    TcgCard_SetHp(&gParties[B_TRAINER_PLAYER][0], 0);
    TcgCard_SetHp(&gParties[B_TRAINER_OPPONENT_A][0], 10);
    gBattleMons[B_BATTLER_0].hp = 0;
    gBattleMons[B_BATTLER_1].hp = 10;

    // H4.4: Final Beam deals 20 per Water Energy attached to Dark Gyarados;
    // attach one so its heads trigger KOs the 10-HP Snorlax.
    gTcgBattleState.slotEnergyByType[B_SIDE_PLAYER][0][ENERGY_WATER] = 1;
    gTcgBattleState.slotEnergyCount[B_SIDE_PLAYER][0] = 1;

    Flow_SetCoinHeads();
    EXPECT(Tcg_ResolveFaints(FALSE));
    EXPECT_EQ(gTcgBattleState.pendingFinalBeamAmount, 0);
    EXPECT_EQ(gTcgBattleState.playerPrizePoints, 1);
    EXPECT_EQ(gTcgBattleState.opponentPrizePoints, 1);
    EXPECT_EQ(GetMonCardId(&gParties[B_TRAINER_OPPONENT_A][0]), CARD_SQUIRTLE_LV14);
    EXPECT_EQ(gBattleMons[B_BATTLER_1].species, SPECIES_SQUIRTLE);
    EXPECT_EQ(gTcgBattleState.pendingPromotionSide, B_SIDE_PLAYER);
    EXPECT(TcgPromotion_IsPending());
    EXPECT(TcgPromotion_SelectBenchSlot(1));
    EXPECT_EQ(GetMonCardId(&gParties[B_TRAINER_PLAYER][0]), CARD_BULBASAUR_LV12);
    EXPECT(!TcgPromotion_IsPending());
    gTcgBattleState.pendingFaintAnimMask = 0;
    Flow_Cleanup();
}

TEST("TCG flow: Bench Out decides the duel when no Bench remains")
{
    Flow_ResetBattleContext();
    Flow_BeginBattleStruct();
    Flow_SetupActivePair(CARD_BULBASAUR_LV12, CARD_SNORLAX_LV20);
    TcgCard_SetHp(&gParties[B_TRAINER_PLAYER][0], 0);
    gBattleMons[B_BATTLER_0].hp = 0;
    TcgTurn_Begin(B_SIDE_PLAYER);
    TcgTurn_SetBusy(TRUE);

    EXPECT(Tcg_ResolveFaints(FALSE));
    EXPECT(gBattleOutcome & B_OUTCOME_LOST);
    EXPECT(gTcgBattleState.pendingPromotionSide == 0xFF);
    EXPECT_EQ(gBattleMons[B_BATTLER_0].species, SPECIES_NONE);
    EXPECT(gAbsentBattlerFlags & (1u << B_BATTLER_0));

    // Finishing the battle resets the busy lock so no stale owner survives.
    TcgTurn_End();
    EXPECT(!TcgTurn_IsBusy());
    EXPECT_EQ(gTcgBattleState.busyOwner, TCG_BUSY_NONE);
    Flow_Cleanup();
}

TEST("TCG flow: Retreat switches the Active and releases the presentation hold")
{
    Flow_ResetBattleContext();
    Flow_SetupActivePair(CARD_BULBASAUR_LV12, CARD_SNORLAX_LV20);
    Flow_SetSlot(B_SIDE_PLAYER, 1, CARD_SQUIRTLE_LV14, GetTcgCardInfo(CARD_SQUIRTLE_LV14)->maxHp);
    gTcgBattleState.slotEnergyCount[B_SIDE_PLAYER][0] = 2;
    gTcgBattleState.slotEnergyByType[B_SIDE_PLAYER][0][ENERGY_GRASS] = 2;

    TcgBattlerVisual_HoldSwitchAfterReturn(B_SIDE_PLAYER);
    EXPECT(TcgBattlerVisual_IsSwitchHeld(B_SIDE_PLAYER));
    EXPECT(TcgForceSwitchSide(B_SIDE_PLAYER, 1));
    EXPECT_EQ(GetMonCardId(&gParties[B_TRAINER_PLAYER][0]), CARD_SQUIRTLE_LV14);
    EXPECT_EQ(GetMonCardId(&gParties[B_TRAINER_PLAYER][1]), CARD_BULBASAUR_LV12);
    EXPECT_EQ(gTcgBattleState.slotEnergyCount[B_SIDE_PLAYER][0], 0);
    EXPECT_EQ(gTcgBattleState.slotEnergyCount[B_SIDE_PLAYER][1], 2);
    EXPECT(TcgBattlerVisual_IsSwitchHeld(B_SIDE_PLAYER));

    // The presentation task releases the send-out half before input resumes.
    TcgBattlerVisual_ReleaseSwitch(B_SIDE_PLAYER);
    EXPECT(!TcgBattlerVisual_IsSwitchHeld(B_SIDE_PLAYER));
    gTcgBattleState.retreatedThisTurn = TRUE;
    EXPECT(TcgTurn_Begin(B_SIDE_PLAYER));
    EXPECT(!gTcgBattleState.retreatedThisTurn);
    TcgTurn_End();
    EXPECT(!TcgTurn_IsBusy());
    Flow_Cleanup();
}

TEST("TCG flow: Energy attach feeds the attack turn then clears at turn end")
{
    Flow_ResetBattleContext();
    Flow_SetupActivePair(CARD_BULBASAUR_LV12, CARD_SNORLAX_LV20);
    gTcgBattleState.firstTurnFirstPlayer = FALSE;
    gTcgBattleState.numPlayerDeckEnergyTypes = 1;
    gTcgBattleState.playerDeckEnergyTypes[0] = ENERGY_GRASS;
    gTcgBattleState.nextGeneratedEnergyType[B_SIDE_PLAYER] = ENERGY_GRASS;

    EXPECT(TcgTurn_Begin(B_SIDE_PLAYER));
    EXPECT(gTcgBattleState.energyAvailable[B_SIDE_PLAYER]);
    EXPECT_EQ(gTcgBattleState.lastGeneratedEnergyType[B_SIDE_PLAYER], ENERGY_GRASS);
    AttachTurnEnergyToSlot(B_SIDE_PLAYER, 0);
    EXPECT(!gTcgBattleState.energyAvailable[B_SIDE_PLAYER]);
    EXPECT_EQ(gTcgBattleState.energyAttachedSide, B_SIDE_PLAYER);
    EXPECT_EQ(gTcgBattleState.slotEnergyCount[B_SIDE_PLAYER][0], 1);
    EXPECT_EQ(gTcgBattleState.slotEnergyByType[B_SIDE_PLAYER][0][ENERGY_GRASS], 1);
    // A second attachment from the same turn is a no-op.
    AttachTurnEnergyToSlot(B_SIDE_PLAYER, 0);
    EXPECT_EQ(gTcgBattleState.slotEnergyCount[B_SIDE_PLAYER][0], 1);

    TcgTurn_End();
    EXPECT_EQ(gTcgBattleState.energyAttachedSide, 0xFF);
    EXPECT(!gTcgBattleState.energyAvailable[B_SIDE_PLAYER]);
    EXPECT(!TcgTurn_IsBusy());
    EXPECT_EQ(gTcgBattleState.currentTurnSide, B_SIDE_OPPONENT);
    Flow_Cleanup();
}

TEST("TCG flow: B-button cancels clear pending selection without spending the turn")
{
    Flow_ResetBattleContext();
    Flow_BeginBattleStruct();
    Flow_SetupActivePair(CARD_BULBASAUR_LV12, CARD_SNORLAX_LV20);
    Flow_SetSlot(B_SIDE_PLAYER, 1, CARD_SQUIRTLE_LV14, GetTcgCardInfo(CARD_SQUIRTLE_LV14)->maxHp);
    TcgHand_Reset();
    TcgHand_AddCard(CARD_BILLS_TELEPORTER);
    EXPECT(TcgTurn_Begin(B_SIDE_PLAYER));
    gTcgBattleState.energyAvailable[B_SIDE_PLAYER] = TRUE;
    gTcgBattleState.lastGeneratedEnergyType[B_SIDE_PLAYER] = ENERGY_GRASS;

    // Bench-sniper selection: B clears the pending target and keeps the turn
    // and Energy untouched (the actual B handler calls TcgBenchSniper_Clear()).
    TcgBenchSniper_Begin(B_SIDE_PLAYER, 10);
    TcgBenchSniper_SetTarget(1);
    EXPECT(TcgBenchSniper_IsPending());
    EXPECT(TcgBenchSniper_IsConfirmed());
    TcgBenchSniper_Clear();
    EXPECT(!TcgBenchSniper_IsPending());
    EXPECT(!TcgBenchSniper_IsConfirmed());
    EXPECT(gTcgBattleState.turnStarted);
    EXPECT(gTcgBattleState.energyAvailable[B_SIDE_PLAYER]);
    EXPECT(TcgTurn_IsActiveSide(B_SIDE_PLAYER));

    // A cancelled Trainer target returns the pending card to hand before the
    // effect resolves (Tcg_ReturnPendingCardToHand).
    EXPECT(TcgHand_RemoveAt(0));
    gTcgBattleState.pendingTrainerCard = CARD_BILLS_TELEPORTER;
    EXPECT(TcgHand_ReturnCard(gTcgBattleState.pendingTrainerCard));
    gTcgBattleState.pendingTrainerCard = 0;
    EXPECT_EQ(TcgHand_GetCount(), 1);
    EXPECT_EQ(TcgHand_GetCard(0), CARD_BILLS_TELEPORTER);
    Flow_Cleanup();
}

TEST("TCG flow: player watchdog recovers a stuck fade within its frame budget")
{
    MainCallback savedCallback = gMain.callback2;
    u16 savedState = gMain.state;
    u16 ticks = 0;

    Flow_ResetBattleContext();
    Flow_BeginBattleStruct();
    Flow_SetupActivePair(CARD_BULBASAUR_LV12, CARD_SNORLAX_LV20);
    EXPECT(TcgTurn_Begin(B_SIDE_PLAYER));
    TcgTurn_SetBusy(TRUE);
    gBattlerControllerFuncs[B_BATTLER_0] = BattleControllerDummy;
    BeginNormalPaletteFade(PALETTES_ALL, 0, 0, 0x10, RGB_BLACK);
    EXPECT(gPaletteFade.active);

    TcgPlayerFlow_SetBudgetFrames(6);
    TcgPlayerFlow_BeginWatch(TCG_FLOW_WAIT_DECK, B_BATTLER_0, TCG_FLOW_STAGE_FADE);
    EXPECT(TcgPlayerFlow_IsWatching());
    EXPECT_EQ(TcgPlayerFlow_GetBudgetFrames(), 6);

    // A stage transition counts as progress and restarts the deadline.
    EXPECT(!TcgPlayerFlow_TickWatchdog(B_BATTLER_0));
    EXPECT(!TcgPlayerFlow_TickWatchdog(B_BATTLER_0));
    EXPECT_EQ(TcgPlayerFlow_GetStallFrames(), 2);
    TcgPlayerFlow_SetStage(TCG_FLOW_STAGE_RUNNING);
    EXPECT_EQ(TcgPlayerFlow_GetStallFrames(), 0);
    TcgPlayerFlow_SetStage(TCG_FLOW_STAGE_FADE);
    EXPECT_EQ(TcgPlayerFlow_GetStallFrames(), 0);

    while (!TcgPlayerFlow_TickWatchdog(B_BATTLER_0) && ticks < 12)
        ticks++;
    EXPECT(ticks < 12);
    EXPECT(!gPaletteFade.active);
    EXPECT(!TcgTurn_IsBusy());
    EXPECT_EQ(gTcgBattleState.busyOwner, TCG_BUSY_NONE);
    EXPECT_EQ(TcgPlayerFlow_GetRecoveryCount(), 1);
    EXPECT_EQ(TcgPlayerFlow_GetLastRecoveredKind(), TCG_FLOW_WAIT_DECK);
    EXPECT(!TcgPlayerFlow_IsWatching());
    EXPECT(TcgPlayerFlow_IsControllerRestored(B_BATTLER_0));
    Flow_RestoreMainCallback(savedCallback, savedState);
    Flow_Cleanup();
}

TEST("TCG flow: player watchdog recovers a stuck presentation task and clears busy")
{
    MainCallback savedCallback = gMain.callback2;
    u16 savedState = gMain.state;

    Flow_ResetBattleContext();
    Flow_BeginBattleStruct();
    Flow_SetupActivePair(CARD_BULBASAUR_LV12, CARD_SNORLAX_LV20);
    EXPECT(TcgTurn_Begin(B_SIDE_PLAYER));
    TcgTurn_SetBusy(TRUE);
    TcgBattlerVisual_HoldSwitchAfterReturn(B_SIDE_PLAYER);
    EXPECT(TcgBattlerVisual_IsSwitchHeld(B_SIDE_PLAYER));
    gBattlerControllerFuncs[B_BATTLER_0] = BattleControllerDummy;

    TcgPlayerFlow_SetBudgetFrames(5);
    TcgPlayerFlow_BeginWatch(TCG_FLOW_WAIT_RETREAT, B_BATTLER_0, TCG_FLOW_STAGE_MESSAGE);
    EXPECT(!TcgPlayerFlow_TickWatchdog(B_BATTLER_0));
    EXPECT(!TcgPlayerFlow_TickWatchdog(B_BATTLER_0));
    EXPECT(!TcgPlayerFlow_TickWatchdog(B_BATTLER_0));
    EXPECT(!TcgPlayerFlow_TickWatchdog(B_BATTLER_0));
    EXPECT(TcgPlayerFlow_TickWatchdog(B_BATTLER_0));

    EXPECT(!TcgBattlerVisual_IsSwitchHeld(B_SIDE_PLAYER));
    EXPECT(!TcgTurn_IsBusy());
    EXPECT_EQ(gTcgBattleState.busyOwner, TCG_BUSY_NONE);
    EXPECT_EQ(TcgPlayerFlow_GetRecoveryCount(), 1);
    EXPECT_EQ(TcgPlayerFlow_GetLastRecoveredKind(), TCG_FLOW_WAIT_RETREAT);
    EXPECT(TcgPlayerFlow_IsControllerRestored(B_BATTLER_0));
    Flow_RestoreMainCallback(savedCallback, savedState);
    Flow_Cleanup();
}

TEST("TCG flow: chained effect messages queue without dropping feedback")
{
    static const u8 *const lines[] = {
        (const u8 *)"COIN 1", (const u8 *)"COIN 2", (const u8 *)"COIN 3",
        (const u8 *)"2/3 heads!", (const u8 *)"Weakness +20!",
        (const u8 *)"PlusPower +10!", (const u8 *)"was poisoned!",
        (const u8 *)"Bench took 10!", (const u8 *)"was Knocked Out!",
        (const u8 *)"drew 1 card!", (const u8 *)"effect resolved!",
        (const u8 *)"No bonus damage.",
    };

    Flow_ResetBattleContext();
    EXPECT_EQ(TcgEffect_GetPendingCount(), 0);
    EXPECT_EQ(TcgMessage_GetPendingCount(), 0);
    for (u32 i = 0; i < ARRAY_COUNT(lines); i++)
        TcgEffect_QueueMessage(lines[i]);
    EXPECT_EQ(TcgEffect_GetPendingCount(), ARRAY_COUNT(lines));
    EXPECT_EQ(TcgEffect_GetDroppedCount(), 0);

    TcgEffect_FlushMessages();
    EXPECT_EQ(TcgEffect_GetPendingCount(), 0);
    EXPECT_EQ(TcgMessage_GetPendingCount(), ARRAY_COUNT(lines));
    EXPECT_EQ(TcgMessage_GetDroppedCount(), 0);
    Flow_Cleanup();
}

TEST("TCG flow: Digger stays bounded, resolves once and does not flood messages")
{
    Flow_ResetBattleContext();
    Flow_BeginBattleStruct();
    Flow_SetupActivePair(CARD_BULBASAUR_LV12, CARD_SNORLAX_LV20);
    gTcgBattleState.activeMonPlaced = TRUE;
    gTcgBattleState.phase = TCG_PHASE_BATTLE;
    TcgHand_Reset();
    TcgHand_AddCard(CARD_DIGGER);
    gTcgBattleState.pendingTrainerCard = CARD_DIGGER;
    EXPECT(TcgHand_RemoveAt(0));

    ExecuteTrainerCardEffect(CARD_DIGGER, B_BATTLER_0, 0);
    u16 hp0 = GetMonData(&gParties[B_TRAINER_PLAYER][0], MON_DATA_HP);
    u16 hp1 = GetMonData(&gParties[B_TRAINER_OPPONENT_A][0], MON_DATA_HP);
    EXPECT_EQ(hp0 + hp1, GetTcgCardInfo(CARD_BULBASAUR_LV12)->maxHp
                       + GetTcgCardInfo(CARD_SNORLAX_LV20)->maxHp - 10);
    EXPECT(TcgMessage_GetPendingCount() >= 1);
    EXPECT(TcgMessage_GetPendingCount() <= TCG_FLOW_DIGGER_MAX_FLIPS + 1);
    EXPECT_EQ(TcgMessage_GetDroppedCount(), 0);
    gTcgBattleState.pendingTrainerCard = 0;
    Flow_Cleanup();
}

TEST("TCG flow: evolution preserves Energy and damage while clearing status and shield")
{
    for (u8 side = 0; side < NUM_BATTLE_SIDES; side++)
    {
        u8 trainer = (side == B_SIDE_PLAYER) ? B_TRAINER_PLAYER : B_TRAINER_OPPONENT_A;
        enum BattlerId battler = (side == B_SIDE_PLAYER) ? B_BATTLER_0 : B_BATTLER_1;
        u16 expectedHp;

        Flow_ResetBattleContext();
        Flow_BeginBattleStruct();
        gBattleTurnCounter = 1;
        Flow_SetSlot(side, 0, CARD_SQUIRTLE_LV8, GetTcgCardInfo(CARD_SQUIRTLE_LV8)->maxHp);
        Flow_SyncBattleMon(battler, side, 0);
        MarkMonPlaced(side, 0);
        gBattleTurnCounter = 2;

        TcgCard_SetHp(&gParties[trainer][0], GetTcgCardInfo(CARD_SQUIRTLE_LV8)->maxHp - 10);
        Flow_SyncBattleMon(battler, side, 0);
        u32 status = STATUS1_POISON;
        SetMonData(&gParties[trainer][0], MON_DATA_STATUS, &status);
        gBattleMons[battler].status1 = status;
        gTcgBattleState.slotEnergyCount[side][0] = 2;
        gTcgBattleState.slotEnergyByType[side][0][ENERGY_WATER] = 1;
        gTcgBattleState.slotEnergyByType[side][0][ENERGY_COLORLESS] = 1;
        gTcgBattleState.attackShield[battler] = 1;

        EXPECT(TcgField_Evolve(side, 0, CARD_WARTORTLE_LV22));
        expectedHp = GetTcgCardInfo(CARD_WARTORTLE_LV22)->maxHp - 10;
        EXPECT_EQ(GetMonCardId(&gParties[trainer][0]), CARD_WARTORTLE_LV22);
        EXPECT_EQ(GetMonData(&gParties[trainer][0], MON_DATA_HP), expectedHp);
        EXPECT_EQ(gTcgBattleState.slotEnergyCount[side][0], 2);
        EXPECT_EQ(gTcgBattleState.slotEnergyByType[side][0][ENERGY_WATER], 1);
        EXPECT_EQ(gTcgBattleState.slotEnergyByType[side][0][ENERGY_COLORLESS], 1);
        EXPECT_EQ(GetMonData(&gParties[trainer][0], MON_DATA_STATUS), 0);
        EXPECT_EQ(gBattleMons[battler].status1, 0);
        EXPECT_EQ(gTcgBattleState.attackShield[battler], 0);
        EXPECT(!TcgField_CanEvolve(side, 0, GetTcgCardInfo(CARD_WARTORTLE_LV22)));
        Flow_Cleanup();
    }
}

TEST("TCG flow: rival Bench evolution reports its own slot and cannot repeat")
{
    u8 line[64];

    Flow_ResetBattleContext();
    Flow_BeginBattleStruct();
    gBattleTurnCounter = 1;
    Flow_SetSlot(B_SIDE_OPPONENT, 0, CARD_IVYSAUR_LV20, GetTcgCardInfo(CARD_IVYSAUR_LV20)->maxHp);
    Flow_SetSlot(B_SIDE_OPPONENT, 1, CARD_BULBASAUR_LV12, GetTcgCardInfo(CARD_BULBASAUR_LV12)->maxHp);
    Flow_SyncBattleMon(B_BATTLER_1, B_SIDE_OPPONENT, 0);
    MarkMonPlaced(B_SIDE_OPPONENT, 0);
    MarkMonPlaced(B_SIDE_OPPONENT, 1);
    gBattleTurnCounter = 2;

    EXPECT(TcgField_Evolve(B_SIDE_OPPONENT, 1, CARD_IVYSAUR_LV20));
    EXPECT_EQ(GetMonCardId(&gParties[B_TRAINER_OPPONENT_A][0]), CARD_IVYSAUR_LV20);
    EXPECT_EQ(GetMonCardId(&gParties[B_TRAINER_OPPONENT_A][1]), CARD_IVYSAUR_LV20);

    TcgMessage_BuildOpponentEvolve(0, line);
    EXPECT_EQ(StringCompare(line, COMPOUND_STRING("Foe Ivysaur\nevolved!")), 0);
    TcgMessage_BuildOpponentEvolve(1, line);
    EXPECT_EQ(StringCompare(line, COMPOUND_STRING("Foe Ivysaur on\nthe Bench evolved!")), 0);
    EXPECT(!TcgField_CanEvolve(B_SIDE_OPPONENT, 1, GetTcgCardInfo(CARD_IVYSAUR_LV20)));
    Flow_Cleanup();
}

TEST("TCG flow: new duel clears a stale turn counter before Active placement")
{
    Flow_ResetBattleContext();
    Flow_BeginBattleStruct();

    // InitTcgBattleState() -> TcgTurn_Reset() runs before the intro Active is
    // placed. A counter left at 2 by the previous duel used to stamp
    // turnMonPlaced = 2 and reject the Active on the player's second turn.
    gBattleTurnCounter = 2;
    TcgTurn_Reset();
    EXPECT_EQ(gBattleTurnCounter, 0);

    gTcgBattleState.firstTurnFirstPlayer = TRUE;
    Flow_SetSlot(B_SIDE_PLAYER, 0, CARD_SQUIRTLE_LV8, GetTcgCardInfo(CARD_SQUIRTLE_LV8)->maxHp);
    Flow_SyncBattleMon(B_BATTLER_0, B_SIDE_PLAYER, 0);
    MarkMonPlaced(B_SIDE_PLAYER, 0);
    EXPECT_EQ(gTcgBattleState.turnMonPlaced[B_SIDE_PLAYER * PARTY_SIZE], 0);

    // Player's first turn (round 0): first-turn rule blocks evolution.
    gBattleTurnCounter = 0;
    EXPECT_EQ(TcgField_EvolveFailureReason(B_SIDE_PLAYER, 0, GetTcgCardInfo(CARD_WARTORTLE_LV22)),
              TCG_EVOLVE_FIRST_TURN);
    // Rival's first turn (round 1): still a first turn for both sides.
    gBattleTurnCounter = 1;
    EXPECT_EQ(TcgField_EvolveFailureReason(B_SIDE_PLAYER, 0, GetTcgCardInfo(CARD_WARTORTLE_LV22)),
              TCG_EVOLVE_FIRST_TURN);
    // Player's second turn (round 2) after the rival turn: the Active was
    // placed on an earlier turn and must evolve.
    gBattleTurnCounter = 2;
    EXPECT_EQ(TcgField_EvolveFailureReason(B_SIDE_PLAYER, 0, GetTcgCardInfo(CARD_WARTORTLE_LV22)),
              TCG_EVOLVE_OK);
    EXPECT(TcgField_CanEvolve(B_SIDE_PLAYER, 0, GetTcgCardInfo(CARD_WARTORTLE_LV22)));
    EXPECT(TcgField_Evolve(B_SIDE_PLAYER, 0, CARD_WARTORTLE_LV22));
    EXPECT_EQ(GetMonCardId(&gParties[B_TRAINER_PLAYER][0]), CARD_WARTORTLE_LV22);

    // Same-turn placement is still rejected for a Basic placed this turn.
    Flow_SetSlot(B_SIDE_PLAYER, 1, CARD_SQUIRTLE_LV8, GetTcgCardInfo(CARD_SQUIRTLE_LV8)->maxHp);
    MarkMonPlaced(B_SIDE_PLAYER, 1);
    EXPECT_EQ(TcgField_EvolveFailureReason(B_SIDE_PLAYER, 1, GetTcgCardInfo(CARD_WARTORTLE_LV22)),
              TCG_EVOLVE_SAME_TURN);
    gBattleTurnCounter = 4;
    EXPECT_EQ(TcgField_EvolveFailureReason(B_SIDE_PLAYER, 1, GetTcgCardInfo(CARD_WARTORTLE_LV22)),
              TCG_EVOLVE_OK);
    Flow_Cleanup();
}

TEST("TCG flow: opening-hand repair never injects cards outside the current deck")
{
    u16 deckBefore[15];

    Flow_ResetBattleContext();
    TcgHand_Reset();

    // Post-draw opening state: six cards in hand and fourteen in the deck.
    // Repair must preserve both counts and never pad the deck to fifteen with
    // a hardcoded Bulbasaur.
    for (u8 i = 0; i < 6; i++)
        EXPECT(TcgHand_AddCard(CARD_SQUIRTLE_LV14));
    for (u8 i = 0; i < 14; i++)
    {
        gTcgBattleState.playerDeckRemaining[i] = (i & 1) ? CARD_SQUIRTLE_LV8 : CARD_BILL;
        deckBefore[i] = gTcgBattleState.playerDeckRemaining[i];
    }
    gTcgBattleState.playerDeckRemainingCount = 14;

    TcgHand_RepairOpeningHand();
    EXPECT_EQ(TcgHand_GetCount(), 6);
    EXPECT_EQ(gTcgBattleState.playerDeckRemainingCount, 14);
    for (u8 i = 0; i < 14; i++)
        EXPECT_EQ(gTcgBattleState.playerDeckRemaining[i], deckBefore[i]);
    EXPECT(!Flow_HandHasCard(CARD_BULBASAUR_LV12));

    // A hand/deck without any Basic also must not receive a hardcoded Basic.
    TcgHand_Reset();
    memset(gTcgBattleState.playerDeckRemaining, 0, sizeof(gTcgBattleState.playerDeckRemaining));
    gTcgBattleState.playerDeckRemainingCount = 0;
    for (u8 i = 0; i < 5; i++)
        EXPECT(TcgHand_AddCard(CARD_POTION));
    TcgHand_RepairOpeningHand();
    EXPECT_EQ(TcgHand_GetCount(), 5);
    for (u8 i = 0; i < 5; i++)
        EXPECT_EQ(TcgHand_GetCard(i), CARD_POTION);
    EXPECT(!Flow_HandHasCard(CARD_BULBASAUR_LV12));

    // When the Basic exists in the remaining deck, swap existing cards only.
    TcgHand_Reset();
    for (u8 i = 0; i < 5; i++)
        EXPECT(TcgHand_AddCard(CARD_POTION));
    for (u8 i = 0; i < 5; i++)
        gTcgBattleState.playerDeckRemaining[i] = CARD_SQUIRTLE_LV8;
    gTcgBattleState.playerDeckRemainingCount = 5;
    TcgHand_RepairOpeningHand();
    EXPECT_EQ(TcgHand_GetCount(), 5);
    EXPECT_EQ(gTcgBattleState.playerDeckRemainingCount, 5);
    EXPECT(Flow_HandHasCard(CARD_SQUIRTLE_LV8));
    EXPECT(!Flow_HandHasCard(CARD_BULBASAUR_LV12));

    Flow_Cleanup();
}

TEST("TCG flow: battle init uses only the selected deck without foreign cards")
{
    static const u16 deckCard = CARD_SQUIRTLE_LV14;
    u16 expected[DECK_SIZE];
    u8 remaining = 0;

    Flow_ResetBattleContext();
    Flow_ResetTcgSave();
    EXPECT(AddCardToBag(deckCard, 1));
    gBattleTypeFlags = BATTLE_TYPE_TCG | BATTLE_TYPE_TRAINER;

    for (u8 i = 0; i < DECK_SIZE; i++)
        expected[i] = gDefaultDecks[DEFAULT_DECK_SQUIRTLE].cards[i];

    InitTcgBattleState();

    EXPECT_EQ(TcgHand_GetCount(), 5);
    EXPECT_EQ(gTcgBattleState.playerDeckRemainingCount, 15);

    for (u8 i = 0; i < TcgHand_GetCount(); i++)
    {
        u16 card = TcgHand_GetCard(i);
        for (u8 k = 0; k < DECK_SIZE; k++)
        {
            if (expected[k] == card)
            {
                expected[k] = 0;
                remaining++;
                break;
            }
        }
    }
    for (u8 i = 0; i < gTcgBattleState.playerDeckRemainingCount; i++)
    {
        u16 card = gTcgBattleState.playerDeckRemaining[i];
        for (u8 k = 0; k < DECK_SIZE; k++)
        {
            if (expected[k] == card)
            {
                expected[k] = 0;
                remaining++;
                break;
            }
        }
    }
    EXPECT_EQ(remaining, DECK_SIZE);
    Flow_Cleanup();
}

TEST("TCG Pokedex: rival seen cards and unlocked decks never become caught")
{
    enum NationalDexOrder bulbasaurDex = SpeciesToNationalPokedexNum(SPECIES_BULBASAUR);
    enum NationalDexOrder squirtleDex = SpeciesToNationalPokedexNum(SPECIES_SQUIRTLE);
    u16 recipeCard;
    const struct TcgCardInfo *recipeInfo;

    Flow_ResetBattleContext();
    Flow_ResetTcgSave();

    // Only a Squirtle card is actually owned in the collection.
    EXPECT(AddCardToBag(CARD_SQUIRTLE_LV14, 1));
    SyncTcgPokedexFlags();
    EXPECT(GetSetPokedexFlag(squirtleDex, FLAG_GET_SEEN));
    EXPECT(GetSetPokedexFlag(squirtleDex, FLAG_GET_CAUGHT));
    EXPECT(!GetSetPokedexFlag(bulbasaurDex, FLAG_GET_SEEN));
    EXPECT(!GetSetPokedexFlag(bulbasaurDex, FLAG_GET_CAUGHT));

    // Rival sends out Bulbasaur: registered as seen, never caught.
    TcgSetFieldCardStack(B_SIDE_OPPONENT, 0, CARD_BULBASAUR_LV12);
    EXPECT(GetSetPokedexFlag(bulbasaurDex, FLAG_GET_SEEN));
    EXPECT(!GetSetPokedexFlag(bulbasaurDex, FLAG_GET_CAUGHT));

    // Deck recipes (current default or stored custom) never grant ownership.
    gSaveBlock1Ptr->isCurrentDeckDefault = FALSE;
    gSaveBlock1Ptr->currentDeckIndex = 0;
    for (u32 i = 0; i < DECK_SIZE; i++)
        gSaveBlock1Ptr->customDecks[0].cards[i] = gDefaultDecks[DEFAULT_DECK_BULBASAUR].cards[i];
    SyncTcgPokedexFlags();
    EXPECT(GetSetPokedexFlag(bulbasaurDex, FLAG_GET_SEEN));
    EXPECT(!GetSetPokedexFlag(bulbasaurDex, FLAG_GET_CAUGHT));

    // A stale false caught flag is cleared by sync; only owned cards set it.
    GetSetPokedexFlag(bulbasaurDex, FLAG_SET_CAUGHT);
    EXPECT(GetSetPokedexFlag(bulbasaurDex, FLAG_GET_CAUGHT));
    SyncTcgPokedexFlags();
    EXPECT(GetSetPokedexFlag(bulbasaurDex, FLAG_GET_SEEN));
    EXPECT(!GetSetPokedexFlag(bulbasaurDex, FLAG_GET_CAUGHT));

    // Unlocking a rival deck exposes its recipe in Default Decks without
    // adding any of its cards to the collection or marking them caught.
    UnlockGymLeaderDeck(TRAINER_RIVAL_SILPH_BULBASAUR);
    EXPECT(gSaveBlock1Ptr->unlockedDefaultDecksMask & (1u << 20));
    EXPECT_EQ(GetUnlockedDefaultDeckIndexForBox(0), 20);
    recipeCard = gDefaultDecks[20].cards[0];
    recipeInfo = GetTcgCardInfo(recipeCard);
    EXPECT(recipeInfo != NULL);
    if (recipeInfo != NULL)
    {
        EXPECT_EQ(GetCardQuantityInBag(recipeCard), 0);
        EXPECT(!GetSetPokedexFlag(SpeciesToNationalPokedexNum(recipeInfo->species), FLAG_GET_CAUGHT));
    }
    SyncTcgPokedexFlags();
    EXPECT(!GetSetPokedexFlag(bulbasaurDex, FLAG_GET_CAUGHT));

    // Obtaining the real card is what marks the species caught.
    EXPECT(AddCardToBag(CARD_BULBASAUR_LV12, 1));
    SyncTcgPokedexFlags();
    EXPECT(GetSetPokedexFlag(bulbasaurDex, FLAG_GET_CAUGHT));

    Flow_Cleanup();
}

TEST("TCG flow: rival-first opening allows evolution on the rival's second turn")
{
    Flow_ResetBattleContext();
    Flow_BeginBattleStruct();
    gTcgBattleState.firstTurnFirstPlayer = FALSE;

    // Rival opening Active is in play before the intro opening turn (round 0).
    Flow_SetSlot(B_SIDE_OPPONENT, 0, CARD_BULBASAUR_LV12, GetTcgCardInfo(CARD_BULBASAUR_LV12)->maxHp);
    Flow_SyncBattleMon(B_BATTLER_1, B_SIDE_OPPONENT, 0);
    MarkMonPlaced(B_SIDE_OPPONENT, 0);
    EXPECT_EQ(gBattleTurnCounter, 0);
    EXPECT_EQ(TcgField_EvolveFailureReason(B_SIDE_OPPONENT, 0, GetTcgCardInfo(CARD_IVYSAUR_LV20)),
              TCG_EVOLVE_FIRST_TURN);

    // The player's first turn also starts at round 0 after the intro reset.
    Flow_SetSlot(B_SIDE_PLAYER, 0, CARD_SQUIRTLE_LV8, GetTcgCardInfo(CARD_SQUIRTLE_LV8)->maxHp);
    Flow_SyncBattleMon(B_BATTLER_0, B_SIDE_PLAYER, 0);
    MarkMonPlaced(B_SIDE_PLAYER, 0);
    EXPECT_EQ(TcgField_EvolveFailureReason(B_SIDE_PLAYER, 0, GetTcgCardInfo(CARD_WARTORTLE_LV22)),
              TCG_EVOLVE_FIRST_TURN);

    // Round 1 is already the rival's second turn, so evolution is allowed.
    gBattleTurnCounter = 1;
    EXPECT_EQ(TcgField_EvolveFailureReason(B_SIDE_OPPONENT, 0, GetTcgCardInfo(CARD_IVYSAUR_LV20)),
              TCG_EVOLVE_OK);
    EXPECT(TcgField_Evolve(B_SIDE_OPPONENT, 0, CARD_IVYSAUR_LV20));
    EXPECT_EQ(GetMonCardId(&gParties[B_TRAINER_OPPONENT_A][0]), CARD_IVYSAUR_LV20);

    // The player's second turn (round 2) is also allowed.
    gBattleTurnCounter = 2;
    EXPECT_EQ(TcgField_EvolveFailureReason(B_SIDE_PLAYER, 0, GetTcgCardInfo(CARD_WARTORTLE_LV22)),
              TCG_EVOLVE_OK);
    Flow_Cleanup();
}

TEST("TCG flow: seventh HAND card is not the party Confirm slot")
{
    // Slot 6 (the seventh card) is a real card in HAND, not PARTY_SIZE's
    // vanilla Confirm button whose task pointer is unset in battle.
    EXPECT(!Test_IsPartyMenuConfirmSlot(TRUE, PARTY_SIZE));
    EXPECT(!Test_IsPartyMenuConfirmSlot(TRUE, 0));
    EXPECT(Test_IsPartyMenuConfirmSlot(FALSE, PARTY_SIZE));
    EXPECT(!Test_IsPartyMenuConfirmSlot(FALSE, PARTY_SIZE - 1));
    EXPECT(!Test_IsPartyMenuConfirmSlot(FALSE, PARTY_SIZE + 1));
}

TEST("TCG flow: Between Turns only prints when a real checkup message occurs")
{
    Flow_ResetBattleContext();
    Flow_BeginBattleStruct();
    Flow_SetupActivePair(CARD_SQUIRTLE_LV14, CARD_BULBASAUR_LV12);
    gTcgBattleState.currentTurnSide = B_SIDE_PLAYER;
    gTcgBattleState.phase = TCG_PHASE_BATTLE;
    gBattleTurnCounter = 2;
    TcgStatus_Reset();
    TcgMessage_Reset();

    gBattleMons[B_BATTLER_0].volatiles.disabledMove = 1;
    gTcgBattleState.defenderBonus[B_BATTLER_0] = 20;
    gTcgBattleState.attackShield[B_BATTLER_1] = 1;
    gTcgBattleState.plusPowerBonus[B_BATTLER_0] = 10;
    gTcgBattleState.blindTarget[B_BATTLER_1] = 1;
    RunPokemonCheckup();
    EXPECT_EQ(TcgMessage_GetPendingCount(), 0);
    TcgMessage_Reset();

    // Paralysis applied during its owner's current turn is deferred silently.
    TcgStatus_Reset();
    TcgStatus_Set(B_BATTLER_0, STATUS1_PARALYSIS);
    RunPokemonCheckup();
    EXPECT_EQ(TcgMessage_GetPendingCount(), 0);
    TcgMessage_Reset();
    // The following owner checkup cures it and therefore emits feedback.
    RunPokemonCheckup();
    EXPECT(TcgMessage_GetPendingCount() > 0);
    TcgMessage_Reset();

    // Poison is a real checkup effect and prints Between Turns.
    TcgStatus_Reset();
    gBattleMons[B_BATTLER_0].status1 = 0;
    SetMonData(&gParties[B_TRAINER_PLAYER][0], MON_DATA_STATUS, &(u32){0});
    TcgStatus_Set(B_BATTLER_0, STATUS1_POISON);
    RunPokemonCheckup();
    EXPECT(TcgMessage_GetPendingCount() > 0);
    TcgMessage_Reset();
    TcgStatus_Reset();
    Flow_Cleanup();
}

TEST("TCG flow: status healthbox icon waits for the queued status message")
{
    Flow_ResetBattleContext();
    Flow_BeginBattleStruct();
    Flow_SetupActivePair(CARD_BULBASAUR_LV12, CARD_SNORLAX_LV20);
    TcgMessage_Reset();
    TcgStatus_Reset();

    // Applying the condition changes the authoritative battle state, but the
    // icon must stay deferred while the attack feedback is still queued.
    TcgStatus_Set(B_BATTLER_0, STATUS1_PARALYSIS);
    EXPECT(gBattleMons[B_BATTLER_0].status1 & STATUS1_PARALYSIS);
    EXPECT(TcgStatus_IsIconRefreshPending(B_BATTLER_0));

    // A generic HEALTHBOX_ALL refresh (menus/animations) must not leak the
    // pending icon before the coin/status narration appears.
    TcgField_RefreshVisuals();
    EXPECT(TcgStatus_IsIconRefreshPending(B_BATTLER_0));

    TcgEffect_QueueMessage(TCG_TEXT_COIN_HEADS);
    TcgEffect_ShowStatus(B_SIDE_PLAYER, 0, TCG_TEXT_PARALYZED, TRUE);
    TcgEffect_FlushMessages();
    EXPECT_EQ(TcgMessage_GetPendingCount(), 2);
    EXPECT(TcgStatus_IsIconRefreshPending(B_BATTLER_0));

    // The message drain hook releases the deferred icon refresh.
    TcgStatus_FlushPendingIcons();
    EXPECT(!TcgStatus_IsIconRefreshPending(B_BATTLER_0));

    // Clearing a condition is allowed to reflect immediately.
    TcgStatus_Set(B_BATTLER_0, STATUS1_POISON);
    EXPECT(TcgStatus_IsIconRefreshPending(B_BATTLER_0));
    TcgStatus_Clear(B_BATTLER_0, STATUS1_POISON);
    EXPECT(!TcgStatus_IsIconRefreshPending(B_BATTLER_0));

    TcgMessage_Reset();
    Flow_Cleanup();
}

TEST("TCG flow: unused Energy prompt defaults to Yes")
{
    Flow_ResetBattleContext();
    Flow_BeginBattleStruct();
    Flow_SetupActivePair(CARD_SQUIRTLE_LV8, CARD_SNORLAX_LV20);
    gActionSelectionCursor[B_BATTLER_0] = 0;
    gMultiUsePlayerCursor = 1;

    Test_TcgPlayer_ShowEnergyFightPrompt(B_BATTLER_0);
    EXPECT_EQ(gMultiUsePlayerCursor, 0);

    TcgMessage_Reset();
    Flow_Cleanup();
}

TEST("TCG flow: Retreat from the move list cancels the pending CHOOSEMOVE reply")
{
    struct BattleResources *savedResources = gBattleResources;
    struct BattleResources *resources;
    void (*savedFunc)(enum BattlerId) = gBattlerControllerFuncs[B_BATTLER_0];
    u32 savedExecFlags = gBattleControllerExecFlags;
    bool8 started;

    Flow_ResetBattleContext();
    Flow_BeginBattleStruct();
    Flow_SetupActivePair(CARD_BULBASAUR_LV12, CARD_SNORLAX_LV20);
    Flow_SetSlot(B_SIDE_PLAYER, 1, CARD_SQUIRTLE_LV14, GetTcgCardInfo(CARD_SQUIRTLE_LV14)->maxHp);
    gBattleStruct->trainerSlideSpriteIds[B_BATTLER_0] = MAX_SPRITES;
    resources = AllocZeroed(sizeof(*resources));
    EXPECT(resources != NULL);
    if (resources == NULL)
    {
        Flow_Cleanup();
        return;
    }
    gBattleResources = resources;
    gBattleControllerExecFlags = (1u << B_BATTLER_0);
    gBattlerControllerFuncs[B_BATTLER_0] = HandleInputChooseMove;

    // Picking Retreat answered the pending CONTROLLER_CHOSEMOVE with the move
    // list open. The Bench selector must take ownership and the engine reply
    // must be completed with the cancel sentinel; otherwise the next FIGHT
    // press is consumed as the stale move selection and skips the selector.
    started = TcgPlayer_StartRetreatSelection(B_BATTLER_0);
    EXPECT(started);
    if (started)
        TcgPlayer_CancelPendingMoveSelection(B_BATTLER_0);

    EXPECT_EQ(resources->bufferB[B_BATTLER_0][1], B_ACTION_EXEC_SCRIPT);
    EXPECT_EQ(resources->bufferB[B_BATTLER_0][2], 0xFF);
    EXPECT_EQ(resources->bufferB[B_BATTLER_0][3], 0xFF);
    EXPECT(!(gBattleControllerExecFlags & (1u << B_BATTLER_0)));
    EXPECT(Test_TcgPlayer_IsFieldSelectionOwner(B_BATTLER_0));
    EXPECT_EQ(gTcgBattleState.selectedFieldSlot, 1);

    // With no living Bench the helper refuses without touching the engine
    // handshake or replacing the current controller owner.
    Flow_SetSlot(B_SIDE_PLAYER, 1, CARD_SQUIRTLE_LV14, 0);
    gBattleControllerExecFlags = (1u << B_BATTLER_0);
    gBattlerControllerFuncs[B_BATTLER_0] = HandleInputChooseMove;
    EXPECT(!TcgPlayer_StartRetreatSelection(B_BATTLER_0));
    EXPECT(gBattleControllerExecFlags & (1u << B_BATTLER_0));
    EXPECT(gBattlerControllerFuncs[B_BATTLER_0] == HandleInputChooseMove);

    gBattleResources = savedResources;
    Free(resources);
    gBattlerControllerFuncs[B_BATTLER_0] = savedFunc;
    gBattleControllerExecFlags = savedExecFlags;
    Flow_Cleanup();
}

TEST("TCG flow: Power from the move list cancels the pending CHOOSEMOVE reply")
{
    struct BattleResources *savedResources = gBattleResources;
    struct BattleResources *resources;
    void (*savedFunc)(enum BattlerId) = gBattlerControllerFuncs[B_BATTLER_0];
    u32 savedExecFlags = gBattleControllerExecFlags;

    Flow_ResetBattleContext();
    Flow_BeginBattleStruct();
    resources = AllocZeroed(sizeof(*resources));
    EXPECT(resources != NULL);
    if (resources == NULL)
    {
        Flow_Cleanup();
        return;
    }
    gBattleResources = resources;
    SetControllerToPlayer(B_BATTLER_0);

    // A Power picked from the engine-driven move list hands control to its
    // own owner (here the animation/field-selector dummy) and must answer the
    // pending CONTROLLER_CHOSEMOVE with the same cancel sentinel as B.
    gBattleControllerExecFlags = (1u << B_BATTLER_0);
    gBattlerControllerFuncs[B_BATTLER_0] = BattleControllerDummy;
    TcgPlayer_CancelPendingMoveSelection(B_BATTLER_0);

    EXPECT_EQ(resources->bufferB[B_BATTLER_0][1], B_ACTION_EXEC_SCRIPT);
    EXPECT_EQ(resources->bufferB[B_BATTLER_0][2], 0xFF);
    EXPECT_EQ(resources->bufferB[B_BATTLER_0][3], 0xFF);
    EXPECT(!(gBattleControllerExecFlags & (1u << B_BATTLER_0)));
    EXPECT(gBattlerControllerFuncs[B_BATTLER_0] == BattleControllerDummy);

    // The immediate-resolution path keeps the move input; HandleInputChooseMove
    // then returns to the main action menu with the engine handshake clear.
    gBattleControllerExecFlags = (1u << B_BATTLER_0);
    gBattlerControllerFuncs[B_BATTLER_0] = HandleInputChooseMove;
    TcgPlayer_CancelPendingMoveSelection(B_BATTLER_0);

    EXPECT_EQ(resources->bufferB[B_BATTLER_0][1], B_ACTION_EXEC_SCRIPT);
    EXPECT_EQ(resources->bufferB[B_BATTLER_0][2], 0xFF);
    EXPECT_EQ(resources->bufferB[B_BATTLER_0][3], 0xFF);
    EXPECT(!(gBattleControllerExecFlags & (1u << B_BATTLER_0)));
    EXPECT(gBattlerControllerFuncs[B_BATTLER_0] == HandleInputChooseMove);

    gBattleResources = savedResources;
    Free(resources);
    gBattlerControllerFuncs[B_BATTLER_0] = savedFunc;
    gBattleControllerExecFlags = savedExecFlags;
    Flow_Cleanup();
}
