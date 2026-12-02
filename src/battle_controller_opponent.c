#include "global.h"
#include "battle.h"
#include "battle_ai_switch.h"
#include "battle_ai_util.h"
#include "constants/battle.h"
#include "constants/battle_ai.h"
#include "battle_anim.h"
#include "battle_arena.h"
#include "battle_controllers.h"
#include "battle_message.h"
#include "battle_interface.h"
#include "battle_setup.h"
#include "battle_special.h"
#include "battle_tv.h"
#include "battle_z_move.h"
#include "bg.h"
#include "data.h"
#include "frontier_util.h"
#include "item.h"
#include "link.h"
#include "main.h"
#include "m4a.h"
#include "palette.h"
#include "party_menu.h"
#include "pokeball.h"
#include "pokemon.h"
#include "random.h"
#include "reshow_battle_screen.h"
#include "sound.h"
#include "string_util.h"
#include "task.h"
#include "text.h"
#include "util.h"
#include "window.h"
#include "constants/battle_anim.h"
#include "constants/items.h"
#include "constants/moves.h"
#include "constants/party_menu.h"
#include "constants/songs.h"
#include "constants/trainers.h"
#include "trainer_hill.h"
#include "trainer_tower.h"
#include "test_runner.h"
#include "test/battle.h"
#include "tcg.h"
#include "tcg_turn.h"
#include "tcg_message.h"
#include "tcg_trainer_rules.h"
#include "tcg_battle_text.h"
#include "battle_bg.h"
#include "battle_gfx_sfx_util.h"

void Tcg_PlayerBufferRunCommand(enum BattlerId battler);

static void OpponentHandleDrawTrainerPic(enum BattlerId battler);
static void OpponentHandleTrainerSlideBack(enum BattlerId battler);
static void OpponentHandleChooseAction(enum BattlerId battler);
static void OpponentHandleChooseMove(enum BattlerId battler);
static void OpponentHandleChooseItem(enum BattlerId battler);
static void OpponentHandleChoosePokemon(enum BattlerId battler);
static void OpponentHandleIntroTrainerBallThrow(enum BattlerId battler);
static void OpponentHandleDrawPartyStatusSummary(enum BattlerId battler);
static void OpponentHandleEndLinkBattle(enum BattlerId battler);
static void OpponentBufferRunCommand(enum BattlerId battler);

static void (*const sOpponentBufferCommands[CONTROLLER_CMDS_COUNT])(enum BattlerId battler) =
{
    [CONTROLLER_GETMONDATA]               = BtlController_HandleGetMonData,
    [CONTROLLER_GETRAWMONDATA]            = BtlController_HandleGetRawMonData,
    [CONTROLLER_SETMONDATA]               = BtlController_HandleSetMonData,
    [CONTROLLER_SETRAWMONDATA]            = BtlController_HandleSetRawMonData,
    [CONTROLLER_LOADMONSPRITE]            = BtlController_HandleLoadMonSprite,
    [CONTROLLER_SWITCHINANIM]             = BtlController_HandleSwitchInAnim,
    [CONTROLLER_RETURNMONTOBALL]          = BtlController_HandleReturnMonToBall,
    [CONTROLLER_DRAWTRAINERPIC]           = OpponentHandleDrawTrainerPic,
    [CONTROLLER_TRAINERSLIDE]             = OpponentHandleTrainerSlide,
    [CONTROLLER_TRAINERSLIDEBACK]         = OpponentHandleTrainerSlideBack,
    [CONTROLLER_FAINTANIMATION]           = BtlController_HandleFaintAnimation,
    [CONTROLLER_PALETTEFADE]              = BtlController_Empty,
    [CONTROLLER_BALLTHROWANIM]            = BtlController_Empty,
    [CONTROLLER_PAUSE]                    = BtlController_Empty,
    [CONTROLLER_MOVEANIMATION]            = BtlController_HandleMoveAnimation,
    [CONTROLLER_PRINTSTRING]              = BtlController_HandlePrintString,
    [CONTROLLER_PRINTSTRINGPLAYERONLY]    = BtlController_Empty,
    [CONTROLLER_CHOOSEACTION]             = OpponentHandleChooseAction,
    [CONTROLLER_YESNOBOX]                 = BtlController_Empty,
    [CONTROLLER_CHOOSEMOVE]               = OpponentHandleChooseMove,
    [CONTROLLER_OPENBAG]                  = OpponentHandleChooseItem,
    [CONTROLLER_CHOOSEPOKEMON]            = OpponentHandleChoosePokemon,
    [CONTROLLER_23]                       = BtlController_Empty,
    [CONTROLLER_HEALTHBARUPDATE]          = BtlController_HandleHealthBarUpdate,
    [CONTROLLER_EXPUPDATE]                = BtlController_Empty,
    [CONTROLLER_STATUSICONUPDATE]         = BtlController_HandleStatusIconUpdate,
    [CONTROLLER_STATUSANIMATION]          = BtlController_HandleStatusAnimation,
    [CONTROLLER_STATUSXOR]                = BtlController_Empty,
    [CONTROLLER_DATATRANSFER]             = BtlController_Empty,
    [CONTROLLER_DMA3TRANSFER]             = BtlController_Empty,
    [CONTROLLER_PLAYBGM]                  = BtlController_Empty,
    [CONTROLLER_32]                       = BtlController_Empty,
    [CONTROLLER_TWORETURNVALUES]          = BtlController_Empty,
    [CONTROLLER_CHOSENMONRETURNVALUE]     = BtlController_Empty,
    [CONTROLLER_ONERETURNVALUE]           = BtlController_Empty,
    [CONTROLLER_ONERETURNVALUE_DUPLICATE] = BtlController_Empty,
    [CONTROLLER_HITANIMATION]             = BtlController_HandleHitAnimation,
    [CONTROLLER_CANTSWITCH]               = BtlController_Empty,
    [CONTROLLER_PLAYSE]                   = BtlController_HandlePlaySE,
    [CONTROLLER_PLAYFANFAREORBGM]         = BtlController_HandlePlayFanfareOrBGM,
    [CONTROLLER_FAINTINGCRY]              = BtlController_HandleFaintingCry,
    [CONTROLLER_INTROSLIDE]               = BtlController_HandleIntroSlide,
    [CONTROLLER_INTROTRAINERBALLTHROW]    = OpponentHandleIntroTrainerBallThrow,
    [CONTROLLER_DRAWPARTYSTATUSSUMMARY]   = OpponentHandleDrawPartyStatusSummary,
    [CONTROLLER_HIDEPARTYSTATUSSUMMARY]   = BtlController_HandleHidePartyStatusSummary,
    [CONTROLLER_ENDBOUNCE]                = BtlController_Empty,
    [CONTROLLER_SPRITEINVISIBILITY]       = BtlController_HandleSpriteInvisibility,
    [CONTROLLER_BATTLEANIMATION]          = BtlController_HandleBattleAnimation,
    [CONTROLLER_LINKSTANDBYMSG]           = BtlController_Empty,
    [CONTROLLER_RESETACTIONMOVESELECTION] = BtlController_Empty,
    [CONTROLLER_ENDLINKBATTLE]            = OpponentHandleEndLinkBattle,
    [CONTROLLER_DEBUGMENU]                = BtlController_Empty,
    [CONTROLLER_TERMINATOR_NOP]           = BtlController_TerminatorNop
};

