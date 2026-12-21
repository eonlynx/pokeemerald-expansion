#include "global.h"
#include "tcg.h"
#include "tcg_hand.h"
#include "tcg_field.h"
#include "tcg_visual.h"
#include "tcg_flow.h"
#include "tcg_trainer_rules.h"
#include "tcg_turn.h"
#include "pokemon.h"
#include "battle.h"
#include "battle_controllers.h"
#include "random.h"
#include "sound.h"
#include "constants/songs.h"
#include "constants/tcg_cards.h"
#define sPlayerParty (gParties[B_TRAINER_PLAYER])
#define sEnemyParty  (gParties[B_TRAINER_OPPONENT_A])
#define sPlayerCount (gPartiesCount[B_TRAINER_PLAYER])

static bool8 IsTrainerCardId(u16 cardId);
static bool8 IsDarkEvolutionCard(const struct TcgCardInfo *info);

// H4.3: deterministic choice filters shared by the interactive selector and
// the effect resolvers. A nonzero pending selection is honored; zero keeps
// the legacy first-legal-card fallback used by tests and AI paths.
enum TcgChoiceFilter
{
    CHOICE_ANY,
    CHOICE_POKEMON,
    CHOICE_BASIC_NOT_SPECIAL,
    CHOICE_ITEM,
    CHOICE_EVOLUTION,
    CHOICE_EVOLUTION_POKEMON,
    CHOICE_COLORLESS_EVOLUTION,
    CHOICE_DARK_EVOLUTION,
    CHOICE_FOSSIL,
};

static bool8 ChoiceCardMatchesFilter(u16 cardId, u8 filter)
{
    const struct TcgCardInfo *info = GetTcgCardInfo(cardId);

    if (cardId == 0 || info == NULL)
        return FALSE;

    switch (filter)
    {
    case CHOICE_ANY:
        return TRUE;
    case CHOICE_POKEMON:
        return info->species != SPECIES_NONE;
    case CHOICE_BASIC_NOT_SPECIAL:
        return info->cardType == CARD_TYPE_POKEMON_BASIC
            && info->species != SPECIES_NONE
            && cardId != CARD_MYSTERIOUS_FOSSIL
            && cardId != CARD_CLEFAIRY_DOLL;
    case CHOICE_ITEM:
        return info->cardType == CARD_TYPE_TRAINER_ITEM;
    case CHOICE_EVOLUTION:
        return info->cardType == CARD_TYPE_POKEMON_STAGE1
            || info->cardType == CARD_TYPE_POKEMON_STAGE2;
    case CHOICE_EVOLUTION_POKEMON:
        return (info->cardType == CARD_TYPE_POKEMON_STAGE1
             || info->cardType == CARD_TYPE_POKEMON_STAGE2)
            && info->species != SPECIES_NONE;
    case CHOICE_COLORLESS_EVOLUTION:
        return (info->cardType == CARD_TYPE_POKEMON_STAGE1
             || info->cardType == CARD_TYPE_POKEMON_STAGE2)
            && info->energyType == ENERGY_COLORLESS;
    case CHOICE_DARK_EVOLUTION:
        return IsDarkEvolutionCard(info);
    case CHOICE_FOSSIL:
        return cardId == CARD_MYSTERIOUS_FOSSIL;
    default:
        return FALSE;
    }
}

static bool8 ChoiceOccurrenceUsed(u16 cardId, const u16 *zone, u8 index,
                                  const u16 *chosen, u8 chosenCount)
{
    u8 before = 0;
    u8 used = 0;

    for (u8 i = 0; i < index; i++)
        if (zone[i] == cardId)
            before++;
    for (u8 i = 0; i < chosenCount; i++)
        if (chosen[i] == cardId)
            used++;
    return before < used;
}

static void ChoiceAppendFromArray(u16 *out, u8 *count, u8 max,
                                  const u16 *zone, u8 zoneCount, u8 zoneLimit,
                                  u8 filter, const u16 *chosen, u8 chosenCount)
{
    u8 limit = (zoneLimit != 0 && zoneLimit < zoneCount) ? zoneLimit : zoneCount;

    for (u8 i = 0; i < limit && *count < max; i++)
    {
        u16 cardId = zone[i];
        if (!ChoiceCardMatchesFilter(cardId, filter))
            continue;
        if (chosen != NULL && ChoiceOccurrenceUsed(cardId, zone, i, chosen, chosenCount))
            continue;
        out[(*count)++] = cardId;
    }
}

u8 TcgTrainerCards_GetSelectionStageCount(u16 cardId)
{
    switch (cardId)
    {
    case CARD_POKEMON_TRADER:
        return 2;
    case CARD_NIGHTLY_GARBAGE_RUN:
        return TCG_TRAINER_MAX_SELECTIONS;
    case CARD_FOSSIL_EXCAVATION:
    case CARD_REVIVE:
    case CARD_MAX_REVIVE:
    case CARD_ITEM_FINDER:
    case CARD_MOON_STONE:
    case CARD_COMPUTER_SEARCH:
    case CARD_POKEMON_RECALL:
    case CARD_POKEMON_FLUTE:
    case CARD_THE_BOSSS_WAY:
    case CARD_BILLS_PC:
    case CARD_MASTER_BALL:
        return 1;
    // Poke Receiver and Recycle flip their coin inside the effect. Opening
    // a picker before that flip asked the player to choose a card before the
    // coin result existed. The effect now chooses deterministically after a
    // heads result (first Basic / newest discard), matching the AI path.
    case CARD_POKE_RECEIVER:
    case CARD_RECYCLE:
    default:
        return 0;
    }
}

bool8 TcgTrainerCards_SelectionRequired(u16 cardId)
{
    return TcgTrainerCards_GetSelectionStageCount(cardId) != 0;
}

u8 TcgTrainerCards_BuildSelectionList(u16 cardId, u8 side, u8 stage,
                                      const u16 *chosen, u8 chosenCount,
                                      u16 *out, u8 max)
{
    u16 handBuf[TCG_HAND_MAX];
    u8 handCount = 0;
    u16 *deck;
    u8 deckCount;
    u16 *discard;
    u8 discardCount;
    u8 count = 0;

    if (side >= NUM_BATTLE_SIDES || out == NULL || max == 0)
        return 0;

    if (side == B_SIDE_PLAYER)
    {
        handCount = TcgHand_GetCount();
        for (u8 i = 0; i < handCount && i < TCG_HAND_MAX; i++)
            handBuf[i] = TcgHand_GetCard(i);
        deck = gTcgBattleState.playerDeckRemaining;
        deckCount = gTcgBattleState.playerDeckRemainingCount;
        discard = gTcgBattleState.playerDiscardPile;
        discardCount = gTcgBattleState.playerDiscardCount;
    }
    else
    {
        handCount = gTcgBattleState.opponentHandCount;
        for (u8 i = 0; i < handCount && i < TCG_HAND_MAX; i++)
            handBuf[i] = gTcgBattleState.opponentHand[i];
        deck = gTcgBattleState.opponentDeckRemaining;
        deckCount = gTcgBattleState.opponentDeckRemainingCount;
        discard = gTcgBattleState.opponentDiscardPile;
        discardCount = gTcgBattleState.opponentDiscardCount;
    }

    switch (cardId)
    {
    case CARD_POKEMON_TRADER:
        if (stage == 0)
            ChoiceAppendFromArray(out, &count, max, handBuf, handCount, 0, CHOICE_POKEMON, NULL, 0);
        else if (stage == 1)
            ChoiceAppendFromArray(out, &count, max, deck, deckCount, 0, CHOICE_POKEMON, NULL, 0);
        break;
    case CARD_NIGHTLY_GARBAGE_RUN:
        if (chosenCount < TCG_TRAINER_MAX_SELECTIONS)
            ChoiceAppendFromArray(out, &count, max, discard, discardCount, 0,
                                  CHOICE_POKEMON, chosen, chosenCount);
        break;
    case CARD_FOSSIL_EXCAVATION:
        ChoiceAppendFromArray(out, &count, max, deck, deckCount, 0, CHOICE_FOSSIL, NULL, 0);
        ChoiceAppendFromArray(out, &count, max, discard, discardCount, 0, CHOICE_FOSSIL, NULL, 0);
        break;
    case CARD_REVIVE:
    case CARD_MAX_REVIVE:
        ChoiceAppendFromArray(out, &count, max, discard, discardCount, 0,
                              CHOICE_BASIC_NOT_SPECIAL, NULL, 0);
        break;
    case CARD_ITEM_FINDER:
        ChoiceAppendFromArray(out, &count, max, discard, discardCount, 0,
                              CHOICE_ITEM, NULL, 0);
        break;
    case CARD_MOON_STONE:
        ChoiceAppendFromArray(out, &count, max, deck, deckCount, 0,
                              CHOICE_COLORLESS_EVOLUTION, NULL, 0);
        break;
    case CARD_COMPUTER_SEARCH:
        ChoiceAppendFromArray(out, &count, max, deck, deckCount, 0, CHOICE_ANY, NULL, 0);
        break;
    case CARD_POKEMON_RECALL:
        ChoiceAppendFromArray(out, &count, max, discard, discardCount, 0,
                              CHOICE_EVOLUTION, NULL, 0);
        break;
    case CARD_POKEMON_FLUTE:
        if (side == B_SIDE_PLAYER)
            ChoiceAppendFromArray(out, &count, max,
                                  gTcgBattleState.opponentDiscardPile,
                                  gTcgBattleState.opponentDiscardCount, 0,
                                  CHOICE_BASIC_NOT_SPECIAL, NULL, 0);
        else
            ChoiceAppendFromArray(out, &count, max,
                                  gTcgBattleState.playerDiscardPile,
                                  gTcgBattleState.playerDiscardCount, 0,
                                  CHOICE_BASIC_NOT_SPECIAL, NULL, 0);
        break;
    case CARD_THE_BOSSS_WAY:
        ChoiceAppendFromArray(out, &count, max, deck, deckCount, 0,
                              CHOICE_DARK_EVOLUTION, NULL, 0);
        break;
    case CARD_BILLS_PC:
        ChoiceAppendFromArray(out, &count, max, deck, deckCount, 0,
                              CHOICE_EVOLUTION_POKEMON, NULL, 0);
        break;
    case CARD_MASTER_BALL:
        ChoiceAppendFromArray(out, &count, max, deck, deckCount, 7,
                              CHOICE_POKEMON, NULL, 0);
        break;
    case CARD_POKE_RECEIVER:
        ChoiceAppendFromArray(out, &count, max, deck, deckCount, 0,
                              CHOICE_BASIC_NOT_SPECIAL, NULL, 0);
        break;
    case CARD_RECYCLE:
        ChoiceAppendFromArray(out, &count, max, discard, discardCount, 0,
                              CHOICE_ANY, chosen, chosenCount);
        break;
    default:
        break;
    }

    return count;
}

void TcgTrainerCards_CancelPendingUse(u8 side)
{
    if (side == B_SIDE_PLAYER)
    {
        if (gTcgBattleState.pendingTrainerCard != 0
         && !TcgHand_ReturnCard(gTcgBattleState.pendingTrainerCard))
            RecordDiscardedCard(B_SIDE_PLAYER, gTcgBattleState.pendingTrainerCard);
        gTcgBattleState.pendingTrainerCard = 0;
    }
    else
    {
        gTcgBattleState.pendingTrainerCard = 0;
    }
    gTcgBattleState.pendingTrainerTarget = 0;
    gTcgBattleState.pendingFieldCard = 0;
    gTcgBattleState.pendingFieldAction = TCG_FIELD_ACTION_NONE;
    memset(gTcgBattleState.pendingTrainerSelections, 0,
           sizeof(gTcgBattleState.pendingTrainerSelections));
    gTcgBattleState.pendingTrainerSelectionCount = 0;
    TcgTurn_SetBusy(FALSE);
}

static s16 ChoiceFindCardIndex(const u16 *zone, u8 count, u16 preferred,
                               u8 filter, u8 limit, bool8 preferLast)
{
    u8 searchCount = (limit != 0 && limit < count) ? limit : count;
    u16 searchId = preferred;

    if (searchId != 0)
    {
        for (u8 i = 0; i < searchCount; i++)
            if (zone[i] == searchId && ChoiceCardMatchesFilter(zone[i], filter))
                return (s16)i;
        return -1;
    }

    if (preferLast)
    {
        for (u8 i = searchCount; i > 0; i--)
            if (ChoiceCardMatchesFilter(zone[i - 1], filter))
                return (s16)(i - 1);
    }
    else
    {
        for (u8 i = 0; i < searchCount; i++)
            if (ChoiceCardMatchesFilter(zone[i], filter))
                return (s16)i;
    }
    return -1;
}

