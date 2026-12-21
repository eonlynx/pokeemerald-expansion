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

// H3.69: two-half switch for Retreat. Hold after the return-to-ball animation
// so the outgoing Active is the only visible change during "Come back!", then
// release when the caller prints "Go! <new>!" to run the send-out half.
void TcgBattlerVisual_HoldSwitchAfterReturn(u8 side);
void TcgBattlerVisual_ReleaseSwitch(u8 side);
bool32 TcgBattlerVisual_IsSwitchHeld(u8 side);

// Deferred palette/sprite settle. Call after a Trainer/Power animation or a
// direct Active change so the new battler palette is reloaded once the old
// animation has released its palette tags.
void TcgBattlerVisual_Settle(u8 side);

// Thematic Energy-attachment animation. Returns a distinct safe general
// animation for every Energy type and queues it through TcgAnim_Request().
u8 TcgEnergy_GetAnimation(u8 energyType);
void TcgEnergy_PlayAttachAnimation(u8 side, u8 slot, u8 energyType);
void TcgEnergy_PlayGenerateAnimation(u8 side, u8 energyType);

// Refreshes both Active battlers' data, sprites, healthboxes and the bench
// group after a Trainer/Power/menu path. Shared by both controllers.
void TcgField_RefreshVisuals(void);

// One-at-a-time animation queue. It never launches an animation while another
// script is active or while the battle animation call depth is non-zero.
bool32 TcgAnim_IsBusy(void);
bool32 TcgAnim_Acquire(void);
void TcgAnim_Release(void);
bool32 TcgAnim_Request(enum BattlerId battler, u16 animId);
bool32 TcgAnim_RequestPairWithArg(enum BattlerId attacker, enum BattlerId target, u16 animId, u16 argument);
void TcgAnim_StartTablePair(enum BattlerId attacker, enum BattlerId target, u16 animationId);
bool32 TcgAnim_ChangesBackground(u16 animId);
void TcgAnim_Reset(void);
// Universal post-animation cleanup. Always restores BG scroll, blend/window
// registers, the battle textbox and the surrounding windows. It intentionally
// does not depend on an animation whitelist: any custom/general animation may
// leave a palette or blend tint behind.
void TcgAnim_RestoreBattleVisuals(void);
// Full interactive-layer restore (BG0 + textbox palette + surrounding window
// fill). Use before opening a menu once the message/animation owner is idle.
void TcgAnim_RestoreBattleLayer(void);
// Post-animation restore that reloads the BG textbox/background only when
// this animation actually changes the background and the message layer is
// idle. Background-neutral animations never disturb active windows.
void TcgAnim_RestoreBattleLayerForAnimation(u16 animationId);

#endif // GUARD_TCG_VISUAL_H
