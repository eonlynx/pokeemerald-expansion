#include "global.h"
#include "tcg.h"
#include "tcg_turn.h"
#include "tcg_message.h"
#include "tcg_visual.h"
#include "tcg_message.h"
#include "string_util.h"
#include "constants/battle.h"
#include "constants/characters.h"

static EWRAM_DATA bool8 sTcgTurnBusy;

void TcgTurn_Reset(void)
{
    sTcgTurnBusy = FALSE;
}

bool32 TcgTurn_Begin(enum BattleSide side)
{
    if (side >= NUM_BATTLE_SIDES)
        return FALSE;
    if (gTcgBattleState.turnStarted)
        return FALSE;

    gTcgBattleState.currentTurnSide = side;
    for (u8 battler = 0; battler < MAX_BATTLERS_COUNT; battler++)
        TcgStatus_SyncFromParty(battler);
    BeginTcgTurn(side);

    // Universal turn-start guard: a Trainer/Power/move animation from the
    // previous turn must not leave a particle or a trainer-throw callback in the
    // battler slot. Restore both Active sprites before any new UI is built.
    TcgBattlerVisual_EnsureValid(B_SIDE_PLAYER);
    TcgBattlerVisual_EnsureValid(B_SIDE_OPPONENT);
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