static void ChoiceRemoveAt(u16 *zone, u8 *count, u8 index)
{
    if (zone == NULL || count == NULL || index >= *count)
        return;
    for (u8 i = index; i + 1 < *count; i++)
        zone[i] = zone[i + 1];
    zone[--(*count)] = 0;
}

// Return every card in a field slot (base + evolution stack). Used by effects
// that move a Pokemon out of play so no evolution under-card is ever dropped.
static u8 CollectFieldSlotCards(u8 side, u8 slot, u16 *out, u8 max)
{
    u8 count = 0;
    u8 depth;

    if (side >= NUM_BATTLE_SIDES || slot >= MAX_FIELD_POKEMON || out == NULL || max == 0)
        return 0;

    depth = gTcgBattleState.fieldCardDepth[side][slot];
    if (depth > 0)
    {
        for (u8 i = 0; i < depth && count < max; i++)
            out[count++] = gTcgBattleState.fieldCardStack[side][slot][i];
    }
    else
    {
        u8 trainer = (side == B_SIDE_PLAYER) ? B_TRAINER_PLAYER : B_TRAINER_OPPONENT_A;
        u16 cardId = GetMonCardId(&gParties[trainer][slot]);

        if (cardId != 0)
            out[count++] = cardId;
    }
    return count;
}

static u16 FindStage1SpeciesForBasic(u16 basicSpecies)
{
    for (u32 c = 1; c <= NUM_TCG_CARDS; c++)
    {
        const struct TcgCardInfo *info = &gTcgCards[c];
        if (info->cardType == CARD_TYPE_POKEMON_STAGE1 && info->preEvoSpecies == basicSpecies)
            return info->species;
    }
    return SPECIES_NONE;
}

static void ApplyCardToSlotPreservingDamage(struct Pokemon *mon, u16 cardId, bool8 cureStatus)
{
    u16 hp = GetMonData(mon, MON_DATA_HP);
    u16 maxHp = GetMonData(mon, MON_DATA_MAX_HP);
    u16 damage = (maxHp > hp) ? (maxHp - hp) : 0;

    CreateTempMonFromCardId(mon, cardId);

    u16 newMaxHp = GetMonData(mon, MON_DATA_MAX_HP);
    u16 newHp = (newMaxHp > damage) ? (newMaxHp - damage) : 0;
    TcgCard_SetHp(mon, newHp);

    if (cureStatus)
    {
        u32 zeroStatus = 0;
        SetMonData(mon, MON_DATA_STATUS, &zeroStatus);
    }
}

static void DrawCardsToPlayerHand(u8 count)
{
    while (count > 0 && gTcgBattleState.playerDeckRemainingCount > 0 && TcgHand_GetCount() < TCG_HAND_MAX)
    {
        DrawCardForPlayer();
        count--;
    }
}

static void ShufflePlayerDeckRemaining(void);
static void ShuffleOpponentDeckRemaining(void);
static bool8 DrawSpecificCardFromTopToOpponentHand(u8 topCount, bool8 basicOnly, bool8 pokemonOnly, bool8 trainerOnly);

static bool8 TradePokemonCardWithDeck(u16 chosenHand, u16 chosenDeck)
{
    s16 handIndex = -1;
    s16 deckIndex;

    for (u8 i = 0; i < TcgHand_GetCount(); i++)
    {
        u16 cardId = TcgHand_GetCard(i);
        if (!ChoiceCardMatchesFilter(cardId, CHOICE_POKEMON))
            continue;
        if (chosenHand != 0 && cardId != chosenHand)
            continue;
        handIndex = (s16)i;
        break;
    }
    if (handIndex < 0)
        return FALSE;

    deckIndex = ChoiceFindCardIndex(gTcgBattleState.playerDeckRemaining,
                                    gTcgBattleState.playerDeckRemainingCount,
                                    chosenDeck, CHOICE_POKEMON, 0, FALSE);
    if (deckIndex < 0)
        return FALSE;

    {
        u16 handCard = TcgHand_GetCard(handIndex);
        u16 deckCard = gTcgBattleState.playerDeckRemaining[deckIndex];

        TcgHand_RemoveAt(handIndex);
        ChoiceRemoveAt(gTcgBattleState.playerDeckRemaining,
                       &gTcgBattleState.playerDeckRemainingCount, (u8)deckIndex);
        TcgHand_AddCard(deckCard);
        if (gTcgBattleState.playerDeckRemainingCount < DECK_SIZE)
            gTcgBattleState.playerDeckRemaining[gTcgBattleState.playerDeckRemainingCount++] = handCard;
        ShufflePlayerDeckRemaining();
    }
    return TRUE;
}

static bool8 TradePokemonCardWithDeckForOpponent(void)
{
    for (u32 i = 0; i < gTcgBattleState.opponentHandCount; i++)
    {
        u16 handCard = gTcgBattleState.opponentHand[i];
        const struct TcgCardInfo *handInfo = GetTcgCardInfo(handCard);

        if (handInfo == NULL || handInfo->species == SPECIES_NONE)
            continue;

        for (u32 j = i; j + 1 < gTcgBattleState.opponentHandCount; j++)
            gTcgBattleState.opponentHand[j] = gTcgBattleState.opponentHand[j + 1];
        gTcgBattleState.opponentHand[--gTcgBattleState.opponentHandCount] = 0;

        if (!DrawSpecificCardFromTopToOpponentHand(DECK_SIZE, FALSE, TRUE, FALSE))
        {
            TcgOpponentHandAdd(handCard);
            return FALSE;
        }

        if (gTcgBattleState.opponentDeckRemainingCount < DECK_SIZE)
            gTcgBattleState.opponentDeckRemaining[gTcgBattleState.opponentDeckRemainingCount++] = handCard;
        ShuffleOpponentDeckRemaining();
        return TRUE;
    }
    return FALSE;
}

static void ShufflePlayerDeckRemaining(void)
{
    for (u32 i = gTcgBattleState.playerDeckRemainingCount; i > 1; i--)
    {
        u32 j = Random() % i;
        u16 tmp = gTcgBattleState.playerDeckRemaining[i - 1];
        gTcgBattleState.playerDeckRemaining[i - 1] = gTcgBattleState.playerDeckRemaining[j];
        gTcgBattleState.playerDeckRemaining[j] = tmp;
    }
}

static void ShuffleOpponentDeckRemaining(void)
{
    for (u32 i = gTcgBattleState.opponentDeckRemainingCount; i > 1; i--)
    {
        u32 j = Random() % i;
        u16 tmp = gTcgBattleState.opponentDeckRemaining[i - 1];
        gTcgBattleState.opponentDeckRemaining[i - 1] = gTcgBattleState.opponentDeckRemaining[j];
        gTcgBattleState.opponentDeckRemaining[j] = tmp;
    }
}

static void PutCardOnTopOfPlayerDeck(u16 cardId)
{
    if (gTcgBattleState.playerDeckRemainingCount >= DECK_SIZE)
        return;

    for (u32 i = gTcgBattleState.playerDeckRemainingCount; i > 0; i--)
        gTcgBattleState.playerDeckRemaining[i] = gTcgBattleState.playerDeckRemaining[i - 1];
    gTcgBattleState.playerDeckRemaining[0] = cardId;
    gTcgBattleState.playerDeckRemainingCount++;
}

static void PutCardOnTopOfOpponentDeck(u16 cardId)
{
    if (gTcgBattleState.opponentDeckRemainingCount >= DECK_SIZE)
        return;

    for (u32 i = gTcgBattleState.opponentDeckRemainingCount; i > 0; i--)
        gTcgBattleState.opponentDeckRemaining[i] = gTcgBattleState.opponentDeckRemaining[i - 1];
    gTcgBattleState.opponentDeckRemaining[0] = cardId;
    gTcgBattleState.opponentDeckRemainingCount++;
}

static bool8 IsDarkEvolutionCard(const struct TcgCardInfo *info)
{
    return info != NULL && TcgTrainerRules_IsDarkEvolution(info->cardId);
}

static u8 CountDarkPokemonInPlay(u8 side)
{
    struct Pokemon *party = (side == B_SIDE_PLAYER)
        ? gParties[B_TRAINER_PLAYER] : gParties[B_TRAINER_OPPONENT_A];
    u8 count = 0;

    for (u8 slot = 0; slot < MAX_FIELD_POKEMON; slot++)
    {
        const struct TcgCardInfo *cardInfo;
        if (GetMonData(&party[slot], MON_DATA_SPECIES) == SPECIES_NONE
         || GetMonData(&party[slot], MON_DATA_HP) == 0)
            continue;
        cardInfo = GetTcgCardInfo(GetMonCardId(&party[slot]));
        if (IsDarkEvolutionCard(cardInfo)
         || (cardInfo != NULL && cardInfo->cardId == CARD_G_RS_MEWTWO))
            count++;
    }
    return count;
}

// H4.5 Pokedex: look at the top four cards, take one Basic Pokemon to hand
// and put the remaining revealed cards on the bottom of the deck.
static bool8 TakeTopBasicToHand(u8 side)
{
    u16 *deck = (side == B_SIDE_PLAYER)
        ? gTcgBattleState.playerDeckRemaining : gTcgBattleState.opponentDeckRemaining;
    u8 *deckCount = (side == B_SIDE_PLAYER)
        ? &gTcgBattleState.playerDeckRemainingCount : &gTcgBattleState.opponentDeckRemainingCount;
    u8 reveal = (*deckCount > 4) ? 4 : *deckCount;
    u16 bottom[4];
    u8 bottomCount = 0;
    s16 chosen = -1;
    u16 chosenId = 0;
    u8 next = 0;

    if (reveal == 0)
        return FALSE;
    if (side == B_SIDE_PLAYER && TcgHand_GetCount() >= TCG_HAND_MAX)
        return FALSE;
    if (side == B_SIDE_OPPONENT && gTcgBattleState.opponentHandCount >= 10)
        return FALSE;

    for (u8 i = 0; i < reveal; i++)
    {
        const struct TcgCardInfo *info = GetTcgCardInfo(deck[i]);
        if (info != NULL && info->cardType == CARD_TYPE_POKEMON_BASIC
         && info->species != SPECIES_NONE)
        {
            chosen = (s16)i;
            chosenId = deck[i];
            break;
        }
    }
    if (chosen < 0)
        return FALSE;

    for (u8 i = 0; i < reveal; i++)
        if (i != (u8)chosen)
            bottom[bottomCount++] = deck[i];
    for (u8 i = reveal; i < *deckCount; i++)
        deck[next++] = deck[i];
    for (u8 i = 0; i < bottomCount; i++)
        deck[next++] = bottom[i];
    *deckCount = next;

    if (side == B_SIDE_PLAYER)
        TcgHand_AddCard(chosenId);
    else
        TcgOpponentHandAdd(chosenId);
    return TRUE;
}

static void TcgDealTenToActive(enum BattlerId battler)
{
    struct Pokemon *mon = GetBattlerMon(battler);
    u16 hp = GetMonData(mon, MON_DATA_HP);

    hp = (hp > 10) ? hp - 10 : 0;
    TcgCard_SetHp(mon, hp);
    gBattleMons[battler].hp = hp;
}

// Digger alternates coin flips until someone gets heads; that duelist's
// Active Pokémon takes 10 damage.
// The loop is bounded so a broken/deterministic coin source can never freeze
// the duel or flood the message queue. After TCG_FLOW_DIGGER_MAX_FLIPS the
// first flipper takes the damage as a deterministic fallback.
static void TcgResolveDigger(enum BattlerId first, enum BattlerId second)
{
    enum BattlerId flipper = first;

    for (u8 flips = 0; flips < TCG_FLOW_DIGGER_MAX_FLIPS; flips++)
    {
        if (TcgCoinFlip())
        {
            TcgDealTenToActive(flipper);
            return;
        }
        flipper = (flipper == first) ? second : first;
    }

    TCG_LOG("[TCG-DIGGER] bounded-fallback flips=%d first=%d second=%d",
            TCG_FLOW_DIGGER_MAX_FLIPS, first, second);
    TcgDealTenToActive(first);
}

