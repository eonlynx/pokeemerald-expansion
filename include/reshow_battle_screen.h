#ifndef GUARD_RESHOW_BATTLE_SCREEN_H
#define GUARD_RESHOW_BATTLE_SCREEN_H

// Marks a battler sprite created by the reshow path. A later send-out may
// destroy only these stand-ins, never a stale gBattlerSpriteIds slot.
#define RESHOW_BATTLER_SPRITE_DATA   7
#define RESHOW_BATTLER_SPRITE_MARKER 0x5A5A

void ReshowBattleScreenDummy(void);
void ReshowBattleScreenAfterMenu(void);
void ReshowBlankBattleScreenAfterMenu(void);
void CreateBattlerSprite(enum BattlerId battler);

#endif // GUARD_RESHOW_BATTLE_SCREEN_H
