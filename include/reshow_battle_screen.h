#ifndef GUARD_RESHOW_BATTLE_SCREEN_H
#define GUARD_RESHOW_BATTLE_SCREEN_H

void ReshowBattleScreenDummy(void);
void ReshowBattleScreenAfterMenu(void);
void ReshowBlankBattleScreenAfterMenu(void);
void CreateBattlerSprite(enum BattlerId battler);

// Tracks battler sprites created by the reshow path so a later send-out can
// remove only those stand-ins, never a stale gBattlerSpriteIds slot.
void ReshowBattleScreen_ResetBattlerSpriteMarks(void);
void ReshowBattleScreen_MarkBattlerSprite(enum BattlerId battler, u8 spriteId);
void ReshowBattleScreen_ClearBattlerSpriteMark(enum BattlerId battler);
bool32 ReshowBattleScreen_IsMarkedBattlerSprite(enum BattlerId battler, u8 spriteId);

#endif // GUARD_RESHOW_BATTLE_SCREEN_H