static bool8 MoveTrainerCardFromHandToDeck(u8 side)
{
    if (side == B_SIDE_PLAYER)
    {
        for (u32 i = 0; i < TcgHand_GetCount(); i++)
        {
            u16 cardId = TcgHand_GetCard(i);
            if (!IsTrainerCardId(cardId)
             || gTcgBattleState.playerDeckRemainingCount >= DECK_SIZE)
                continue;
            TcgHand_RemoveAt(i);
            gTcgBattleState.playerDeckRemaining[gTcgBattleState.playerDeckRemainingCount++] = cardId;
            return TRUE;
        }
    }
    else
    {
        for (u32 i = 0; i < gTcgBattleState.opponentHandCount; i++)
        {
            u16 cardId = gTcgBattleState.opponentHand[i];
            if (!IsTrainerCardId(cardId)
             || gTcgBattleState.opponentDeckRemainingCount >= DECK_SIZE)
                continue;
            for (u32 j = i; j + 1 < gTcgBattleState.opponentHandCount; j++)
                gTcgBattleState.opponentHand[j] = gTcgBattleState.opponentHand[j + 1];
            gTcgBattleState.opponentHand[--gTcgBattleState.opponentHandCount] = 0;
            gTcgBattleState.opponentDeckRemaining[gTcgBattleState.opponentDeckRemainingCount++] = cardId;
            return TRUE;
        }
    }

    return FALSE;
}

static u8 DiscardPlayerHandCards(u8 count)
{
    u8 discarded = 0;
    while (discarded < count && TcgHand_GetCount() > 0)
    {
        u16 cid = TcgHand_GetCard(TcgHand_GetCount() - 1);
        RecordDiscardedCard(B_SIDE_PLAYER, cid);
        TcgHand_RemoveAt(TcgHand_GetCount() - 1);
        discarded++;
    }
    return discarded;
}

static void MovePlayerHandCardsToDeck(u8 count)
{
    while (count > 0 && TcgHand_GetCount() > 0 && gTcgBattleState.playerDeckRemainingCount < DECK_SIZE)
    {
        u16 cid = TcgHand_GetCard(TcgHand_GetCount() - 1);
        TcgHand_RemoveAt(TcgHand_GetCount() - 1);
        gTcgBattleState.playerDeckRemaining[gTcgBattleState.playerDeckRemainingCount++] = cid;
        count--;
    }
}

static void MoveOpponentHandCardsToDeck(u8 count)
{
    while (count > 0 && gTcgBattleState.opponentHandCount > 0 && gTcgBattleState.opponentDeckRemainingCount < DECK_SIZE)
    {
        u16 cid = gTcgBattleState.opponentHand[gTcgBattleState.opponentHandCount - 1];
        gTcgBattleState.opponentHand[--gTcgBattleState.opponentHandCount] = 0;
        gTcgBattleState.opponentDeckRemaining[gTcgBattleState.opponentDeckRemainingCount++] = cid;
        count--;
    }
}

static void ShuffleOpponentHandIntoDeck(u8 drawCount)
{
    MoveOpponentHandCardsToDeck(gTcgBattleState.opponentHandCount);
    ShuffleOpponentDeckRemaining();
    while (drawCount-- > 0)
        DrawCardForOpponent();
}

static void ShufflePlayerHandIntoDeck(u8 drawCount)
{
    MovePlayerHandCardsToDeck(TcgHand_GetCount());
    ShufflePlayerDeckRemaining();
    while (drawCount-- > 0)
        DrawCardForPlayer();
}

static u8 FindOpponentHealTarget(u16 cardId)
{
    u8 best = 0xFF;
    u32 bestScore = 0;
    struct Pokemon *party = gParties[B_TRAINER_OPPONENT_A];

    for (u8 slot = 0; slot < MAX_FIELD_POKEMON; slot++)
    {
        u16 species = GetMonData(&party[slot], MON_DATA_SPECIES);
        u16 hp = GetMonData(&party[slot], MON_DATA_HP);
        u16 maxHp = GetMonData(&party[slot], MON_DATA_MAX_HP);
        if (species == SPECIES_NONE || hp == 0)
            continue;

        u32 score = 0;
        if (cardId == CARD_FULL_HEAL)
        {
            // Full Heal is an Active-only card in this project.
            if (slot != 0)
                continue;
            score = GetMonData(&party[slot], MON_DATA_STATUS) != 0;
            if (gBattleMons[GetBattlerAtPosition(B_POSITION_OPPONENT_LEFT)].volatiles.confusionTimer > 0)
                score = 1;
        }
        else
        {
            if (cardId == CARD_SUPER_POTION
             && gTcgBattleState.slotEnergyCount[B_SIDE_OPPONENT][slot] == 0)
                continue;
            score = (maxHp > hp) ? (maxHp - hp) : 0;
        }

        if (score > bestScore)
        {
            bestScore = score;
            best = slot;
        }
    }
    return best;
}

u8 TcgTrainerCards_GetOpponentHealTarget(u16 cardId)
{
    return FindOpponentHealTarget(cardId);
}

static u8 FindOpponentSwitchTarget(void)
{
    u8 best = 0xFF;
    u16 bestHp = 0;
    struct Pokemon *party = gParties[B_TRAINER_OPPONENT_A];

    for (u8 slot = 1; slot < MAX_FIELD_POKEMON; slot++)
    {
        u16 species = GetMonData(&party[slot], MON_DATA_SPECIES);
        u16 hp = GetMonData(&party[slot], MON_DATA_HP);
        if (species != SPECIES_NONE && hp > bestHp)
        {
            bestHp = hp;
            best = slot;
        }
    }
    return best;
}

static u8 FindEnergySlotForSide(u8 side, u8 minEnergy)
{
    u8 trainer = (side == B_SIDE_PLAYER) ? B_TRAINER_PLAYER : B_TRAINER_OPPONENT_A;

    for (u8 slot = 0; slot < MAX_FIELD_POKEMON; slot++)
    {
        if (GetMonData(&gParties[trainer][slot], MON_DATA_SPECIES) != SPECIES_NONE
         && GetMonData(&gParties[trainer][slot], MON_DATA_HP) > 0
         && gTcgBattleState.slotEnergyCount[side][slot] >= minEnergy)
            return slot;
    }
    return 0xFF;
}

static u8 FindPlayerEnergySlot(u8 minEnergy)
{
    return FindEnergySlotForSide(B_SIDE_PLAYER, minEnergy);
}

static u8 FindPlayerGustTarget(void)
{
    u8 best = 0xFF;
    u16 bestHp = 0;
    struct Pokemon *party = gParties[B_TRAINER_PLAYER];

    for (u8 slot = 1; slot < MAX_FIELD_POKEMON; slot++)
    {
        u16 species = GetMonData(&party[slot], MON_DATA_SPECIES);
        u16 hp = GetMonData(&party[slot], MON_DATA_HP);
        if (species != SPECIES_NONE && hp > bestHp)
        {
            bestHp = hp;
            best = slot;
        }
    }
    return best;
}

static u8 FindOpponentScoopTarget(void)
{
    u8 best = 0xFF;
    u16 bestHp = 0xFFFF;
    struct Pokemon *party = gParties[B_TRAINER_OPPONENT_A];

    for (u8 slot = 1; slot < MAX_FIELD_POKEMON; slot++)
    {
        u16 species = GetMonData(&party[slot], MON_DATA_SPECIES);
        u16 hp = GetMonData(&party[slot], MON_DATA_HP);
        if (species != SPECIES_NONE && hp > 0 && hp < bestHp)
        {
            bestHp = hp;
            best = slot;
        }
    }
    return best;
}

static void DrawCardsToOpponentHand(u8 count)
{
    while (count > 0 && gTcgBattleState.opponentHandCount < 10)
    {
        if (!DrawCardForOpponent())
            break;
        count--;
    }
}

static bool8 DrawSpecificCardFromTopToOpponentHand(u8 topCount, bool8 basicOnly, bool8 pokemonOnly, bool8 trainerOnly)
{
    u32 searchCount = topCount;

    if (searchCount > gTcgBattleState.opponentDeckRemainingCount)
        searchCount = gTcgBattleState.opponentDeckRemainingCount;

    for (u32 i = 0; i < searchCount; i++)
    {
        u16 cid = gTcgBattleState.opponentDeckRemaining[i];
        const struct TcgCardInfo *info = GetTcgCardInfo(cid);
        bool8 match = TRUE;

        if (info == NULL)
            continue;
        if (basicOnly && (info->cardType != CARD_TYPE_POKEMON_BASIC || info->species == SPECIES_NONE || cid == CARD_MYSTERIOUS_FOSSIL))
            match = FALSE;
        if (pokemonOnly && info->species == SPECIES_NONE)
            match = FALSE;
        if (trainerOnly && info->cardType != CARD_TYPE_TRAINER_ITEM && info->cardType != CARD_TYPE_TRAINER_SUPPORTER)
            match = FALSE;

        if (match && gTcgBattleState.opponentHandCount < 10)
        {
            for (u32 j = i; j + 1 < gTcgBattleState.opponentDeckRemainingCount; j++)
                gTcgBattleState.opponentDeckRemaining[j] = gTcgBattleState.opponentDeckRemaining[j + 1];
            gTcgBattleState.opponentDeckRemaining[gTcgBattleState.opponentDeckRemainingCount - 1] = 0;
            gTcgBattleState.opponentDeckRemainingCount--;
            TcgOpponentHandAdd(cid);
            return TRUE;
        }
    }

    return FALSE;
}

static bool8 DrawSpecificCardToOpponentHand(bool8 basicOnly, bool8 pokemonOnly, bool8 trainerOnly)
{
    for (u32 i = 0; i < gTcgBattleState.opponentDeckRemainingCount; i++)
    {
        u16 cid = gTcgBattleState.opponentDeckRemaining[i];
        const struct TcgCardInfo *info = GetTcgCardInfo(cid);
        if (!info)
            continue;

        bool8 match = TRUE;
        if (basicOnly && (info->cardType != CARD_TYPE_POKEMON_BASIC || info->species == SPECIES_NONE || cid == CARD_MYSTERIOUS_FOSSIL))
            match = FALSE;
        if (pokemonOnly && info->species == SPECIES_NONE)
            match = FALSE;
        if (trainerOnly && info->cardType != CARD_TYPE_TRAINER_ITEM && info->cardType != CARD_TYPE_TRAINER_SUPPORTER)
            match = FALSE;

        if (match && gTcgBattleState.opponentHandCount < 10)
        {
            for (u32 j = i; j + 1 < gTcgBattleState.opponentDeckRemainingCount; j++)
                gTcgBattleState.opponentDeckRemaining[j] = gTcgBattleState.opponentDeckRemaining[j + 1];
            gTcgBattleState.opponentDeckRemaining[gTcgBattleState.opponentDeckRemainingCount - 1] = 0;
            gTcgBattleState.opponentDeckRemainingCount--;
            TcgOpponentHandAdd(cid);
            return TRUE;
        }
    }
    return FALSE;
}

static bool8 DrawEvolutionCardToOpponentHand(bool8 colorlessOnly, bool8 pokemonOnly, bool8 darkOnly)
{
    for (u32 i = 0; i < gTcgBattleState.opponentDeckRemainingCount; i++)
    {
        u16 cid = gTcgBattleState.opponentDeckRemaining[i];
        const struct TcgCardInfo *info = GetTcgCardInfo(cid);
        if (!info)
            continue;
        if (info->cardType != CARD_TYPE_POKEMON_STAGE1 && info->cardType != CARD_TYPE_POKEMON_STAGE2)
            continue;
        if (pokemonOnly && info->species == SPECIES_NONE)
            continue;
        if (colorlessOnly && info->energyType != ENERGY_COLORLESS)
            continue;
        if (darkOnly && !IsDarkEvolutionCard(info))
            continue;
        if (gTcgBattleState.opponentHandCount >= 10)
            return FALSE;

        for (u32 j = i; j + 1 < gTcgBattleState.opponentDeckRemainingCount; j++)
            gTcgBattleState.opponentDeckRemaining[j] = gTcgBattleState.opponentDeckRemaining[j + 1];
        gTcgBattleState.opponentDeckRemaining[gTcgBattleState.opponentDeckRemainingCount - 1] = 0;
        gTcgBattleState.opponentDeckRemainingCount--;
        TcgOpponentHandAdd(cid);
        return TRUE;
    }
    return FALSE;
}

static void DiscardOpponentHandCards(u8 count)
{
    while (count > 0 && gTcgBattleState.opponentHandCount > 0)
    {
        u16 cid = gTcgBattleState.opponentHand[gTcgBattleState.opponentHandCount - 1];
        RecordDiscardedCard(B_SIDE_OPPONENT, cid);
        gTcgBattleState.opponentHand[--gTcgBattleState.opponentHandCount] = 0;
        count--;
    }
}