void SetControllerToOpponent(enum BattlerId battler)
{
    gBattlerBattleController[battler] = BATTLE_CONTROLLER_OPPONENT;
    gBattlerControllerEndFuncs[battler] = OpponentBufferExecCompleted;
    gBattlerControllerFuncs[battler] = OpponentBufferRunCommand;
}

static void OpponentBufferRunCommand(enum BattlerId battler)
{
    if (IsBattleControllerActiveOnLocal(battler))
    {
        if (gBattleResources->bufferA[battler][0] < ARRAY_COUNT(sOpponentBufferCommands))
            sOpponentBufferCommands[gBattleResources->bufferA[battler][0]](battler);
        else
            BtlController_Complete(battler);
    }
}

static void Intro_WaitForShinyAnimAndHealthbox(enum BattlerId battler)
{
    bool8 healthboxAnimDone = FALSE;
    bool8 twoMons;

    twoMons = TwoOpponentIntroMons(battler);
    if (!twoMons || ((twoMons && (gBattleTypeFlags & BATTLE_TYPE_MULTI) && !BATTLE_TWO_VS_ONE_OPPONENT) || (gBattleTypeFlags & BATTLE_TYPE_TWO_OPPONENTS)))
    {
        if (gSprites[gHealthboxSpriteIds[battler]].callback == SpriteCallbackDummy)
            healthboxAnimDone = TRUE;
        twoMons = FALSE;
    }
    else
    {
        if (gSprites[gHealthboxSpriteIds[battler]].callback == SpriteCallbackDummy
         && gSprites[gHealthboxSpriteIds[GetPartnerBattler(battler)]].callback == SpriteCallbackDummy)
            healthboxAnimDone = TRUE;
        twoMons = TRUE;
    }

    if (healthboxAnimDone)
    {
        if (twoMons == TRUE)
        {
            if (gBattleSpritesDataPtr->healthBoxesData[battler].finishedShinyMonAnim
             && gBattleSpritesDataPtr->healthBoxesData[GetPartnerBattler(battler)].finishedShinyMonAnim)
            {
                gBattleSpritesDataPtr->healthBoxesData[battler].triedShinyMonAnim = FALSE;
                gBattleSpritesDataPtr->healthBoxesData[battler].finishedShinyMonAnim = FALSE;
                gBattleSpritesDataPtr->healthBoxesData[GetPartnerBattler(battler)].triedShinyMonAnim = FALSE;
                gBattleSpritesDataPtr->healthBoxesData[GetPartnerBattler(battler)].finishedShinyMonAnim = FALSE;
                FreeShinyStars();
            }
            else
            {
                return;
            }
        }
        else if (gBattleSpritesDataPtr->healthBoxesData[battler].finishedShinyMonAnim)
        {
            if (GetBattlerPosition(battler) == B_POSITION_OPPONENT_RIGHT)
            {
                if (!gBattleSpritesDataPtr->healthBoxesData[GetPartnerBattler(battler)].triedShinyMonAnim
                 && !gBattleSpritesDataPtr->healthBoxesData[GetPartnerBattler(battler)].finishedShinyMonAnim)
                {
                    FreeShinyStars();
                }
                else
                {
                    return;
                }
            }
            gBattleSpritesDataPtr->healthBoxesData[battler].triedShinyMonAnim = FALSE;
            gBattleSpritesDataPtr->healthBoxesData[battler].finishedShinyMonAnim = FALSE;
        }
        else
        {
            return;
        }

        gBattleSpritesDataPtr->healthBoxesData[battler].introEndDelay = 3;
        gBattlerControllerFuncs[battler] = BtlController_Intro_DelayAndEnd;
    }
}

