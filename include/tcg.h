#ifndef GUARD_TCG_H
#define GUARD_TCG_H

#include "global.h"
#include "constants/items.h"
#include "constants/moves.h"
#include "constants/battle_move_effects.h"
#include "constants/tcg_cards.h"

// TCG diagnostic logging. Compiled out by default: the format strings and
// call sites disappear, so a normal ROM carries no log text or mGBA traffic.
// Enable on demand with:
//     make firered -j12 TCG_DEBUG_LOGS=1
// The [TCG-HANG] watchdog and the [TCG-OPP]/[TCG-MSG]/[TCG-ACT] traces then
// appear in mGBA's Tools -> View Logs -> Error tab.
#ifndef TCG_DEBUG_LOGS
#define TCG_DEBUG_LOGS 0
#endif

#if TCG_DEBUG_LOGS
#include "gba/isagbprint.h"
#define TCG_LOG(...) DebugPrintfLevel(MGBA_LOG_ERROR, __VA_ARGS__)
#else
#define TCG_LOG(...) ((void)0)
#endif

// Retreat is not a real card attack. U-turn provides a distinct switch-out
// animation, so Teleport remains available for cards that actually use it.
#define MOVE_RETREAT MOVE_U_TURN

// 1-to-1 Move Effect Mappings to Existing Vanilla Move Effects (using BattleScript_EffectHit)
#define EFFECT_TCG_COIN_DAMAGE_BONUS     EFFECT_FUSION_COMBO
#define EFFECT_TCG_SELF_DAMAGE_COIN      EFFECT_RECOIL_IF_MISS
#define EFFECT_TCG_DISCARD_USER_ENERGY   EFFECT_PUNISHMENT
#define EFFECT_TCG_DISCARD_TARGET_ENERGY EFFECT_ACROBATICS
#define EFFECT_TCG_BENCH_SNIPER          EFFECT_SNIPE_SHOT
#define EFFECT_TCG_SHIELD_NEXT_TURN      EFFECT_BODY_PRESS
#define EFFECT_TCG_HEAL_USER             EFFECT_POPULATION_BOMB
#define EFFECT_TCG_DISABLE_MOVE          EFFECT_REVELATION_DANCE
#define EFFECT_TCG_BLIND_TARGET          EFFECT_TERRAIN_PULSE
#define EFFECT_TCG_DAMAGE_MULTI_COIN     EFFECT_RETALIATE
#define EFFECT_TCG_SELF_DAMAGE_FIXED     EFFECT_LASH_OUT
#define EFFECT_TCG_DRAW_CARD             EFFECT_GRASSY_GLIDE
#define EFFECT_TCG_SCALING_ENERGY        EFFECT_ROUND
#define EFFECT_TCG_SCALING_BENCH         EFFECT_ECHOED_VOICE
#define EFFECT_TCG_SCALING_DAMAGE_SELF   EFFECT_BOLT_BEAK
#define EFFECT_TCG_SCALING_DAMAGE_TARGET EFFECT_PSYSHOCK
#define EFFECT_TCG_PLUS_20_NEXT_TURN     EFFECT_HYDRO_STEAM
#define EFFECT_TCG_COIN_OR_NOTHING       EFFECT_TRUMP_CARD
#define EFFECT_TCG_DISCARD_ALL_ENERGY    EFFECT_STORED_POWER
#define EFFECT_TCG_SWITCH_OPPONENT       EFFECT_RAGE_FIST
#define EFFECT_TCG_INFLICT_POISON        EFFECT_CORROSIVE_GAS
#define EFFECT_TCG_INFLICT_SLEEP         EFFECT_DARK_VOID
#define EFFECT_TCG_INFLICT_PARALYSIS     EFFECT_TAR_SHOT
#define EFFECT_TCG_INFLICT_CONFUSION     EFFECT_CONFUSE
#define EFFECT_TCG_INFLICT_BURN          EFFECT_BEAK_BLAST
#define EFFECT_TCG_MULTI_COIN_HIT        EFFECT_TCG_DAMAGE_MULTI_COIN
#define EFFECT_TCG_FORCE_SWITCH          EFFECT_TCG_SWITCH_OPPONENT
#define EFFECT_TCG_SELFDESTRUCT          EFFECT_TCG_SELF_DAMAGE_FIXED
#define EFFECT_TCG_ENERGY_BOOST          EFFECT_TCG_SCALING_ENERGY
#define EFFECT_TCG_RAGE_DAMAGE_BOOST     EFFECT_TCG_SCALING_DAMAGE_SELF

