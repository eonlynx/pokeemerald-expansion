#include "global.h"
#include "battle.h"
#include "battle_interface.h"
#include "battle_util.h"
#include "main.h"
#include "malloc.h"
#include "palette.h"
#include "pokemon.h"
#include "random.h"
#include "string_util.h"
#include "task.h"
#include "test/test.h"
#include "tcg.h"
#include "tcg_attack_rules.h"
#include "tcg_field.h"
#include "tcg_hand.h"
#include "tcg_message.h"
#include "tcg_trainer_rules.h"
#include "tcg_turn.h"
#include "tcg_visual.h"
#include "constants/battle.h"
#include "constants/rgb.h"
#include "constants/species.h"
#include "constants/tcg_cards.h"

static struct BattleStruct *sAtkSavedBattleStruct;
static struct BattleStruct *sAtkBattleStruct;

static void Atk_Begin(void)
{
    sAtkSavedBattleStruct = gBattleStruct;
    sAtkBattleStruct = AllocZeroed(sizeof(*sAtkBattleStruct));
    gBattleStruct = sAtkBattleStruct;
}

static void Atk_End(void)
{
    TcgMessage_Reset();
    TcgAttackRules_ResetSaved();
    TcgTest_SetCoinOverride(-1);
    ResetTasks();
    gBattleStruct = sAtkSavedBattleStruct;
    if (sAtkBattleStruct != NULL)
    {
        Free(sAtkBattleStruct);
        sAtkBattleStruct = NULL;
    }
}

static void Atk_ResetBoard(void)
{
    TcgMessage_Reset();
    TcgAttackRules_ResetSaved();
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
    gTcgBattleState.pendingBenchSniperSide = 0xFF;
    gTcgBattleState.pendingBenchSniperTarget = 0xFF;
    gTcgBattleState.energyAttachedSide = 0xFF;
    gTcgBattleState.lastGeneratedEnergyType[B_SIDE_PLAYER] = NUM_ENERGY_TYPES;
    gTcgBattleState.lastGeneratedEnergyType[B_SIDE_OPPONENT] = NUM_ENERGY_TYPES;
}

static u8 Atk_Trainer(u8 side)
{
    return (side == B_SIDE_PLAYER) ? B_TRAINER_PLAYER : B_TRAINER_OPPONENT_A;
}

static void Atk_SetSlot(u8 side, u8 slot, u16 cardId, u16 hp)
{
    u8 trainer = Atk_Trainer(side);

    CreateTempMonFromCardId(&gParties[trainer][slot], cardId);
    TcgCard_SetHp(&gParties[trainer][slot], hp);
    if (slot + 1 > gPartiesCount[trainer])
        gPartiesCount[trainer] = slot + 1;
    TcgSetFieldCardStack(side, slot, cardId);
    TcgField_SyncSlotFromMon(side, slot);
}

static void Atk_SyncBattler(enum BattlerId battler, u8 side)
{
    u8 trainer = Atk_Trainer(side);
    struct Pokemon *mon = &gParties[trainer][0];

    gBattlerPartyIndexes[battler] = 0;
    gBattleMons[battler].species = GetMonData(mon, MON_DATA_SPECIES);
    gBattleMons[battler].hp = GetMonData(mon, MON_DATA_HP);
    gBattleMons[battler].maxHP = GetMonData(mon, MON_DATA_MAX_HP);
    gBattleMons[battler].status1 = 0;
    gBattleMons[battler].volatiles.confusionTimer = 0;
}

static void Atk_SetupActive(u8 side, u16 cardId, u16 hp)
{
    enum BattlerId battler = (side == B_SIDE_PLAYER) ? B_BATTLER_0 : B_BATTLER_1;
    Atk_SetSlot(side, 0, cardId, hp);
    Atk_SyncBattler(battler, side);
}

static u16 Atk_Hp(u8 side, u8 slot)
{
    return GetMonData(&gParties[Atk_Trainer(side)][slot], MON_DATA_HP);
}

static const struct TcgAttackRule *Atk_Rule(u16 cardId, u8 slot)
{
    const struct TcgAttackRule *rule = TcgAttackRules_Get(cardId, slot);
    EXPECT_NE(rule, NULL);
    return rule;
}

static s32 Atk_Modify(u16 cardId, u8 slot, s32 base, bool8 heads)
{
    const struct TcgAttackRule *rule = Atk_Rule(cardId, slot);
    TcgTest_SetCoinOverride(heads ? 1 : 0);
    return TcgAttackRules_ModifyDamage(rule, B_BATTLER_0, B_BATTLER_1, base, FALSE);
}

static void Atk_Post(u16 cardId, u8 slot)
{
    const struct TcgAttackRule *rule = Atk_Rule(cardId, slot);
    TcgAttackRules_ApplyPost(rule, B_BATTLER_0, B_BATTLER_1);
}

static void Atk_SetEnergy(u8 side, u8 type, u8 count)
{
    gTcgBattleState.slotEnergyByType[side][0][type] = count;
    gTcgBattleState.slotEnergyCount[side][0] = count;
}

TEST("TCG attacks: 21 Bench/switch and 32 discrepancy rules are indexed")
{
    Atk_Begin();
    Atk_ResetBoard();
    EXPECT(TcgAttackRules_Count() >= 57);
    EXPECT_NE(TcgAttackRules_Get(CARD_BUTTERFREE, 0), NULL);
    EXPECT_NE(TcgAttackRules_Get(CARD_DARK_ARBOK, 1), NULL);
    EXPECT_NE(TcgAttackRules_Get(CARD_PIDGEOT_LV38, 1), NULL);
    EXPECT_NE(TcgAttackRules_Get(CARD_BEEDRILL, 0), NULL);
    EXPECT_NE(TcgAttackRules_Get(CARD_MEWTWO_LV53, 1), NULL);
    EXPECT_EQ(TcgAttackRules_Get(CARD_BULBASAUR_LV12, 0), NULL);
    EXPECT(TcgAttackRules_IsBenchOnly(CARD_DARK_STARMIE, 0));
    EXPECT(!TcgAttackRules_IsBenchOnly(CARD_RAICHU_LV45, 0));
    Atk_End();
}

