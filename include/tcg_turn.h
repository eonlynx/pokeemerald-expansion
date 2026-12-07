#ifndef GUARD_TCG_TURN_H
#define GUARD_TCG_TURN_H

#include "global.h"
#include "constants/battle.h"

// Single owner for the TCG side-turn contract. The engine still runs its
// normal round, but only the active side may choose an action; the other side
// is auto-passed before its controller is invoked.
void TcgTurn_Reset(void);
bool32 TcgTurn_Begin(enum BattleSide side);
void TcgTurn_End(void);
// Phase E ownership contract. StartSide/EndSide are the documented entry and
// exit points; TcgTurn_Begin/End remain as compatibility wrappers.
bool32 TcgTurn_StartSide(enum BattleSide side);
void TcgTurn_EndSide(void);
void TcgTurn_AssertOwnership(enum BattleSide side);
void TcgTurn_SetBusyOwner(u8 owner, bool32 busy);
void TcgTurn_Supervise(void);
bool32 TcgTurn_IsActiveSide(enum BattleSide side);
bool32 TcgTurn_IsBusy(void);
void TcgTurn_SetBusy(bool32 busy);
void TcgTurn_ShowBanner(enum BattleSide side);

#endif // GUARD_TCG_TURN_H