// Deferred hand actions that must finish through the unified field selector.
#define TCG_FIELD_ACTION_NONE           0
#define TCG_FIELD_ACTION_PLACE_BASIC    1
#define TCG_FIELD_ACTION_EVOLVE         2
#define TCG_FIELD_ACTION_SETUP_ACTIVE   3
#define TCG_FIELD_ACTION_TRAINER_TARGET 4
#define TCG_FIELD_ACTION_PROMOTE_ACTIVE 5
#define TCG_FIELD_ACTION_RETREAT        6

#define TCG_EVOLVE_OK                   0
#define TCG_EVOLVE_NO_TARGET            1
#define TCG_EVOLVE_NO_MATCH             2
#define TCG_EVOLVE_FIRST_TURN           3
#define TCG_EVOLVE_SAME_TURN            4
#define TCG_EVOLVE_ALREADY_EVOLVED      5
#define TCG_EVOLVE_POWER_BLOCKED        6

// 1-to-1 Trainer Item & Supporter Mappings to Existing Vanilla Items
#define ITEM_TCG_PROF_OAK                ITEM_LINKING_CORD
#define ITEM_TCG_BILL                    ITEM_EXP_SHARE
#define ITEM_TCG_SWITCH                  ITEM_EJECT_BUTTON
#define ITEM_TCG_GUST_OF_WIND            ITEM_FLOAT_STONE
#define ITEM_TCG_ENERGY_REMOVAL          ITEM_ENERGY_ROOT
#define ITEM_TCG_SUPER_ENERGY_REMOVAL    ITEM_ENERGY_POWDER
#define ITEM_TCG_PLUSPOWER               ITEM_X_ATTACK
#define ITEM_TCG_DEFENDER                ITEM_X_DEFENSE
#define ITEM_TCG_SCOOP_UP                ITEM_EJECT_PACK
#define ITEM_TCG_SUPER_SCOOP_UP          ITEM_AIR_BALLOON
#define ITEM_TCG_COMPUTER_SEARCH         ITEM_UPGRADE
#define ITEM_TCG_GAMBLER                 ITEM_LUCKY_EGG
#define ITEM_TCG_MAINTENANCE             ITEM_LEFTOVERS
#define ITEM_TCG_ITEM_FINDER             ITEM_SCOPE_LENS
#define ITEM_TCG_DEVOLUTION_SPRAY        ITEM_EVERSTONE
#define ITEM_TCG_CLEFAIRY_DOLL           ITEM_POKE_DOLL
#define ITEM_TCG_MYSTERIOUS_FOSSIL       ITEM_ROOT_FOSSIL
#define ITEM_TCG_POKEMON_TRADER          ITEM_CLEANSE_TAG
#define ITEM_TCG_POKEMON_BREEDER         ITEM_RARE_CANDY
#define ITEM_TCG_POKEMON_CENTER          ITEM_FULL_RESTORE
#define ITEM_TCG_LASS                    ITEM_DESTINY_KNOT
#define ITEM_TCG_MR_FUJI                 ITEM_SACRED_ASH
#define ITEM_TCG_IMPOSTER_PROF_OAK       ITEM_ODD_INCENSE
#define ITEM_TCG_IMPOSTER_OAK_REVENGE    ITEM_SMOKE_BALL
#define ITEM_TCG_RECYCLE                 ITEM_ETHER
#define ITEM_TCG_NIGHTLY_GARBAGE_RUN     ITEM_RELIC_VASE
#define ITEM_TCG_ROCKET_SNEAK_ATTACK     ITEM_BLACK_GLASSES
#define ITEM_TCG_HERE_COMES_TEAM_ROCKET  ITEM_RAZOR_CLAW
#define ITEM_TCG_ROCKET_TRAP             ITEM_IRON_BALL
#define ITEM_TCG_BOSS_WAY                ITEM_DARK_MEMORY
#define ITEM_TCG_GOOP_GAS_ATTACK         ITEM_TOXIC_ORB
#define ITEM_TCG_BILLS_TELEPORTER        ITEM_AMULET_COIN
#define ITEM_TCG_BILLS_PC                ITEM_DUBIOUS_DISC
#define ITEM_TCG_CHALLENGE               ITEM_BLACK_BELT
#define ITEM_TCG_SLEEP                   ITEM_AWAKENING
#define ITEM_TCG_COMPUTER_ERROR          ITEM_RED_CARD
#define ITEM_TCG_DIGGER                  ITEM_SOFT_SAND
#define ITEM_TCG_FOSSIL_EXCAVATION       ITEM_CLAW_FOSSIL
#define ITEM_TCG_IMAKUNI                 ITEM_FOCUS_BAND
#define ITEM_TCG_POKEMON_RETRANSFER      ITEM_METAL_COAT
#define ITEM_TCG_POKE_RECEIVER           ITEM_LIGHT_BALL
#define ITEM_TCG_POKEDEX                 ITEM_DEEP_SEA_TOOTH
#define ITEM_TCG_MASTER_RECEIVER         ITEM_DEEP_SEA_SCALE
#define ITEM_TCG_POKEMON_FLUTE           ITEM_BLUE_FLUTE