TEST("TCG attacks: forced switch, multi-Bench and own-Bench families")
{
    u16 beforeHp;

    Atk_Begin();

    // Butterfree Whirlwind switches the opponent Active with Bench slot 1.
    Atk_ResetBoard();
    Atk_SetupActive(B_SIDE_PLAYER, CARD_BUTTERFREE, 70);
    Atk_SetupActive(B_SIDE_OPPONENT, CARD_BULBASAUR_LV12, 50);
    Atk_SetSlot(B_SIDE_OPPONENT, 1, CARD_SQUIRTLE_LV14, 40);
    Atk_Post(CARD_BUTTERFREE, 0);
    EXPECT_EQ(GetMonCardId(&gParties[B_TRAINER_OPPONENT_A][0]), CARD_SQUIRTLE_LV14);
    EXPECT_EQ(GetMonCardId(&gParties[B_TRAINER_OPPONENT_A][1]), CARD_BULBASAUR_LV12);

    // Dark Arbok Poison Vapor poisons Active and hits every foe Bench slot.
    Atk_ResetBoard();
    Atk_SetupActive(B_SIDE_PLAYER, CARD_DARK_ARBOK, 80);
    Atk_SetupActive(B_SIDE_OPPONENT, CARD_SQUIRTLE_LV14, 50);
    Atk_SetSlot(B_SIDE_OPPONENT, 1, CARD_BULBASAUR_LV12, 40);
    Atk_SetSlot(B_SIDE_OPPONENT, 2, CARD_SQUIRTLE_LV14, 40);
    Atk_Post(CARD_DARK_ARBOK, 1);
    EXPECT(gBattleMons[B_BATTLER_1].status1 & STATUS1_POISON);
    EXPECT_EQ(Atk_Hp(B_SIDE_OPPONENT, 1), 30);
    EXPECT_EQ(Atk_Hp(B_SIDE_OPPONENT, 2), 30);

    // Raichu Gigashock and Dugtrio Earth Wave hit multiple foe Bench slots.
    Atk_ResetBoard();
    Atk_SetupActive(B_SIDE_PLAYER, CARD_RAICHU_LV45, 90);
    Atk_SetupActive(B_SIDE_OPPONENT, CARD_SQUIRTLE_LV14, 50);
    Atk_SetSlot(B_SIDE_OPPONENT, 1, CARD_BULBASAUR_LV12, 40);
    Atk_SetSlot(B_SIDE_OPPONENT, 2, CARD_SQUIRTLE_LV14, 40);
    Atk_SetSlot(B_SIDE_OPPONENT, 3, CARD_BULBASAUR_LV12, 40);
    Atk_Post(CARD_RAICHU_LV45, 0);
    EXPECT_EQ(Atk_Hp(B_SIDE_OPPONENT, 1), 30);
    EXPECT_EQ(Atk_Hp(B_SIDE_OPPONENT, 2), 30);
    EXPECT_EQ(Atk_Hp(B_SIDE_OPPONENT, 3), 30);

    Atk_ResetBoard();
    Atk_SetupActive(B_SIDE_PLAYER, CARD_DUGTRIO_LV40, 80);
    Atk_SetupActive(B_SIDE_OPPONENT, CARD_SQUIRTLE_LV14, 50);
    Atk_SetSlot(B_SIDE_OPPONENT, 1, CARD_BULBASAUR_LV12, 40);
    Atk_SetSlot(B_SIDE_OPPONENT, 2, CARD_SQUIRTLE_LV14, 40);
    Atk_SetSlot(B_SIDE_OPPONENT, 3, CARD_BULBASAUR_LV12, 40);
    Atk_Post(CARD_DUGTRIO_LV40, 0);
    EXPECT_EQ(Atk_Hp(B_SIDE_OPPONENT, 1), 30);
    EXPECT_EQ(Atk_Hp(B_SIDE_OPPONENT, 2), 30);
    EXPECT_EQ(Atk_Hp(B_SIDE_OPPONENT, 3), 40);

    // Own-Bench Earthquake family damages each own Bench slot.
    Atk_ResetBoard();
    Atk_SetupActive(B_SIDE_PLAYER, CARD_DUGTRIO_LV36, 90);
    Atk_SetupActive(B_SIDE_OPPONENT, CARD_SQUIRTLE_LV14, 50);
    Atk_SetSlot(B_SIDE_PLAYER, 1, CARD_BULBASAUR_LV12, 40);
    Atk_SetSlot(B_SIDE_PLAYER, 2, CARD_SQUIRTLE_LV14, 40);
    Atk_Post(CARD_DUGTRIO_LV36, 1);
    EXPECT_EQ(Atk_Hp(B_SIDE_PLAYER, 1), 30);
    EXPECT_EQ(Atk_Hp(B_SIDE_PLAYER, 2), 30);
    EXPECT_EQ(Atk_Hp(B_SIDE_OPPONENT, 0), 50);

    // Articuno Blizzard: heads hits foe Bench, tails hits own Bench.
    Atk_ResetBoard();
    Atk_SetupActive(B_SIDE_PLAYER, CARD_ARTICUNO_LV35, 90);
    Atk_SetupActive(B_SIDE_OPPONENT, CARD_SQUIRTLE_LV14, 50);
    Atk_SetSlot(B_SIDE_PLAYER, 1, CARD_BULBASAUR_LV12, 40);
    Atk_SetSlot(B_SIDE_OPPONENT, 1, CARD_BULBASAUR_LV12, 40);
    TcgTest_SetCoinOverride(1);
    Atk_Post(CARD_ARTICUNO_LV35, 1);
    EXPECT_EQ(Atk_Hp(B_SIDE_OPPONENT, 1), 30);
    EXPECT_EQ(Atk_Hp(B_SIDE_PLAYER, 1), 40);
    Atk_ResetBoard();
    Atk_SetupActive(B_SIDE_PLAYER, CARD_ARTICUNO_LV35, 90);
    Atk_SetupActive(B_SIDE_OPPONENT, CARD_SQUIRTLE_LV14, 50);
    Atk_SetSlot(B_SIDE_PLAYER, 1, CARD_BULBASAUR_LV12, 40);
    Atk_SetSlot(B_SIDE_OPPONENT, 1, CARD_BULBASAUR_LV12, 40);
    TcgTest_SetCoinOverride(0);
    Atk_Post(CARD_ARTICUNO_LV35, 1);
    EXPECT_EQ(Atk_Hp(B_SIDE_PLAYER, 1), 30);
    EXPECT_EQ(Atk_Hp(B_SIDE_OPPONENT, 1), 40);

    // Seadra Water Bomb: 10 per extra Water Energy, max 20, to chosen Bench.
    Atk_ResetBoard();
    Atk_SetupActive(B_SIDE_PLAYER, CARD_SEADRA_LV26, 70);
    Atk_SetupActive(B_SIDE_OPPONENT, CARD_SQUIRTLE_LV14, 50);
    Atk_SetSlot(B_SIDE_OPPONENT, 1, CARD_BULBASAUR_LV12, 40);
    Atk_SetSlot(B_SIDE_OPPONENT, 2, CARD_SQUIRTLE_LV14, 40);
    Atk_SetSlot(B_SIDE_OPPONENT, 3, CARD_BULBASAUR_LV12, 40);
    Atk_SetEnergy(B_SIDE_PLAYER, ENERGY_WATER, 4);
    Atk_Post(CARD_SEADRA_LV26, 0);
    EXPECT_EQ(Atk_Hp(B_SIDE_OPPONENT, 1), 30);
    EXPECT_EQ(Atk_Hp(B_SIDE_OPPONENT, 2), 30);
    EXPECT_EQ(Atk_Hp(B_SIDE_OPPONENT, 3), 40);

    // Graveler Boulder Smash flips two coins for two Bench targets.
    Atk_ResetBoard();
    Atk_SetupActive(B_SIDE_PLAYER, CARD_GRAVELER_LV27, 70);
    Atk_SetupActive(B_SIDE_OPPONENT, CARD_SQUIRTLE_LV14, 50);
    Atk_SetSlot(B_SIDE_OPPONENT, 1, CARD_BULBASAUR_LV12, 40);
    Atk_SetSlot(B_SIDE_OPPONENT, 2, CARD_SQUIRTLE_LV14, 40);
    Atk_SetSlot(B_SIDE_OPPONENT, 3, CARD_BULBASAUR_LV12, 40);
    TcgTest_SetCoinOverride(1);
    Atk_Post(CARD_GRAVELER_LV27, 0);
    EXPECT_EQ(Atk_Hp(B_SIDE_OPPONENT, 1), 30);
    EXPECT_EQ(Atk_Hp(B_SIDE_OPPONENT, 2), 30);
    EXPECT_EQ(Atk_Hp(B_SIDE_OPPONENT, 3), 40);

    // Electrode Chain Lightning hits Bench slots matching the Active type.
    Atk_ResetBoard();
    Atk_SetupActive(B_SIDE_PLAYER, CARD_ELECTRODE_LV42, 80);
    Atk_SetupActive(B_SIDE_OPPONENT, CARD_SQUIRTLE_LV14, 50);
    Atk_SetSlot(B_SIDE_OPPONENT, 1, CARD_BULBASAUR_LV12, 40);
    Atk_SetSlot(B_SIDE_OPPONENT, 2, CARD_SQUIRTLE_LV14, 40);
    Atk_SetSlot(B_SIDE_PLAYER, 1, CARD_SQUIRTLE_LV14, 40);
    Atk_Post(CARD_ELECTRODE_LV42, 1);
    EXPECT_EQ(Atk_Hp(B_SIDE_OPPONENT, 1), 40);
    EXPECT_EQ(Atk_Hp(B_SIDE_OPPONENT, 2), 30);
    EXPECT_EQ(Atk_Hp(B_SIDE_PLAYER, 1), 30);

    // Dark Starmie Spinning Shower: heads damages 1-2 random foe Pokemon.
    Atk_ResetBoard();
    Atk_SetupActive(B_SIDE_PLAYER, CARD_DARK_STARMIE, 80);
    Atk_SetupActive(B_SIDE_OPPONENT, CARD_SQUIRTLE_LV14, 50);
    Atk_SetSlot(B_SIDE_OPPONENT, 1, CARD_BULBASAUR_LV12, 40);
    Atk_SetSlot(B_SIDE_OPPONENT, 2, CARD_SQUIRTLE_LV14, 40);
    beforeHp = Atk_Hp(B_SIDE_OPPONENT, 0) + Atk_Hp(B_SIDE_OPPONENT, 1) + Atk_Hp(B_SIDE_OPPONENT, 2);
    TcgTest_SetCoinOverride(1);
    Atk_Post(CARD_DARK_STARMIE, 0);
    {
        u16 afterHp = Atk_Hp(B_SIDE_OPPONENT, 0) + Atk_Hp(B_SIDE_OPPONENT, 1) + Atk_Hp(B_SIDE_OPPONENT, 2);
        EXPECT(afterHp == beforeHp - 20 || afterHp == beforeHp - 40);
    }

    // Dark Clefable Dark Song: heads sleeps Active and hits all foe Bench.
    Atk_ResetBoard();
    Atk_SetupActive(B_SIDE_PLAYER, CARD_DARK_CLEFABLE, 80);
    Atk_SetupActive(B_SIDE_OPPONENT, CARD_SQUIRTLE_LV14, 50);
    Atk_SetSlot(B_SIDE_OPPONENT, 1, CARD_BULBASAUR_LV12, 40);
    TcgTest_SetCoinOverride(1);
    Atk_Post(CARD_DARK_CLEFABLE, 0);
    EXPECT(gBattleMons[B_BATTLER_1].status1 & STATUS1_SLEEP);
    EXPECT_EQ(Atk_Hp(B_SIDE_OPPONENT, 1), 30);

    Atk_End();
}