static bool8 IsTrainerCardId(u16 cardId)
{
    const struct TcgCardInfo *info = GetTcgCardInfo(cardId);
    return info && (info->cardType == CARD_TYPE_TRAINER_ITEM || info->cardType == CARD_TYPE_TRAINER_SUPPORTER);
}

static void ShuffleTrainerCardsFromHandsIntoDecks(void)
{
    u32 i = TcgHand_GetCount();
    while (i > 0)
    {
        u16 cid = TcgHand_GetCard(--i);
        if (!IsTrainerCardId(cid) || gTcgBattleState.playerDeckRemainingCount >= DECK_SIZE)
            continue;
        TcgHand_RemoveAt(i);
        gTcgBattleState.playerDeckRemaining[gTcgBattleState.playerDeckRemainingCount++] = cid;
    }

    i = gTcgBattleState.opponentHandCount;
    while (i > 0)
    {
        u16 cid = gTcgBattleState.opponentHand[i - 1];
        if (!IsTrainerCardId(cid) || gTcgBattleState.opponentDeckRemainingCount >= DECK_SIZE)
        {
            i--;
            continue;
        }
        gTcgBattleState.opponentHand[i - 1] = gTcgBattleState.opponentHand[--gTcgBattleState.opponentHandCount];
        gTcgBattleState.opponentDeckRemaining[gTcgBattleState.opponentDeckRemainingCount++] = cid;
        i = gTcgBattleState.opponentHandCount;
    }

    ShufflePlayerDeckRemaining();
    ShuffleOpponentDeckRemaining();
}

static bool8 TakeCardFromPlayerDeck(u16 preferred, u8 filter, u8 limit)
{
    s16 idx;

    if (TcgHand_GetCount() >= TCG_HAND_MAX)
        return FALSE;
    idx = ChoiceFindCardIndex(gTcgBattleState.playerDeckRemaining,
                              gTcgBattleState.playerDeckRemainingCount,
                              preferred, filter, limit, FALSE);
    if (idx < 0)
        return FALSE;
    {
        u16 cid = gTcgBattleState.playerDeckRemaining[idx];
        ChoiceRemoveAt(gTcgBattleState.playerDeckRemaining,
                       &gTcgBattleState.playerDeckRemainingCount, (u8)idx);
        TcgHand_AddCard(cid);
    }
    return TRUE;
}

static bool8 TakeCardFromPlayerDiscardToHand(u16 preferred, u8 filter, bool8 preferLast)
{
    s16 idx;

    if (TcgHand_GetCount() >= TCG_HAND_MAX)
        return FALSE;
    idx = ChoiceFindCardIndex(gTcgBattleState.playerDiscardPile,
                              gTcgBattleState.playerDiscardCount,
                              preferred, filter, 0, preferLast);
    if (idx < 0)
        return FALSE;
    {
        u16 cid = gTcgBattleState.playerDiscardPile[idx];
        ChoiceRemoveAt(gTcgBattleState.playerDiscardPile,
                       &gTcgBattleState.playerDiscardCount, (u8)idx);
        TcgHand_AddCard(cid);
    }
    return TRUE;
}

static bool8 PutChosenPlayerDiscardOnTopDeck(u16 preferred, u8 filter)
{
    s16 idx;

    if (gTcgBattleState.playerDeckRemainingCount >= DECK_SIZE)
        return FALSE;
    idx = ChoiceFindCardIndex(gTcgBattleState.playerDiscardPile,
                              gTcgBattleState.playerDiscardCount,
                              preferred, filter, 0, TRUE);
    if (idx < 0)
        return FALSE;
    {
        u16 cid = gTcgBattleState.playerDiscardPile[idx];
        ChoiceRemoveAt(gTcgBattleState.playerDiscardPile,
                       &gTcgBattleState.playerDiscardCount, (u8)idx);
        PutCardOnTopOfPlayerDeck(cid);
    }
    return TRUE;
}