enum TcgCardType {
    CARD_TYPE_POKEMON_BASIC,
    CARD_TYPE_POKEMON_STAGE1,
    CARD_TYPE_POKEMON_STAGE2,
    CARD_TYPE_TRAINER_ITEM,
    CARD_TYPE_TRAINER_SUPPORTER,
};

enum TcgEnergyType {
    ENERGY_GRASS,     // 'G'
    ENERGY_FIRE,      // 'R' (Red / Fire)
    ENERGY_WATER,     // 'W'
    ENERGY_LIGHTNING, // 'L'
    ENERGY_PSYCHIC,   // 'P'
    ENERGY_FIGHTING,  // 'F' (Fighting)
    ENERGY_DARKNESS,  // 'D'
    ENERGY_METAL,     // 'M'
    ENERGY_COLORLESS, // 'C'
    NUM_ENERGY_TYPES
};

struct TcgAttackCost {
    u8 energyCount[NUM_ENERGY_TYPES];
};

struct TcgCardInfo {
    u16 cardId;              // Internal database ID (unique across all cards)
    u8 setCode;              // ASCII set code shown in the card number, e.g. 'B'
    u8 setNumber;            // 1-based number within that set
    const u8 *name;
    u16 species;             // Associated Gen 3 species (SPECIES_NONE for trainers)
    u16 preEvoSpecies;       // Required pre-evolution species on field (Stage 1/2)
    u16 equivItemId;         // Equivalent overworld / bag item ID (e.g. ITEM_POTION)
    u8 cardType;             // enum TcgCardType
    u8 energyType;           // Elemental energy type of the card
    u8 weaknessType;         // Elemental weakness type (+20 damage)
    u8 retreatCost;          // Retreat cost in colorless energy
    u16 maxHp;               // Fixed card HP
    u16 pokemonPowerId;      // Pokémon Power ID (occupies Slot 1 if != 0)
    const u8 *powerName;     // Pokémon Power name
    const u8 *powerDescription; // Pokémon Power 2-line description
    u16 move1;               // Move 1
    u16 move2;               // Move 2
    u8 move1Damage;          // Flat card attack 1 damage
    u8 move2Damage;          // Flat card attack 2 damage
    u16 move1Effect;         // Specific TCG move 1 effect (EFFECT_TCG_* or status)
    u16 move2Effect;         // Specific TCG move 2 effect (EFFECT_TCG_* or status)
    const u8 *move1Name;     // Card-specific attack 1 name
    const u8 *move1Description; // Card-specific attack 1 description
    const u8 *move2Name;     // Card-specific attack 2 name
    const u8 *move2Description; // Card-specific attack 2 description
    struct TcgAttackCost move1Cost;
    struct TcgAttackCost move2Cost;
    u8 encounterWeight;      // Wild encounter rarity weight (lower = rarer)
    bool8 isRareShiny;       // TRUE: renders shiny sprite & awards 2 prize points
    const u8 *description;
};

