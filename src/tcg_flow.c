#include "global.h"
#include "tcg_flow.h"

void TcgFlowGuard_Reset(struct TcgFlowGuard *guard)
{
    if (guard == NULL)
        return;
    guard->signature = 0;
    guard->noProgressFrames = 0;
    guard->budgetFrames = 0;
    guard->kind = TCG_FLOW_WAIT_NONE;
    guard->battler = 0;
    guard->stage = 0;
    guard->active = FALSE;
}

void TcgFlowGuard_Arm(struct TcgFlowGuard *guard, u8 kind, u8 battler, u8 stage, u16 budgetFrames)
{
    if (guard == NULL)
        return;

    guard->kind = kind;
    guard->battler = battler;
    guard->stage = stage;
    guard->budgetFrames = (budgetFrames != 0) ? budgetFrames : TCG_FLOW_PLAYER_RECOVER_FRAMES;
    guard->signature = 0;
    guard->noProgressFrames = 0;
    guard->active = TRUE;
}

void TcgFlowGuard_Disarm(struct TcgFlowGuard *guard)
{
    if (guard == NULL)
        return;
    guard->active = FALSE;
    guard->kind = TCG_FLOW_WAIT_NONE;
    guard->noProgressFrames = 0;
    guard->signature = 0;
}

void TcgFlowGuard_SetBudget(struct TcgFlowGuard *guard, u16 budgetFrames)
{
    if (guard == NULL || budgetFrames == 0)
        return;
    guard->budgetFrames = budgetFrames;
}

void TcgFlowGuard_SetStage(struct TcgFlowGuard *guard, u8 stage)
{
    if (guard == NULL || !guard->active)
        return;
    if (guard->stage == stage)
        return;
    guard->stage = stage;
    guard->noProgressFrames = 0;
}

bool32 TcgFlowGuard_Update(struct TcgFlowGuard *guard, u32 signature, bool32 ownerProgressing)
{
    if (guard == NULL || !guard->active)
        return FALSE;

    if (guard->noProgressFrames == 0)
        guard->signature = signature;

    if (ownerProgressing || signature != guard->signature)
    {
        guard->signature = signature;
        guard->noProgressFrames = 0;
        return FALSE;
    }

    if (guard->noProgressFrames < 0xFFFF)
        guard->noProgressFrames++;

    if (guard->budgetFrames == 0)
        guard->budgetFrames = TCG_FLOW_PLAYER_RECOVER_FRAMES;

    return guard->noProgressFrames >= guard->budgetFrames;
}

bool32 TcgFlowGuard_IsStalled(const struct TcgFlowGuard *guard)
{
    if (guard == NULL || !guard->active)
        return FALSE;
    return guard->noProgressFrames >= guard->budgetFrames;
}

u16 TcgFlowGuard_GetNoProgressFrames(const struct TcgFlowGuard *guard)
{
    return (guard != NULL) ? guard->noProgressFrames : 0;
}
