#ifndef GUARD_TCG_VISUAL_H
#define GUARD_TCG_VISUAL_H

#include "global.h"
#include "constants/battle.h"

enum TcgBattlerVisualMode
{
    TCG_VISUAL_SWITCH,
    TCG_VISUAL_EVOLVE,
    TCG_VISUAL_DEVOLVE,
    TCG_VISUAL_PLACE,
};

// Single visual completion for every Active mutation. It reloads battler data,
// tiles, hardware palette, OAM visibility, healthbox and bench UI, then queues a
// safe cosmetic animation.
void TcgBattlerVisual_Refresh(u8 side, u8 mode);

// One-at-a-time animation queue. It never launches an animation while another
// script is active or while the battle animation call depth is non-zero.
bool32 TcgAnim_Request(enum BattlerId battler, u16 animId);
void TcgAnim_Reset(void);

#endif // GUARD_TCG_VISUAL_H