#define DECK_SIZE 20
#define TCG_DECK_SIZE DECK_SIZE
#define MAX_CUSTOM_DECKS 14
#define MAX_DEFAULT_DECKS 32
#define MAX_FIELD_POKEMON 4

// Default decks may use 16 visible name characters (17 bytes including EOS).
// Custom decks keep struct TcgDeck's original 16-byte name field so the
// SaveBlock1 layout stays unchanged.
#define DEFAULT_DECK_NAME_LENGTH 16

struct TcgDefaultDeck {
    u8 name[DEFAULT_DECK_NAME_LENGTH + 1];
    u8 wallpaper;
    u16 cards[DECK_SIZE];
};

#define DEFAULT_DECK_BULBASAUR  0
#define DEFAULT_DECK_CHARMANDER 2
#define DEFAULT_DECK_SQUIRTLE   4

enum TcgPcStorageMode {
    TCG_PC_MODE_VIEW_ONLY = 0,
    TCG_PC_MODE_CURRENT_DECK,
    TCG_PC_MODE_DEFAULT_DECKS,
    TCG_PC_MODE_CUSTOM_DECKS,
};

// Explicit TCG battle lifecycle. The opening Active choice is its own phase so
// the intro never depends on a party-menu side effect or a restore fallback.
enum TcgBattlePhase {
    TCG_PHASE_INTRO = 0,      // Intro text and send-out animations
    TCG_PHASE_CHOOSE_ACTIVE,  // Waiting for the opening Basic from the hand party menu
    TCG_PHASE_BATTLE,         // Normal turn loop
};