TEST("TCG attacks: self-switch and random Bench families")
{
    Atk_Begin();

    // Venomoth Stir Up Twister switches both Active Pokemon.
    Atk_ResetBoard();
    Atk_SetupActive(B_SIDE_PLAYER, CARD_VENOMOTH_LV22, 70);
    Atk_SetupActive(B_SIDE_OPPONENT, CARD_BULBASAUR_LV12, 50);
    Atk_SetSlot(B_SIDE_PLAYER, 1, CARD_SQUIRTLE_LV14, 40);
    Atk_SetSlot(B_SIDE_OPPONENT, 1, CARD_SQUIRTLE_LV14, 40);
    Atk_Post(CARD_VENOMOTH_LV22, 0);
    EXPECT_EQ(GetMonCardId(&gParties[B_TRAINER_PLAYER][0]), CARD_SQUIRTLE_LV14);
    EXPECT_EQ(GetMonCardId(&gParties[B_TRAINER_OPPONENT_A][0]), CARD_SQUIRTLE_LV14);

    // Pidgeot Gale switches both sides as well.
    Atk_ResetBoard();
    Atk_SetupActive(B_SIDE_PLAYER, CARD_PIDGEOT_LV38, 80);
    Atk_SetupActive(B_SIDE_OPPONENT, CARD_BULBASAUR_LV12, 50);
    Atk_SetSlot(B_SIDE_PLAYER, 1, CARD_SQUIRTLE_LV14, 40);
    Atk_SetSlot(B_SIDE_OPPONENT, 1, CARD_SQUIRTLE_LV14, 40);
    Atk_Post(CARD_PIDGEOT_LV38, 1);
    EXPECT_EQ(GetMonCardId(&gParties[B_TRAINER_PLAYER][0]), CARD_SQUIRTLE_LV14);
    EXPECT_EQ(GetMonCardId(&gParties[B_TRAINER_OPPONENT_A][0]), CARD_SQUIRTLE_LV14);

    // Dark Raichu Surprise Thunder deals 0/10/20 to each foe Bench slot.
    Atk_ResetBoard();
    Atk_SetupActive(B_SIDE_PLAYER, CARD_DARK_RAICHU, 80);
    Atk_SetupActive(B_SIDE_OPPONENT, CARD_SQUIRTLE_LV14, 50);
    Atk_SetSlot(B_SIDE_OPPONENT, 1, CARD_BULBASAUR_LV12, 40);
    Atk_SetSlot(B_SIDE_OPPONENT, 2, CARD_SQUIRTLE_LV14, 40);
    Atk_Post(CARD_DARK_RAICHU, 0);
    {
        u16 h1 = Atk_Hp(B_SIDE_OPPONENT, 1);
        u16 h2 = Atk_Hp(B_SIDE_OPPONENT, 2);
        EXPECT(h1 == 40 || h1 == 30 || h1 == 20);
        EXPECT(h2 == 40 || h2 == 30 || h2 == 20);
    }

    // Dark Marowak Bone Headbutt damages Bench then forces a switch.
    Atk_ResetBoard();
    Atk_SetupActive(B_SIDE_PLAYER, CARD_DARK_MAROWAK, 70);
    Atk_SetupActive(B_SIDE_OPPONENT, CARD_SQUIRTLE_LV14, 50);
    Atk_SetSlot(B_SIDE_OPPONENT, 1, CARD_BULBASAUR_LV12, 40);
    Atk_Post(CARD_DARK_MAROWAK, 0);
    EXPECT_EQ(GetMonCardId(&gParties[B_TRAINER_OPPONENT_A][0]), CARD_BULBASAUR_LV12);
    EXPECT(Atk_Hp(B_SIDE_OPPONENT, 0) <= 40);

    // Zapdos Thunderstorm: heads hits Bench, tails damages Zapdos per tail.
    Atk_ResetBoard();
    Atk_SetupActive(B_SIDE_PLAYER, CARD_ZAPDOS_LV40, 80);
    Atk_SetupActive(B_SIDE_OPPONENT, CARD_SQUIRTLE_LV14, 50);
    Atk_SetSlot(B_SIDE_OPPONENT, 1, CARD_BULBASAUR_LV12, 40);
    Atk_SetSlot(B_SIDE_OPPONENT, 2, CARD_SQUIRTLE_LV14, 40);
    TcgTest_SetCoinOverride(1);
    Atk_Post(CARD_ZAPDOS_LV40, 0);
    EXPECT_EQ(Atk_Hp(B_SIDE_OPPONENT, 1), 20);
    EXPECT_EQ(Atk_Hp(B_SIDE_OPPONENT, 2), 20);
    EXPECT_EQ(Atk_Hp(B_SIDE_PLAYER, 0), 80);
    Atk_ResetBoard();
    Atk_SetupActive(B_SIDE_PLAYER, CARD_ZAPDOS_LV40, 80);
    Atk_SetupActive(B_SIDE_OPPONENT, CARD_SQUIRTLE_LV14, 50);
    Atk_SetSlot(B_SIDE_OPPONENT, 1, CARD_BULBASAUR_LV12, 40);
    Atk_SetSlot(B_SIDE_OPPONENT, 2, CARD_SQUIRTLE_LV14, 40);
    TcgTest_SetCoinOverride(0);
    Atk_Post(CARD_ZAPDOS_LV40, 0);
    EXPECT_EQ(Atk_Hp(B_SIDE_OPPONENT, 1), 40);
    EXPECT_EQ(Atk_Hp(B_SIDE_OPPONENT, 2), 40);
    EXPECT_EQ(Atk_Hp(B_SIDE_PLAYER, 0), 60);

    Atk_End();
}

