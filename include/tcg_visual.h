#ifndef GUARD_TCG_VISUAL_H
#define GUARD_TCG_VISUAL_H

#include "global.h"
#include "constants/battle.h"

enum TcgBattlerVisualMode
{
    TCG_VISUAL_EVOLVE,
    TCG_VISUAL_DEVOLVE,
};

// Single visual completion for every Active mutation. It reloads battler data,
// tiles, hardware palette, OAM visibility, healthbox and bench UI, then queues a
// safe cosmetic animation.
void TcgBattlerVisual_Refresh(u8 side, u8 mode);

// Commits a swapped Active through the same routine evolution uses
// (HandleSpeciesGfxDataChange): decompress, OBJ tile copy, palette and
// StartSpriteAnim(frame 0). It validates that gBattlerSpriteIds still belongs
// to the battler and rebuilds the sprite instead of writing into a reused slot.
void TcgBattlerVisual_SwitchChange(u8 side);

// Cosmetic smoke/bounce for a completed switch. It never owns the species
// commit; the switch is already correct if this is interrupted or reset.
void TcgBattlerVisual_PlaySwitchTransition(u8 side);

// Deferred palette/sprite settle. Call after a Trainer/Power animation or a
// direct Active change so the new battler palette is reloaded once the old
// animation has released its palette tags.
void TcgBattlerVisual_Settle(u8 side);

// Universal post-animation/turn-start guard. Validates that the battler still
// owns a 64x64 battler sprite with a neutral callback and rebuilds it when an
// animation, Safari script or particle reused the slot. It never destroys a
// sprite that still belongs to an active animation.
void TcgBattlerVisual_EnsureValid(u8 side);

// Thematic Energy-attachment animation. Returns a distinct safe general
// animation for every Energy type and queues it through TcgAnim_Request().
u8 TcgEnergy_GetAnimation(u8 energyType);
void TcgEnergy_PlayAttachAnimation(u8 side, u8 slot, u8 energyType);
void TcgEnergy_PlayGenerateAnimation(u8 side, u8 energyType);

// One-at-a-time animation queue. It never launches an animation while another
// script is active or while the battle animation call depth is non-zero.
bool32 TcgAnim_IsBusy(void);
bool32 TcgAnim_Request(enum BattlerId battler, u16 animId);
bool32 TcgAnim_RequestPair(enum BattlerId attacker, enum BattlerId target, u16 animId);
bool32 TcgAnim_RequestPairWithArg(enum BattlerId attacker, enum BattlerId target, u16 animId, u16 argument);
bool32 TcgAnim_ChangesBackground(u16 animId);
void TcgAnim_Reset(void);
// Universal post-animation cleanup. Always restores BG scroll, blend/window
// registers, the battle textbox and the surrounding windows. It intentionally
// does not depend on an animation whitelist: any custom/general animation may
// leave a palette or blend tint behind.
void TcgAnim_RestoreBattleVisuals(void);

#endif // GUARD_TCG_VISUAL_H