struct TcgBattleState {
    u8 playerPrizePoints;
    u8 opponentPrizePoints;
    u8 playerPrizeTarget;
    u8 opponentPrizeTarget;
    u8 playerDeckEnergyTypes[NUM_ENERGY_TYPES];
    u8 numPlayerDeckEnergyTypes;
    u8 opponentDeckEnergyTypes[NUM_ENERGY_TYPES];
    u8 numOpponentDeckEnergyTypes;
    u8 lastGeneratedEnergyType[NUM_BATTLE_SIDES];
    u8 nextGeneratedEnergyType[NUM_BATTLE_SIDES];
    u8 activeEnergyCount[MAX_BATTLERS_COUNT];
    u8 slotEnergyCount[NUM_BATTLE_SIDES][PARTY_SIZE];
    u8 slotEnergyByType[NUM_BATTLE_SIDES][PARTY_SIZE][NUM_ENERGY_TYPES];
    u8 retreatedThisTurn:1;
    u8 firstTurnFirstPlayer:1;
    u8 activeMonPlaced:1;
    u8 opponentActiveRevealed:1;     // Rival Active sprite/healthbox already sent out
    u8 opponentOpeningTurnActive:1;  // Opponent is running the pre-setup Turn 1
    u8 opponentOpeningTurnDone:1;    // Opponent pre-setup Turn 1 finished
    u8 phase;                       // enum TcgBattlePhase
    u8 pendingFaintAnimMask;        // Battlers awaiting the TCG switch-in script
    u8 pendingPromotionSide;        // Player awaiting manual KO promotion, 0xFF if none
    u8 pendingPromotionSlot;        // Selected Bench slot, 0xFF until confirmed
    u8 currentTurnSide;             // B_SIDE_PLAYER or B_SIDE_OPPONENT
    u8 turnStarted;                 // Set once per side turn (draw + energy already done)
    u8 energyAttachedSide;          // Side that attached its turn energy, 0xFF if none
    u8 energyAvailable[NUM_BATTLE_SIDES]; // Generated but not attached yet
    u8 supporterUsedBySide[NUM_BATTLE_SIDES];
    u8 lastAttachedEnergyType[NUM_BATTLE_SIDES];
    u8 opponentBasicsPlayedThisTurn;
    u8 turnMonPlaced[PARTY_SIZE * 2];
    u8 turnMonEvolved[PARTY_SIZE * 2];
    // Evolution under-card stack for each field slot (Basic -> Stage 1 -> Stage 2).
    u16 fieldCardStack[NUM_BATTLE_SIDES][MAX_FIELD_POKEMON][3];
    u8 fieldCardDepth[NUM_BATTLE_SIDES][MAX_FIELD_POKEMON];
    bool8 powerUsedThisTurn[PARTY_SIZE * 2];
    bool8 goopGasActive[NUM_BATTLE_SIDES];
    u8 goopGasTurns;
    bool8 wildOpeningEnergyDone;
    u16 opponentHand[10];
    u8 opponentHandCount;
    u16 playerDeckRemaining[DECK_SIZE];
    u8 playerDeckRemainingCount;
    u16 opponentDeckRemaining[DECK_SIZE];
    u8 opponentDeckRemainingCount;
    u16 playerDiscardPile[DECK_SIZE];
    u8 playerDiscardCount;
    u16 opponentDiscardPile[DECK_SIZE];
    u8 opponentDiscardCount;
    u8 plusPowerBonus[MAX_BATTLERS_COUNT];
    u8 defenderBonus[MAX_BATTLERS_COUNT];
    u8 fossilBonus[NUM_BATTLE_SIDES];
    u8 blindTarget[MAX_BATTLERS_COUNT];
    u16 pendingTrainerCard;
    u8 pendingTrainerTarget;
    u16 pendingPlacedCard;
    u8 pendingPlacedSlot;
    u16 pendingFieldCard;
    u8 pendingFieldAction;
    u8 pendingSwitchDamageSide;
    u8 pendingSwitchDamageSlot;
    u8 pendingSwitchDamageAmount;
    u8 pendingFinalBeamSide;
    u8 pendingFinalBeamSlot;
    u8 pendingFinalBeamAmount;
    u8 pendingPlayerPrizes;      // Prizes won since the last player turn message
    u8 pendingOpponentPrizes;    // Prizes won by the foe since the last player turn
    u8 pendingPlayerAllPrizes;   // Player reached the prize target
    u8 pendingOpponentAllPrizes; // Opponent reached the prize target
    u8 pcStorageMode;
    u8 pcDefaultBox;             // Independently remembered Default Decks box
    u8 pcCustomBox;              // Independently remembered Custom Decks box
    u8 selectedFieldSide;
    u8 selectedFieldSlot;
    u8 fieldTargetBlinkState;
};

extern struct TcgBattleState gTcgBattleState;
extern const struct TcgCardInfo gTcgCards[];
extern const u16 gTcgCardCount;
extern const struct TcgDefaultDeck gDefaultDecks[MAX_DEFAULT_DECKS];
extern const u16 gDefaultDeckCount;
extern const struct TcgDeck gThematicDecks[];
extern const u16 gThematicDeckCount;

const struct TcgCardInfo *GetTcgCardInfo(u16 cardId);
const struct TcgCardInfo *GetTcgTrainerCardForItem(u16 itemId);
bool8 Tcg_IsWildBattle(void);
void CreateTempMonFromCardId(struct Pokemon *mon, u16 cardId);
u16 GetMonCardId(const struct Pokemon *mon);
void SetMonCardId(struct Pokemon *mon, u16 cardId);
u16 GetCardIdFromSpecies(u16 species);
u16 GetRandomCardIdFromSpecies(u16 species);
u16 GetCardIdFromItemId(u16 itemId);
u8 *TcgFormatCardNumber(u16 cardId, u8 *dest);