TEST("TCG attacks: coin scaling, poison bonus and board-count damage")
{
    Atk_Begin();

    // Kakuna Lv20's printed Pokemon Power Poison Fluid poisons the attacker
    // when it damages Kakuna. This is card data, not a leftover vanilla
    // ability: TCG battle mons have ABILITY_NONE.
    {
        struct DamageContext ctx = {0};

        Atk_ResetBoard();
        Atk_SetupActive(B_SIDE_PLAYER, CARD_SQUIRTLE_LV14, 50);
        Atk_SetupActive(B_SIDE_OPPONENT, CARD_KAKUNA_LV20, 60);
        gBattleMons[B_BATTLER_0].ability = ABILITY_NONE;
        gBattleMons[B_BATTLER_1].ability = ABILITY_NONE;
        ctx.battlerAtk = B_BATTLER_0;
        ctx.battlerDef = B_BATTLER_1;
        ctx.move = MOVE_ROLLOUT;
        gBattlerAttacker = B_BATTLER_0;
        gBattlerTarget = B_BATTLER_1;
        ApplyModifiersAfterDmgRoll(&ctx, 20);
        EXPECT_EQ(GetTcgCardInfo(CARD_KAKUNA_LV20)->pokemonPowerId, 5);
        EXPECT(!(gBattleMons[B_BATTLER_1].status1 & STATUS1_POISON));
        EXPECT(gBattleMons[B_BATTLER_0].status1 & STATUS1_POISON);
        TcgMessage_Reset();
    }

    Atk_ResetBoard();
    Atk_SetupActive(B_SIDE_PLAYER, CARD_BEEDRILL, 80);
    Atk_SetupActive(B_SIDE_OPPONENT, CARD_SQUIRTLE_LV14, 50);
    EXPECT_EQ(Atk_Modify(CARD_BEEDRILL, 0, 30, TRUE), 60);
    Atk_ResetBoard();
    Atk_SetupActive(B_SIDE_PLAYER, CARD_BEEDRILL, 80);
    EXPECT_EQ(Atk_Modify(CARD_BEEDRILL, 0, 30, FALSE), 0);

    Atk_ResetBoard();
    Atk_SetupActive(B_SIDE_PLAYER, CARD_EXEGGUTOR, 80);
    Atk_SetupActive(B_SIDE_OPPONENT, CARD_SQUIRTLE_LV14, 50);
    Atk_SetEnergy(B_SIDE_PLAYER, ENERGY_GRASS, 3);
    EXPECT_EQ(Atk_Modify(CARD_EXEGGUTOR, 1, 20, TRUE), 60);

    Atk_ResetBoard();
    Atk_SetupActive(B_SIDE_PLAYER, CARD_SANDSLASH_LV35, 60);
    Atk_SetupActive(B_SIDE_OPPONENT, CARD_SQUIRTLE_LV14, 50);
    EXPECT_EQ(Atk_Modify(CARD_SANDSLASH_LV35, 1, 40, TRUE), 70);
    Atk_Post(CARD_SANDSLASH_LV35, 1);
    EXPECT_EQ(Atk_Hp(B_SIDE_PLAYER, 0), 30);

    Atk_ResetBoard();
    Atk_SetupActive(B_SIDE_PLAYER, CARD_MACHAMP_LV54,
                    GetTcgCardInfo(CARD_MACHAMP_LV54)->maxHp);
    Atk_SetupActive(B_SIDE_OPPONENT, CARD_SQUIRTLE_LV14, 50);
    TcgCard_SetHp(&gParties[B_TRAINER_PLAYER][0], gBattleMons[B_BATTLER_0].maxHP - 20);
    gBattleMons[B_BATTLER_0].hp = gBattleMons[B_BATTLER_0].maxHP - 20;
    EXPECT_EQ(Atk_Modify(CARD_MACHAMP_LV54, 0, 20, TRUE), 40);

    Atk_ResetBoard();
    Atk_SetupActive(B_SIDE_PLAYER, CARD_G_RS_MEWTWO, 90);
    Atk_SetupActive(B_SIDE_OPPONENT, CARD_SQUIRTLE_LV14, 50);
    Atk_SetSlot(B_SIDE_PLAYER, 1, CARD_DARK_ARBOK, 60);
    Atk_SetSlot(B_SIDE_PLAYER, 2, CARD_DARK_GOLBAT, 50);
    EXPECT_EQ(Atk_Modify(CARD_G_RS_MEWTWO, 0, 20, TRUE), 60);

    Atk_ResetBoard();
    Atk_SetupActive(B_SIDE_PLAYER, CARD_LUGIA, 90);
    Atk_SetupActive(B_SIDE_OPPONENT, CARD_SQUIRTLE_LV14, 50);
    EXPECT_EQ(Atk_Modify(CARD_LUGIA, 0, 20, TRUE), 60);

    Atk_ResetBoard();
    Atk_SetupActive(B_SIDE_PLAYER, CARD_ARBOK_LV30, 80);
    Atk_SetupActive(B_SIDE_OPPONENT, CARD_SQUIRTLE_LV14, 50);
    EXPECT_EQ(Atk_Modify(CARD_ARBOK_LV30, 1, 30, TRUE), 30);
    gBattleMons[B_BATTLER_1].status1 = STATUS1_POISON;
    EXPECT_EQ(Atk_Modify(CARD_ARBOK_LV30, 1, 30, TRUE), 40);

    Atk_ResetBoard();
    Atk_SetupActive(B_SIDE_PLAYER, CARD_GRIMER_LV10, 60);
    Atk_SetupActive(B_SIDE_OPPONENT, CARD_SQUIRTLE_LV14, 50);
    EXPECT_EQ(Atk_Modify(CARD_GRIMER_LV10, 1, 10, TRUE), 30);
    Atk_Post(CARD_GRIMER_LV10, 1);
    EXPECT(gBattleMons[B_BATTLER_1].status1 & STATUS1_PARALYSIS);

    Atk_ResetBoard();
    Atk_SetupActive(B_SIDE_PLAYER, CARD_TAUROS_LV35, 80);
    Atk_SetupActive(B_SIDE_OPPONENT, CARD_SQUIRTLE_LV14, 50);
    Atk_SetSlot(B_SIDE_OPPONENT, 1, CARD_BULBASAUR_LV12, 40);
    EXPECT_EQ(Atk_Modify(CARD_TAUROS_LV35, 0, 20, TRUE), 30);
    Atk_Post(CARD_TAUROS_LV35, 0);
    EXPECT_EQ(GetMonCardId(&gParties[B_TRAINER_OPPONENT_A][0]), CARD_SQUIRTLE_LV14);
    Atk_ResetBoard();
    Atk_SetupActive(B_SIDE_PLAYER, CARD_TAUROS_LV35, 80);
    Atk_SetupActive(B_SIDE_OPPONENT, CARD_SQUIRTLE_LV14, 50);
    Atk_SetSlot(B_SIDE_OPPONENT, 1, CARD_BULBASAUR_LV12, 40);
    EXPECT_EQ(Atk_Modify(CARD_TAUROS_LV35, 0, 20, FALSE), 20);
    Atk_Post(CARD_TAUROS_LV35, 0);
    EXPECT_EQ(GetMonCardId(&gParties[B_TRAINER_OPPONENT_A][0]), CARD_BULBASAUR_LV12);

    Atk_ResetBoard();
    Atk_SetupActive(B_SIDE_PLAYER, CARD_DARK_FLAREON, 80);
    Atk_SetupActive(B_SIDE_OPPONENT, CARD_SQUIRTLE_LV14, 50);
    Atk_SetEnergy(B_SIDE_PLAYER, ENERGY_FIRE, 2);
    EXPECT_EQ(Atk_Modify(CARD_DARK_FLAREON, 1, 30, TRUE), 50);
    Atk_Post(CARD_DARK_FLAREON, 1);
    EXPECT_EQ(TcgSlotEnergyCountOfType(B_SIDE_PLAYER, 0, ENERGY_FIRE), 1);
    Atk_ResetBoard();
    Atk_SetupActive(B_SIDE_PLAYER, CARD_DARK_FLAREON, 80);
    Atk_SetupActive(B_SIDE_OPPONENT, CARD_SQUIRTLE_LV14, 50);
    Atk_SetEnergy(B_SIDE_PLAYER, ENERGY_FIRE, 2);
    EXPECT_EQ(Atk_Modify(CARD_DARK_FLAREON, 1, 30, FALSE), 30);
    Atk_Post(CARD_DARK_FLAREON, 1);
    EXPECT_EQ(TcgSlotEnergyCountOfType(B_SIDE_PLAYER, 0, ENERGY_FIRE), 2);

    Atk_ResetBoard();
    Atk_SetupActive(B_SIDE_PLAYER, CARD_ARCANINE_LV34,
                    GetTcgCardInfo(CARD_ARCANINE_LV34)->maxHp);
    Atk_SetupActive(B_SIDE_OPPONENT, CARD_SQUIRTLE_LV14, 50);
    TcgCard_SetHp(&gParties[B_TRAINER_PLAYER][0], gBattleMons[B_BATTLER_0].maxHP - 20);
    gBattleMons[B_BATTLER_0].hp = gBattleMons[B_BATTLER_0].maxHP - 20;
    Atk_SetEnergy(B_SIDE_PLAYER, ENERGY_FIRE, 2);
    EXPECT_EQ(Atk_Modify(CARD_ARCANINE_LV34, 1, 40, TRUE), 60);
    Atk_Post(CARD_ARCANINE_LV34, 1);
    EXPECT_EQ(gTcgBattleState.slotEnergyCount[B_SIDE_PLAYER][0], 0);

    Atk_ResetBoard();
    Atk_SetupActive(B_SIDE_PLAYER, CARD_MAGIKARP_LV10, 30);
    Atk_SetupActive(B_SIDE_OPPONENT, CARD_SQUIRTLE_LV14, 50);
    EXPECT_EQ(Atk_Modify(CARD_MAGIKARP_LV10, 1, 50, TRUE), 50);
    Atk_ResetBoard();
    Atk_SetupActive(B_SIDE_PLAYER, CARD_MAGIKARP_LV10, 30);
    Atk_SetupActive(B_SIDE_OPPONENT, CARD_SQUIRTLE_LV14, 50);
    EXPECT_EQ(Atk_Modify(CARD_MAGIKARP_LV10, 1, 50, FALSE), 0);

    Atk_ResetBoard();
    Atk_SetupActive(B_SIDE_PLAYER, CARD_KANGASKHAN_LV36, 100);
    Atk_SetupActive(B_SIDE_OPPONENT, CARD_SQUIRTLE_LV14, 50);
    EXPECT_EQ(Atk_Modify(CARD_KANGASKHAN_LV36, 1, 80, TRUE), 80);
    Atk_ResetBoard();
    Atk_SetupActive(B_SIDE_PLAYER, CARD_KANGASKHAN_LV36, 100);
    Atk_SetupActive(B_SIDE_OPPONENT, CARD_SQUIRTLE_LV14, 50);
    EXPECT_EQ(Atk_Modify(CARD_KANGASKHAN_LV36, 1, 80, FALSE), 0);

    Atk_ResetBoard();
    Atk_SetupActive(B_SIDE_PLAYER, CARD_HAUNTER_LV26, 60);
    Atk_SetupActive(B_SIDE_OPPONENT, CARD_SQUIRTLE_LV14, 50);
    gTcgBattleState.opponentHand[0] = CARD_BILL;
    gTcgBattleState.opponentHand[1] = CARD_POTION;
    gTcgBattleState.opponentHandCount = 2;
    EXPECT_EQ(Atk_Modify(CARD_HAUNTER_LV26, 0, 10, TRUE), 20);

    Atk_ResetBoard();
    Atk_SetupActive(B_SIDE_PLAYER, CARD_DARK_WEEZING, 80);
    Atk_SetupActive(B_SIDE_OPPONENT, CARD_SQUIRTLE_LV14, 50);
    Atk_SetSlot(B_SIDE_PLAYER, 1, CARD_KOFFING_LV13, 40);
    Atk_SetSlot(B_SIDE_OPPONENT, 1, CARD_KOFFING_LV13, 40);
    EXPECT_EQ(Atk_Modify(CARD_DARK_WEEZING, 0, 20, TRUE), 60);
    Atk_Post(CARD_DARK_WEEZING, 0);
    EXPECT_EQ(Atk_Hp(B_SIDE_PLAYER, 0), 60);
    EXPECT_EQ(Atk_Hp(B_SIDE_OPPONENT, 0), 50);
    EXPECT_EQ(Atk_Hp(B_SIDE_PLAYER, 1), 20);
    EXPECT_EQ(Atk_Hp(B_SIDE_OPPONENT, 1), 20);

    Atk_End();
}

