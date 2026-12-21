#include "global.h"
#include "test/test.h"
#include "battle.h"
#include "tcg.h"
#include "battle_interface.h"
#include "tcg_message.h"
#include "tcg_visual.h"

TEST("TCG message owners are distinct")
{
    EXPECT_NE(TCG_MSG_OWNER_EFFECT, TCG_MSG_OWNER_PROMPT);
    EXPECT_NE(TCG_MSG_OWNER_TURN, TCG_MSG_OWNER_SYSTEM);
}

TEST("TCG bench predicate is visible for every combat phase")
{
    enum TcgBattlePhase saved = gTcgBattleState.phase;

    gTcgBattleState.phase = TCG_PHASE_CHOOSE_ACTIVE;
    EXPECT(TcgBench_IsVisible(B_SIDE_PLAYER));
    gTcgBattleState.phase = TCG_PHASE_BATTLE;
    EXPECT(TcgBench_IsVisible(B_SIDE_PLAYER));
    gTcgBattleState.phase = saved;
}
