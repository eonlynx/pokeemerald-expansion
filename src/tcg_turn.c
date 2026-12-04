#include "global.h"
#include "tcg.h"
#include "tcg_turn.h"
#include "tcg_message.h"
#include "tcg_battle_text.h"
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
    BeginTcgTurn(side);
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

bool32 TcgTurn_CanSideAct(enum BattleSide side)
{
    return TcgTurn_IsActiveSide(side) && !sTcgTurnBusy;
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
    u8 line[32];
    u8 *ptr;

    if (side == B_SIDE_PLAYER)
    {
        ptr = StringCopy(line, gSaveBlock2Ptr->playerName);
        ptr = StringCopy(ptr, TCG_TEXT_TURN_PLAYER_SUFFIX);
    }
    else
    {
        StringCopy(line, TCG_TEXT_TURN_OPPONENT);
    }

    TcgUi_ShowMessageEx(B_WIN_MSG, line, 70);
}