TEST("TCG attacks: dual-status, shields and self-damage riders")
{
    Atk_Begin();

    // Venomoth Rainbow Powder: heads Paralyzed, tails Poisoned.
    Atk_ResetBoard();
    Atk_SetupActive(B_SIDE_PLAYER, CARD_VENOMOTH_LV22, 70);
    Atk_SetupActive(B_SIDE_OPPONENT, CARD_SQUIRTLE_LV14, 50);
    TcgTest_SetCoinOverride(1);
    Atk_Post(CARD_VENOMOTH_LV22, 1);
    EXPECT(gBattleMons[B_BATTLER_1].status1 & STATUS1_PARALYSIS);
    Atk_ResetBoard();
    Atk_SetupActive(B_SIDE_PLAYER, CARD_VENOMOTH_LV22, 70);
    Atk_SetupActive(B_SIDE_OPPONENT, CARD_SQUIRTLE_LV14, 50);
    TcgTest_SetCoinOverride(0);
    Atk_Post(CARD_VENOMOTH_LV22, 1);
    EXPECT(gBattleMons[B_BATTLER_1].status1 & STATUS1_POISON);

    // Venomoth Venom Powder: heads Confused and Poisoned.
    Atk_ResetBoard();
    Atk_SetupActive(B_SIDE_PLAYER, CARD_VENOMOTH_LV28, 70);
    Atk_SetupActive(B_SIDE_OPPONENT, CARD_SQUIRTLE_LV14, 50);
    TcgTest_SetCoinOverride(1);
    Atk_Post(CARD_VENOMOTH_LV28, 0);
    EXPECT(gBattleMons[B_BATTLER_1].status1 & STATUS1_POISON);
    EXPECT(gBattleMons[B_BATTLER_1].volatiles.confusionTimer > 0);

    // Koffing Foul Gas and Dark Weezing Stun Gas dual outcomes.
    Atk_ResetBoard();
    Atk_SetupActive(B_SIDE_PLAYER, CARD_KOFFING_LV13, 50);
    Atk_SetupActive(B_SIDE_OPPONENT, CARD_SQUIRTLE_LV14, 50);
    TcgTest_SetCoinOverride(0);
    Atk_Post(CARD_KOFFING_LV13, 0);
    EXPECT(gBattleMons[B_BATTLER_1].volatiles.confusionTimer > 0);
    Atk_ResetBoard();
    Atk_SetupActive(B_SIDE_PLAYER, CARD_DARK_WEEZING, 80);
    Atk_SetupActive(B_SIDE_OPPONENT, CARD_SQUIRTLE_LV14, 50);
    TcgTest_SetCoinOverride(0);
    Atk_Post(CARD_DARK_WEEZING, 1);
    EXPECT(gBattleMons[B_BATTLER_1].status1 & STATUS1_PARALYSIS);

    // Poliwhirl Twiddle, Haunter Bad Dreams and Gengar Psy Horror.
    Atk_ResetBoard();
    Atk_SetupActive(B_SIDE_PLAYER, CARD_POLIWHIRL_LV30, 60);
    Atk_SetupActive(B_SIDE_OPPONENT, CARD_SQUIRTLE_LV14, 50);
    TcgTest_SetCoinOverride(1);
    Atk_Post(CARD_POLIWHIRL_LV30, 0);
    EXPECT(gBattleMons[B_BATTLER_1].volatiles.confusionTimer > 0);
    Atk_ResetBoard();
    Atk_SetupActive(B_SIDE_PLAYER, CARD_HAUNTER_LV26, 60);
    Atk_SetupActive(B_SIDE_OPPONENT, CARD_SQUIRTLE_LV14, 50);
    TcgTest_SetCoinOverride(0);
    Atk_Post(CARD_HAUNTER_LV26, 1);
    EXPECT(gBattleMons[B_BATTLER_1].volatiles.confusionTimer > 0);
    Atk_ResetBoard();
    Atk_SetupActive(B_SIDE_PLAYER, CARD_GENGAR_LV40, 80);
    Atk_SetupActive(B_SIDE_OPPONENT, CARD_SQUIRTLE_LV14, 50);
    TcgTest_SetCoinOverride(1);
    Atk_Post(CARD_GENGAR_LV40, 0);
    EXPECT(gBattleMons[B_BATTLER_1].status1 & STATUS1_SLEEP);

    // Dark Blastoise Rocket Tackle: 10 self damage and heads shield.
    Atk_ResetBoard();
    Atk_SetupActive(B_SIDE_PLAYER, CARD_DARK_BLASTOISE, 100);
    Atk_SetupActive(B_SIDE_OPPONENT, CARD_SQUIRTLE_LV14, 50);
    TcgTest_SetCoinOverride(1);
    Atk_Post(CARD_DARK_BLASTOISE, 1);
    EXPECT_EQ(Atk_Hp(B_SIDE_PLAYER, 0), 90);
    EXPECT_EQ(gTcgBattleState.attackShield[B_BATTLER_0], 1);

    // Sandslash Sand Veil sets a damage shield on heads only.
    Atk_ResetBoard();
    Atk_SetupActive(B_SIDE_PLAYER, CARD_SANDSLASH_LV35, 60);
    Atk_SetupActive(B_SIDE_OPPONENT, CARD_SQUIRTLE_LV14, 50);
    TcgTest_SetCoinOverride(0);
    Atk_Post(CARD_SANDSLASH_LV35, 0);
    EXPECT_EQ(gTcgBattleState.attackShield[B_BATTLER_0], 0);
    Atk_ResetBoard();
    Atk_SetupActive(B_SIDE_PLAYER, CARD_SANDSLASH_LV35, 60);
    Atk_SetupActive(B_SIDE_OPPONENT, CARD_SQUIRTLE_LV14, 50);
    TcgTest_SetCoinOverride(1);
    Atk_Post(CARD_SANDSLASH_LV35, 0);
    EXPECT_EQ(gTcgBattleState.attackShield[B_BATTLER_0], 1);

    // Chansey Double-edge always deals 80 to itself.
    Atk_ResetBoard();
    Atk_SetupActive(B_SIDE_PLAYER, CARD_CHANSEY_LV55, 120);
    Atk_SetupActive(B_SIDE_OPPONENT, CARD_SQUIRTLE_LV14, 50);
    Atk_Post(CARD_CHANSEY_LV55, 1);
    EXPECT_EQ(Atk_Hp(B_SIDE_PLAYER, 0), 40);

    // Mewtwo Barrier discards Psychic Energy and sets the full shield.
    Atk_ResetBoard();
    Atk_SetupActive(B_SIDE_PLAYER, CARD_MEWTWO_LV53, 80);
    Atk_SetupActive(B_SIDE_OPPONENT, CARD_SQUIRTLE_LV14, 50);
    Atk_SetEnergy(B_SIDE_PLAYER, ENERGY_PSYCHIC, 2);
    Atk_Post(CARD_MEWTWO_LV53, 1);
    EXPECT_EQ(TcgSlotEnergyCountOfType(B_SIDE_PLAYER, 0, ENERGY_PSYCHIC), 1);
    EXPECT_EQ(gTcgBattleState.attackShield[B_BATTLER_0], 2);

    Atk_End();
}