static void Intro_TryShinyAnimShowHealthbox(enum BattlerId battler)
{
    bool32 bgmRestored = FALSE;
    bool32 battlerAnimsDone = FALSE;
    bool32 twoMons;

    if (!gBattleSpritesDataPtr->healthBoxesData[battler].triedShinyMonAnim
     && !gBattleSpritesDataPtr->healthBoxesData[battler].ballAnimActive
     && !gBattleSpritesDataPtr->healthBoxesData[battler].finishedShinyMonAnim)
        TryShinyAnimation(battler, GetBattlerMon(battler));

    twoMons = TwoOpponentIntroMons(battler);
    if (!(gBattleTypeFlags & BATTLE_TYPE_TWO_OPPONENTS)
     && (!(gBattleTypeFlags & BATTLE_TYPE_MULTI) || BATTLE_TWO_VS_ONE_OPPONENT)
     && twoMons
     && !gBattleSpritesDataPtr->healthBoxesData[GetPartnerBattler(battler)].triedShinyMonAnim
     && !gBattleSpritesDataPtr->healthBoxesData[GetPartnerBattler(battler)].ballAnimActive
     && !gBattleSpritesDataPtr->healthBoxesData[GetPartnerBattler(battler)].finishedShinyMonAnim)
        TryShinyAnimation(GetPartnerBattler(battler), GetBattlerMon(GetPartnerBattler(battler)));

    if (!gBattleSpritesDataPtr->healthBoxesData[battler].ballAnimActive && !gBattleSpritesDataPtr->healthBoxesData[GetPartnerBattler(battler)].ballAnimActive)
    {
        if (!gBattleSpritesDataPtr->healthBoxesData[battler].healthboxSlideInStarted)
        {
            if (twoMons && (!(gBattleTypeFlags & BATTLE_TYPE_MULTI) || BATTLE_TWO_VS_ONE_OPPONENT))
            {
                UpdateHealthboxAttribute(gHealthboxSpriteIds[GetPartnerBattler(battler)], GetBattlerMon(GetPartnerBattler(battler)), HEALTHBOX_ALL);
                StartHealthboxSlideIn(GetPartnerBattler(battler));
                SetHealthboxSpriteVisible(gHealthboxSpriteIds[GetPartnerBattler(battler)]);
            }
            UpdateHealthboxAttribute(gHealthboxSpriteIds[battler], GetBattlerMon(battler), HEALTHBOX_ALL);
            StartHealthboxSlideIn(battler);
            SetHealthboxSpriteVisible(gHealthboxSpriteIds[battler]);
        }
        gBattleSpritesDataPtr->healthBoxesData[battler].healthboxSlideInStarted = TRUE;
    }

    if (!gBattleSpritesDataPtr->healthBoxesData[battler].waitForCry
        && gBattleSpritesDataPtr->healthBoxesData[battler].healthboxSlideInStarted
        && !gBattleSpritesDataPtr->healthBoxesData[GetPartnerBattler(battler)].waitForCry
        && !IsCryPlayingOrClearCrySongs())
    {
        if (!gBattleSpritesDataPtr->healthBoxesData[battler].bgmRestored)
        {
            if (gBattleTypeFlags & BATTLE_TYPE_MULTI && gBattleTypeFlags & BATTLE_TYPE_LINK)
            {
                if (GetBattlerPosition(battler) == B_POSITION_OPPONENT_LEFT)
                    m4aMPlayContinue(&gMPlayInfo_BGM);
            }
            else
            {
                m4aMPlayVolumeControl(&gMPlayInfo_BGM, TRACKS_ALL, 0x100);
            }
        }
        gBattleSpritesDataPtr->healthBoxesData[battler].bgmRestored = TRUE;
        bgmRestored = TRUE;
    }

    if (!twoMons || (twoMons && gBattleTypeFlags & BATTLE_TYPE_MULTI && !BATTLE_TWO_VS_ONE_OPPONENT))
    {
        if (gSprites[gBattleControllerData[battler]].callback == SpriteCallbackDummy)
        {
            TrySetBattlerShadowSpriteCallback(battler);
            if (gSprites[gBattlerSpriteIds[battler]].callback == SpriteCallbackDummy)
            {
                battlerAnimsDone = TRUE;
            }
        }
    }
    else
    {
        if (gSprites[gBattleControllerData[battler]].callback == SpriteCallbackDummy
            && gSprites[gBattleControllerData[GetPartnerBattler(battler)]].callback == SpriteCallbackDummy)
        {
            TrySetBattlerShadowSpriteCallback(battler);
            TrySetBattlerShadowSpriteCallback(GetPartnerBattler(battler));
            if (gSprites[gBattlerSpriteIds[battler]].callback == SpriteCallbackDummy
                && gSprites[gBattlerSpriteIds[GetPartnerBattler(battler)]].callback == SpriteCallbackDummy)
            {
                battlerAnimsDone = TRUE;
            }
        }
    }

    if (bgmRestored && battlerAnimsDone)
    {
        if (twoMons && (!(gBattleTypeFlags & BATTLE_TYPE_MULTI) || BATTLE_TWO_VS_ONE_OPPONENT))
            DestroySprite(&gSprites[gBattleControllerData[GetPartnerBattler(battler)]]);

        DestroySprite(&gSprites[gBattleControllerData[battler]]);
        gBattleSpritesDataPtr->animationData->introAnimActive = FALSE;
        gBattleSpritesDataPtr->healthBoxesData[battler].bgmRestored = FALSE;
        gBattleSpritesDataPtr->healthBoxesData[battler].healthboxSlideInStarted = FALSE;

        gBattlerControllerFuncs[battler] = Intro_WaitForShinyAnimAndHealthbox;
    }
}

