#include "global.h"
#include "battle.h"
#include "battle_interface.h"
#include "main.h"
#include "pokemon.h"
#include "random.h"
#include "test/test.h"
#include "tcg.h"
#include "tcg_hand.h"
#include "tcg_message.h"
#include "tcg_trainer_rules.h"
#include "constants/battle.h"
#include "constants/species.h"
#include "constants/tcg_cards.h"

static void EffectsBaseline_ResetBattleContext(void)
{
    u8 b;

    gBattleTypeFlags = BATTLE_TYPE_TCG | BATTLE_TYPE_TRAINER;
    memset(&gTcgBattleState, 0, sizeof(gTcgBattleState));
    memset(&gTcgHand, 0, sizeof(gTcgHand));
    memset(gParties, 0, sizeof(gParties));
    memset(gPartiesCount, 0, sizeof(gPartiesCount));
    memset(gBattleMons, 0, sizeof(gBattleMons));
    for (b = 0; b < MAX_BATTLERS_COUNT; b++)
    {
        gHealthboxSpriteIds[b] = MAX_SPRITES;
        gBattlerSpriteIds[b] = MAX_SPRITES;
    }
    gBattlersCount = 2;
    gBattleTurnCounter = 1;
    gTcgBattleState.phase = TCG_PHASE_BATTLE;
    gTcgBattleState.currentTurnSide = B_SIDE_PLAYER;
    gTcgBattleState.turnStarted = TRUE;
    gBattleMons[B_BATTLER_0].species = SPECIES_BULBASAUR;
    gBattleMons[B_BATTLER_0].hp = 50;
    gBattleMons[B_BATTLER_0].maxHP = 50;
    gBattleMons[B_BATTLER_1].species = SPECIES_BULBASAUR;
    gBattleMons[B_BATTLER_1].hp = 50;
    gBattleMons[B_BATTLER_1].maxHP = 50;
    gBattlerPartyIndexes[B_BATTLER_0] = 0;
    gBattlerPartyIndexes[B_BATTLER_1] = 0;
}

// TcgCoinFlip() uses Random() directly (no RandomTag). The SFC32 result's bit
// 16 selects heads/tails, so these deterministic states force the first flip.
static void EffectsBaseline_SetNextCoinHeads(void)
{
    gRngValue.a = 0;
    gRngValue.b = 0;
    gRngValue.c = 0;
    gRngValue.ctr = 0;
}

static void EffectsBaseline_SetNextCoinTails(void)
{
    gRngValue.a = 0;
    gRngValue.b = 0;
    gRngValue.c = 0;
    gRngValue.ctr = 0x10000;
}

static bool8 EffectsBaseline_PlayerHasCard(u16 cardId)
{
    u8 i;

    for (i = 0; i < TcgHand_GetCount(); i++)
        if (TcgHand_GetCard(i) == cardId)
            return TRUE;
    for (i = 0; i < gTcgBattleState.playerDiscardCount; i++)
        if (gTcgBattleState.playerDiscardPile[i] == cardId)
            return TRUE;
    return FALSE;
}

static void EffectsBaseline_SetupActivePair(u16 playerCard, u16 opponentCard)
{
    struct Pokemon *player = &gParties[B_TRAINER_PLAYER][0];
    struct Pokemon *opponent = &gParties[B_TRAINER_OPPONENT_A][0];

    CreateTempMonFromCardId(player, playerCard);
    CreateTempMonFromCardId(opponent, opponentCard);
    gPartiesCount[B_TRAINER_PLAYER] = 1;
    gPartiesCount[B_TRAINER_OPPONENT_A] = 1;
    gBattleMons[B_BATTLER_0].species = GetMonData(player, MON_DATA_SPECIES);
    gBattleMons[B_BATTLER_0].hp = GetMonData(player, MON_DATA_HP);
    gBattleMons[B_BATTLER_0].maxHP = GetMonData(player, MON_DATA_MAX_HP);
    gBattleMons[B_BATTLER_1].species = GetMonData(opponent, MON_DATA_SPECIES);
    gBattleMons[B_BATTLER_1].hp = GetMonData(opponent, MON_DATA_HP);
    gBattleMons[B_BATTLER_1].maxHP = GetMonData(opponent, MON_DATA_MAX_HP);
}

