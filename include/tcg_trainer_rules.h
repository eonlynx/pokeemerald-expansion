#ifndef GUARD_TCG_TRAINER_RULES_H
#define GUARD_TCG_TRAINER_RULES_H

#include "global.h"

enum TcgTrainerTargetType
{
    TCG_TRAINER_TARGET_NONE,
    TCG_TRAINER_TARGET_OWN_ACTIVE,
    TCG_TRAINER_TARGET_OWN_BENCH,
    TCG_TRAINER_TARGET_OWN_ANY,
    TCG_TRAINER_TARGET_OPP_ACTIVE,
    TCG_TRAINER_TARGET_OPP_BENCH,
    TCG_TRAINER_TARGET_OPP_ANY,
    TCG_TRAINER_TARGET_DECK,
    TCG_TRAINER_TARGET_DISCARD,
    TCG_TRAINER_TARGET_HAND,
};

enum TcgTrainerConsumePolicy
{
    // The card was already validated by canUse; it is consumed even if a coin
    // flip or another random effect produces no result.
    TCG_TRAINER_CONSUME_ON_USE,
    // Only consume when the effect actually applied.
    TCG_TRAINER_CONSUME_ON_SUCCESS,
};

struct TcgTrainerRule
{
    u16 cardId;
    u8 targetType;
    u8 consumePolicy;
    u8 animationId;
    bool8 (*canUse)(u16 cardId, u8 side);
    bool8 (*executePlayer)(u16 cardId, u8 battler, u8 targetSlot);
    bool8 (*executeOpponent)(u16 cardId);
};

const struct TcgTrainerRule *TcgTrainerRules_Get(u16 cardId);
const struct TcgTrainerRule *TcgTrainerRules_GetByIndex(u16 index);
u16 TcgTrainerRules_GetCount(void);
u8 TcgTrainerRules_TargetType(u16 cardId);
u8 TcgTrainerRules_TargetSide(u16 cardId);
bool8 TcgTrainerRules_CanUse(u16 cardId, u8 side);
bool8 TcgTrainerRules_IsFirstTurnSupporterBlock(u16 cardId, u8 side);
const u8 *TcgTrainerRules_GetFailureText(u16 cardId, u8 side);
const u8 *TcgTrainerRules_GetTargetFailureText(u16 cardId, u8 side, u8 slot);
u8 TcgTrainerRules_FindFirstSelectableTarget(u16 cardId, u8 side);
u8 TcgTrainerRules_FindFirstTargetForSide(u16 cardId, u8 side);
bool8 TcgTrainerRules_CanUseBreeder(u8 side);
// Card names are charmap-encoded at runtime, so Dark evolution checks use the
// authoritative card ID table instead of comparing raw name bytes.
bool8 TcgTrainerRules_IsDarkEvolution(u16 cardId);
u8 TcgTrainerRules_GetAnimationTargetBattler(u16 cardId, u8 ownerSide, u8 slot);
bool8 TcgTrainerRules_IsValidTarget(u16 cardId, u8 slot);
u8 TcgTrainerRules_FindFirstTarget(u16 cardId);
bool8 TcgTrainerRules_ExecutePlayer(u16 cardId, u8 battler, u8 targetSlot);
bool8 TcgTrainerRules_ExecuteOpponent(u16 cardId);
u8 TcgTrainerRules_GetAnimation(u16 cardId);
bool8 TcgTrainerRules_ShouldConsume(u16 cardId, bool8 success);

#endif // GUARD_TCG_TRAINER_RULES_H
