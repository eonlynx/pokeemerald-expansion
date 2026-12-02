#ifndef GUARD_TCG_MON_H
#define GUARD_TCG_MON_H

#include "global.h"
#include "pokemon.h"

// Single source of truth for card <-> Pokemon/BoxPokemon projection.
#define TCG_MON_DEFAULT_HP 50

u16 TcgMon_GetCardMaxHp(u16 cardId);
bool8 TcgMon_IsCardMon(const struct Pokemon *mon);
bool8 TcgMon_ProjectBoxMon(const struct BoxPokemon *boxMon, struct Pokemon *mon);
void TcgMon_InitBoxMonFromCard(struct BoxPokemon *boxMon, u16 cardId);

#endif // GUARD_TCG_MON_H