TEST("Baseline H4.3: a failed consumed Trainer card stays in hand or discard")
{
    static const u16 cards[] = { CARD_BILLS_TELEPORTER, CARD_SLEEP };

    for (u32 i = 0; i < ARRAY_COUNT(cards); i++)
    {
        u16 cardId = cards[i];
        bool8 success;

        EffectsBaseline_ResetBattleContext();
        EffectsBaseline_SetupActivePair(CARD_BULBASAUR_LV12, CARD_SNORLAX_LV20);
        TcgHand_Reset();
        EXPECT(TcgHand_AddCard(cardId));
        gTcgBattleState.pendingTrainerCard = cardId;
        EXPECT(TcgHand_RemoveAt(0));

        EffectsBaseline_SetNextCoinTails();
        success = ExecuteTrainerCardEffect(cardId, B_BATTLER_0, 0);
        if (!TcgTrainerRules_ShouldConsume(cardId, success))
            TcgHand_ReturnCard(cardId);
        gTcgBattleState.pendingTrainerCard = 0;

        EXPECT(!success);
        EXPECT(EffectsBaseline_PlayerHasCard(cardId));
    }
    // Direct effect calls do not pump the battle message task; clear the
    // coin-flip message left queued so the leak check does not flag it.
    TcgMessage_Reset();
}

TEST("Baseline H4.4: Sleep and Imakuni? must respect status immunity")
{
    EffectsBaseline_ResetBattleContext();
    EffectsBaseline_SetupActivePair(CARD_SNORLAX_LV20, CARD_SNORLAX_LV20);

    EffectsBaseline_SetNextCoinHeads();
    ExecuteTrainerCardEffect(CARD_SLEEP, B_BATTLER_0, 0);
    EXPECT((gBattleMons[B_BATTLER_1].status1 & STATUS1_SLEEP) == 0);

    ExecuteTrainerCardEffect(CARD_IMAKUNI_CARD, B_BATTLER_0, 0);
    EXPECT(gBattleMons[B_BATTLER_0].volatiles.confusionTimer == 0);
    TcgMessage_Reset();
}

TEST("Baseline H4.4: Sleep precondition rejects a status-immune Active")
{
    EffectsBaseline_ResetBattleContext();
    EffectsBaseline_SetupActivePair(CARD_BULBASAUR_LV12, CARD_SNORLAX_LV20);
    EXPECT(!TcgTrainerRules_CanUse(CARD_SLEEP, B_SIDE_PLAYER));
}

TEST("Baseline H4.4: Go Underground must not block Power damage/counters")
{
    struct Pokemon *dugtrio;

    EffectsBaseline_ResetBattleContext();
    CreateTempMonFromCardId(&gParties[B_TRAINER_PLAYER][0], CARD_DARK_GOLBAT);
    CreateTempMonFromCardId(&gParties[B_TRAINER_OPPONENT_A][0], CARD_BULBASAUR_LV12);
    CreateTempMonFromCardId(&gParties[B_TRAINER_OPPONENT_A][1], CARD_DUGTRIO_LV40);
    gPartiesCount[B_TRAINER_PLAYER] = 1;
    gPartiesCount[B_TRAINER_OPPONENT_A] = 2;
    gBattleMons[B_BATTLER_0].species = SPECIES_GOLBAT;
    gBattleMons[B_BATTLER_0].hp = 50;
    gBattleMons[B_BATTLER_0].maxHP = 50;
    gBattleMons[B_BATTLER_1].species = SPECIES_BULBASAUR;
    gBattleMons[B_BATTLER_1].hp = 50;
    gBattleMons[B_BATTLER_1].maxHP = 50;

    dugtrio = &gParties[B_TRAINER_OPPONENT_A][1];
    TcgCard_SetHp(dugtrio, 20);
    EXPECT_EQ(GetMonData(dugtrio, MON_DATA_HP), 20);

    ExecutePokemonPower(CARD_DARK_GOLBAT, 0, B_BATTLER_0);
    EXPECT_EQ(GetMonData(dugtrio, MON_DATA_HP), 10);
    TcgMessage_Reset();
}