void OpponentBufferExecCompleted(enum BattlerId battler)
{
    gBattlerControllerFuncs[battler] = OpponentBufferRunCommand;
    if (gBattleTypeFlags & BATTLE_TYPE_LINK)
    {
        u8 playerId = GetMultiplayerId();

        PrepareBufferDataTransferLink(battler, B_COMM_CONTROLLER_IS_DONE, 4, &playerId);
        gBattleResources->bufferA[battler][0] = CONTROLLER_TERMINATOR_NOP;
    }
    else
    {
        MarkBattleControllerIdleOnLocal(battler);
    }
}

static u32 OpponentGetTrainerPicId(enum BattlerId battlerId)
{
    enum TrainerPicID trainerPicId;

    if (gBattleTypeFlags & BATTLE_TYPE_SECRET_BASE)
    {
        trainerPicId = GetSecretBaseTrainerPicIndex();
    }
    else if (TRAINER_BATTLE_PARAM.opponentA == TRAINER_FRONTIER_BRAIN)
    {
        trainerPicId = GetFrontierBrainTrainerPicIndex();
    }
    else if (gBattleTypeFlags & BATTLE_TYPE_TRAINER_TOWER && gMapHeader.regionMapSectionId == MAPSEC_TRAINER_TOWER_2)
    {
        trainerPicId = GetTrainerTowerTrainerFrontSpriteId();
    }
    else if (gBattleTypeFlags & BATTLE_TYPE_TRAINER_HILL)
    {
        if (gBattleTypeFlags & BATTLE_TYPE_TWO_OPPONENTS)
        {
            if (battlerId == 1)
                trainerPicId = GetTrainerHillTrainerFrontSpriteId(TRAINER_BATTLE_PARAM.opponentA);
            else
                trainerPicId = GetTrainerHillTrainerFrontSpriteId(TRAINER_BATTLE_PARAM.opponentB);
        }
        else
        {
            trainerPicId = GetTrainerHillTrainerFrontSpriteId(TRAINER_BATTLE_PARAM.opponentA);
        }
    }
    else if (gBattleTypeFlags & BATTLE_TYPE_FRONTIER)
    {
        if (gBattleTypeFlags & (BATTLE_TYPE_TWO_OPPONENTS | BATTLE_TYPE_TOWER_LINK_MULTI))
        {
            if (battlerId == 1)
                trainerPicId = GetFrontierTrainerFrontSpriteId(TRAINER_BATTLE_PARAM.opponentA);
            else
                trainerPicId = GetFrontierTrainerFrontSpriteId(TRAINER_BATTLE_PARAM.opponentB);
        }
        else
        {
            trainerPicId = GetFrontierTrainerFrontSpriteId(TRAINER_BATTLE_PARAM.opponentA);
        }
    }
    else if (gBattleTypeFlags & BATTLE_TYPE_EREADER_TRAINER)
    {
        trainerPicId = GetEreaderTrainerFrontSpriteId();
    }
    else if (gBattleTypeFlags & BATTLE_TYPE_TWO_OPPONENTS)
    {
        if (battlerId != 1)
            trainerPicId = GetTrainerPicFromId(TRAINER_BATTLE_PARAM.opponentB);
        else
            trainerPicId = GetTrainerPicFromId(TRAINER_BATTLE_PARAM.opponentA);
    }
    else
    {
        trainerPicId = GetTrainerPicFromId(TRAINER_BATTLE_PARAM.opponentA);
    }

    return trainerPicId;
}

static void OpponentHandleDrawTrainerPic(enum BattlerId battler)
{
    s16 xPos;
    enum TrainerPicID trainerPicId;

    // Sets battle test opponent sprites to Leaf and Red
    if (TESTING)
    {
        if (GetBattlerPosition(battler) == B_POSITION_OPPONENT_LEFT)
        {
            trainerPicId = TRAINER_PIC_LEAF;
            if (!(gBattleTypeFlags & BATTLE_TYPE_TWO_OPPONENTS))
                xPos = 176;
            else
                xPos = 200;
        }
        else
        {
            trainerPicId = TRAINER_PIC_RED;
            xPos = 152;
        }
    }
    else
    {
        trainerPicId = OpponentGetTrainerPicId(battler);

        if (gBattleTypeFlags & (BATTLE_TYPE_MULTI | BATTLE_TYPE_TWO_OPPONENTS) && !BATTLE_TWO_VS_ONE_OPPONENT)
        {
            if ((GetBattlerPosition(battler) & BIT_FLANK) != 0) // second mon
                xPos = 152;
           else // first mon
                xPos = 200;
        }
        else
        {
            xPos = 176;
        }
    }

    BtlController_HandleDrawTrainerPic(battler, trainerPicId, TRUE, xPos, 40, -1);
}