TEST("TCG attacks: Omastar, Rhydon, Poltergeist and Mountain Breaker")
{
    Atk_Begin();

    // Omastar Tentacle Grip: draw 2 per heads for each attached Water.
    Atk_ResetBoard();
    Atk_SetupActive(B_SIDE_PLAYER, CARD_OMASTAR_LV36, 80);
    Atk_SetupActive(B_SIDE_OPPONENT, CARD_SQUIRTLE_LV14, 50);
    Atk_SetEnergy(B_SIDE_PLAYER, ENERGY_WATER, 2);
    for (u8 i = 0; i < 6; i++)
        gTcgBattleState.playerDeckRemaining[i] = CARD_BULBASAUR_LV12;
    gTcgBattleState.playerDeckRemainingCount = 6;
    TcgTest_SetCoinOverride(1);
    Atk_Post(CARD_OMASTAR_LV36, 0);
    EXPECT_EQ(TcgHand_GetCount(), 4);
    EXPECT_EQ(gTcgBattleState.playerDeckRemainingCount, 2);

    // Rhydon Ram: 20 self damage and forced opponent switch even if KOed.
    Atk_ResetBoard();
    Atk_SetupActive(B_SIDE_PLAYER, CARD_RHYDON_LV48, 100);
    Atk_SetupActive(B_SIDE_OPPONENT, CARD_SQUIRTLE_LV14, 50);
    Atk_SetSlot(B_SIDE_OPPONENT, 1, CARD_BULBASAUR_LV12, 40);
    TcgCard_SetHp(&gParties[B_TRAINER_PLAYER][0], 10);
    gBattleMons[B_BATTLER_0].hp = 10;
    Atk_Post(CARD_RHYDON_LV48, 1);
    EXPECT_EQ(Atk_Hp(B_SIDE_PLAYER, 0), 0);
    EXPECT_EQ(GetMonCardId(&gParties[B_TRAINER_OPPONENT_A][0]), CARD_BULBASAUR_LV12);

    // Rhydon Mountain Breaker: discard top 5, keep Fighting Energy in hand.
    Atk_ResetBoard();
    Atk_SetupActive(B_SIDE_PLAYER, CARD_RHYDON_LV37, 80);
    Atk_SetupActive(B_SIDE_OPPONENT, CARD_SQUIRTLE_LV14, 50);
    gTcgBattleState.playerDeckRemaining[0] = CARD_BULBASAUR_LV12;
    gTcgBattleState.playerDeckRemaining[1] = CARD_BILL;
    gTcgBattleState.playerDeckRemaining[2] = CARD_BULBASAUR_LV12;
    gTcgBattleState.playerDeckRemaining[3] = CARD_SQUIRTLE_LV14;
    gTcgBattleState.playerDeckRemaining[4] = CARD_BULBASAUR_LV12;
    gTcgBattleState.playerDeckRemaining[5] = CARD_BULBASAUR_LV12;
    gTcgBattleState.playerDeckRemainingCount = 6;
    Atk_Post(CARD_RHYDON_LV37, 0);
    EXPECT_EQ(gTcgBattleState.playerDeckRemainingCount, 1);
    EXPECT_EQ(gTcgBattleState.playerDiscardCount, 5);
    EXPECT_EQ(TcgHand_GetCount(), 0);

    Atk_End();
}