u16 GetCardQuantityInBag(u16 cardId);
u16 CountCardIdInDeck(const struct TcgDeck *deck, u16 cardId);
bool8 ValidateDeck(const struct TcgDeck *deck);
bool8 ValidateDefaultDeck(const struct TcgDefaultDeck *deck);
void InitTcgSaveData(void);
u16 GetTcgFollowerSpecies(void);
void SetTcgFollowerSpecies(u16 species);
bool8 GetTcgFollowerMon(struct Pokemon *mon);
void TcgPokedex_MarkSeenCard(u16 cardId);
void TcgPokedex_MarkOwnedCard(u16 cardId);
void SyncTcgPokedexFlags(void);
void TcgBattle_NormalizeFormat(void);
void InitTcgBattleState(void);
void BeginTcgTurn(u8 side);
void GenerateTurnEnergy(u8 side);
void RunPokemonCheckup(void);
bool8 CanMonEvolveThisTurn(u8 side, u8 slot);
void MarkMonEvolved(u8 side, u8 slot);
void MarkMonPlaced(u8 side, u8 slot);
bool8 CanSideRetreatThisTurn(u8 side);
bool8 CanPlayerRetreatThisTurn(void);
u8 GetTcgRetreatCost(u8 side);
bool8 TcgSideHasPowerOnField(u8 side, u16 powerId);
bool8 TcgToxicGasActive(void);
bool8 TcgSideCanReceiveStatus(u8 side, u8 slot);
bool32 TcgCoinFlip(void);
void BuildTemporaryTrainerDeck(u16 trainerId, struct TcgDeck *destDeck);
void UnlockGymLeaderDeck(u16 trainerId);
void GiveStarterDeck(u8 starterNum);
void Script_GiveStarterDeck(void);
bool8 ExecuteTrainerCardEffect(u16 cardId, u8 battler, u8 targetSlot);
bool8 ExecuteOpponentTrainerCardEffect(u16 cardId);
u8 TcgTrainerCards_GetOpponentHealTarget(u16 cardId);
bool8 ExecutePokemonPower(u16 cardId, u8 slot, u8 battler);
// Central effect precondition for manually activatable Pokémon Powers. Used by
// the FIGHT menu (gray state), the player action handler, the rival AI and the
// execution guard so all three stay in lockstep.
bool8 TcgPower_CanActivate(u8 side, u8 slot, u16 powerId);
const u8 *TcgPower_GetBlockText(u16 powerId);
u8 TcgPowerAnimation(u16 powerId);
void TcgTriggerOnPlayPower(u8 side, u8 slot, u16 cardId);
bool8 TcgPowerIsManuallyActivatable(u16 powerId);
bool8 TcgSideActiveHasPower(u8 side, u16 powerId);
u8 GetTcgPlayerRetreatCost(void);
bool8 HasEnoughEnergyForAttack(u8 side, u8 slot, const struct TcgAttackCost *cost);
const struct TcgAttackCost *GetTcgMoveCost(const struct TcgCardInfo *info, u8 moveSlot);
// Central effect precondition for 0-damage attacks. Damage attacks always pass.
bool8 TcgMove_CanUse(u8 side, const struct TcgCardInfo *info, u8 moveSlot);
u8 GetTcgBestAffordableMove(u8 side, u8 slot, u16 *outDamage);
void AttachTurnEnergyToSlot(u8 side, u8 slot);
void DiscardEnergyFromSlot(u8 side, u8 slot, u8 count);
void SwapSlotEnergies(u8 side, u8 slotA, u8 slotB);
void RecordDiscardedCard(u8 side, u16 cardId);
void TcgHandleDirectFaints(void);
bool8 Tcg_ResolveFaints(bool8 queueAnimation);
bool32 Tcg_HandleFaintedMonActions(void);
bool8 TcgPromotion_IsPending(void);
bool8 TcgPromotion_SelectBenchSlot(u8 slot);
bool8 TcgPromotion_ContinueFaint(void);
bool8 TcgPlayer_StartFaintPromotionSelection(void);
void TcgApplyPendingSwitchDamage(void);
void TcgHandleManualRetreatTriggers(u8 side, u8 retreatedSlot);
bool8 TcgForceSwitchSide(u8 side, u8 benchSlot);
void TcgPlayer_ResumeController(enum BattlerId battler);
void TcgOpponent_StartOpeningTurn(enum BattlerId battler);
bool32 TcgOpponent_OpeningTurnDone(void);
void TcgOpponent_EngineActionConsumed(void);
bool8 TcgReturnSlotToHand(u8 side, u8 slot);
void TcgField_CompleteSwitch(u8 side);
s8 GetTcgPuppetMasterHypnoSlot(u8 side);
const struct TcgCardInfo *GetTcgEffectiveBattleCard(u8 battler);
bool8 TcgMove_IsDamaging(enum BattlerId battler, enum Move move);
bool8 TcgMove_HasTcgEffect(enum BattlerId battler, enum Move move);
bool8 TcgMove_IsCardMove(enum BattlerId battler, enum Move move);
bool8 TcgMove_UsesCardEffect(enum BattlerId battler, enum Move move);
const u8 *TcgMove_GetBattleScript(enum BattlerId battler, enum Move move);
void TcgStatus_Reset(void);
void TcgStatus_Set(enum BattlerId battler, u32 status);
void TcgStatus_Clear(enum BattlerId battler, u32 status);
void TcgStatus_ClearAll(enum BattlerId battler);
void TcgStatus_SyncFromParty(enum BattlerId battler);
void TcgStatus_SetConfusion(enum BattlerId battler, u8 turns);
void TcgClearBattlerEffects(enum BattlerId battler);
void Tcg_ShowBattlerText(enum BattlerId battler, const u8 *suffix);
bool32 TcgCoinFlipDeferred(void);
void TcgEffect_ShowText(const u8 *text, bool8 deferred);
void TcgEffect_ShowDraw(u8 side, u8 count, bool8 deferred);
void TcgEffect_ShowHeal(u8 side, u8 slot, u16 amount, bool8 deferred);
void TcgEffect_ShowEnergyDiscard(u8 side, u8 slot, u8 count, bool8 deferred);
void TcgEffect_ShowEnergyAttach(u8 side, u8 slot, u8 count, bool8 deferred);
void TcgEffect_ShowBenchDamage(u8 side, u8 slot, u16 amount, bool8 deferred);
void TcgEffect_ShowSwitch(u8 side, u8 slot, bool8 deferred);
void TcgEffect_ShowProtection(u8 side, u8 slot, bool8 deferred);
void TcgEffect_ShowDisable(u8 side, u8 slot, bool8 deferred);
void TcgEffect_ShowBlind(u8 side, u8 slot, bool8 deferred);
void TcgEffect_ShowSelfDamage(u8 side, u8 slot, u16 amount, bool8 deferred);
void TcgEffect_ShowBoost(u8 side, u8 slot, u16 amount, bool8 deferred);
void TcgEffect_ShowStatus(u8 side, u8 slot, const u8 *suffix, bool8 deferred);
void TcgEffect_ShowNoEffect(u8 side, u8 slot, bool8 deferred);
void TcgRefreshPuppetMasterMoves(void);
void TcgSetFieldCardStack(u8 side, u8 slot, u16 cardId);
void TcgPushFieldCard(u8 side, u8 slot, u16 cardId);
u16 TcgPopFieldCard(u8 side, u8 slot);
u16 TcgPeekFieldUnderCard(u8 side, u8 slot);
void TcgClearFieldCardStack(u8 side, u8 slot);
bool8 DrawCardForPlayer(void);
bool8 DrawCardForOpponent(void);
void SyncBattlerStructFromPartyMon(u8 battler);
void EnsureStarterDeckCardsInBag(void);
void SyncCurrentDeckToBox0(void);
void SyncDefaultDecksToBoxes(void);
void SyncCustomDecksToBoxes(void);
void SaveBoxesToCustomDecks(void);
u8 GetUnlockedDefaultDeckIndexForBox(u8 boxId);
bool8 CanBuildDefaultDeck(u8 deckIndex);
bool8 CanBuildCustomDeck(const struct TcgDeck *deck);
bool8 TryAddCardToCustomDeckBox(u8 boxId, u16 cardId);
void RestorePlayerPartyAfterBattle(void);
void UpdateTcgBenchHealthboxes(void);
void TcgBench_SetGroupPriority(u8 priority);
void TcgBench_RestoreGroupPriority(void);
void ResetTcgBenchIcons(void);

#endif // GUARD_TCG_H