void OpponentHandleTrainerSlide(enum BattlerId battler)
{
    enum TrainerPicID trainerPicId = OpponentGetTrainerPicId(battler);
    BtlController_HandleTrainerSlide(battler, trainerPicId);
}

static void OpponentHandleTrainerSlideBack(enum BattlerId battler)
{
    BtlController_HandleTrainerSlideBack(battler, 35, FALSE);
}

static void OpponentSkipTcgTurn(enum BattlerId battler)
{
    TcgTurn_SetBusy(FALSE);
    BtlController_EmitTwoReturnValues(battler, B_COMM_TO_ENGINE, B_ACTION_NOTHING_FAINTED, 0);
    BtlController_Complete(battler);
}

static bool8 IsSupportedOpponentTrainer(u16 cardId)
{
    const struct TcgCardInfo *info = GetTcgCardInfo(cardId);
    if (info == NULL)
        return FALSE;
    return info->cardType == CARD_TYPE_TRAINER_ITEM || info->cardType == CARD_TYPE_TRAINER_SUPPORTER;
}

static s8 FindOpponentTrainerCard(void)
{
    for (u8 i = 0; i < gTcgBattleState.opponentHandCount; i++)
    {
        u16 cardId = gTcgBattleState.opponentHand[i];
        const struct TcgCardInfo *info = GetTcgCardInfo(cardId);
        if (!info)
            continue;
        if (info->cardType == CARD_TYPE_TRAINER_SUPPORTER
         && gTcgBattleState.supporterUsedBySide[B_SIDE_OPPONENT])
            continue;
        if (IsSupportedOpponentTrainer(cardId)
         && TcgTrainerRules_CanUse(cardId, B_SIDE_OPPONENT))
            return i;
    }
    return -1;
}