bool8 ExecuteOpponentTrainerCardEffect(u16 cardId)
{
    const struct TcgCardInfo *info = GetTcgCardInfo(cardId);
    bool8 success = TRUE;

    memset(gTcgBattleState.pendingTrainerSelections, 0,
           sizeof(gTcgBattleState.pendingTrainerSelections));
    gTcgBattleState.pendingTrainerSelectionCount = 0;
    if (!info)
        return FALSE;
    if (gTcgBattleState.trainerLockedSide[B_SIDE_OPPONENT])
        return FALSE;

    enum BattlerId oppBattler = GetBattlerAtPosition(B_POSITION_OPPONENT_LEFT);
    struct Pokemon *oppParty = gParties[B_TRAINER_OPPONENT_A];

    // Vileplume: Hay Fever blocks the opponent's Trainer Item cards.
    if (info->cardType == CARD_TYPE_TRAINER_ITEM && TcgSideActiveHasPower(B_SIDE_PLAYER, 9))
        { success = FALSE; goto opponent_trainer_done; }

    if (info->cardType == CARD_TYPE_TRAINER_SUPPORTER)
    {
        if (gTcgBattleState.supporterUsedBySide[B_SIDE_OPPONENT])
            { success = FALSE; goto opponent_trainer_done; }
    }

    switch (cardId)
    {
    case CARD_BILL:
        DrawCardsToOpponentHand(2);
        break;
    case CARD_CHALLENGE:
        if (gTcgBattleState.slotEnergyCount[B_SIDE_PLAYER][0] > 0)
            DiscardEnergyFromSlot(B_SIDE_PLAYER, 0, 1);
        else
            DrawCardsToOpponentHand(2);
        break;
    case CARD_HERE_COMES_TEAM_ROCKET:
        {
            u8 dark = CountDarkPokemonInPlay(B_SIDE_OPPONENT);
            DrawCardsToOpponentHand(dark == 0 ? 1 : (dark > 4 ? 4 : dark));
        }
        break;
    case CARD_PROFESSOR_OAK:
        DiscardOpponentHandCards(gTcgBattleState.opponentHandCount);
        DrawCardsToOpponentHand(5);
        break;
    case CARD_BILLS_TELEPORTER:
        if (!TcgCoinFlip())
            { success = FALSE; goto opponent_trainer_done; }
        DrawCardsToOpponentHand(4);
        break;
    case CARD_COMPUTER_ERROR:
        DrawCardsToOpponentHand(5);
        DrawCardsToPlayerHand(5);
        break;
    case CARD_GAMBLER:
        MoveOpponentHandCardsToDeck(gTcgBattleState.opponentHandCount);
        ShuffleOpponentDeckRemaining();
        DrawCardsToOpponentHand(TcgCoinFlip() ? 8 : 1);
        break;
    case CARD_MAINTENANCE:
        MoveOpponentHandCardsToDeck(2);
        ShuffleOpponentDeckRemaining();
        DrawCardsToOpponentHand(1);
        break;
    case CARD_POKE_RECEIVER:
        if (!TcgCoinFlip())
            { success = FALSE; goto opponent_trainer_done; }
        if (!DrawSpecificCardToOpponentHand(TRUE, TRUE, FALSE))
            { success = FALSE; goto opponent_trainer_done; }
        ShuffleOpponentDeckRemaining();
        break;
    case CARD_MASTER_BALL:
        // Look at the top 7 cards, take a Pokémon, then shuffle the rest.
        if (!DrawSpecificCardFromTopToOpponentHand(7, FALSE, TRUE, FALSE))
            { success = FALSE; goto opponent_trainer_done; }
        ShuffleOpponentDeckRemaining();
        break;
    case CARD_POKEMON_TRADER:
        if (!TradePokemonCardWithDeckForOpponent())
            { success = FALSE; goto opponent_trainer_done; }
        break;
    case CARD_BILLS_PC:
        if (!DrawEvolutionCardToOpponentHand(FALSE, TRUE, FALSE))
            { success = FALSE; goto opponent_trainer_done; }
        ShuffleOpponentDeckRemaining();
        break;
    case CARD_MOON_STONE:
        if (!DrawEvolutionCardToOpponentHand(TRUE, FALSE, FALSE))
            { success = FALSE; goto opponent_trainer_done; }
        ShuffleOpponentDeckRemaining();
        break;
    case CARD_THE_BOSSS_WAY:
        if (!DrawEvolutionCardToOpponentHand(FALSE, FALSE, TRUE))
            { success = FALSE; goto opponent_trainer_done; }
        ShuffleOpponentDeckRemaining();
        break;
    case CARD_COMPUTER_SEARCH:
        DiscardOpponentHandCards(2);
        if (!DrawSpecificCardToOpponentHand(FALSE, FALSE, FALSE))
            { success = FALSE; goto opponent_trainer_done; }
        ShuffleOpponentDeckRemaining();
        break;
    case CARD_ITEM_FINDER:
    {
        bool8 recovered = FALSE;
        DiscardOpponentHandCards(2);
        for (u32 i = gTcgBattleState.opponentDiscardCount; i > 0 && gTcgBattleState.opponentHandCount < 10; i--)
        {
            u16 rec = gTcgBattleState.opponentDiscardPile[i - 1];
            const struct TcgCardInfo *recInfo = GetTcgCardInfo(rec);
            if (recInfo && recInfo->cardType == CARD_TYPE_TRAINER_ITEM)
            {
                for (u32 j = i - 1; j + 1 < gTcgBattleState.opponentDiscardCount; j++)
                    gTcgBattleState.opponentDiscardPile[j] = gTcgBattleState.opponentDiscardPile[j + 1];
                gTcgBattleState.opponentDiscardCount--;
                TcgOpponentHandAdd(rec);
                recovered = TRUE;
                break;
            }
        }
        if (!recovered)
            { success = FALSE; goto opponent_trainer_done; }
        break;
    }
    case CARD_FOSSIL_EXCAVATION:
        {
            bool8 recovered = FALSE;
            for (u32 i = 0; i < gTcgBattleState.opponentDeckRemainingCount; i++)
            {
                if (gTcgBattleState.opponentDeckRemaining[i] != CARD_MYSTERIOUS_FOSSIL)
                    continue;
                if (gTcgBattleState.opponentHandCount >= 10)
                    break;
                for (u32 j = i; j + 1 < gTcgBattleState.opponentDeckRemainingCount; j++)
                    gTcgBattleState.opponentDeckRemaining[j] = gTcgBattleState.opponentDeckRemaining[j + 1];
                gTcgBattleState.opponentDeckRemaining[gTcgBattleState.opponentDeckRemainingCount - 1] = 0;
                gTcgBattleState.opponentDeckRemainingCount--;
                TcgOpponentHandAdd(CARD_MYSTERIOUS_FOSSIL);
                recovered = TRUE;
                break;
            }
            if (!recovered)
            {
                for (u32 i = gTcgBattleState.opponentDiscardCount; i > 0 && gTcgBattleState.opponentHandCount < 10; i--)
                {
                    if (gTcgBattleState.opponentDiscardPile[i - 1] == CARD_MYSTERIOUS_FOSSIL)
                    {
                        u16 rec = gTcgBattleState.opponentDiscardPile[i - 1];
                        for (u32 j = i - 1; j + 1 < gTcgBattleState.opponentDiscardCount; j++)
                            gTcgBattleState.opponentDiscardPile[j] = gTcgBattleState.opponentDiscardPile[j + 1];
                        gTcgBattleState.opponentDiscardCount--;
                        TcgOpponentHandAdd(rec);
                        recovered = TRUE;
                        break;
                    }
                }
            }
            if (!recovered)
                { success = FALSE; goto opponent_trainer_done; }
            ShuffleOpponentDeckRemaining();
        }
        break;
    case CARD_POKEMON_RETRANSFER:
    {
        bool8 moved = FALSE;
        for (u32 i = gTcgBattleState.opponentDiscardCount; i > 0 && gTcgBattleState.opponentDeckRemainingCount < DECK_SIZE; i--)
        {
            u16 rec = gTcgBattleState.opponentDiscardPile[i - 1];
            const struct TcgCardInfo *recInfo = GetTcgCardInfo(rec);
            if (recInfo && (recInfo->cardType == CARD_TYPE_POKEMON_STAGE1 || recInfo->cardType == CARD_TYPE_POKEMON_STAGE2))
            {
                for (u32 j = i - 1; j + 1 < gTcgBattleState.opponentDiscardCount; j++)
                    gTcgBattleState.opponentDiscardPile[j] = gTcgBattleState.opponentDiscardPile[j + 1];
                gTcgBattleState.opponentDiscardCount--;
                gTcgBattleState.opponentDeckRemaining[gTcgBattleState.opponentDeckRemainingCount++] = rec;
                moved = TRUE;
                break;
            }
        }
        if (!moved)
            { success = FALSE; goto opponent_trainer_done; }
        ShuffleOpponentDeckRemaining();
        DrawCardForOpponent();
        break;
    }
    case CARD_NIGHTLY_GARBAGE_RUN:
        {
            u8 moved = 0;
            u32 i = gTcgBattleState.opponentDiscardCount;
            while (i > 0 && moved < 3 && gTcgBattleState.opponentDeckRemainingCount < DECK_SIZE)
            {
                u16 rec = gTcgBattleState.opponentDiscardPile[i - 1];
                const struct TcgCardInfo *recInfo = GetTcgCardInfo(rec);
                if (!recInfo || recInfo->species == SPECIES_NONE)
                {
                    i--;
                    continue;
                }
                for (u32 j = i - 1; j + 1 < gTcgBattleState.opponentDiscardCount; j++)
                    gTcgBattleState.opponentDiscardPile[j] = gTcgBattleState.opponentDiscardPile[j + 1];
                gTcgBattleState.opponentDiscardCount--;
                gTcgBattleState.opponentDeckRemaining[gTcgBattleState.opponentDeckRemainingCount++] = rec;
                moved++;
                i = gTcgBattleState.opponentDiscardCount;
            }
            if (moved > 0)
                ShuffleOpponentDeckRemaining();
        }
        break;
    case CARD_RECYCLE:
        if (!TcgCoinFlip()
         || gTcgBattleState.opponentDiscardCount == 0
         || gTcgBattleState.opponentDeckRemainingCount >= DECK_SIZE)
            { success = FALSE; goto opponent_trainer_done; }
        PutCardOnTopOfOpponentDeck(gTcgBattleState.opponentDiscardPile[--gTcgBattleState.opponentDiscardCount]);
        break;
    case CARD_POKEDEX:
        if (!TakeTopBasicToHand(B_SIDE_OPPONENT))
            { success = FALSE; goto opponent_trainer_done; }
        break;
    case CARD_POTION:
    case CARD_SUPER_POTION:
        {
            u8 slot = FindOpponentHealTarget(cardId);
            if (slot == 0xFF)
                { success = FALSE; goto opponent_trainer_done; }
            u16 hp = GetMonData(&oppParty[slot], MON_DATA_HP);
            u16 maxHp = GetMonData(&oppParty[slot], MON_DATA_MAX_HP);
            hp += (cardId == CARD_POTION) ? 20 : 40;
            if (hp > maxHp)
                hp = maxHp;
            TcgCard_SetHp(&oppParty[slot], hp);
            if (slot == 0)
                gBattleMons[oppBattler].hp = hp;
            if (cardId == CARD_SUPER_POTION)
                DiscardEnergyFromSlot(B_SIDE_OPPONENT, slot, 1);
        }
        break;
    case CARD_FULL_HEAL:
        {
            u8 slot = FindOpponentHealTarget(cardId);
            if (slot == 0xFF)
                { success = FALSE; goto opponent_trainer_done; }
            if (slot == 0)
            {
                TcgStatus_ClearAll(oppBattler);
            }
            else
            {
                u32 zeroStatus = 0;
                SetMonData(&oppParty[slot], MON_DATA_STATUS, &zeroStatus);
            }
        }
        break;
    case CARD_POKEMON_CENTER:
        for (u8 slot = 0; slot < MAX_FIELD_POKEMON; slot++)
        {
            u16 species = GetMonData(&oppParty[slot], MON_DATA_SPECIES);
            if (species == SPECIES_NONE || GetMonData(&oppParty[slot], MON_DATA_HP) == 0)
                continue;
            u16 maxHp = GetMonData(&oppParty[slot], MON_DATA_MAX_HP);
            TcgCard_SetHp(&oppParty[slot], maxHp);
            DiscardEnergyFromSlot(B_SIDE_OPPONENT, slot, 99);
            if (slot == 0)
                gBattleMons[oppBattler].hp = maxHp;
        }
        break;
    case CARD_REVIVE:
    case CARD_MAX_REVIVE:
        for (u32 i = gTcgBattleState.opponentDiscardCount; i > 0; i--)
        {
            u16 cid = gTcgBattleState.opponentDiscardPile[i - 1];
            const struct TcgCardInfo *discInfo = GetTcgCardInfo(cid);
            if (discInfo == NULL || discInfo->cardType != CARD_TYPE_POKEMON_BASIC
             || discInfo->species == SPECIES_NONE
             || cid == CARD_MYSTERIOUS_FOSSIL || cid == CARD_CLEFAIRY_DOLL)
                continue;
            for (u8 slot = 1; slot < MAX_FIELD_POKEMON; slot++)
            {
                if (GetMonData(&oppParty[slot], MON_DATA_SPECIES) == SPECIES_NONE
                 || GetMonData(&oppParty[slot], MON_DATA_HP) == 0)
                {
                    // A revived Basic enters play this turn: its old slot
                    // state must not leak into the new card.
                    DiscardEnergyFromSlot(B_SIDE_OPPONENT, slot, 99);
                    CreateTempMonFromCardId(&oppParty[slot], cid);
                    TcgSetFieldCardStack(B_SIDE_OPPONENT, slot, cid);
                    MarkMonPlaced(B_SIDE_OPPONENT, slot);
                    TcgField_SyncSlotFromMon(B_SIDE_OPPONENT, slot);
                    if (cardId == CARD_REVIVE)
                    {
                        u16 halfHp = GetMonData(&oppParty[slot], MON_DATA_MAX_HP) / 2;
                        if (halfHp < 10)
                            halfHp = 10;
                        TcgCard_SetHp(&oppParty[slot], halfHp);
                    }
                    if (slot >= gPartiesCount[B_TRAINER_OPPONENT_A])
                        gPartiesCount[B_TRAINER_OPPONENT_A] = slot + 1;
                    for (u32 j = i - 1; j + 1 < gTcgBattleState.opponentDiscardCount; j++)
                        gTcgBattleState.opponentDiscardPile[j] = gTcgBattleState.opponentDiscardPile[j + 1];
                    gTcgBattleState.opponentDiscardCount--;
                    { success = TRUE; goto opponent_trainer_done; }
                }
            }
        }
        { success = FALSE; goto opponent_trainer_done; }
    case CARD_PLUSPOWER:
        gTcgBattleState.plusPowerBonus[oppBattler] += 10;
        break;
    case CARD_DEFENDER:
        gTcgBattleState.defenderBonus[oppBattler] += 20;
        break;
    case CARD_ENERGY_REMOVAL:
        {
            u8 slot = FindPlayerEnergySlot(1);
            if (slot == 0xFF)
                { success = FALSE; goto opponent_trainer_done; }
            DiscardEnergyFromSlot(B_SIDE_PLAYER, slot, 1);
        }
        break;
    case CARD_SUPER_ENERGY_REMOVAL:
        {
            u8 ownSlot = FindEnergySlotForSide(B_SIDE_OPPONENT, 1);
            u8 slot = FindPlayerEnergySlot(1);
            if (slot == 0xFF || ownSlot == 0xFF)
                { success = FALSE; goto opponent_trainer_done; }
            DiscardEnergyFromSlot(B_SIDE_OPPONENT, ownSlot, 1);
            DiscardEnergyFromSlot(B_SIDE_PLAYER, slot, 2);
        }
        break;
    case CARD_SWITCH:
        {
            u8 slot = FindOpponentSwitchTarget();
            if (slot == 0xFF || !TcgForceSwitchSide(B_SIDE_OPPONENT, slot))
                { success = FALSE; goto opponent_trainer_done; }
        }
        break;
    case CARD_GUST_OF_WIND:
        {
            u8 slot = FindPlayerGustTarget();
            if (slot == 0xFF || !TcgForceSwitchSide(B_SIDE_PLAYER, slot))
                { success = FALSE; goto opponent_trainer_done; }
        }
        break;
    case CARD_SCOOP_UP:
    case CARD_SUPER_SCOOP_UP:
        if (cardId == CARD_SUPER_SCOOP_UP && !TcgCoinFlip())
            break;
        // Never remove the Pokémon when its card cannot enter the hand.
        {
            u8 slot = FindOpponentScoopTarget();
            u16 cards[3];
            u8 cardCount;

            if (slot == 0xFF)
                { success = FALSE; goto opponent_trainer_done; }
            cardCount = CollectFieldSlotCards(B_SIDE_OPPONENT, slot, cards, ARRAY_COUNT(cards));
            if (cardCount == 0
             || gTcgBattleState.opponentHandCount + cardCount > 10)
                { success = FALSE; goto opponent_trainer_done; }
            for (u8 c = 0; c < cardCount; c++)
                TcgOpponentHandAdd(cards[c]);
            ZeroMonData(&oppParty[slot]);
            DiscardEnergyFromSlot(B_SIDE_OPPONENT, slot, 99);
            TcgClearFieldCardStack(B_SIDE_OPPONENT, slot);
            TcgField_SyncSlotFromMon(B_SIDE_OPPONENT, slot);
        }
        break;
    case CARD_MR_FUJI:
        {
            u8 slot;
            u16 cards[3];
            u8 cardCount;

            slot = FindOpponentScoopTarget();
            if (slot == 0xFF)
                { success = FALSE; goto opponent_trainer_done; }
            cardCount = CollectFieldSlotCards(B_SIDE_OPPONENT, slot, cards, ARRAY_COUNT(cards));
            if (cardCount == 0
             || gTcgBattleState.opponentDeckRemainingCount + cardCount > DECK_SIZE)
                { success = FALSE; goto opponent_trainer_done; }
            for (u8 c = 0; c < cardCount; c++)
                gTcgBattleState.opponentDeckRemaining[gTcgBattleState.opponentDeckRemainingCount++] = cards[c];
            ShuffleOpponentDeckRemaining();
            ZeroMonData(&oppParty[slot]);
            DiscardEnergyFromSlot(B_SIDE_OPPONENT, slot, 99);
            TcgClearFieldCardStack(B_SIDE_OPPONENT, slot);
            TcgField_SyncSlotFromMon(B_SIDE_OPPONENT, slot);
        }
        break;
    case CARD_DEVOLUTION_SPRAY:
        {
            u8 slot = 0xFF;
            if (gTcgBattleState.opponentHandCount >= 10)
                { success = FALSE; goto opponent_trainer_done; }
            for (u8 s = 0; s < MAX_FIELD_POKEMON; s++)
            {
                const struct TcgCardInfo *curInfo = GetTcgCardInfo(GetMonCardId(&oppParty[s]));
                if (GetMonData(&oppParty[s], MON_DATA_SPECIES) != SPECIES_NONE
                 && curInfo != NULL
                 && (curInfo->cardType == CARD_TYPE_POKEMON_STAGE1 || curInfo->cardType == CARD_TYPE_POKEMON_STAGE2))
                {
                    slot = s;
                    break;
                }
            }
            if (slot == 0xFF)
                { success = FALSE; goto opponent_trainer_done; }
            u16 curCard = GetMonCardId(&oppParty[slot]);
            const struct TcgCardInfo *curInfo = GetTcgCardInfo(curCard);
            u16 preCard = TcgPeekFieldUnderCard(B_SIDE_OPPONENT, slot);
            if (curInfo == NULL || preCard == 0)
                { success = FALSE; goto opponent_trainer_done; }
            ApplyCardToSlotPreservingDamage(&oppParty[slot], preCard, TRUE);
            gTcgBattleState.powerUsedThisTurn[B_SIDE_OPPONENT * PARTY_SIZE + slot] = FALSE;
            TcgPopFieldCard(B_SIDE_OPPONENT, slot);
            TcgField_SyncSlotFromMon(B_SIDE_OPPONENT, slot);
            if (gTcgBattleState.opponentHandCount < 10)
                TcgOpponentHandAdd(curCard);
            if (slot == 0)
                TcgBattlerVisual_Refresh(B_SIDE_OPPONENT, TCG_VISUAL_DEVOLVE);
        }
        break;
    case CARD_POKEMON_BREEDER:
        {
            for (u8 slot = 0; slot < MAX_FIELD_POKEMON; slot++)
            {
                const struct TcgCardInfo *basicInfo = GetTcgCardInfo(GetMonCardId(&oppParty[slot]));
                u16 basicSpecies;

                if (basicInfo == NULL
                 || basicInfo->cardType != CARD_TYPE_POKEMON_BASIC
                 || basicInfo->species == SPECIES_NONE
                 || GetMonData(&oppParty[slot], MON_DATA_HP) == 0)
                    continue;
                basicSpecies = basicInfo->species;
                if (TcgSideActiveHasPower(B_SIDE_PLAYER, 35)
                 || !CanMonEvolveThisTurn(B_SIDE_OPPONENT, slot)
                 || gTcgBattleState.fieldCardDepth[B_SIDE_OPPONENT][slot] >= 3)
                    continue;
                u16 stage1Species = FindStage1SpeciesForBasic(basicSpecies);
                if (stage1Species == SPECIES_NONE)
                    continue;
                for (u32 h = 0; h < gTcgBattleState.opponentHandCount; h++)
                {
                    u16 handCard = gTcgBattleState.opponentHand[h];
                    const struct TcgCardInfo *evoInfo = GetTcgCardInfo(handCard);
                    if (evoInfo == NULL || evoInfo->cardType != CARD_TYPE_POKEMON_STAGE2 || evoInfo->preEvoSpecies != stage1Species)
                        continue;
                    for (u32 k = h; k + 1 < gTcgBattleState.opponentHandCount; k++)
                        gTcgBattleState.opponentHand[k] = gTcgBattleState.opponentHand[k + 1];
                    gTcgBattleState.opponentHand[--gTcgBattleState.opponentHandCount] = 0;
                    ApplyCardToSlotPreservingDamage(&oppParty[slot], handCard, TRUE);
                    gTcgBattleState.powerUsedThisTurn[B_SIDE_OPPONENT * PARTY_SIZE + slot] = FALSE;
                    TcgPushFieldCard(B_SIDE_OPPONENT, slot, handCard);
                    TcgField_SyncSlotFromMon(B_SIDE_OPPONENT, slot);
                    MarkMonEvolved(B_SIDE_OPPONENT, slot);
                    TcgTriggerOnPlayPower(B_SIDE_OPPONENT, slot, handCard);
                    if (slot == 0)
                        TcgBattlerVisual_Refresh(B_SIDE_OPPONENT, TCG_VISUAL_EVOLVE);
                    success = TRUE;
                    goto opponent_trainer_done;
                }
            }
        }
        { success = FALSE; goto opponent_trainer_done; }
    case CARD_SLEEP:
        if (!TcgCoinFlip() || !TcgSideCanReceiveStatus(B_SIDE_PLAYER, 0))
            { success = FALSE; goto opponent_trainer_done; }
        {
            enum BattlerId playerBattler = GetBattlerAtPosition(B_POSITION_PLAYER_LEFT);
            TcgStatus_Set(playerBattler, STATUS1_SLEEP_TURN(2));
        }
        break;
    case CARD_IMAKUNI:
        if (!TcgSideCanReceiveStatus(B_SIDE_OPPONENT, 0))
            { success = FALSE; goto opponent_trainer_done; }
        TcgStatus_SetConfusion(oppBattler, 3);
        break;
    case CARD_GOOP_GAS_ATTACK:
        gTcgBattleState.goopGasActive[B_SIDE_PLAYER] = TRUE;
        gTcgBattleState.goopGasActive[B_SIDE_OPPONENT] = TRUE;
        gTcgBattleState.goopGasTurns = 2;
        break;
    case CARD_DIGGER:
        TcgResolveDigger(oppBattler, GetBattlerAtPosition(B_POSITION_PLAYER_LEFT));
        break;
    case CARD_LASS:
        ShuffleTrainerCardsFromHandsIntoDecks();
        break;
    case CARD_IMPOSTER_PROF_OAK:
        // TCG Pocket contract: shuffle the hand and draw 5, not the GB2 7.
        ShufflePlayerHandIntoDeck(5);
        break;
    case CARD_IMPOSTER_OAK_REVENGE:
        DiscardOpponentHandCards(1);
        ShufflePlayerHandIntoDeck(4);
        break;
    case CARD_ROCKET_SNEAK_ATTACK:
        if (!MoveTrainerCardFromHandToDeck(B_SIDE_PLAYER))
            { success = FALSE; goto opponent_trainer_done; }
        ShufflePlayerDeckRemaining();
        PlaySE(SE_SELECT);
        break;
    case CARD_THE_ROCKETS_TRAP:
        if (TcgCoinFlip())
        {
            MovePlayerHandCardsToDeck(3);
            ShufflePlayerDeckRemaining();
        }
        PlaySE(SE_SELECT);
        break;
    case CARD_POKEMON_FLUTE:
        for (u32 i = gTcgBattleState.playerDiscardCount; i > 0; i--)
        {
            u16 cid = gTcgBattleState.playerDiscardPile[i - 1];
            const struct TcgCardInfo *discInfo = GetTcgCardInfo(cid);
            if (discInfo == NULL || discInfo->cardType != CARD_TYPE_POKEMON_BASIC
             || discInfo->species == SPECIES_NONE
             || cid == CARD_MYSTERIOUS_FOSSIL || cid == CARD_CLEFAIRY_DOLL)
                continue;
            for (u8 slot = 1; slot < MAX_FIELD_POKEMON; slot++)
            {
                if (GetMonData(&gParties[B_TRAINER_PLAYER][slot], MON_DATA_SPECIES) == SPECIES_NONE
                 || GetMonData(&gParties[B_TRAINER_PLAYER][slot], MON_DATA_HP) == 0)
                {
                    DiscardEnergyFromSlot(B_SIDE_PLAYER, slot, 99);
                    CreateTempMonFromCardId(&gParties[B_TRAINER_PLAYER][slot], cid);
                    TcgSetFieldCardStack(B_SIDE_PLAYER, slot, cid);
                    MarkMonPlaced(B_SIDE_PLAYER, slot);
                    TcgField_SyncSlotFromMon(B_SIDE_PLAYER, slot);
                    UpdateTcgBenchHealthboxes();
                    if (slot >= gPartiesCount[B_TRAINER_PLAYER])
                        gPartiesCount[B_TRAINER_PLAYER] = slot + 1;
                    for (u32 j = i - 1; j + 1 < gTcgBattleState.playerDiscardCount; j++)
                        gTcgBattleState.playerDiscardPile[j] = gTcgBattleState.playerDiscardPile[j + 1];
                    gTcgBattleState.playerDiscardCount--;
                    success = TRUE;
                    goto opponent_trainer_done;
                }
            }
        }
        { success = FALSE; goto opponent_trainer_done; }
    default:
        { success = FALSE; goto opponent_trainer_done; }
    }

opponent_trainer_done:
    if (TcgTrainerRules_ShouldConsume(cardId, success))
    {
        if (info->cardType == CARD_TYPE_TRAINER_SUPPORTER)
            gTcgBattleState.supporterUsedBySide[B_SIDE_OPPONENT] = TRUE;
        RecordDiscardedCard(B_SIDE_OPPONENT, cardId);
    }
    return success;
}