TEST("TCG attacks: H4.5 rule-driven guards, boosts, switches and search")
{
    Atk_Begin();

    // Stiffen (Metapod): coin heads blocks all attack damage next turn.
    Atk_ResetBoard();
    Atk_SetupActive(B_SIDE_PLAYER, CARD_METAPOD_LV21, 60);
    Atk_SetupActive(B_SIDE_OPPONENT, CARD_SQUIRTLE_LV14, 50);
    TcgTest_SetCoinOverride(1);
    Atk_Post(CARD_METAPOD_LV21, 0);
    EXPECT_EQ(gTcgBattleState.attackShield[B_BATTLER_0], 1);
    Atk_ResetBoard();
    Atk_SetupActive(B_SIDE_PLAYER, CARD_METAPOD_LV21, 60);
    Atk_SetupActive(B_SIDE_OPPONENT, CARD_SQUIRTLE_LV14, 50);
    TcgTest_SetCoinOverride(0);
    Atk_Post(CARD_METAPOD_LV21, 0);
    EXPECT_EQ(gTcgBattleState.attackShield[B_BATTLER_0], 0);

    // Swords Dance: next attack deals +30.
    Atk_ResetBoard();
    Atk_SetupActive(B_SIDE_PLAYER, CARD_SCYTHER_LV25, 70);
    Atk_SetupActive(B_SIDE_OPPONENT, CARD_SQUIRTLE_LV14, 50);
    Atk_Post(CARD_SCYTHER_LV25, 0);
    EXPECT_EQ(gTcgBattleState.nextAttackBoost[B_BATTLER_0], 30);

    // Tail Wag blocks the foe Active from attacking next turn.
    Atk_ResetBoard();
    Atk_SetupActive(B_SIDE_PLAYER, CARD_NIDORAN_F_LV12, 50);
    Atk_SetupActive(B_SIDE_OPPONENT, CARD_SQUIRTLE_LV14, 50);
    TcgTest_SetCoinOverride(1);
    Atk_Post(CARD_NIDORAN_F_LV12, 0);
    EXPECT_EQ(gTcgBattleState.attackLockedSide[B_SIDE_OPPONENT], 1);
    EXPECT(!TcgMove_CanUse(B_SIDE_OPPONENT, GetTcgCardInfo(CARD_SQUIRTLE_LV14), 0));

    // Exeggutor Teleport switches itself with the Bench.
    Atk_ResetBoard();
    Atk_SetupActive(B_SIDE_PLAYER, CARD_EXEGGUTOR, 80);
    Atk_SetupActive(B_SIDE_OPPONENT, CARD_SQUIRTLE_LV14, 50);
    Atk_SetSlot(B_SIDE_PLAYER, 1, CARD_BULBASAUR_LV12, 50);
    Atk_Post(CARD_EXEGGUTOR, 0);
    EXPECT_EQ(GetMonCardId(&gParties[B_TRAINER_PLAYER][0]), CARD_BULBASAUR_LV12);

    // Victreebel Lure forces the rival Bench into the Active spot.
    Atk_ResetBoard();
    Atk_SetupActive(B_SIDE_PLAYER, CARD_VICTREEBEL, 80);
    Atk_SetupActive(B_SIDE_OPPONENT, CARD_SQUIRTLE_LV14, 50);
    Atk_SetSlot(B_SIDE_OPPONENT, 1, CARD_BULBASAUR_LV12, 50);
    Atk_Post(CARD_VICTREEBEL, 0);
    EXPECT_EQ(GetMonCardId(&gParties[B_TRAINER_OPPONENT_A][0]), CARD_BULBASAUR_LV12);

    // Dark Machamp Fling returns the foe Active to hand and promotes Bench.
    Atk_ResetBoard();
    Atk_SetupActive(B_SIDE_PLAYER, CARD_DARK_MACHAMP, 70);
    Atk_SetupActive(B_SIDE_OPPONENT, CARD_SQUIRTLE_LV14, 50);
    Atk_SetSlot(B_SIDE_OPPONENT, 1, CARD_BULBASAUR_LV12, 50);
    Atk_Post(CARD_DARK_MACHAMP, 1);
    EXPECT_EQ(GetMonCardId(&gParties[B_TRAINER_OPPONENT_A][0]), CARD_BULBASAUR_LV12);
    EXPECT_EQ(gTcgBattleState.opponentHandCount, 1);
    EXPECT_EQ(gTcgBattleState.opponentHand[0], CARD_SQUIRTLE_LV14);

    // Bellsprout Call for Family searches a Basic of its own species to Bench.
    Atk_ResetBoard();
    Atk_SetupActive(B_SIDE_PLAYER, CARD_BELLSPROUT_LV11, 50);
    Atk_SetupActive(B_SIDE_OPPONENT, CARD_SQUIRTLE_LV14, 50);
    gTcgBattleState.playerDeckRemaining[0] = CARD_BULBASAUR_LV12;
    gTcgBattleState.playerDeckRemaining[1] = CARD_BELLSPROUT_LV11;
    gTcgBattleState.playerDeckRemainingCount = 2;
    Atk_Post(CARD_BELLSPROUT_LV11, 1);
    EXPECT_EQ(GetMonCardId(&gParties[B_TRAINER_PLAYER][1]), CARD_BELLSPROUT_LV11);
    EXPECT_EQ(gTcgBattleState.playerDeckRemainingCount, 1);

    // Headache blocks foe Trainer cards next turn.
    Atk_ResetBoard();
    Atk_SetupActive(B_SIDE_PLAYER, CARD_PSYDUCK_LV15, 50);
    Atk_SetupActive(B_SIDE_OPPONENT, CARD_SQUIRTLE_LV14, 50);
    Atk_Post(CARD_PSYDUCK_LV15, 0);
    EXPECT_EQ(gTcgBattleState.trainerLockedSide[B_SIDE_OPPONENT], 1);
    EXPECT(!TcgTrainerRules_CanUse(CARD_BILL, B_SIDE_OPPONENT));

    // Super Fang deals half the defender's remaining HP rounded up to 10.
    Atk_ResetBoard();
    Atk_SetupActive(B_SIDE_PLAYER, CARD_RATICATE, 70);
    Atk_SetupActive(B_SIDE_OPPONENT, CARD_SQUIRTLE_LV14, 40);
    EXPECT_EQ(Atk_Modify(CARD_RATICATE, 1, 0, FALSE), 20);
    TcgCard_SetHp(&gParties[B_TRAINER_OPPONENT_A][0], 30);
    gBattleMons[B_BATTLER_1].hp = 30;
    EXPECT_EQ(Atk_Modify(CARD_RATICATE, 1, 0, FALSE), 20);

    // Squirtle Withdraw blocks all attack effects on heads.
    Atk_ResetBoard();
    Atk_SetupActive(B_SIDE_PLAYER, CARD_SQUIRTLE_LV8, 50);
    Atk_SetupActive(B_SIDE_OPPONENT, CARD_SQUIRTLE_LV14, 50);
    TcgTest_SetCoinOverride(1);
    Atk_Post(CARD_SQUIRTLE_LV8, 1);
    EXPECT_EQ(gTcgBattleState.attackShield[B_BATTLER_0], 2);

    // Kingler Salt Water attaches 2 Water Energy on heads.
    Atk_ResetBoard();
    Atk_SetupActive(B_SIDE_PLAYER, CARD_KINGLER_LV33, 70);
    Atk_SetupActive(B_SIDE_OPPONENT, CARD_SQUIRTLE_LV14, 50);
    TcgTest_SetCoinOverride(1);
    Atk_Post(CARD_KINGLER_LV33, 0);
    EXPECT_EQ(gTcgBattleState.slotEnergyByType[B_SIDE_PLAYER][0][ENERGY_WATER], 2);

    // Slowpoke Afternoon Nap attaches Psychic Energy and heals 10 HP.
    Atk_ResetBoard();
    Atk_SetupActive(B_SIDE_PLAYER, CARD_SLOWPOKE_LV16, 50);
    Atk_SetupActive(B_SIDE_OPPONENT, CARD_SQUIRTLE_LV14, 50);
    TcgCard_SetHp(&gParties[B_TRAINER_PLAYER][0], 30);
    gBattleMons[B_BATTLER_0].hp = 30;
    Atk_Post(CARD_SLOWPOKE_LV16, 0);
    EXPECT_EQ(gTcgBattleState.slotEnergyByType[B_SIDE_PLAYER][0][ENERGY_PSYCHIC], 1);
    EXPECT_EQ(Atk_Hp(B_SIDE_PLAYER, 0), 40);

    Atk_End();
}