static void Tcg_BuildOpponentTrainerResultMessage(u16 cardId, u8 *line)
{
    const struct TcgCardInfo *info = GetTcgCardInfo(cardId);
    const u8 *cardName = info ? info->name : TCG_TEXT_THE_CARD;
    u8 *ptr = line;

    switch (cardId)
    {
    case CARD_BILL:
    case CARD_PROFESSOR_OAK:
    case CARD_BILLS_TELEPORTER:
    case CARD_CHALLENGE:
    case CARD_HERE_COMES_TEAM_ROCKET:
        ptr = StringCopy(ptr, TCG_TEXT_OPPONENT_DREW_CARDS);
        break;
    case CARD_COMPUTER_ERROR:
        ptr = StringCopy(ptr, TCG_TEXT_COMPUTER_ERROR_RESULT);
        break;
    case CARD_IMPOSTER_PROF_OAK:
        ptr = StringCopy(ptr, TCG_TEXT_OPPONENT_IMPOSTER_OAK_RESULT);
        break;
    case CARD_IMPOSTER_OAK_REVENGE:
        ptr = StringCopy(ptr, TCG_TEXT_OPPONENT_IMPOSTER_REVENGE_RESULT);
        break;
    case CARD_LASS:
        ptr = StringCopy(ptr, TCG_TEXT_LASS_RESULT);
        break;
    case CARD_ROCKET_SNEAK_ATTACK:
        ptr = StringCopy(ptr, TCG_TEXT_OPPONENT_ROCKET_SNEAK_RESULT);
        break;
    case CARD_THE_ROCKETS_TRAP:
        ptr = StringCopy(ptr, TCG_TEXT_ROCKETS_TRAP_RESULT);
        break;
    case CARD_GAMBLER:
        ptr = StringCopy(ptr, TCG_TEXT_OPPONENT_SHUFFLED_HAND);
        break;
    case CARD_POKEDEX:
        ptr = StringCopy(ptr, TCG_TEXT_POKEDEX_RESULT);
        break;
    case CARD_RECYCLE:
        ptr = StringCopy(ptr, TCG_TEXT_OPPONENT_RECYCLE_RESULT);
        break;
    case CARD_POKEMON_RETRANSFER:
        ptr = StringCopy(ptr, TCG_TEXT_OPPONENT_RECALL_RESULT);
        break;
    case CARD_ITEM_FINDER:
        ptr = StringCopy(ptr, TCG_TEXT_OPPONENT_RECOVERED_CARD);
        break;
    case CARD_MASTER_BALL:
    case CARD_POKE_RECEIVER:
    case CARD_BILLS_PC:
    case CARD_MOON_STONE:
    case CARD_THE_BOSSS_WAY:
    case CARD_COMPUTER_SEARCH:
    case CARD_FOSSIL_EXCAVATION:
    case CARD_NIGHTLY_GARBAGE_RUN:
        ptr = StringCopy(ptr, TCG_TEXT_OPPONENT_SHUFFLES_DECK);
        break;
    case CARD_POTION:
    case CARD_SUPER_POTION:
        ptr = StringCopy(ptr, cardName);
        ptr = StringCopy(ptr, TCG_TEXT_RESTORED_HP);
        break;
    case CARD_FULL_HEAL:
        ptr = StringCopy(ptr, cardName);
        ptr = StringCopy(ptr, TCG_TEXT_CURED_STATUS);
        break;
    case CARD_POKEMON_CENTER:
        ptr = StringCopy(ptr, TCG_TEXT_OPPONENT_HEALED_ALL);
        break;
    case CARD_REVIVE:
    case CARD_MAX_REVIVE:
        ptr = StringCopy(ptr, TCG_TEXT_PLACED_FOE_BENCH);
        break;
    case CARD_SWITCH:
        ptr = StringCopy(ptr, TCG_TEXT_OPPONENT_SWITCHED);
        break;
    case CARD_GUST_OF_WIND:
        ptr = StringCopy(ptr, TCG_TEXT_DRAGGED_OUT);
        break;
    case CARD_SCOOP_UP:
    case CARD_SUPER_SCOOP_UP:
        ptr = StringCopy(ptr, TCG_TEXT_OPPONENT_RETURNED);
        break;
    case CARD_MR_FUJI:
        ptr = StringCopy(ptr, TCG_TEXT_OPPONENT_SHUFFLED);
        break;
    case CARD_DEVOLUTION_SPRAY:
        ptr = StringCopy(ptr, TCG_TEXT_OPPONENT_DEVOLVED);
        break;
    case CARD_POKEMON_BREEDER:
        ptr = StringCopy(ptr, TCG_TEXT_OPPONENT_EVOLVED);
        break;
    case CARD_ENERGY_REMOVAL:
    case CARD_SUPER_ENERGY_REMOVAL:
        ptr = StringCopy(ptr, TCG_TEXT_ENERGY_REMOVED);
        ptr = StringCopy(ptr, TCG_TEXT_YOUR_MON_SUFFIX);
        break;
    case CARD_PLUSPOWER:
        ptr = StringCopy(ptr, TCG_TEXT_OPPONENT_ATTACK_ROSE);
        break;
    case CARD_DEFENDER:
        ptr = StringCopy(ptr, TCG_TEXT_OPPONENT_DEFENSE_ROSE);
        break;
    case CARD_SLEEP:
        ptr = StringCopy(ptr, TCG_TEXT_YOUR_MON_ASLEEP);
        break;
    case CARD_IMAKUNI:
        ptr = StringCopy(ptr, TCG_TEXT_OPPONENT_MON_CONFUSED);
        break;
    case CARD_GOOP_GAS_ATTACK:
        ptr = StringCopy(ptr, TCG_TEXT_POWERS_BLOCKED);
        break;
    case CARD_DIGGER:
        ptr = StringCopy(ptr, TCG_TEXT_DIGGER_RESULT);
        break;
    case CARD_POKEMON_FLUTE:
        ptr = StringCopy(ptr, TCG_TEXT_PLACED_YOUR_BENCH);
        break;
    default:
        ptr = StringCopy(ptr, cardName);
        ptr = StringCopy(ptr, TCG_TEXT_EFFECT_RESOLVED);
        break;
    }
    *ptr = EOS;
}

static void TcgOpponent_ContinueTurn(enum BattlerId battler);

