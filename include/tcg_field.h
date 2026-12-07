#ifndef GUARD_TCG_FIELD_H
#define GUARD_TCG_FIELD_H

#include "global.h"
#include "tcg.h"
#include "constants/battle.h"

#define TCG_FIELD_SLOTS 4

// TCG field metadata. The engine-facing battle monster lives in gParties as a
// projection, but the field itself (card identity, evolution stack and turn
// bookkeeping) is owned by this module. The hand never touches gParties.
struct TcgFieldSlot
{
    u16 cardId;
    u8 depth;
    u16 stack[3];
    u8 turnPlaced;
    u8 turnEvolved;
};

struct TcgField
{
    struct TcgFieldSlot slots[NUM_BATTLE_SIDES][TCG_FIELD_SLOTS];
};

extern EWRAM_DATA struct TcgField gTcgField;

void TcgField_Reset(void);
struct TcgFieldSlot *TcgField_GetSlot(u8 side, u8 slot);
struct Pokemon *TcgField_GetMon(u8 side, u8 slot);
void TcgField_SyncSlotFromMon(u8 side, u8 slot);
void TcgField_SyncAllFromParty(void);
// Projection/authority contract: the field slot is authoritative and the
// gParties entry is its synchronized projection. The assert is enabled with
// TCG_DEBUG_ASSERTS for local/CI invariant builds.
void TcgField_Project(u8 side, u8 slot);
void TcgField_AssertSlot(u8 side, u8 slot);
u8 TcgField_GetCount(u8 side);
bool8 TcgField_CanPlayBasic(u8 side, u8 slot);
u8 TcgField_FindBenchSlot(u8 side);
bool8 TcgField_PlayBasic(u8 side, u16 cardId, u8 slot);
bool8 TcgField_CanEvolve(u8 side, u8 slot, const struct TcgCardInfo *info);
u8 TcgField_EvolveFailureReason(u8 side, u8 slot, const struct TcgCardInfo *info);
u8 TcgField_FindEvolveSlot(u8 side, const struct TcgCardInfo *info);
bool8 TcgField_Evolve(u8 side, u8 slot, u16 cardId);

#endif // GUARD_TCG_FIELD_H