TEST("TCG attacks: rival Ivysaur moves and Fury Strikes resolve without stuck state")
{
    Atk_Begin();

    // Ivysaur Poisonpowder: post-animation poison + flushed feedback.
    Atk_ResetBoard();
    Atk_SetupActive(B_SIDE_OPPONENT, CARD_IVYSAUR_LV20, 60);
    Atk_SetupActive(B_SIDE_PLAYER, CARD_SQUIRTLE_LV14, 40);
    gBattleStruct->chosenMovePositions[B_BATTLER_1] = 1;
    TcgMove_ApplyPostAnimationEffect(B_BATTLER_1, B_BATTLER_0, MOVE_POISON_POWDER);
    EXPECT(gBattleMons[B_BATTLER_0].status1 & STATUS1_POISON);
    EXPECT_EQ(TcgEffect_GetPendingCount(), 0);
    EXPECT_EQ(TcgMessage_GetDroppedCount(), 0);
    TcgMessage_Reset();

    // Dark Ivysaur Fury Strikes: 3 random foes take 10 each; active damage
    // stays synchronized with gBattleMons and all feedback is flushed.
    Atk_ResetBoard();
    Atk_SetupActive(B_SIDE_OPPONENT, CARD_DARK_IVYSAUR, 50);
    Atk_SetupActive(B_SIDE_PLAYER, CARD_SQUIRTLE_LV14, 40);
    Atk_SetSlot(B_SIDE_PLAYER, 1, CARD_BULBASAUR_LV12, 40);
    Atk_SetSlot(B_SIDE_PLAYER, 2, CARD_SQUIRTLE_LV14, 40);
    Atk_SetSlot(B_SIDE_PLAYER, 3, CARD_BULBASAUR_LV12, 40);
    gBattleStruct->chosenMovePositions[B_BATTLER_1] = 1;
    TcgMove_ApplyPostAnimationEffect(B_BATTLER_1, B_BATTLER_0, MOVE_GIGA_DRAIN);
    {
        u16 total = Atk_Hp(B_SIDE_PLAYER, 0) + Atk_Hp(B_SIDE_PLAYER, 1)
                  + Atk_Hp(B_SIDE_PLAYER, 2) + Atk_Hp(B_SIDE_PLAYER, 3);
        EXPECT_EQ(total, 40 + 40 + 40 + 40 - 30);
        EXPECT_EQ(gBattleMons[B_BATTLER_0].hp, Atk_Hp(B_SIDE_PLAYER, 0));
        EXPECT(Atk_Hp(B_SIDE_PLAYER, 0) == 30 || Atk_Hp(B_SIDE_PLAYER, 0) == 40);
        EXPECT_EQ(TcgEffect_GetPendingCount(), 0);
        EXPECT_EQ(TcgMessage_GetDroppedCount(), 0);
        TcgMessage_Reset();
    }

    // Rival AI affordability chooses the right card-slot for both Ivysaur
    // cards, including the Power-offset Dark Ivysaur slot.
    Atk_ResetBoard();
    Atk_SetupActive(B_SIDE_OPPONENT, CARD_IVYSAUR_LV26, 70);
    Atk_SetupActive(B_SIDE_PLAYER, CARD_SQUIRTLE_LV14, 40);
    Atk_SetEnergy(B_SIDE_OPPONENT, ENERGY_GRASS, 2);
    EXPECT_EQ(GetTcgBestAffordableMove(B_SIDE_OPPONENT, 0, NULL), 0);
    Atk_SetEnergy(B_SIDE_OPPONENT, ENERGY_GRASS, 3);
    EXPECT_EQ(GetTcgBestAffordableMove(B_SIDE_OPPONENT, 0, NULL), 1);

    Atk_ResetBoard();
    Atk_SetupActive(B_SIDE_OPPONENT, CARD_DARK_IVYSAUR, 50);
    Atk_SetupActive(B_SIDE_PLAYER, CARD_SQUIRTLE_LV14, 40);
    Atk_SetEnergy(B_SIDE_OPPONENT, ENERGY_GRASS, 2);
    EXPECT_EQ(GetTcgBestAffordableMove(B_SIDE_OPPONENT, 0, NULL), 1);

    Atk_End();
}
