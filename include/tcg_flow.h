#ifndef GUARD_TCG_FLOW_H
#define GUARD_TCG_FLOW_H

#include "global.h"
#include "battle.h"

// Phase 2 (H4.2): bounded flow supervision.
//
// The progress-aware guard below is the pure deadline engine shared by the
// player-controller monitor. A flow arms it with a stage and a frame budget;
// every frame the monitor feeds it a small state signature plus whether a
// message/animation owner is still live. Only frames with no signature change
// and no live owner count toward the budget, so long valid animations do not
// trip it while a lost callback or a stuck fade still recovers deterministically.

#define TCG_FLOW_PLAYER_HANG_FRAMES        120
#define TCG_FLOW_PLAYER_RECOVER_FRAMES     600
#define TCG_FLOW_PLAYER_UI_RETURN_FRAMES   900
#define TCG_FLOW_DIGGER_MAX_FLIPS          6

enum TcgFlowWaitKind
{
    TCG_FLOW_WAIT_NONE = 0,
    TCG_FLOW_WAIT_INTRO_HAND,
    TCG_FLOW_WAIT_DECK,
    TCG_FLOW_WAIT_HAND,
    TCG_FLOW_WAIT_SUMMARY,
    TCG_FLOW_WAIT_RETREAT,
    TCG_FLOW_WAIT_POWER,
    TCG_FLOW_WAIT_TRAINER,
    TCG_FLOW_WAIT_ATTACH,
    TCG_FLOW_WAIT_TURN_START,
    TCG_FLOW_WAIT_ACTION_MENU,
    TCG_FLOW_WAIT_COUNT
};

#define TCG_FLOW_STAGE_FADE              0
#define TCG_FLOW_STAGE_MESSAGE           1
#define TCG_FLOW_STAGE_UI_OPEN           2
#define TCG_FLOW_STAGE_RUNNING           3
#define TCG_FLOW_STAGE_RESOLVING         4
#define TCG_FLOW_STAGE_RETURNING         5

struct TcgFlowGuard
{
    u32 signature;
    u16 noProgressFrames;
    u16 budgetFrames;
    u8 kind;
    u8 battler;
    u8 stage;
    u8 active;
};

void TcgFlowGuard_Reset(struct TcgFlowGuard *guard);
void TcgFlowGuard_Arm(struct TcgFlowGuard *guard, u8 kind, u8 battler, u8 stage, u16 budgetFrames);
void TcgFlowGuard_Disarm(struct TcgFlowGuard *guard);
void TcgFlowGuard_SetBudget(struct TcgFlowGuard *guard, u16 budgetFrames);
void TcgFlowGuard_SetStage(struct TcgFlowGuard *guard, u8 stage);
bool32 TcgFlowGuard_Update(struct TcgFlowGuard *guard, u32 signature, bool32 ownerProgressing);
bool32 TcgFlowGuard_IsStalled(const struct TcgFlowGuard *guard);
u16 TcgFlowGuard_GetNoProgressFrames(const struct TcgFlowGuard *guard);

// Player-controller monitor (implemented in battle_controller_player.c).
// Exported so the flow tests can drive a stuck fade/task through the real
// recovery path without depending on wall-clock frames.
void TcgPlayerFlow_ResetWatchdog(void);
void TcgPlayerFlow_BeginWatch(u8 kind, u8 battler, u8 stage);
void TcgPlayerFlow_SetStage(u8 stage);
void TcgPlayerFlow_EndWatch(void);
bool32 TcgPlayerFlow_IsWatching(void);
bool32 TcgPlayerFlow_IsControllerRestored(enum BattlerId battler);
u16 TcgPlayerFlow_GetStallFrames(void);
u16 TcgPlayerFlow_GetRecoveryCount(void);
u8 TcgPlayerFlow_GetLastRecoveredKind(void);
u16 TcgPlayerFlow_GetBudgetFrames(void);
void TcgPlayerFlow_SetBudgetFrames(u16 frames);
bool32 TcgPlayerFlow_TickWatchdog(enum BattlerId battler);

#endif // GUARD_TCG_FLOW_H