bool8 ExecuteTrainerCardEffect(u16 cardId, u8 battler, u8 targetSlot)
{
    const struct TcgCardInfo *info = GetTcgCardInfo(cardId);
    bool8 success = FALSE;
    u16 choice0 = gTcgBattleState.pendingTrainerSelections[0];
    u16 choice1 = gTcgBattleState.pendingTrainerSelections[1];
    u16 choice2 = gTcgBattleState.pendingTrainerSelections[2];
    u8 choiceCount = gTcgBattleState.pendingTrainerSelectionCount;

    memset(gTcgBattleState.pendingTrainerSelections, 0,
           sizeof(gTcgBattleState.pendingTrainerSelections));
    gTcgBattleState.pendingTrainerSelectionCount = 0;
    if (!info)
        return FALSE;
    if (gTcgBattleState.trainerLockedSide[B_SIDE_PLAYER])
        return FALSE;

    if (targetSlot >= MAX_FIELD_POKEMON)
        targetSlot = 0;

    // Vileplume: Hay Fever blocks the opponent's Trainer Item cards.
    if (info->cardType == CARD_TYPE_TRAINER_ITEM && TcgSideActiveHasPower(B_SIDE_OPPONENT, 9))
        goto player_trainer_done;

    u8 opponent = battler ^ 1;

    // Supporter restriction: only 1 Supporter per turn
    if (info->cardType == CARD_TYPE_TRAINER_SUPPORTER)
    {
        if (gTcgBattleState.supporterUsedBySide[B_SIDE_PLAYER])
        {
            PlaySE(SE_FAILURE);
            goto player_trainer_done;
        }
    }

    switch (cardId)
    {
    case CARD_PROFESSOR_OAK:
        // Discard all remaining cards in the hand and draw 5 cards
        for (u32 i = 0; i < TcgHand_GetCount(); i++)
            RecordDiscardedCard(B_SIDE_PLAYER, TcgHand_GetCard(i));
        TcgHand_Reset();
        gTcgHand.scroll = 0;
        DrawCardsToPlayerHand(5);
        PlaySE(SE_SELECT);
        success = TRUE;
        break;

    case CARD_BILL:
        DrawCardsToPlayerHand(2);
        PlaySE(SE_SELECT);
        success = TRUE;
        break;

    case CARD_BILLS_TELEPORTER:
        if (!TcgCoinFlip())
        {
            PlaySE(SE_FAILURE);
            success = FALSE;
            break;
        }
        DrawCardsToPlayerHand(4);
        PlaySE(SE_SELECT);
        success = TRUE;
        break;

    case CARD_POKE_RECEIVER:
        if (!TcgCoinFlip())
        {
            PlaySE(SE_FAILURE);
            success = FALSE;
            break;
        }
        if (!TakeCardFromPlayerDeck(choice0, CHOICE_BASIC_NOT_SPECIAL, 0))
        {
            PlaySE(SE_FAILURE);
            success = FALSE;
            break;
        }
        ShufflePlayerDeckRemaining();
        PlaySE(SE_USE_ITEM);
        success = TRUE;
        break;

    case CARD_MASTER_BALL:
        // Look at the top 7 cards, take a Pokémon, then shuffle.
        success = TakeCardFromPlayerDeck(choice0, CHOICE_POKEMON, 7);
        ShufflePlayerDeckRemaining();
        PlaySE(success ? SE_SELECT : SE_FAILURE);
        break;

    case CARD_POKEMON_TRADER:
        success = TradePokemonCardWithDeck(choice0, choice1);
        if (success)
            PlaySE(SE_SELECT);
        break;

    case CARD_BILLS_PC:
        success = TakeCardFromPlayerDeck(choice0, CHOICE_EVOLUTION_POKEMON, 0);
        if (success)
            ShufflePlayerDeckRemaining();
        PlaySE(success ? SE_SELECT : SE_FAILURE);
        break;

    case CARD_MOON_STONE:
        success = TakeCardFromPlayerDeck(choice0, CHOICE_COLORLESS_EVOLUTION, 0);
        if (success)
            ShufflePlayerDeckRemaining();
        PlaySE(success ? SE_SELECT : SE_FAILURE);
        break;

    case CARD_THE_BOSSS_WAY:
        success = TakeCardFromPlayerDeck(choice0, CHOICE_DARK_EVOLUTION, 0);
        if (success)
            ShufflePlayerDeckRemaining();
        PlaySE(success ? SE_SELECT : SE_FAILURE);
        break;

    case CARD_COMPUTER_SEARCH:
        DiscardPlayerHandCards(2);
        if (!TakeCardFromPlayerDeck(choice0, CHOICE_ANY, 0))
        {
            PlaySE(SE_FAILURE);
            success = FALSE;
            break;
        }
        ShufflePlayerDeckRemaining();
        PlaySE(SE_SELECT);
        success = TRUE;
        break;

    case CARD_ITEM_FINDER:
        DiscardPlayerHandCards(2);
        if (!TakeCardFromPlayerDiscardToHand(choice0, CHOICE_ITEM, TRUE))
        {
            PlaySE(SE_FAILURE);
            success = FALSE;
            break;
        }
        PlaySE(SE_SELECT);
        success = TRUE;
        break;

    case CARD_POTION:
        {
            u16 hp = GetMonData(&sPlayerParty[targetSlot], MON_DATA_HP);
            u16 maxHp = GetMonData(&sPlayerParty[targetSlot], MON_DATA_MAX_HP);
            if (hp > 0 && hp < maxHp)
            {
                hp += 20;
                if (hp > maxHp)
                    hp = maxHp;
                TcgCard_SetHp(&sPlayerParty[targetSlot], hp);
                if (targetSlot == 0)
                    gBattleMons[battler].hp = hp;
                PlaySE(SE_USE_ITEM);
                success = TRUE;
                break;
            }
        }
        PlaySE(SE_FAILURE);
        { success = FALSE; goto player_trainer_done; }

    case CARD_SUPER_POTION:
        {
            u16 hp = GetMonData(&sPlayerParty[targetSlot], MON_DATA_HP);
            u16 maxHp = GetMonData(&sPlayerParty[targetSlot], MON_DATA_MAX_HP);
            if (hp > 0 && hp < maxHp)
            {
                hp += 40;
                if (hp > maxHp)
                    hp = maxHp;
                TcgCard_SetHp(&sPlayerParty[targetSlot], hp);
                if (targetSlot == 0)
                    gBattleMons[battler].hp = hp;
                DiscardEnergyFromSlot(B_SIDE_PLAYER, targetSlot, 1);
                PlaySE(SE_USE_ITEM);
                success = TRUE;
                break;
            }
        }
        PlaySE(SE_FAILURE);
        { success = FALSE; goto player_trainer_done; }

    case CARD_FULL_HEAL:
        {
            u32 status = GetMonData(&sPlayerParty[targetSlot], MON_DATA_STATUS);
            if (status != 0 || (targetSlot == 0 && gBattleMons[battler].volatiles.confusionTimer > 0))
            {
                if (targetSlot == 0)
                {
                    TcgStatus_ClearAll(battler);
                }
                else
                {
                    u32 zeroStatus = 0;
                    SetMonData(&sPlayerParty[targetSlot], MON_DATA_STATUS, &zeroStatus);
                }
                PlaySE(SE_USE_ITEM);
                success = TRUE;
                break;
            }
        }
        PlaySE(SE_FAILURE);
        { success = FALSE; goto player_trainer_done; }

    case CARD_PLUSPOWER:
        gTcgBattleState.plusPowerBonus[battler] += 10;
        PlaySE(SE_SELECT);
        success = TRUE;
        break;

    case CARD_DEFENDER:
        gTcgBattleState.defenderBonus[battler] += 20;
        PlaySE(SE_SELECT);
        success = TRUE;
        break;

    case CARD_ENERGY_REMOVAL:
        if (gTcgBattleState.slotEnergyCount[B_SIDE_OPPONENT][targetSlot] == 0)
        {
            PlaySE(SE_FAILURE);
            { success = FALSE; goto player_trainer_done; }
        }
        DiscardEnergyFromSlot(B_SIDE_OPPONENT, targetSlot, 1);
        PlaySE(SE_USE_ITEM);
        success = TRUE;
        break;

    case CARD_SUPER_ENERGY_REMOVAL:
        {
            u8 ownSlot = FindEnergySlotForSide(B_SIDE_PLAYER, 1);
            if (ownSlot == 0xFF
             || gTcgBattleState.slotEnergyCount[B_SIDE_OPPONENT][targetSlot] == 0)
            {
                PlaySE(SE_FAILURE);
                { success = FALSE; goto player_trainer_done; }
            }
            DiscardEnergyFromSlot(B_SIDE_PLAYER, ownSlot, 1);
            DiscardEnergyFromSlot(B_SIDE_OPPONENT, targetSlot, 2);
        }
        PlaySE(SE_USE_ITEM);
        success = TRUE;
        break;

    case CARD_SWITCH:
        {
            u32 i = targetSlot;
            if (i > 0 && i < MAX_FIELD_POKEMON
             && TcgForceSwitchSide(B_SIDE_PLAYER, i))
            {
                PlaySE(SE_SELECT);
                success = TRUE;
            }
        }
        if (!success)
        {
            PlaySE(SE_FAILURE);
            { success = FALSE; goto player_trainer_done; }
        }
        break;

    case CARD_GUST_OF_WIND:
        {
            u32 i = targetSlot;
            if (i > 0 && i < MAX_FIELD_POKEMON
             && TcgForceSwitchSide(B_SIDE_OPPONENT, i))
            {
                PlaySE(SE_SELECT);
                success = TRUE;
            }
        }
        if (!success)
        {
            PlaySE(SE_FAILURE);
            { success = FALSE; goto player_trainer_done; }
        }
        break;

    case CARD_REVIVE:
    case CARD_MAX_REVIVE:
        {
            s16 discardIndex = ChoiceFindCardIndex(gTcgBattleState.playerDiscardPile,
                                                   gTcgBattleState.playerDiscardCount,
                                                   choice0, CHOICE_BASIC_NOT_SPECIAL, 0, FALSE);
            if (discardIndex >= 0)
            {
                u16 discCid = gTcgBattleState.playerDiscardPile[discardIndex];
                for (u8 slot = 1; slot < MAX_FIELD_POKEMON; slot++)
                {
                    if (GetMonData(&sPlayerParty[slot], MON_DATA_SPECIES) == SPECIES_NONE
                     || GetMonData(&sPlayerParty[slot], MON_DATA_HP) == 0)
                    {
                        DiscardEnergyFromSlot(B_SIDE_PLAYER, slot, 99);
                        CreateTempMonFromCardId(&sPlayerParty[slot], discCid);
                        TcgSetFieldCardStack(B_SIDE_PLAYER, slot, discCid);
                        MarkMonPlaced(B_SIDE_PLAYER, slot);
                        if (cardId == CARD_REVIVE)
                        {
                            u16 halfHp = GetMonData(&sPlayerParty[slot], MON_DATA_MAX_HP) / 2;
                            if (halfHp < 10) halfHp = 10;
                            TcgCard_SetHp(&sPlayerParty[slot], halfHp);
                        }
                        if (slot >= sPlayerCount)
                            gPartiesCount[B_TRAINER_PLAYER] = slot + 1;
                        TcgField_SyncSlotFromMon(B_SIDE_PLAYER, slot);
                        ChoiceRemoveAt(gTcgBattleState.playerDiscardPile,
                                       &gTcgBattleState.playerDiscardCount, (u8)discardIndex);
                        PlaySE(SE_USE_ITEM);
                        success = TRUE;
                        break;
                    }
                }
            }
        }
        if (!success)
        {
            PlaySE(SE_FAILURE);
            goto player_trainer_done;
        }
        break;

    case CARD_POKEMON_FLUTE:
        {
            s16 discardIndex = ChoiceFindCardIndex(gTcgBattleState.opponentDiscardPile,
                                                   gTcgBattleState.opponentDiscardCount,
                                                   choice0, CHOICE_BASIC_NOT_SPECIAL, 0, FALSE);
            if (discardIndex >= 0)
            {
                u16 cid = gTcgBattleState.opponentDiscardPile[discardIndex];
                for (u8 slot = 1; slot < MAX_FIELD_POKEMON; slot++)
                {
                    if (GetMonData(&sEnemyParty[slot], MON_DATA_SPECIES) == SPECIES_NONE
                     || GetMonData(&sEnemyParty[slot], MON_DATA_HP) == 0)
                    {
                        DiscardEnergyFromSlot(B_SIDE_OPPONENT, slot, 99);
                        CreateTempMonFromCardId(&sEnemyParty[slot], cid);
                        TcgSetFieldCardStack(B_SIDE_OPPONENT, slot, cid);
                        MarkMonPlaced(B_SIDE_OPPONENT, slot);
                        TcgField_SyncSlotFromMon(B_SIDE_OPPONENT, slot);
                        UpdateTcgBenchHealthboxes();
                        if (slot >= gPartiesCount[B_TRAINER_OPPONENT_A])
                            gPartiesCount[B_TRAINER_OPPONENT_A] = slot + 1;
                        ChoiceRemoveAt(gTcgBattleState.opponentDiscardPile,
                                       &gTcgBattleState.opponentDiscardCount, (u8)discardIndex);
                        PlaySE(SE_SELECT);
                        success = TRUE;
                        break;
                    }
                }
            }
        }
        if (!success)
        {
            PlaySE(SE_FAILURE);
            goto player_trainer_done;
        }
        break;

    case CARD_GAMBLER:
        MovePlayerHandCardsToDeck(TcgHand_GetCount());
        ShufflePlayerDeckRemaining();
        gTcgHand.scroll = 0;
        if (TcgCoinFlip())
            DrawCardsToPlayerHand(8);
        else
            DrawCardsToPlayerHand(1);
        PlaySE(SE_SELECT);
        success = TRUE;
        break;

    case CARD_SCOOP_UP:
    case CARD_SUPER_SCOOP_UP:
        if (cardId == CARD_SUPER_SCOOP_UP && !TcgCoinFlip())
        {
            PlaySE(SE_FAILURE);
            success = TRUE; // Card consumed on Tails
            break;
        }
        {
            u32 i = targetSlot;
            if (i > 0 && i < MAX_FIELD_POKEMON
             && GetMonData(&sPlayerParty[i], MON_DATA_SPECIES) != SPECIES_NONE
             && GetMonData(&sPlayerParty[i], MON_DATA_HP) > 0)
            {
                u16 cards[3];
                u8 cardCount = CollectFieldSlotCards(B_SIDE_PLAYER, i, cards, ARRAY_COUNT(cards));

                if (cardCount != 0
                 && TcgHand_GetCount() + cardCount <= TCG_HAND_MAX)
                {
                    for (u8 c = 0; c < cardCount; c++)
                        TcgHand_AddCard(cards[c]);
                    ZeroMonData(&sPlayerParty[i]);
                    DiscardEnergyFromSlot(B_SIDE_PLAYER, i, 99);
                    TcgClearFieldCardStack(B_SIDE_PLAYER, i);
                    TcgField_SyncSlotFromMon(B_SIDE_PLAYER, i);
                    PlaySE(SE_SELECT);
                    success = TRUE;
                }
            }
        }
        if (!success)
        {
            PlaySE(SE_FAILURE);
            { success = FALSE; goto player_trainer_done; }
        }
        break;

    case CARD_IMAKUNI:
        if (!TcgSideCanReceiveStatus(B_SIDE_PLAYER, 0))
        {
            PlaySE(SE_FAILURE);
            success = FALSE;
            break;
        }
        TcgStatus_SetConfusion(battler, 3);
        PlaySE(SE_USE_ITEM);
        success = TRUE;
        break;

    case CARD_POKEMON_CENTER:
        gBattleMons[battler].hp = gBattleMons[battler].maxHP;
        TcgCard_SetHp(&sPlayerParty[0], gBattleMons[battler].maxHP);
        DiscardEnergyFromSlot(B_SIDE_PLAYER, 0, 99);
        for (u32 i = 1; i < MAX_FIELD_POKEMON; i++)
        {
            u16 maxHp = GetMonData(&sPlayerParty[i], MON_DATA_MAX_HP);
            if (GetMonData(&sPlayerParty[i], MON_DATA_SPECIES) != SPECIES_NONE && GetMonData(&sPlayerParty[i], MON_DATA_HP) > 0)
            {
                TcgCard_SetHp(&sPlayerParty[i], maxHp);
                DiscardEnergyFromSlot(B_SIDE_PLAYER, i, 99);
            }
        }
        PlaySE(SE_USE_ITEM);
        success = TRUE;
        break;

    case CARD_SLEEP:
        if (!TcgCoinFlip() || opponent >= gBattlersCount
         || !TcgSideCanReceiveStatus(B_SIDE_OPPONENT, 0))
        {
            PlaySE(SE_FAILURE);
            success = FALSE;
            break;
        }
        TcgStatus_Set(opponent, STATUS1_SLEEP_TURN(2));
        PlaySE(SE_USE_ITEM);
        success = TRUE;
        break;

    case CARD_DEVOLUTION_SPRAY:
        {
            u32 i = targetSlot;
            if (TcgHand_GetCount() >= TCG_HAND_MAX)
            {
                PlaySE(SE_FAILURE);
                { success = FALSE; goto player_trainer_done; }
            }
            if (i < MAX_FIELD_POKEMON)
            {
                u16 curCard = GetMonCardId(&sPlayerParty[i]);
                const struct TcgCardInfo *curInfo = GetTcgCardInfo(curCard);
                if (curInfo != NULL
                 && (curInfo->cardType == CARD_TYPE_POKEMON_STAGE1 || curInfo->cardType == CARD_TYPE_POKEMON_STAGE2)
                 && curInfo->preEvoSpecies != SPECIES_NONE)
                {
                    u16 preCard = TcgPeekFieldUnderCard(B_SIDE_PLAYER, i);
                    if (preCard != 0)
                    {
                        ApplyCardToSlotPreservingDamage(&sPlayerParty[i], preCard, TRUE);
                        gTcgBattleState.powerUsedThisTurn[B_SIDE_PLAYER * PARTY_SIZE + i] = FALSE;
                        TcgPopFieldCard(B_SIDE_PLAYER, i);
                        TcgField_SyncSlotFromMon(B_SIDE_PLAYER, i);
                        if (i == 0)
                            TcgBattlerVisual_Refresh(B_SIDE_PLAYER, TCG_VISUAL_DEVOLVE);
                        if (TcgHand_GetCount() < TCG_HAND_MAX)
                            TcgHand_AddCard(curCard);
                        PlaySE(SE_SELECT);
                        success = TRUE;
                    }
                }
            }
        }
        if (!success)
        {
            PlaySE(SE_FAILURE);
            { success = FALSE; goto player_trainer_done; }
        }
        break;

    case CARD_POKEMON_BREEDER:
        {
            u32 i = targetSlot;
            if (i < MAX_FIELD_POKEMON
             && !TcgSideActiveHasPower(B_SIDE_OPPONENT, 35)
             && CanMonEvolveThisTurn(B_SIDE_PLAYER, i)
             && gTcgBattleState.fieldCardDepth[B_SIDE_PLAYER][i] < 3)
            {
                const struct TcgCardInfo *basicInfo = GetTcgCardInfo(GetMonCardId(&sPlayerParty[i]));
                u16 stage1Species = SPECIES_NONE;

                if (basicInfo != NULL
                 && basicInfo->cardType == CARD_TYPE_POKEMON_BASIC
                 && basicInfo->species != SPECIES_NONE)
                    stage1Species = FindStage1SpeciesForBasic(basicInfo->species);
                if (stage1Species != SPECIES_NONE)
                {
                    for (u32 h = 0; h < TcgHand_GetCount(); h++)
                    {
                        u16 handCard = TcgHand_GetCard(h);
                        const struct TcgCardInfo *evoInfo = GetTcgCardInfo(handCard);
                        if (evoInfo == NULL
                         || evoInfo->cardType != CARD_TYPE_POKEMON_STAGE2
                         || evoInfo->preEvoSpecies != stage1Species)
                            continue;

                        TcgHand_RemoveAt(h);
                        ApplyCardToSlotPreservingDamage(&sPlayerParty[i], handCard, TRUE);
                        gTcgBattleState.powerUsedThisTurn[B_SIDE_PLAYER * PARTY_SIZE + i] = FALSE;
                        TcgPushFieldCard(B_SIDE_PLAYER, i, handCard);
                        TcgField_SyncSlotFromMon(B_SIDE_PLAYER, i);
                        MarkMonEvolved(B_SIDE_PLAYER, i);
                        TcgTriggerOnPlayPower(B_SIDE_PLAYER, i, handCard);
                        if (i == 0)
                            TcgBattlerVisual_Refresh(B_SIDE_PLAYER, TCG_VISUAL_EVOLVE);
                        PlaySE(SE_SELECT);
                        success = TRUE;
                        break;
                    }
                }
            }
        }
        if (!success)
        {
            PlaySE(SE_FAILURE);
            { success = FALSE; goto player_trainer_done; }
        }
        break;

    case CARD_POKEDEX:
        if (!TakeTopBasicToHand(B_SIDE_PLAYER))
        {
            PlaySE(SE_FAILURE);
            success = FALSE;
            break;
        }
        PlaySE(SE_SELECT);
        success = TRUE;
        break;

    case CARD_FOSSIL_EXCAVATION:
        success = TakeCardFromPlayerDeck(choice0, CHOICE_FOSSIL, 0)
               || TakeCardFromPlayerDiscardToHand(choice0, CHOICE_FOSSIL, FALSE);
        if (success)
            ShufflePlayerDeckRemaining();
        PlaySE(success ? SE_SELECT : SE_FAILURE);
        break;

    case CARD_POKEMON_RETRANSFER:
        {
            s16 idx = ChoiceFindCardIndex(gTcgBattleState.playerDiscardPile,
                                          gTcgBattleState.playerDiscardCount,
                                          choice0, CHOICE_EVOLUTION, 0, TRUE);
            if (idx < 0 || gTcgBattleState.playerDeckRemainingCount >= DECK_SIZE)
            {
                success = FALSE;
            }
            else
            {
                u16 evoId = gTcgBattleState.playerDiscardPile[idx];
                ChoiceRemoveAt(gTcgBattleState.playerDiscardPile,
                               &gTcgBattleState.playerDiscardCount, (u8)idx);
                gTcgBattleState.playerDeckRemaining[gTcgBattleState.playerDeckRemainingCount++] = evoId;
                ShufflePlayerDeckRemaining();
                DrawCardForPlayer();
                success = TRUE;
            }
        }
        PlaySE(success ? SE_SELECT : SE_FAILURE);
        break;

    case CARD_MAINTENANCE:
        MovePlayerHandCardsToDeck(2);
        ShufflePlayerDeckRemaining();
        DrawCardsToPlayerHand(1);
        PlaySE(SE_SELECT);
        success = TRUE;
        break;

    case CARD_RECYCLE:
        if (!TcgCoinFlip()
         || gTcgBattleState.playerDiscardCount == 0
         || gTcgBattleState.playerDeckRemainingCount >= DECK_SIZE)
        {
            PlaySE(SE_FAILURE);
            success = FALSE;
            break;
        }
        success = PutChosenPlayerDiscardOnTopDeck(choice0, CHOICE_ANY);
        PlaySE(success ? SE_SELECT : SE_FAILURE);
        break;

    case CARD_NIGHTLY_GARBAGE_RUN:
        {
            u8 moved = 0;

            if (choiceCount > 0)
            {
                const u16 chosen[3] = { choice0, choice1, choice2 };
                for (u8 c = 0; c < choiceCount && c < TCG_TRAINER_MAX_SELECTIONS; c++)
                {
                    if (chosen[c] == 0)
                        continue;
                    s16 idx = ChoiceFindCardIndex(gTcgBattleState.playerDiscardPile,
                                                  gTcgBattleState.playerDiscardCount,
                                                  chosen[c], CHOICE_POKEMON, 0, FALSE);
                    if (idx < 0 || gTcgBattleState.playerDeckRemainingCount >= DECK_SIZE)
                        continue;
                    {
                        u16 rec = gTcgBattleState.playerDiscardPile[idx];
                        ChoiceRemoveAt(gTcgBattleState.playerDiscardPile,
                                       &gTcgBattleState.playerDiscardCount, (u8)idx);
                        gTcgBattleState.playerDeckRemaining[gTcgBattleState.playerDeckRemainingCount++] = rec;
                        moved++;
                    }
                }
            }
            else
            {
                u32 i = gTcgBattleState.playerDiscardCount;
                while (i > 0 && moved < 3 && gTcgBattleState.playerDeckRemainingCount < DECK_SIZE)
                {
                    u16 rec = gTcgBattleState.playerDiscardPile[i - 1];
                    const struct TcgCardInfo *recInfo = GetTcgCardInfo(rec);
                    if (!recInfo || recInfo->species == SPECIES_NONE)
                    {
                        i--;
                        continue;
                    }
                    for (u32 j = i - 1; j + 1 < gTcgBattleState.playerDiscardCount; j++)
                        gTcgBattleState.playerDiscardPile[j] = gTcgBattleState.playerDiscardPile[j + 1];
                    gTcgBattleState.playerDiscardCount--;
                    gTcgBattleState.playerDeckRemaining[gTcgBattleState.playerDeckRemainingCount++] = rec;
                    moved++;
                    i = gTcgBattleState.playerDiscardCount;
                }
            }
            if (moved > 0)
                ShufflePlayerDeckRemaining();
            PlaySE(moved > 0 ? SE_SELECT : SE_FAILURE);
            success = moved > 0;
        }
        break;

    case CARD_CHALLENGE:
        if (gTcgBattleState.slotEnergyCount[B_SIDE_OPPONENT][0] > 0)
            DiscardEnergyFromSlot(B_SIDE_OPPONENT, 0, 1);
        else
            DrawCardsToPlayerHand(2);
        PlaySE(SE_SELECT);
        success = TRUE;
        break;
    case CARD_HERE_COMES_TEAM_ROCKET:
        {
            u8 dark = CountDarkPokemonInPlay(B_SIDE_PLAYER);
            DrawCardsToPlayerHand(dark == 0 ? 1 : (dark > 4 ? 4 : dark));
        }
        PlaySE(SE_SELECT);
        success = TRUE;
        break;

    case CARD_COMPUTER_ERROR:
        DrawCardsToPlayerHand(5);
        for (u8 i = 0; i < 5; i++)
            DrawCardForOpponent();
        PlaySE(SE_SELECT);
        success = TRUE;
        break;

    case CARD_MR_FUJI:
        {
            u32 i = targetSlot;
            if (i > 0 && i < MAX_FIELD_POKEMON
             && GetMonData(&sPlayerParty[i], MON_DATA_SPECIES) != SPECIES_NONE
             && GetMonData(&sPlayerParty[i], MON_DATA_HP) > 0)
            {
                u16 cards[3];
                u8 cardCount = CollectFieldSlotCards(B_SIDE_PLAYER, i, cards, ARRAY_COUNT(cards));

                if (cardCount != 0
                 && gTcgBattleState.playerDeckRemainingCount + cardCount <= DECK_SIZE)
                {
                    for (u8 c = 0; c < cardCount; c++)
                        gTcgBattleState.playerDeckRemaining[gTcgBattleState.playerDeckRemainingCount++] = cards[c];
                    ShufflePlayerDeckRemaining();
                    ZeroMonData(&sPlayerParty[i]);
                    DiscardEnergyFromSlot(B_SIDE_PLAYER, i, 99);
                    TcgClearFieldCardStack(B_SIDE_PLAYER, i);
                    TcgField_SyncSlotFromMon(B_SIDE_PLAYER, i);
                    PlaySE(SE_SELECT);
                    success = TRUE;
                }
            }
        }
        if (!success)
        {
            PlaySE(SE_FAILURE);
            { success = FALSE; goto player_trainer_done; }
        }
        break;

    case CARD_GOOP_GAS_ATTACK:
        gTcgBattleState.goopGasActive[B_SIDE_PLAYER] = TRUE;
        gTcgBattleState.goopGasActive[B_SIDE_OPPONENT] = TRUE;
        gTcgBattleState.goopGasTurns = 2;
        PlaySE(SE_USE_ITEM);
        success = TRUE;
        break;

    case CARD_DIGGER:
        TcgResolveDigger(battler, opponent);
        PlaySE(SE_USE_ITEM);
        success = TRUE;
        break;

    case CARD_LASS:
        ShuffleTrainerCardsFromHandsIntoDecks();
        PlaySE(SE_SELECT);
        success = TRUE;
        break;

    case CARD_IMPOSTER_PROF_OAK:
        ShuffleOpponentHandIntoDeck(5);
        PlaySE(SE_SELECT);
        success = TRUE;
        break;

    case CARD_IMPOSTER_OAK_REVENGE:
        DiscardPlayerHandCards(1);
        ShuffleOpponentHandIntoDeck(4);
        PlaySE(SE_SELECT);
        success = TRUE;
        break;

    case CARD_ROCKET_SNEAK_ATTACK:
        if (!MoveTrainerCardFromHandToDeck(B_SIDE_OPPONENT))
        {
            PlaySE(SE_FAILURE);
            success = FALSE;
            break;
        }
        ShuffleOpponentDeckRemaining();
        PlaySE(SE_SELECT);
        success = TRUE;
        break;

    case CARD_THE_ROCKETS_TRAP:
        if (TcgCoinFlip())
        {
            MoveOpponentHandCardsToDeck(3);
            ShuffleOpponentDeckRemaining();
        }
        PlaySE(SE_SELECT);
        success = TRUE;
        break;

    default:
        PlaySE(SE_SELECT);
        success = TRUE;
        break;
    }

player_trainer_done:
    if (TcgTrainerRules_ShouldConsume(cardId, success))
    {
        if (info->cardType == CARD_TYPE_TRAINER_SUPPORTER)
            gTcgBattleState.supporterUsedBySide[B_SIDE_PLAYER] = TRUE;
        RecordDiscardedCard(B_SIDE_PLAYER, cardId);
    }

    return success;
}