static void Task_OpponentTrainerCard(u8 taskId)
{
    s16 *data = gTasks[taskId].data;
    enum BattlerId battler = data[2];
    u16 cardId = data[3];
    const struct TcgCardInfo *info = GetTcgCardInfo(cardId);
    u8 line[64];

    switch (data[0])
    {
    case 0:
        {
            u8 *ptr = StringCopy(line, TCG_TEXT_OPPONENT_PLAYED_PREFIX);
            ptr = StringCopy(ptr, info ? info->name : TCG_TEXT_A_CARD);
            *ptr++ = CHAR_EXCL_MARK;
            *ptr = EOS;
            TcgMessage_Queue(B_WIN_MSG, line, 90);
            BattlePutTextOnWindow(COMPOUND_STRING(""), B_WIN_ACTION_PROMPT);
            BattlePutTextOnWindow(COMPOUND_STRING(""), B_WIN_ACTION_MENU);
            data[0]++;
        }
        break;
    case 1:
        if (TcgMessage_IsBusy())
            return;
        gBattlerControllerFuncs[0] = Tcg_PlayerBufferRunCommand;
        BtlController_EmitBattleAnimation(0, B_COMM_TO_CONTROLLER, TcgTrainerRules_GetAnimation(cardId), 0);
        MarkBattlerForControllerExec(0);
        data[4] = 0;
        data[0] = 5;
        break;
    case 5:
        if (!IsBattlerMarkedForControllerExec(0) || ++data[4] > 180)
        {
            gBattle_BG0_X = 0;
            gBattle_BG0_Y = 0;
            LoadBattleTextboxAndBackground();
            FillAroundBattleWindows();
            data[0] = 2;
        }
        break;
    case 2:
        {
            bool8 success = TcgTrainerRules_ExecuteOpponent(cardId);
            TcgHandleDirectFaints();
            for (u8 b = 0; b < gBattlersCount; b++)
            {
                SyncBattlerStructFromPartyMon(b);
                if (gBattlerSpriteIds[b] < MAX_SPRITES && gSprites[gBattlerSpriteIds[b]].inUse)
                    BattleLoadMonSpriteGfx(GetBattlerMon(b), b);
                if (gHealthboxSpriteIds[b] < MAX_SPRITES && gSprites[gHealthboxSpriteIds[b]].inUse)
                    UpdateHealthboxAttribute(gHealthboxSpriteIds[b], GetBattlerMon(b), HEALTHBOX_ALL);
            }
            UpdateTcgBenchHealthboxes();
            DoBounceEffect(1, BOUNCE_MON, 7, 1);

            if (success)
            {
                PlaySE(SE_USE_ITEM);
                Tcg_BuildOpponentTrainerResultMessage(cardId, line);
            }
            else
            {
                PlaySE(SE_FAILURE);
                StringCopy(line, TCG_TEXT_NO_EFFECT);
            }
            TcgMessage_Queue(B_WIN_MSG, line, 90);
            data[0]++;
        }
        break;
    case 3:
        if (TcgMessage_IsBusy())
            return;
        if (gBattleOutcome != 0)
        {
            TcgTurn_SetBusy(FALSE);
            BtlController_EmitTwoReturnValues(battler, B_COMM_TO_ENGINE, B_ACTION_NOTHING_FAINTED, 0);
            BtlController_Complete(battler);
        }
        else if (cardId == CARD_COMPUTER_ERROR)
        {
            // Computer Error ends the turn without an attack.
            OpponentSkipTcgTurn(battler);
        }
        else
        {
            TcgOpponent_ContinueTurn(battler);
        }
        DestroyTask(taskId);
        break;
    }
}

static bool32 TcgOpponent_CanAttack(void)
{
    bool8 canAttack = GetTcgBestAffordableMove(B_SIDE_OPPONENT, 0, NULL) != 0xFF;

    if (gBattleTurnCounter == 0 && !gTcgBattleState.firstTurnFirstPlayer)
        canAttack = FALSE;
    return canAttack;
}

static void TcgOpponent_ContinueTurn(enum BattlerId battler)
{
    bool8 canAttack = TcgOpponent_CanAttack();
    s8 trainerIndex = FindOpponentTrainerCard();

    if (trainerIndex >= 0 && (!canAttack || (Random() & 1) == 0))
    {
        u16 cardId = gTcgBattleState.opponentHand[trainerIndex];
        u8 task;

        for (u8 i = trainerIndex; i + 1 < gTcgBattleState.opponentHandCount; i++)
            gTcgBattleState.opponentHand[i] = gTcgBattleState.opponentHand[i + 1];
        gTcgBattleState.opponentHand[--gTcgBattleState.opponentHandCount] = 0;

        gBattlerControllerFuncs[battler] = BattleControllerDummy;
        task = CreateTask(Task_OpponentTrainerCard, 1);
        if (task >= NUM_TASKS || !gTasks[task].isActive || gTasks[task].func != Task_OpponentTrainerCard)
        {
            if (gTcgBattleState.opponentHandCount < 10)
                gTcgBattleState.opponentHand[gTcgBattleState.opponentHandCount++] = cardId;
            OpponentSkipTcgTurn(battler);
            return;
        }
        gTasks[task].data[0] = 0;
        gTasks[task].data[1] = 0;
        gTasks[task].data[2] = battler;
        gTasks[task].data[3] = cardId;
        return;
    }

    if (!canAttack)
    {
        OpponentSkipTcgTurn(battler);
        return;
    }

    TcgTurn_SetBusy(FALSE);
    BtlController_EmitTwoReturnValues(battler, B_COMM_TO_ENGINE, B_ACTION_USE_MOVE, 0);
    BtlController_Complete(battler);
}

static void Task_TcgOpponentTurn(u8 taskId)
{
    s16 *data = gTasks[taskId].data;
    enum BattlerId battler = data[0];

    switch (data[1])
    {
    case 0:
        if (TcgMessage_IsBusy())
            return;
        TcgTurn_Begin(B_SIDE_OPPONENT);
        data[1] = 1;
        break;
    case 1:
        if (TcgMessage_IsBusy())
            return;
        TcgOpponent_ContinueTurn(battler);
        DestroyTask(taskId);
        break;
    }
}

static void OpponentHandleChooseAction(enum BattlerId battler)
{
    u8 task;

    if (!TcgTurn_IsActiveSide(B_SIDE_OPPONENT))
    {
        OpponentSkipTcgTurn(battler);
        return;
    }

    if (TcgTurn_IsBusy())
    {
        gBattlerControllerFuncs[battler] = OpponentHandleChooseAction;
        return;
    }

    TcgTurn_SetBusy(TRUE);
    TcgTurn_ShowBanner(B_SIDE_OPPONENT);
    gBattlerControllerFuncs[battler] = BattleControllerDummy;
    task = CreateTask(Task_TcgOpponentTurn, 1);
    if (task >= NUM_TASKS || !gTasks[task].isActive || gTasks[task].func != Task_TcgOpponentTurn)
    {
        TcgMessage_Reset();
        TcgTurn_SetBusy(FALSE);
        OpponentSkipTcgTurn(battler);
        return;
    }
    gTasks[task].data[0] = battler;
    gTasks[task].data[1] = 0;
}

