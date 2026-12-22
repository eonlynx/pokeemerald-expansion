#include "global.h"
#include "tcg.h"
#include "tcg_turn.h"
#include "tcg_message.h"
#include "battle.h"
#include "string_util.h"
#include "constants/battle.h"
#include "constants/characters.h"

static EWRAM_DATA bool8 sTcgTurnBusy;

void TcgTurn_Reset(void)
{
    sTcgTurnBusy = FALSE;
    gTcgBattleState.busyOwner = TCG_BUSY_NONE;
    // InitTcgBattleState() runs this at battle setup, before the intro Active
    // is placed. The intro placement stamps turnMonPlaced, so a counter left
    // over from the previous duel would make the Active look as if it had
    // been placed on a future turn of this duel.
    gBattleTurnCounter = 0;
}

static bool8 TcgIsFirstEvolutionTurn(void)
{
    // Neither player may evolve on their first turn. When the player goes
    // first, engine rounds 0 and 1 are the two players' first turns. When the
    // rival goes first, its opening turn runs during the intro at 0, the
    // player's first turn also starts at 0 after the intro reset, and engine
    // round 1 is already the rival's second turn.
    if (gBattleTurnCounter == 0)
        return TRUE;
    return gBattleTurnCounter == 1
        && gTcgBattleState.firstTurnFirstPlayer;
}

u8 TcgEvolveTurnFailureReason(u8 side, u8 slot)
{
    u8 index;

    if (side >= NUM_BATTLE_SIDES || slot >= PARTY_SIZE)
        return TCG_EVOLVE_NO_TARGET;
    if (TcgIsFirstEvolutionTurn())
        return TCG_EVOLVE_FIRST_TURN;

    index = side * PARTY_SIZE + slot;
    if (gTcgBattleState.turnMonPlaced[index] == (u8)gBattleTurnCounter)
        return TCG_EVOLVE_SAME_TURN;
    if (gTcgBattleState.turnMonEvolved[index] == (u8)gBattleTurnCounter)
        return TCG_EVOLVE_ALREADY_EVOLVED;

    return TCG_EVOLVE_OK;
}

bool32 TcgTurn_StartSide(enum BattleSide side)
{
    return TcgTurn_Begin(side);
}

void TcgTurn_EndSide(void)
{
    TcgTurn_End();
}

void TcgTurn_AssertOwnership(enum BattleSide side)
{
#if defined(TCG_DEBUG_ASSERTS)
    if (gTcgBattleState.turnStarted)
        assertf(gTcgBattleState.currentTurnSide == side,
                "TCG turn owner mismatch: expected %d, got %d", side, gTcgBattleState.currentTurnSide);
#endif
}

void TcgTurn_SetBusyOwner(u8 owner, bool32 busy)
{
    sTcgTurnBusy = busy;
    gTcgBattleState.busyOwner = busy ? owner : TCG_BUSY_NONE;
}

void TcgTurn_Supervise(void)
{
    // A busy owner must be released by its owner. Kept as the single hook for
    // the symmetric player/AI supervisor; the opponent monitor and message
    // watchdog already provide the bounded recovery.
    if (!sTcgTurnBusy)
        gTcgBattleState.busyOwner = TCG_BUSY_NONE;
}

bool32 TcgTurn_Begin(enum BattleSide side)
{
    if (side >= NUM_BATTLE_SIDES)
        return FALSE;
    if (gTcgBattleState.turnStarted)
        return FALSE;

    gTcgBattleState.currentTurnSide = side;
    TcgClampHandState();
    TcgSanitizeBattleSpecies();
    for (u8 battler = 0; battler < MAX_BATTLERS_COUNT; battler++)
    {
        // H3.73: a rival-first opening starts before the player has an Active.
        // Keep status sync/icon refresh off battlers whose party slot is still
        // empty; GetBattlerMon() would resolve the empty sentinel mon and the
        // healthbox path would read its absent species.
        if (GetMonData(GetBattlerMon(battler), MON_DATA_SPECIES) != SPECIES_NONE)
            TcgStatus_SyncFromParty(battler);
    }
    BeginTcgTurn(side);
    // The lower healthbox + bench icons are one atomic group. Reconstruct the
    // group at every turn boundary so a prior move/Power/Trainer animation
    // cannot leave the bench hidden for the rest of the duel.
    UpdateTcgBenchHealthboxes();
    return TRUE;
}

void TcgTurn_End(void)
{
    gTcgBattleState.currentTurnSide ^= 1;
    gTcgBattleState.turnStarted = FALSE;
    gTcgBattleState.energyAttachedSide = 0xFF;
    gTcgBattleState.energyAvailable[B_SIDE_PLAYER] = FALSE;
    gTcgBattleState.energyAvailable[B_SIDE_OPPONENT] = FALSE;
    sTcgTurnBusy = FALSE;
    gTcgBattleState.busyOwner = TCG_BUSY_NONE;
    // No AI task may survive the side boundary. A late opponent attachment
    // during the player's turn is the H3.61 symptom.
    TcgOpponent_CancelPendingTasks();
    TcgOpponent_EngineActionConsumed();
}

bool32 TcgTurn_IsActiveSide(enum BattleSide side)
{
    return side < NUM_BATTLE_SIDES && gTcgBattleState.currentTurnSide == side;
}

bool32 TcgTurn_IsBusy(void)
{
    return sTcgTurnBusy;
}

void TcgTurn_SetBusy(bool32 busy)
{
    sTcgTurnBusy = busy;
    gTcgBattleState.busyOwner = busy
        ? (gTcgBattleState.currentTurnSide == B_SIDE_PLAYER ? TCG_BUSY_PLAYER : TCG_BUSY_OPPONENT)
        : TCG_BUSY_NONE;
}

void TcgTurn_ShowBanner(enum BattleSide side)
{
    u8 line[48];
    u8 *ptr;

    TcgMessage_GetSideName(side, line);
    ptr = line + StringLength(line);
    ptr = StringCopy(ptr, TCG_TEXT_TURN_PLAYER_SUFFIX);
    *ptr = EOS;

    TcgUi_ShowMessageEx(B_WIN_MSG, line, 70);
}