static void OpponentHandleChooseMove(enum BattlerId battler)
{
    if (gTcgBattleState.currentTurnSide != B_SIDE_OPPONENT
     || (gBattleTurnCounter == 0 && !gTcgBattleState.firstTurnFirstPlayer))
    {
        OpponentSkipTcgTurn(battler);
        return;
    }

    u8 moveSlot = GetTcgBestAffordableMove(B_SIDE_OPPONENT, 0, NULL);
    if (moveSlot == 0xFF)
    {
        OpponentSkipTcgTurn(battler);
        return;
    }

    enum BattlerId target = GetBattlerAtPosition(B_POSITION_PLAYER_LEFT);
    BtlController_EmitTwoReturnValues(battler, B_COMM_TO_ENGINE, B_ACTION_EXEC_SCRIPT, moveSlot | (target << 8));
    BtlController_Complete(battler);
}

static void OpponentHandleChooseItem(enum BattlerId battler)
{
    BtlController_EmitOneReturnValue(battler, B_COMM_TO_ENGINE, gBattleStruct->chosenItem[battler]);
    BtlController_Complete(battler);
}

static void OpponentHandleChoosePokemon(enum BattlerId battler)
{
    s32 chosenMonId;
    enum SwitchType switchType = SWITCH_AFTER_KO;

    // Choosing Revival Blessing target
    if (gBattleResources->bufferA[battler][1] == PARTY_ACTION_CHOOSE_FAINTED_MON)
    {
        chosenMonId = AI_SelectRevivalBlessingMon(battler);
        if (chosenMonId == PARTY_SIZE)
            chosenMonId = GetFirstFaintedPartyIndex(battler);
        gSelectedMonPartyId = chosenMonId;
    }
    // Switching out
    else if (gBattleStruct->AI_monToSwitchIntoId[battler] == PARTY_SIZE)
    {
        if (IsSwitchOutEffect(GetMoveEffect(gCurrentMove)) || gAiLogicData->ejectButtonSwitch || gAiLogicData->ejectPackSwitch)
            switchType = SWITCH_MID_BATTLE_FORCED;

        // reset the AI data to consider the correct on-field state at time of switch
        SetBattlerAiData(GetBattlerAtPosition(B_POSITION_PLAYER_LEFT), gAiLogicData);
        if (IsDoubleBattle())
            SetBattlerAiData(GetBattlerAtPosition(B_POSITION_PLAYER_RIGHT), gAiLogicData);

        chosenMonId = GetMostSuitableMonToSwitchInto(battler, switchType);
        if (chosenMonId == PARTY_SIZE) // Advanced logic failed so we pick the next available battler
        {
            enum BattlerId battler1, battler2;
            s32 lastId = GetAILastPartyIndex(battler); // + 1

            if (!IsDoubleBattle())
            {
                battler2 = battler1 = GetBattlerAtPosition(B_POSITION_OPPONENT_LEFT);
            }
            else
            {
                battler1 = GetBattlerAtPosition(B_POSITION_OPPONENT_LEFT);
                battler2 = GetBattlerAtPosition(B_POSITION_OPPONENT_RIGHT);
            }

            for (chosenMonId = 0; chosenMonId < lastId; chosenMonId++)
            {
                if (IsValidForBattle(&gParties[GetBattlerTrainer(battler)][chosenMonId])
                 && !IsPartyMonOnFieldOrChosenToSwitch(battler, chosenMonId, battler1, battler2))
                    break;
            }
        }

        gBattleStruct->monToSwitchIntoId[battler] = chosenMonId;
    }
    else
    {
        chosenMonId = gBattleStruct->AI_monToSwitchIntoId[battler];
        gBattleStruct->AI_monToSwitchIntoId[battler] = PARTY_SIZE;
        gBattleStruct->monToSwitchIntoId[battler] = chosenMonId;
    }
    #if TESTING
    TestRunner_Battle_CheckSwitch(battler, chosenMonId);
    #endif // TESTING
    BtlController_EmitChosenMonReturnValue(battler, B_COMM_TO_ENGINE, chosenMonId, NULL);
    BtlController_Complete(battler);
}

static void OpponentHandleIntroTrainerBallThrow(enum BattlerId battler)
{
    BtlController_HandleIntroTrainerBallThrow(battler, 0, NULL, 0, Intro_TryShinyAnimShowHealthbox);
}

static void OpponentHandleDrawPartyStatusSummary(enum BattlerId battler)
{
    BtlController_HandleDrawPartyStatusSummary(battler, B_SIDE_OPPONENT, TRUE);
}

static void OpponentHandleEndLinkBattle(enum BattlerId battler)
{
    if (gBattleTypeFlags & BATTLE_TYPE_LINK && !(gBattleTypeFlags & BATTLE_TYPE_IS_MASTER))
    {
        gMain.inBattle = FALSE;
        gMain.callback1 = gPreBattleCallback1;
        SetMainCallback2(gMain.savedCallback);
    }
    BtlController_Complete(battler);
}
