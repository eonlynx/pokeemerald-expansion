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
#include "tcg_field.h"
#include "tcg_hand.h"
#include "tcg_turn.h"
#include "tcg_message.h"
#include "tcg_trainer_rules.h"
#include "tcg_battle_text.h"
#include "tcg_visual.h"
#include "battle_bg.h"
#include "battle_gfx_sfx_util.h"

void Tcg_PlayerBufferRunCommand(enum BattlerId battler);

#define TCG_OPPONENT_TURN_WATCHDOG_FRAMES 900
#define TCG_OPPONENT_STEP_WAIT_FRAMES 600

enum TcgOpponentStep
{
    STEP_DRAW,
    STEP_EVOLVE,
    STEP_BENCH,
    STEP_POWER,
    STEP_TRAINERS_PRE,
    STEP_ENERGY,
    STEP_RETREAT,
    STEP_TRAINERS_POST,
    STEP_ATTACK_OR_END,
    STEP_COUNT,
};

static EWRAM_DATA u8 sTcgOpponentTurnTaskId;
static EWRAM_DATA u8 sTcgOpponentTurnWatchdogTaskId;
static EWRAM_DATA bool8 sTcgOpponentActionFinished;
static EWRAM_DATA bool8 sTcgOpponentActionSubmitted;
static EWRAM_DATA bool8 sTcgOpponentTurnWatchdogArmed;
static EWRAM_DATA bool8 sTcgOpponentForcePass;
static EWRAM_DATA bool8 sTcgOpponentStopTurn;
static void Task_TcgOpponentTurnWatchdog(u8 taskId);

// See battle_controller_player.c: TCG cosmetic animations must not complete a
// pending CHOOSEACTION controller command. These helpers keep the animation in
// its own task and let the action-selection handshake stay untouched.
static bool32 TcgTableAnimationActive(enum BattlerId battler)
{
    if (gAnimScriptActive)
        return TRUE;
    if (gBattleSpritesDataPtr == NULL)
        return FALSE;
    return gBattleSpritesDataPtr->healthBoxesData[battler].animFromTableActive;
}

static void Task_TcgOpponentTurn(u8 taskId);

static void TcgOpponent_LogState(u32 tag)
{
    u32 state = 0, step = 0;

    if (sTcgOpponentTurnTaskId < NUM_TASKS
     && gTasks[sTcgOpponentTurnTaskId].isActive
     && gTasks[sTcgOpponentTurnTaskId].func == Task_TcgOpponentTurn)
    {
        state = gTasks[sTcgOpponentTurnTaskId].data[1];
        step = gTasks[sTcgOpponentTurnTaskId].data[2];
    }

    DebugPrintfLevel(MGBA_LOG_ERROR,
        "TCGOPP tag=%d task=%d state=%d step=%d fin=%d sub=%d force=%d stop=%d animq=%d anim=%d table=%d exec=%x c0=%x c1=%x main=%x",
        tag, sTcgOpponentTurnTaskId, state, step,
        sTcgOpponentActionFinished, sTcgOpponentActionSubmitted,
        sTcgOpponentForcePass, sTcgOpponentStopTurn,
        TcgAnim_IsBusy(), gAnimScriptActive, TcgTableAnimationActive(0),
        gBattleControllerExecFlags,
        (u32)gBattlerControllerFuncs[0], (u32)gBattlerControllerFuncs[1],
        (u32)gBattleMainFunc);
    TcgMessage_LogState(tag);
}

static void TcgStartTableAnimationPair(enum BattlerId attacker, enum BattlerId target, u16 animationId)
{
    u16 argument = 0;

    if (target >= gBattlersCount)
        target = attacker;

    if (animationId == B_ANIM_STATS_CHANGE)
        argument = STAT_ANIM_PLUS1 + STAT_ATK;

    TryHandleLaunchBattleTableAnimation(target, attacker, target, animationId, argument);
}

static u8 Tcg_TrainerAnimationTarget(u16 cardId, enum BattlerId user, u8 exactSlot)
{
    u8 ownerSide = (user == B_BATTLER_0) ? B_SIDE_PLAYER : B_SIDE_OPPONENT;
    u8 slot = exactSlot;

    // The opponent heal helpers choose the best damaged slot, which can be a
    // Bench Pokémon even when the Active is also damaged.
    if (cardId == CARD_POTION || cardId == CARD_SUPER_POTION || cardId == CARD_FULL_HEAL)
        slot = TcgTrainerCards_GetOpponentHealTarget(cardId);

    return TcgTrainerRules_GetAnimationTargetBattler(cardId, ownerSide, slot);
}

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
static void TcgOpponent_FinishOpeningTurn(enum BattlerId battler);
static void TcgOpponent_StartTurnWatchdog(enum BattlerId battler);
static void Task_TcgOpponentTurn(u8 taskId);
static void TcgOpponent_RefreshField(void);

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

void TcgOpponent_EngineActionConsumed(void)
{
    sTcgOpponentActionSubmitted = FALSE;
    sTcgOpponentTurnWatchdogArmed = FALSE;
}

static void TcgOpponent_JoinAndFinish(enum BattlerId battler)
{
    TcgOpponent_LogState(16);
    // Join every owner before returning to the intro: the step task may have
    // died, an animation may still hold gAnimScriptActive, and the engine may
    // still have a controller command marked. None of them may survive this
    // boundary or the Basic prompt never becomes interactive.
    sTcgOpponentActionSubmitted = FALSE;
    sTcgOpponentActionFinished = FALSE;
    sTcgOpponentStopTurn = FALSE;
    TcgMessage_Reset();
    TcgAnim_Reset();
    gAnimScriptActive = FALSE;
    gDoingBattleAnim = FALSE;

    if (gBattleSpritesDataPtr != NULL)
    {
        gBattleSpritesDataPtr->animationData->introAnimActive = FALSE;
        for (u8 b = 0; b < gBattlersCount; b++)
        {
            gBattleSpritesDataPtr->healthBoxesData[b].ballAnimActive = FALSE;
            gBattleSpritesDataPtr->healthBoxesData[b].animFromTableActive = FALSE;
            gBattleSpritesDataPtr->healthBoxesData[b].specialAnimActive = FALSE;
        }
    }

    gBattleControllerExecFlags = 0;
    if (battler < gBattlersCount)
        gBattlerControllerFuncs[battler] = OpponentBufferRunCommand;
    TcgPlayer_ResumeController(GetBattlerAtPosition(B_POSITION_PLAYER_LEFT));
    TcgTurn_End();
}

static void TcgOpponent_FinishOpeningTurn(enum BattlerId battler)
{
    TcgOpponent_LogState(15);
    if (!gTcgBattleState.opponentOpeningTurnActive)
        return;

    gTcgBattleState.opponentOpeningTurnActive = FALSE;
    gTcgBattleState.opponentOpeningTurnDone = TRUE;
    TcgOpponent_JoinAndFinish(battler);

    if (!gTcgBattleState.activeMonPlaced)
    {
        // Do not reload the whole BG0 textbox here. mGBA H3.15 proved that
        // this reload is the rival-first black row: it rewrites the BG0
        // character/tilemap data, including B_WIN_MSG's VRAM tiles, and the
        // prompt's CopyWindowToVram() lands one frame later. The per-animation
        // TcgAnim_ChangesBackground() path already restores any background an
        // opening Trainer animation actually changed.
        gTcgBattleState.phase = TCG_PHASE_INTRO;
        UpdateTcgBenchHealthboxes();
    }
}

void TcgOpponent_StartOpeningTurn(enum BattlerId battler)
{
    u8 task;

    if (gTcgBattleState.opponentOpeningTurnDone
     || gTcgBattleState.opponentOpeningTurnActive)
        return;

    gTcgBattleState.opponentOpeningTurnActive = TRUE;
    gTcgBattleState.opponentOpeningTurnDone = FALSE;
    gTcgBattleState.opponentActiveRevealed = TRUE;
    TcgOpponent_LogState(14);

    // The intro has already sent out the rival Active. Enable the battle
    // presentation (bench UI/animations) while the AI plays its first turn.
    gTcgBattleState.phase = TCG_PHASE_BATTLE;
    TcgTurn_SetBusy(TRUE);
    TcgOpponent_StartTurnWatchdog(battler);
    sTcgOpponentActionFinished = FALSE;
    sTcgOpponentActionSubmitted = FALSE;
    sTcgOpponentForcePass = FALSE;
    sTcgOpponentStopTurn = FALSE;
    TcgTurn_ShowBanner(B_SIDE_OPPONENT);
    gBattlerControllerFuncs[battler] = BattleControllerDummy;

    task = CreateTask(Task_TcgOpponentTurn, 1);
    if (task >= NUM_TASKS || !gTasks[task].isActive || gTasks[task].func != Task_TcgOpponentTurn)
    {
        gTcgBattleState.opponentOpeningTurnActive = FALSE;
        gTcgBattleState.opponentOpeningTurnDone = TRUE;
        gBattlerControllerFuncs[battler] = OpponentBufferRunCommand;
        TcgTurn_SetBusy(FALSE);
        TcgOpponent_EngineActionConsumed();
        if (!gTcgBattleState.activeMonPlaced)
            gTcgBattleState.phase = TCG_PHASE_INTRO;
        UpdateTcgBenchHealthboxes();
        return;
    }

    sTcgOpponentTurnTaskId = task;
    gTasks[task].data[0] = battler;
    gTasks[task].data[1] = 0;
    gTasks[task].data[2] = STEP_DRAW;
    gTasks[task].data[6] = 0;
    gTasks[task].data[7] = 0;
    gTasks[task].data[8] = 0xFF;
    gTasks[task].data[9] = 0xFF;
    gTasks[task].data[10] = 0;
}

bool32 TcgOpponent_OpeningTurnDone(void)
{
    return gTcgBattleState.opponentOpeningTurnDone;
}

static void OpponentSkipTcgTurn(enum BattlerId battler)
{
    if (gTcgBattleState.opponentOpeningTurnActive)
    {
        TcgOpponent_FinishOpeningTurn(battler);
        return;
    }

    if (sTcgOpponentActionSubmitted)
        return;

    sTcgOpponentActionSubmitted = TRUE;
    TcgTurn_SetBusy(FALSE);
    // A Trainer animation or target task may have left the player controller
    // on BattleControllerDummy. Restore it before the engine moves to the
    // player's next action, otherwise a valid pass still looks like a freeze.
    TcgPlayer_ResumeController(GetBattlerAtPosition(B_POSITION_PLAYER_LEFT));
    DebugPrintfLevel(MGBA_LOG_ERROR, "TCGOPP submit pass b=%d", battler);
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

static struct Pokemon *OpponentParty(void)
{
    return gParties[B_TRAINER_OPPONENT_A];
}

static u8 OpponentCountFieldPokemon(void)
{
    struct Pokemon *party = OpponentParty();
    u8 count = 0;

    for (u8 slot = 0; slot < MAX_FIELD_POKEMON; slot++)
    {
        if (GetMonData(&party[slot], MON_DATA_SPECIES) != SPECIES_NONE
         && GetMonData(&party[slot], MON_DATA_HP) > 0)
            count++;
    }
    return count;
}

static u8 OpponentCountBenchPokemon(void)
{
    struct Pokemon *party = OpponentParty();
    u8 count = 0;

    for (u8 slot = 1; slot < MAX_FIELD_POKEMON; slot++)
    {
        if (GetMonData(&party[slot], MON_DATA_SPECIES) != SPECIES_NONE
         && GetMonData(&party[slot], MON_DATA_HP) > 0)
            count++;
    }
    return count;
}

static u8 FoeCountBenchPokemon(void)
{
    struct Pokemon *party = gParties[B_TRAINER_PLAYER];
    u8 count = 0;

    for (u8 slot = 1; slot < MAX_FIELD_POKEMON; slot++)
    {
        if (GetMonData(&party[slot], MON_DATA_SPECIES) != SPECIES_NONE
         && GetMonData(&party[slot], MON_DATA_HP) > 0)
            count++;
    }
    return count;
}

static u8 FoeCountFieldPokemon(void)
{
    return FoeCountBenchPokemon() + 1;
}

static bool8 OpponentHandHasEvolutionFor(u16 species)
{
    for (u8 i = 0; i < gTcgBattleState.opponentHandCount; i++)
    {
        const struct TcgCardInfo *info = GetTcgCardInfo(gTcgBattleState.opponentHand[i]);
        if (info != NULL
         && (info->cardType == CARD_TYPE_POKEMON_STAGE1 || info->cardType == CARD_TYPE_POKEMON_STAGE2)
         && info->preEvoSpecies == species)
            return TRUE;
    }
    return FALSE;
}

static bool8 OpponentDeckHasEvolutionFor(u16 species)
{
    for (u8 i = 0; i < gTcgBattleState.opponentDeckRemainingCount; i++)
    {
        const struct TcgCardInfo *info = GetTcgCardInfo(gTcgBattleState.opponentDeckRemaining[i]);
        if (info != NULL
         && (info->cardType == CARD_TYPE_POKEMON_STAGE1 || info->cardType == CARD_TYPE_POKEMON_STAGE2)
         && info->preEvoSpecies == species)
            return TRUE;
    }
    return FALSE;
}

static bool8 OpponentHasPowerToBlock(void)
{
    struct Pokemon *party = gParties[B_TRAINER_PLAYER];

    for (u8 slot = 0; slot < MAX_FIELD_POKEMON; slot++)
    {
        const struct TcgCardInfo *info;
        if (GetMonData(&party[slot], MON_DATA_SPECIES) == SPECIES_NONE
         || GetMonData(&party[slot], MON_DATA_HP) == 0)
            continue;
        info = GetTcgCardInfo(GetMonCardId(&party[slot]));
        if (info != NULL && info->pokemonPowerId != 0)
            return TRUE;
    }
    return FALSE;
}

// Score a Trainer card in the current board state. Zero means "do not use";
// anything above the AI threshold is worth spending. Inspired by the phase
// tables and card priorities in poketcg2-en's engine/bank05/bank12 AI.
static u16 TcgOpponent_ScoreTrainer(u16 cardId)
{
    struct Pokemon *party = OpponentParty();
    struct Pokemon *foe = gParties[B_TRAINER_PLAYER];
    u16 hp = GetMonData(&party[0], MON_DATA_HP);
    u16 maxHp = GetMonData(&party[0], MON_DATA_MAX_HP);
    u16 missing = (maxHp > hp) ? maxHp - hp : 0;
    u16 foeHp = GetMonData(&foe[0], MON_DATA_HP);
    u16 damage = 0;
    u8 move = GetTcgBestAffordableMove(B_SIDE_OPPONENT, 0, &damage);
    bool8 canAttack = (move != 0xFF);
    u8 hand = gTcgBattleState.opponentHandCount;
    u8 foeHand = TcgHand_GetCount();
    u8 bench = OpponentCountBenchPokemon();
    u8 field = OpponentCountFieldPokemon();
    u16 totalDamage = 0;

    for (u8 slot = 0; slot < MAX_FIELD_POKEMON; slot++)
    {
        u16 monHp = GetMonData(&party[slot], MON_DATA_HP);
        u16 monMax = GetMonData(&party[slot], MON_DATA_MAX_HP);
        if (GetMonData(&party[slot], MON_DATA_SPECIES) != SPECIES_NONE && monMax > monHp)
            totalDamage += monMax - monHp;
    }

    switch (cardId)
    {
    case CARD_PROFESSOR_OAK:
        return (hand <= 3) ? 95 : ((hand <= 5) ? 65 : 20);
    case CARD_BILL:
    case CARD_BILLS_TELEPORTER:
        return (hand <= 4) ? 85 : 50;
    case CARD_HERE_COMES_TEAM_ROCKET:
        return 35;
    case CARD_CHALLENGE:
        return 45;
    case CARD_POTION:
        return (missing >= 20) ? 65 : 0;
    case CARD_SUPER_POTION:
        return (missing >= 30) ? 70 : 0;
    case CARD_FULL_HEAL:
        return (gBattleMons[GetBattlerAtPosition(B_POSITION_OPPONENT_LEFT)].status1 != 0
             || gBattleMons[GetBattlerAtPosition(B_POSITION_OPPONENT_LEFT)].volatiles.confusionTimer > 0) ? 80 : 0;
    case CARD_POKEMON_CENTER:
        return (totalDamage >= 40) ? 80 : 0;
    case CARD_SWITCH:
        return (bench > 0 && maxHp > 0 && hp * 100 / maxHp <= 45) ? 75 : 0;
    case CARD_GUST_OF_WIND:
        if (bench == 0 || !canAttack)
            return 0;
        for (u8 slot = 1; slot < MAX_FIELD_POKEMON; slot++)
        {
            u16 benchHp = GetMonData(&foe[slot], MON_DATA_HP);
            if (GetMonData(&foe[slot], MON_DATA_SPECIES) != SPECIES_NONE && benchHp > 0 && damage >= benchHp)
                return 95;
        }
        return 25;
    case CARD_PLUS_POWER:
        if (!canAttack)
            return 0;
        return (damage < foeHp && damage + 10 >= foeHp) ? 95 : 30;
    case CARD_DEFENDER:
        return (maxHp > 0 && hp * 100 / maxHp <= 60) ? 65 : 20;
    case CARD_ENERGY_REMOVAL:
        return (gTcgBattleState.slotEnergyCount[B_SIDE_PLAYER][0] > 0) ? 60 : 0;
    case CARD_SUPER_ENERGY_REMOVAL:
        return (gTcgBattleState.slotEnergyCount[B_SIDE_PLAYER][0] >= 2) ? 75 : 0;
    case CARD_SLEEP:
        return 55;
    case CARD_IMAKUNI_CARD:
        return 45;
    case CARD_GOOP_GAS_ATTACK:
        return OpponentHasPowerToBlock() ? 85 : 0;
    case CARD_COMPUTER_ERROR:
        return (foeHand >= 6) ? 55 : 0;
    case CARD_LASS:
        return 60;
    case CARD_ROCKETS_SNEAK_ATTACK:
        return 60;
    case CARD_THE_ROCKETS_TRAP:
        return (foeHand >= 3) ? 55 : 20;
    case CARD_IMPOSTER_PROFESSOR_OAK:
        return (foeHand <= 3) ? 60 : 15;
    case CARD_IMPOSTER_OAKS_REVENGE:
        return (foeHand >= 5) ? 55 : 20;
    case CARD_MASTER_BALL:
        return 85;
    case CARD_COMPUTER_SEARCH:
        return 70;
    case CARD_POKE_RECEIVER:
        return 65;
    case CARD_BILLS_COMPUTER:
    case CARD_THE_BOSSS_WAY:
    case CARD_MOON_STONE:
        return 60;
    case CARD_POKEMON_BREEDER:
        return TcgTrainerRules_CanUseBreeder(B_SIDE_OPPONENT) ? 75 : 0;
    case CARD_REVIVE:
    case CARD_MAX_REVIVE:
        return (field < MAX_FIELD_POKEMON) ? 85 : 0;
    case CARD_MR_FUJI:
        return (bench > 0 && totalDamage >= 20) ? 60 : 0;
    case CARD_SCOOP_UP:
    case CARD_SUPER_SCOOP_UP:
        return (bench > 0 && hp * 100 / maxHp <= 50) ? 30 : 0;
    case CARD_POKEMON_FLUTE:
        return 55;
    case CARD_ITEM_FINDER:
        return 45;
    case CARD_POKEMON_TRADER:
        return 50;
    case CARD_DEVOLUTION_SPRAY:
        return 25;
    case CARD_POKEMON_RECALL:
        return 35;
    case CARD_NIGHTLY_GARBAGE_RUN:
        return 35;
    case CARD_RECYCLE:
        return 20;
    case CARD_FOSSIL_EXCAVATION:
        return 50;
    case CARD_MAINTENANCE:
        return 20;
    case CARD_GAMBLER:
        return (hand <= 2) ? 35 : 0;
    case CARD_POKEDEX:
        return 25;
    case CARD_DIGGER:
        return 20;
    default:
        return 15;
    }
}

static s8 FindOpponentTrainerCard(void)
{
    s8 bestIndex = -1;
    u16 bestScore = 0;

    for (u8 i = 0; i < gTcgBattleState.opponentHandCount; i++)
    {
        u16 cardId = gTcgBattleState.opponentHand[i];
        u16 score;

        if (!IsSupportedOpponentTrainer(cardId))
            continue;
        if (!TcgTrainerRules_CanUse(cardId, B_SIDE_OPPONENT))
            continue;

        score = TcgOpponent_ScoreTrainer(cardId);
        if (score > bestScore)
        {
            bestScore = score;
            bestIndex = i;
        }
    }

    return (bestScore >= 25) ? bestIndex : -1;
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
    case CARD_POKE_RECEIVER:
        ptr = StringCopy(ptr, TCG_TEXT_OPPONENT_GOT_BASIC);
        break;
    case CARD_MASTER_BALL:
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


static void Tcg_BuildOpponentPlayMessage(u16 cardId, u8 *line)
{
    const struct TcgCardInfo *info = GetTcgCardInfo(cardId);
    const u8 *trainerName = NULL;
    u8 *ptr = line;

    if ((gBattleTypeFlags & BATTLE_TYPE_TRAINER)
     && TRAINER_BATTLE_PARAM.opponentA != TRAINER_NONE)
        trainerName = GetTrainerNameFromId(TRAINER_BATTLE_PARAM.opponentA);

    if (trainerName != NULL && trainerName[0] != EOS)
    {
        ptr = StringCopy(ptr, TCG_TEXT_FOE_PREFIX);
        ptr = StringCopy(ptr, trainerName);
        ptr = StringCopy(ptr, TCG_TEXT_PLAYED_SUFFIX);
    }
    else
    {
        ptr = StringCopy(ptr, TCG_TEXT_OPPONENT_PLAYED_PREFIX);
    }

    ptr = StringCopy(ptr, (info != NULL && info->name != NULL) ? info->name : TCG_TEXT_A_CARD);
    *ptr++ = CHAR_EXCL_MARK;
    *ptr = EOS;
}

static void Task_OpponentTrainerCard(u8 taskId)
{
    s16 *data = gTasks[taskId].data;
    u16 cardId = data[3];
    u8 line[64];

    if (data[11] != data[0])
    {
        data[11] = data[0];
        data[10] = 0;
        TcgOpponent_LogState(32);
        DebugPrintfLevel(MGBA_LOG_ERROR,
            "TCGOPP trainer-state id=%d state=%d card=%d msg=%d animq=%d script=%d d6=%d",
            taskId, data[0], cardId, TcgMessage_IsBusy(), TcgAnim_IsBusy(),
            gAnimScriptActive, data[6]);
    }
    else if (++data[10] >= 60)
    {
        data[10] = 0;
        TcgOpponent_LogState(33);
        DebugPrintfLevel(MGBA_LOG_ERROR,
            "TCGOPP trainer-wait id=%d state=%d card=%d msg=%d animq=%d script=%d d6=%d",
            taskId, data[0], cardId, TcgMessage_IsBusy(), TcgAnim_IsBusy(),
            gAnimScriptActive, data[6]);
    }

    switch (data[0])
    {
    case 0:
        {
            Tcg_BuildOpponentPlayMessage(cardId, line);
            gBattle_BG0_X = 0;
            gBattle_BG0_Y = 0;
            TcgMessage_Show(B_WIN_MSG, line);
            data[0]++;
        }
        break;
    case 1:
        if (TcgMessage_IsBusy())
        {
            if (++data[6] > 300)
            {
                TcgMessage_Reset();
                data[6] = 0;
            }
            else
            {
                return;
            }
        }
        data[6] = 0;
        {
            u8 animTarget = Tcg_TrainerAnimationTarget(cardId, B_BATTLER_1, 0xFF);

            data[5] = animTarget;
            if (gTcgBattleState.opponentOpeningTurnActive)
            {
                // The player has no Active sprite yet during the rival's opening
                // turn. Skip the table animation that would target battler 0.
                data[0] = 2;
                break;
            }
            if (animTarget == 0xFF)
            {
                // Bench-only feedback; no Active animation.
                data[0] = 2;
                break;
            }
            gBattlerControllerFuncs[0] = BattleControllerDummy;
            TcgStartTableAnimationPair(B_BATTLER_1, animTarget,
                                       TcgTrainerRules_GetAnimation(cardId));
            data[4] = 0;
            data[0] = 5;
        }
        break;
    case 5:
        if (!TcgTableAnimationActive(0) || ++data[4] > 180)
        {
            u16 animId = TcgTrainerRules_GetAnimation(cardId);

            if (data[4] > 180)
                TcgAnim_Reset();
            gBattle_BG0_X = 0;
            gBattle_BG0_Y = 0;
            if (TcgAnim_ChangesBackground(animId))
            {
                LoadBattleTextboxAndBackground();
                FillAroundBattleWindows();
            }
            TcgBattlerVisual_Settle(B_SIDE_PLAYER);
            TcgBattlerVisual_Settle(B_SIDE_OPPONENT);
            TcgMessage_PrepareWindow(B_WIN_MSG);
            gBattlerControllerFuncs[0] = Tcg_PlayerBufferRunCommand;
            data[0] = 2;
        }
        break;
    case 2:
        {
            bool8 success = TcgTrainerRules_ExecuteOpponent(cardId);
            TcgHandleDirectFaints();
            TcgOpponent_RefreshField();

            if (data[5] == B_BATTLER_1)
                DoBounceEffect(B_BATTLER_1, BOUNCE_MON, 7, 1);
            else if (data[5] == B_BATTLER_0)
                DoBounceEffect(B_BATTLER_0, BOUNCE_MON, 7, 1);
            else
            {
                u8 targetType = TcgTrainerRules_TargetType(cardId);
                u8 benchSide = (targetType == TCG_TRAINER_TARGET_OPP_ANY
                             || targetType == TCG_TRAINER_TARGET_OPP_BENCH
                             || targetType == TCG_TRAINER_TARGET_OPP_ACTIVE)
                    ? B_SIDE_PLAYER : B_SIDE_OPPONENT;
                u8 healthboxId = gHealthboxSpriteIds[2 + benchSide];

                if (healthboxId < MAX_SPRITES && gSprites[healthboxId].inUse)
                    DoBounceEffect(2 + benchSide, BOUNCE_HEALTHBOX, 7, 1);
            }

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
            TcgUi_ShowMessageEx(B_WIN_MSG, line, 90);
            data[0]++;
        }
        break;
    case 3:
        if (TcgMessage_IsBusy())
        {
            if (++data[6] > 300)
            {
                TcgMessage_Reset();
                data[6] = 0;
            }
            else
            {
                return;
            }
        }
        data[6] = 0;
        // The linear turn driver owns the next step and the engine handshake.
        // Computer Error ends the turn without an attack.
        if (cardId == CARD_COMPUTER_ERROR)
            sTcgOpponentForcePass = TRUE;
        sTcgOpponentActionFinished = TRUE;
        DestroyTask(taskId);
        break;
    }
}

enum OpponentFieldAction
{
    OPP_FIELD_PLAY_BASIC,
    OPP_FIELD_EVOLVE,
    OPP_FIELD_ATTACH_ENERGY,
    OPP_FIELD_RETREAT,
    OPP_FIELD_POWER,
};

static void TcgOpponent_RefreshField(void)
{
    for (u8 b = 0; b < gBattlersCount; b++)
    {
        struct Pokemon *mon = GetBattlerMon(b);
        u16 species = GetMonData(mon, MON_DATA_SPECIES);
        u16 hp = GetMonData(mon, MON_DATA_HP);

        SyncBattlerStructFromPartyMon(b);

        // During the rival's pre-setup Turn 1 the player has no Active yet.
        // Never try to load a monster sprite for an empty/fainted party slot.
        if (species == SPECIES_NONE || hp == 0)
            continue;

        if (gBattlerSpriteIds[b] < MAX_SPRITES && gSprites[gBattlerSpriteIds[b]].inUse)
        {
            gSprites[gBattlerSpriteIds[b]].invisible = FALSE;
            gSprites[gBattlerSpriteIds[b]].x2 = 0;
            gSprites[gBattlerSpriteIds[b]].y2 = 0;
        }
        if (gHealthboxSpriteIds[b] < MAX_SPRITES && gSprites[gHealthboxSpriteIds[b]].inUse)
            UpdateHealthboxAttribute(gHealthboxSpriteIds[b], mon, HEALTHBOX_ALL);
    }

    // Let the animation release its palette tags before reloading battler
    // palettes. This avoids the Gust of Wind palette/invisible-sprite race.
    TcgBattlerVisual_Settle(B_SIDE_PLAYER);
    TcgBattlerVisual_Settle(B_SIDE_OPPONENT);
    UpdateTcgBenchHealthboxes();
}

static void TcgOpponent_BeginActiveReveal(enum BattlerId battler)
{
    u8 trainerId = gBattleStruct->trainerSlideSpriteIds[battler];

    gBattleResources->bufferA[battler][1] = gBattlerPartyIndexes[battler];

    // Reuse the exact intro send-out: slide the rival Trainer, throw the Ball
    // and let the normal callback create the Active. Hiding the Trainer and
    // calling StartSendOutAnim directly made it vanish with no slide.
    if (trainerId < MAX_SPRITES && gSprites[trainerId].inUse)
    {
        gSprites[trainerId].invisible = FALSE;
        if (gBattlerSpriteIds[battler] == trainerId)
            gBattlerSpriteIds[battler] = MAX_SPRITES;
        BtlController_HandleIntroTrainerBallThrow(battler, 0, NULL, 0,
                                                  Intro_TryShinyAnimShowHealthbox);
        return;
    }

    StartSendOutAnim(battler, FALSE, FALSE, FALSE);
}

static void TcgOpponent_FinishActiveReveal(enum BattlerId battler)
{
    if (gHealthboxSpriteIds[battler] < MAX_SPRITES
     && gSprites[gHealthboxSpriteIds[battler]].inUse)
    {
        UpdateHealthboxAttribute(gHealthboxSpriteIds[battler], GetBattlerMon(battler), HEALTHBOX_ALL);
        StartHealthboxSlideIn(battler);
        SetHealthboxSpriteVisible(gHealthboxSpriteIds[battler]);
        TrySetBattlerShadowSpriteCallback(battler);
    }

    if (gBattleSpritesDataPtr != NULL)
        gBattleSpritesDataPtr->healthBoxesData[battler].ballAnimActive = FALSE;

    gTcgBattleState.opponentActiveRevealed = TRUE;
}

static void OpponentRemoveHandCard(u16 cardId)
{
    for (u8 i = 0; i < gTcgBattleState.opponentHandCount; i++)
    {
        if (gTcgBattleState.opponentHand[i] == cardId)
        {
            for (u8 j = i; j + 1 < gTcgBattleState.opponentHandCount; j++)
                gTcgBattleState.opponentHand[j] = gTcgBattleState.opponentHand[j + 1];
            gTcgBattleState.opponentHand[--gTcgBattleState.opponentHandCount] = 0;
            return;
        }
    }
}

static bool8 TcgOpponent_FindEvolution(u16 *outCardId, u8 *outSlot)
{
    s16 bestScore = -1;
    u16 bestCard = 0;
    u8 bestSlot = 0xFF;

    for (u8 i = 0; i < gTcgBattleState.opponentHandCount; i++)
    {
        u16 cardId = gTcgBattleState.opponentHand[i];
        const struct TcgCardInfo *info = GetTcgCardInfo(cardId);
        u8 slot;
        s16 score;

        if (info == NULL
         || (info->cardType != CARD_TYPE_POKEMON_STAGE1 && info->cardType != CARD_TYPE_POKEMON_STAGE2))
            continue;

        slot = TcgField_FindEvolveSlot(B_SIDE_OPPONENT, info);
        if (slot == 0xFF)
            continue;

        score = info->maxHp + info->move1Damage + info->move2Damage * 2;
        if (info->cardType == CARD_TYPE_POKEMON_STAGE2)
            score += 40;
        if (slot == 0)
            score += 25;

        if (score > bestScore)
        {
            bestScore = score;
            bestCard = cardId;
            bestSlot = slot;
        }
    }

    if (bestSlot == 0xFF)
        return FALSE;
    *outCardId = bestCard;
    *outSlot = bestSlot;
    return TRUE;
}

static bool8 TcgOpponent_FindBasic(u16 *outCardId, u8 *outSlot)
{
    struct Pokemon *party = OpponentParty();
    s16 bestScore = -1;
    u16 bestCard = 0;
    u8 bestSlot = 0xFF;
    u8 bench = OpponentCountBenchPokemon();
    u8 field = OpponentCountFieldPokemon();

    if (gTcgBattleState.opponentBasicsPlayedThisTurn >= 2 && field > 0)
        return FALSE;

    if (GetMonData(&party[0], MON_DATA_SPECIES) == SPECIES_NONE)
        bestSlot = 0;
    else
        bestSlot = TcgField_FindBenchSlot(B_SIDE_OPPONENT);
    if (bestSlot == 0xFF)
        return FALSE;

    for (u8 i = 0; i < gTcgBattleState.opponentHandCount; i++)
    {
        u16 cardId = gTcgBattleState.opponentHand[i];
        const struct TcgCardInfo *info = GetTcgCardInfo(cardId);
        bool8 evolves;
        s16 score;

        if (info == NULL || info->cardType != CARD_TYPE_POKEMON_BASIC || info->species == SPECIES_NONE)
            continue;

        evolves = OpponentHandHasEvolutionFor(info->species) || OpponentDeckHasEvolutionFor(info->species);
        // Do not blindly dump every Basic. With a developed Bench only keep
        // playing Basics that are part of an evolution line or rebuild a
        // depleted board.
        if (bench >= 2 && !evolves && field >= 2)
            continue;

        score = info->maxHp + info->move1Damage + info->move2Damage + (evolves ? 80 : 0);
        if (score > bestScore)
        {
            bestScore = score;
            bestCard = cardId;
        }
    }

    if (bestCard == 0)
        return FALSE;
    *outCardId = bestCard;
    *outSlot = bestSlot;
    return TRUE;
}

static bool8 OpponentCardUsesEnergyType(const struct TcgCardInfo *info, u8 type)
{
    return info->move1Cost.energyCount[type] > 0
        || info->move2Cost.energyCount[type] > 0;
}

static u8 TcgOpponent_ChooseEnergySlot(void)
{
    struct Pokemon *party = OpponentParty();
    u8 type = gTcgBattleState.lastGeneratedEnergyType[B_SIDE_OPPONENT];
    s16 bestScore = -1000;
    u8 bestSlot = 0;

    if (type >= NUM_ENERGY_TYPES)
        type = ENERGY_COLORLESS;

    for (u8 slot = 0; slot < MAX_FIELD_POKEMON; slot++)
    {
        const struct TcgCardInfo *info;
        s16 score = 0;
        u8 energy;

        if (GetMonData(&party[slot], MON_DATA_SPECIES) == SPECIES_NONE
         || GetMonData(&party[slot], MON_DATA_HP) == 0)
            continue;

        info = GetTcgCardInfo(GetMonCardId(&party[slot]));
        if (info == NULL)
            continue;
        energy = gTcgBattleState.slotEnergyCount[B_SIDE_OPPONENT][slot];

        if (slot == 0)
            score += 55;
        if (OpponentHandHasEvolutionFor(info->species))
            score += 45;
        if (OpponentCardUsesEnergyType(info, type))
            score += 30;
        if (info->energyType == type)
            score += 10;
        score += info->move1Damage / 10 + info->move2Damage / 10;
        if (energy >= 4)
            score -= 50;

        if (GetTcgBestAffordableMove(B_SIDE_OPPONENT, slot, NULL) != 0xFF)
            score += 20;

        if (score > bestScore)
        {
            bestScore = score;
            bestSlot = slot;
        }
    }

    return bestSlot;
}

static s8 TcgOpponent_ChooseRetreatSlot(void)
{
    struct Pokemon *party = OpponentParty();
    u16 hp = GetMonData(&party[0], MON_DATA_HP);
    u16 maxHp = GetMonData(&party[0], MON_DATA_MAX_HP);
    u8 cost = GetTcgRetreatCost(B_SIDE_OPPONENT);
    s16 activeScore;
    s16 bestScore = -1000;
    s8 bestSlot = -1;

    if (gTcgBattleState.retreatedThisTurn || OpponentCountBenchPokemon() == 0)
        return -1;
    if (gTcgBattleState.slotEnergyCount[B_SIDE_OPPONENT][0] < cost)
        return -1;

    activeScore = (GetTcgBestAffordableMove(B_SIDE_OPPONENT, 0, NULL) != 0xFF) ? 60 : 0;
    activeScore += (maxHp > 0) ? (hp * 100 / maxHp) : 0;

    // Keep a healthy attacker in front unless it cannot attack at all.
    if (GetTcgBestAffordableMove(B_SIDE_OPPONENT, 0, NULL) != 0xFF
     && maxHp > 0 && hp * 100 / maxHp > 45)
        return -1;

    for (u8 slot = 1; slot < MAX_FIELD_POKEMON; slot++)
    {
        const struct TcgCardInfo *info;
        s16 score = 0;

        if (GetMonData(&party[slot], MON_DATA_SPECIES) == SPECIES_NONE
         || GetMonData(&party[slot], MON_DATA_HP) == 0)
            continue;

        info = GetTcgCardInfo(GetMonCardId(&party[slot]));
        if (info == NULL)
            continue;

        score += GetMonData(&party[slot], MON_DATA_HP);
        score += info->move1Damage + info->move2Damage;
        if (GetTcgBestAffordableMove(B_SIDE_OPPONENT, slot, NULL) != 0xFF)
            score += 70;
        if (OpponentHandHasEvolutionFor(info->species))
            score += 30;

        if (score > bestScore)
        {
            bestScore = score;
            bestSlot = slot;
        }
    }

    return (bestScore > activeScore + 20) ? bestSlot : -1;
}

static bool8 TcgOpponent_ShouldUsePower(u8 slot, u16 powerId)
{
    struct Pokemon *own = OpponentParty();
    struct Pokemon *foe = gParties[B_TRAINER_PLAYER];

    switch (powerId)
    {
    case 2: // Solar Power
        return gBattleMons[GetBattlerAtPosition(B_POSITION_OPPONENT_LEFT)].status1 != 0
            || gBattleMons[GetBattlerAtPosition(B_POSITION_PLAYER_LEFT)].status1 != 0;
    case 3: // Energy Trans
        for (u8 s = 1; s < MAX_FIELD_POKEMON; s++)
            if (gTcgBattleState.slotEnergyByType[B_SIDE_OPPONENT][s][ENERGY_GRASS] > 0)
                return TRUE;
        return FALSE;
    case 6: // Sneak Attack
        return FoeCountFieldPokemon() > 0;
    case 7: // Pollen Stench
        return gBattleMons[GetBattlerAtPosition(B_POSITION_PLAYER_LEFT)].volatiles.confusionTimer == 0;
    case 8: // Heal
        return GetMonData(&own[slot], MON_DATA_HP) < GetMonData(&own[slot], MON_DATA_MAX_HP);
    case 19: // Rebirth
        return gTcgBattleState.slotEnergyCount[B_SIDE_OPPONENT][slot] > 0
            && GetMonData(&own[slot], MON_DATA_HP) < GetMonData(&own[slot], MON_DATA_MAX_HP);
    case 13: // Poison Mist
    case 25: // Quickfreeze
        return gBattleMons[GetBattlerAtPosition(B_POSITION_PLAYER_LEFT)].status1 == 0;
    case 14: // Gather Fire
        for (u8 s = 1; s < MAX_FIELD_POKEMON; s++)
            if (gTcgBattleState.slotEnergyByType[B_SIDE_OPPONENT][s][ENERGY_FIRE] > 0)
                return TRUE;
        return FALSE;
    case 15: // Energy Burn
        for (u8 t = 0; t < NUM_ENERGY_TYPES; t++)
            if (t != ENERGY_FIRE && gTcgBattleState.slotEnergyByType[B_SIDE_OPPONENT][slot][t] > 0)
                return TRUE;
        return FALSE;
    case 17: // Rain Dance
        for (u8 s = 0; s < MAX_FIELD_POKEMON; s++)
        {
            const struct TcgCardInfo *info;
            if (GetMonData(&own[s], MON_DATA_SPECIES) == SPECIES_NONE
             || GetMonData(&own[s], MON_DATA_HP) == 0)
                continue;
            info = GetTcgCardInfo(GetMonCardId(&own[s]));
            if (info != NULL && info->energyType == ENERGY_WATER
             && gTcgBattleState.slotEnergyCount[B_SIDE_OPPONENT][s] < 4)
                return TRUE;
        }
        return FALSE;
    case 18: // Cowardice
        {
            u16 hp = GetMonData(&own[0], MON_DATA_HP);
            u16 maxHp = GetMonData(&own[0], MON_DATA_MAX_HP);
            return slot == 0 && OpponentCountBenchPokemon() > 0
                && maxHp > 0 && hp * 100 / maxHp <= 40;
        }
    case 22: // Prehistoric Dream
        {
            const struct TcgCardInfo *info = GetTcgCardInfo(GetMonCardId(&own[slot]));
            return info != NULL && (info->species == SPECIES_OMANYTE || info->species == SPECIES_OMASTAR
                || info->species == SPECIES_KABUTO || info->species == SPECIES_KABUTOPS
                || info->species == SPECIES_AERODACTYL);
        }
    case 23: // Fossil Guidance
        for (u8 i = 0; i < gTcgBattleState.playerDiscardCount; i++)
            if (gTcgBattleState.playerDiscardPile[i] == CARD_MYSTERIOUS_FOSSIL)
                return TRUE;
        return FALSE;
    case 26: // Magnet
        for (u8 i = 0; i < gTcgBattleState.opponentDeckRemainingCount; i++)
        {
            const struct TcgCardInfo *info = GetTcgCardInfo(gTcgBattleState.opponentDeckRemaining[i]);
            if (info != NULL && info->species == SPECIES_MAGNEMITE)
                return TRUE;
        }
        return FALSE;
    case 27: // Peal of Thunder
        return FoeCountFieldPokemon() > 0;
    case 34: // Fossilize
        return FALSE;
    case 36: // Matter Exchange
        return gTcgBattleState.opponentHandCount > 0 && gTcgBattleState.opponentDeckRemainingCount > 0;
    case 37: // Damage Swap
        return GetMonData(&own[0], MON_DATA_HP) < GetMonData(&own[0], MON_DATA_MAX_HP)
            && OpponentCountBenchPokemon() > 0;
    case 38: // Strange Behavior
        for (u8 s = 1; s < MAX_FIELD_POKEMON; s++)
        {
            u16 hp = GetMonData(&own[s], MON_DATA_HP);
            u16 maxHp = GetMonData(&own[s], MON_DATA_MAX_HP);
            if (GetMonData(&own[s], MON_DATA_SPECIES) != SPECIES_NONE && hp > 0 && hp < maxHp)
                return TRUE;
        }
        return FALSE;
    case 39: // Reel In
        return FALSE;
    case 41: // Curse
        return GetMonData(&foe[0], MON_DATA_HP) < GetMonData(&foe[0], MON_DATA_MAX_HP)
            && OpponentCountBenchPokemon() > 0;
    case 43: // Play Tricks
        return FALSE;
    case 44: // Long-Distance Hypnosis
        return gBattleMons[GetBattlerAtPosition(B_POSITION_PLAYER_LEFT)].status1 == 0;
    case 50: // Trickery
        return gTcgBattleState.opponentDeckRemainingCount > 0;
    case 52: // Helping Hand
        return gBattleMons[GetBattlerAtPosition(B_POSITION_OPPONENT_LEFT)].status1 != 0
            || gBattleMons[GetBattlerAtPosition(B_POSITION_OPPONENT_LEFT)].volatiles.confusionTimer > 0;
    case 56: // Evolutionary Light
        for (u8 i = 0; i < gTcgBattleState.opponentDeckRemainingCount; i++)
        {
            const struct TcgCardInfo *info = GetTcgCardInfo(gTcgBattleState.opponentDeckRemaining[i]);
            if (info != NULL && (info->cardType == CARD_TYPE_POKEMON_STAGE1 || info->cardType == CARD_TYPE_POKEMON_STAGE2))
                return TRUE;
        }
        return FALSE;
    case 58: // Special Delivery
        return gTcgBattleState.opponentDeckRemainingCount > 0;
    case 59: // Step In
        {
            u16 hp = GetMonData(&own[0], MON_DATA_HP);
            u16 maxHp = GetMonData(&own[0], MON_DATA_MAX_HP);
            return slot > 0
                && (GetTcgBestAffordableMove(B_SIDE_OPPONENT, 0, NULL) == 0xFF
                 || (maxHp > 0 && hp * 100 / maxHp <= 40));
        }
    case 60: // Summon Minions
        return OpponentCountBenchPokemon() < 3 && gTcgBattleState.opponentDeckRemainingCount > 0;
    default:
        return FALSE;
    }
}

static bool8 TcgOpponent_TryPower(enum BattlerId battler, u8 *outSlot, u16 *outCard)
{
    struct Pokemon *party = OpponentParty();
    enum BattlerId active = GetBattlerAtPosition(B_POSITION_OPPONENT_LEFT);

    if (gTcgBattleState.goopGasActive[B_SIDE_OPPONENT]
     || gTcgBattleState.goopGasActive[B_SIDE_PLAYER])
        return FALSE;

    // Muk: Toxic Gas nullifies every other Power while either Active is Muk.
    if (GetMonCardId(GetBattlerMon(GetBattlerAtPosition(B_POSITION_PLAYER_LEFT))) == CARD_MUK
     || GetMonCardId(GetBattlerMon(GetBattlerAtPosition(B_POSITION_OPPONENT_LEFT))) == CARD_MUK)
        return FALSE;

    for (u8 slot = 0; slot < MAX_FIELD_POKEMON; slot++)
    {
        const struct TcgCardInfo *info;
        u16 cardId;

        if (GetMonData(&party[slot], MON_DATA_SPECIES) == SPECIES_NONE
         || GetMonData(&party[slot], MON_DATA_HP) == 0)
            continue;
        cardId = GetMonCardId(&party[slot]);
        info = GetTcgCardInfo(cardId);
        if (info == NULL || info->pokemonPowerId == 0)
            continue;
        if (!TcgPowerIsManuallyActivatable(info->pokemonPowerId))
            continue;
        if ((info->pokemonPowerId == 52 || info->pokemonPowerId == 59) && slot == 0)
            continue; // Helping Hand / Step In are Bench-only
        if (info->pokemonPowerId == 18 && slot != 0)
            continue; // Cowardice is Active-only
        if (slot == 0
         && ((gBattleMons[active].status1 & (STATUS1_SLEEP | STATUS1_PARALYSIS))
          || gBattleMons[active].volatiles.confusionTimer > 0))
            continue;
        if (gTcgBattleState.powerUsedThisTurn[B_SIDE_OPPONENT * PARTY_SIZE + slot])
            continue;
        if (!TcgOpponent_ShouldUsePower(slot, info->pokemonPowerId))
            continue;

        *outSlot = slot;
        *outCard = cardId;
        return TRUE;
    }
    return FALSE;
}

static void Task_TcgOpponentFieldAction(u8 taskId)
{
    s16 *data = gTasks[taskId].data;
    enum BattlerId battler = data[2];
    u8 action = data[1];
    u16 cardId = data[3];
    u8 slot = data[4];
    u8 line[64];

    if (data[11] != data[0])
    {
        data[11] = data[0];
        data[10] = 0;
        TcgOpponent_LogState(30);
        DebugPrintfLevel(MGBA_LOG_ERROR,
            "TCGOPP field-state=%d action=%d card=%d slot=%d msg=%d animq=%d script=%d",
            data[0], action, cardId, slot, TcgMessage_IsBusy(),
            TcgAnim_IsBusy(), gAnimScriptActive);
    }
    else if (++data[10] >= 60)
    {
        data[10] = 0;
        TcgOpponent_LogState(31);
        DebugPrintfLevel(MGBA_LOG_ERROR,
            "TCGOPP field-wait state=%d action=%d card=%d slot=%d msg=%d animq=%d script=%d frame=%d",
            data[0], action, cardId, slot, TcgMessage_IsBusy(),
            TcgAnim_IsBusy(), gAnimScriptActive, data[6]);
    }

    // Let any previous queued message (for example a Trainer result) finish
    // before executing and printing this field action; otherwise the field
    // message is immediately overwritten by the older queue entry. Attachment
    // has its own bounded wait below and must not be blocked by a lost message
    // owner.
    if (TcgMessage_IsBusy()
     && !(action == OPP_FIELD_ATTACH_ENERGY && data[0] != 0))
    {
        if (++data[6] > 300)
        {
            TcgMessage_Reset();
            data[6] = 0;
        }
        else
        {
            return;
        }
    }
    data[6] = 0;

    switch (data[0])
    {
    case 0:
        {
            bool8 success = FALSE;
            const struct TcgCardInfo *info = GetTcgCardInfo(cardId);

            switch (action)
            {
            case OPP_FIELD_PLAY_BASIC:
                success = TcgField_PlayBasic(B_SIDE_OPPONENT, cardId, slot);
                if (success)
                {
                    OpponentRemoveHandCard(cardId);
                    gTcgBattleState.opponentBasicsPlayedThisTurn++;
                    if (slot > 0)
                        PlaySE(SE_BALL_THROW);
                }
                break;
            case OPP_FIELD_EVOLVE:
                success = TcgField_Evolve(B_SIDE_OPPONENT, slot, cardId);
                if (success)
                    OpponentRemoveHandCard(cardId);
                break;
            case OPP_FIELD_ATTACH_ENERGY:
                AttachTurnEnergyToSlot(B_SIDE_OPPONENT, slot);
                TcgEnergy_PlayAttachAnimation(B_SIDE_OPPONENT, slot,
                    gTcgBattleState.lastAttachedEnergyType[B_SIDE_OPPONENT]);
                success = TRUE;
                break;
            case OPP_FIELD_RETREAT:
                {
                    struct Pokemon *party = OpponentParty();
                    u8 cost = GetTcgRetreatCost(B_SIDE_OPPONENT);
                    if (gTcgBattleState.slotEnergyCount[B_SIDE_OPPONENT][0] >= cost)
                    {
                        DiscardEnergyFromSlot(B_SIDE_OPPONENT, 0, cost);
                        if (TcgForceSwitchSide(B_SIDE_OPPONENT, slot))
                        {
                            gTcgBattleState.retreatedThisTurn = TRUE;

                        // Dark Ivysaur: Vine Pull also drags out a foe
                        // Benched Pokémon when the opponent retreats.
                        {
                            const struct TcgCardInfo *oldInfo =
                                GetTcgCardInfo(GetMonCardId(&party[slot]));
                            if (oldInfo != NULL && oldInfo->pokemonPowerId == 1)
                            {
                                struct Pokemon *foe = gParties[B_TRAINER_PLAYER];
                                for (u8 s = 1; s < MAX_FIELD_POKEMON; s++)
                                {
                                    if (GetMonData(&foe[s], MON_DATA_SPECIES) != SPECIES_NONE
                                     && GetMonData(&foe[s], MON_DATA_HP) > 0)
                                    {
                                        TcgForceSwitchSide(B_SIDE_PLAYER, s);
                                        break;
                                    }
                                }
                            }
                        }
                            success = TRUE;
                        }
                    }
                }
                break;
            case OPP_FIELD_POWER:
                if (!gTcgBattleState.opponentOpeningTurnActive)
                {
                    if (slot == 0)
                    {
                        gBattlerControllerFuncs[0] = BattleControllerDummy;
                        TcgStartTableAnimationPair(B_BATTLER_1, B_BATTLER_1,
                                                   TcgPowerAnimation(info ? info->pokemonPowerId : 0));
                    }
                    else if (gHealthboxSpriteIds[3] < MAX_SPRITES
                          && gSprites[gHealthboxSpriteIds[3]].inUse)
                    {
                        DoBounceEffect(3, BOUNCE_HEALTHBOX, 7, 1);
                    }
                }
                data[0] = 6;
                break;
            }

            if (action == OPP_FIELD_POWER)
                break;

            if (success)
            {
                switch (action)
                {
                case OPP_FIELD_PLAY_BASIC:
                    Tcg_BuildOpponentPlayMessage(cardId, line);
                    break;
                case OPP_FIELD_EVOLVE:
                    StringCopy(line, COMPOUND_STRING("A foe Pokemon\nevolved!"));
                    break;
                case OPP_FIELD_ATTACH_ENERGY:
                    StringCopy(line, COMPOUND_STRING("The foe attached\nEnergy."));
                    break;
                case OPP_FIELD_RETREAT:
                    StringCopy(line, TCG_TEXT_OPPONENT_SWITCHED);
                    break;
                }
                if (action == OPP_FIELD_ATTACH_ENERGY)
                {
                    gBattle_BG0_X = 0;
                    gBattle_BG0_Y = 0;
                    TcgMessage_Show(B_WIN_MSG, line);
                }
                else
                {
                    TcgUi_ShowMessage(B_WIN_MSG, line);
                }
                data[5] = 1;
                data[0] = 1;
            }
            else
            {
                data[5] = 0;
                data[0] = 2;
            }
        }
        break;
    case 6:
        if (TcgTableAnimationActive(0))
        {
            if (++data[7] < 180)
                return;
            TcgAnim_Reset();
            data[7] = 0;
        }
        gBattle_BG0_X = 0;
        gBattle_BG0_Y = 0;
        LoadBattleTextboxAndBackground();
        FillAroundBattleWindows();
        gBattlerControllerFuncs[0] = Tcg_PlayerBufferRunCommand;
        TcgOpponent_RefreshField();
        {
            const struct TcgCardInfo *powerInfo = GetTcgCardInfo(cardId);
            bool8 powerSuccess;

            // Announce before resolving so coin flips and results append after
            // the Power name in the message queue.
            StringCopy(line, COMPOUND_STRING("The foe used\n"));
            if (powerInfo != NULL && powerInfo->powerName != NULL)
                StringCopy(line + StringLength(line), powerInfo->powerName);
            StringCopy(line + StringLength(line), COMPOUND_STRING("!"));
            TcgUi_ShowMessage(B_WIN_MSG, line);

            powerSuccess = ExecutePokemonPower(cardId, slot, battler);

            if (powerSuccess)
            {
                TcgHandleDirectFaints();
                TcgOpponent_RefreshField();
                data[5] = 1;
                data[0] = 1;
            }
            else
            {
                data[5] = 0;
                data[0] = 2;
            }
        }
        break;
    case 1:
        if (action == OPP_FIELD_ATTACH_ENERGY)
        {
            // Give the attachment line a fixed reading time, then release the
            // message owner unconditionally and continue the AI turn. This
            // uses its own timer: data[6] is the previous-message wait and is
            // reset every frame above, so reusing it would never reach 60.
            if (++data[8] < 60)
                return;
            data[8] = 0;
            TcgMessage_Reset();
            TcgUi_ClearWindowWithBattleFill(B_WIN_MSG);
            data[0] = 2;
            break;
        }
        if (TcgMessage_IsBusy())
            return;
        data[0] = 2;
        break;
    case 2:
        // Never let the next AI step start while the previous themed
        // animation is still queued or owns the animation engine.
        if (TcgTableAnimationActive(0))
        {
            if (++data[9] < 180)
                return;
            TcgAnim_Reset();
            data[9] = 0;
        }
        TcgOpponent_RefreshField();
        sTcgOpponentActionFinished = TRUE;
        DestroyTask(taskId);
        break;
    }
}

static bool32 TcgOpponent_CanAttack(void);

static void TcgOpponent_SubmitAction(enum BattlerId battler)
{
    TcgOpponent_LogState(17);
    if (gTcgBattleState.opponentOpeningTurnActive)
    {
        TcgOpponent_FinishOpeningTurn(battler);
        return;
    }

    // Never emit two actions for one turn. The turn-level watchdog may have
    // already passed on the opponent's behalf.
    if (sTcgOpponentActionSubmitted)
        return;

    if (gBattleOutcome != 0 || sTcgOpponentForcePass || !TcgOpponent_CanAttack())
    {
        sTcgOpponentForcePass = FALSE;
        TcgOpponent_LogState(18);
        OpponentSkipTcgTurn(battler);
        return;
    }

    sTcgOpponentActionSubmitted = TRUE;
    TcgTurn_SetBusy(FALSE);
    DebugPrintfLevel(MGBA_LOG_ERROR, "TCGOPP submit attack b=%d", battler);
    BtlController_EmitTwoReturnValues(battler, B_COMM_TO_ENGINE, B_ACTION_USE_MOVE, 0);
    BtlController_Complete(battler);
}

static bool8 TcgOpponent_ScheduleFieldAction(enum BattlerId battler, u8 action, u16 cardId, u8 slot)
{
    u8 task = CreateTask(Task_TcgOpponentFieldAction, 1);

    if (task >= NUM_TASKS || !gTasks[task].isActive || gTasks[task].func != Task_TcgOpponentFieldAction)
        return FALSE;
    gTasks[task].data[0] = 0;
    gTasks[task].data[1] = action;
    gTasks[task].data[2] = battler;
    gTasks[task].data[3] = cardId;
    gTasks[task].data[4] = slot;
    gTasks[task].data[6] = 0;
    gTasks[task].data[7] = 0;
    gTasks[task].data[8] = 0;
    gTasks[task].data[9] = 0;
    gTasks[task].data[10] = 0;
    gTasks[task].data[11] = 0xFF;
    return TRUE;
}

static bool32 TcgOpponent_CanAttack(void)
{
    enum BattlerId battler = GetBattlerAtPosition(B_POSITION_OPPONENT_LEFT);
    bool8 canAttack = GetTcgBestAffordableMove(B_SIDE_OPPONENT, 0, NULL) != 0xFF;

    if (gTcgBattleState.phase != TCG_PHASE_BATTLE)
        canAttack = FALSE;
    if (gBattleMons[battler].status1 & (STATUS1_SLEEP | STATUS1_PARALYSIS))
        canAttack = FALSE;
    if (gBattleTurnCounter == 0 && !gTcgBattleState.firstTurnFirstPlayer)
        canAttack = FALSE;
    return canAttack;
}

static bool8 TcgOpponent_StartTrainerTask(enum BattlerId battler)
{
    s8 trainerIndex = FindOpponentTrainerCard();
    u16 cardId;
    u8 task;

    if (trainerIndex < 0)
        return FALSE;

    cardId = gTcgBattleState.opponentHand[trainerIndex];
    for (u8 i = trainerIndex; i + 1 < gTcgBattleState.opponentHandCount; i++)
        gTcgBattleState.opponentHand[i] = gTcgBattleState.opponentHand[i + 1];
    gTcgBattleState.opponentHand[--gTcgBattleState.opponentHandCount] = 0;

    gBattlerControllerFuncs[battler] = BattleControllerDummy;
    task = CreateTask(Task_OpponentTrainerCard, 1);
    if (task >= NUM_TASKS || !gTasks[task].isActive || gTasks[task].func != Task_OpponentTrainerCard)
    {
        if (gTcgBattleState.opponentHandCount < 10)
            gTcgBattleState.opponentHand[gTcgBattleState.opponentHandCount++] = cardId;
        return FALSE;
    }

    sTcgOpponentActionFinished = FALSE;
    gTasks[task].data[0] = 0;
    gTasks[task].data[1] = 0;
    gTasks[task].data[2] = battler;
    gTasks[task].data[3] = cardId;
    gTasks[task].data[6] = 0;
    gTasks[task].data[10] = 0;
    gTasks[task].data[11] = 0xFF;
    return TRUE;
}

static bool8 TcgOpponent_StartFieldStep(enum BattlerId battler, u8 action, u16 cardId, u8 slot)
{
    sTcgOpponentActionFinished = FALSE;
    return TcgOpponent_ScheduleFieldAction(battler, action, cardId, slot);
}

static void TcgOpponent_FinishTurnTask(u8 taskId)
{
    if (sTcgOpponentTurnTaskId == taskId)
        sTcgOpponentTurnTaskId = TASK_NONE;
    DestroyTask(taskId);
}

static void Task_TcgOpponentTurn(u8 taskId)
{
    s16 *data = gTasks[taskId].data;
    enum BattlerId battler = data[0];
    u16 cardId;
    u8 slot;

    if (data[8] != data[1] || data[9] != data[2])
    {
        data[8] = data[1];
        data[9] = data[2];
        data[10] = 0;
        TcgOpponent_LogState(21);
    }
    else if (++data[10] >= 60)
    {
        data[10] = 0;
        TcgOpponent_LogState(22);
    }

    switch (data[1])
    {
    case 0:
        if (TcgMessage_IsBusy())
        {
            if (++data[7] > 300)
            {
                TcgMessage_Reset();
                data[7] = 0;
            }
            else
            {
                return;
            }
        }
        data[7] = 0;
        if (!gTcgBattleState.opponentActiveRevealed)
        {
            TcgOpponent_BeginActiveReveal(battler);
            data[6] = 0;
            data[1] = 4;
            return;
        }
        TcgTurn_Begin(B_SIDE_OPPONENT);
        data[2] = STEP_DRAW;
        sTcgOpponentForcePass = FALSE;
        data[1] = 1;
        break;
    case 4:
        if (gBattleSpritesDataPtr != NULL
         && (gBattleSpritesDataPtr->animationData->introAnimActive
          || gBattleSpritesDataPtr->healthBoxesData[battler].ballAnimActive
          || (gBattlerSpriteIds[battler] < MAX_SPRITES
           && gSprites[gBattlerSpriteIds[battler]].callback != SpriteCallbackDummy))
         && ++data[6] < 600)
            return;
        TcgOpponent_FinishActiveReveal(battler);
        data[6] = 0;
        data[1] = 0;
        break;
    case 2:
        if (sTcgOpponentStopTurn)
        {
            sTcgOpponentStopTurn = FALSE;
            TcgOpponent_FinishTurnTask(taskId);
            return;
        }
        if (sTcgOpponentActionFinished
         && !TcgMessage_IsBusy()
         && !TcgTableAnimationActive(0))
        {
            sTcgOpponentActionFinished = FALSE;
            data[6] = 0;
            data[2]++;
            data[1] = 1;
            return;
        }
        if (++data[6] > TCG_OPPONENT_STEP_WAIT_FRAMES)
        {
            // A lost field-action task must not wake up later and set the
            // shared finished flag for a different step.
            for (u8 t = 0; t < NUM_TASKS; t++)
            {
                if (gTasks[t].isActive
                 && (gTasks[t].func == Task_TcgOpponentFieldAction
                  || gTasks[t].func == Task_OpponentTrainerCard))
                    DestroyTask(t);
            }
            TcgMessage_Reset();
            TcgAnim_Reset();
            sTcgOpponentActionFinished = FALSE;
            data[6] = 0;
            data[2]++;
            data[1] = 1;
        }
        return;
    case 1:
        if (sTcgOpponentStopTurn)
        {
            sTcgOpponentStopTurn = FALSE;
            TcgOpponent_FinishTurnTask(taskId);
            return;
        }
        if (TcgMessage_IsBusy())
        {
            if (++data[7] > 300)
            {
                TcgMessage_Reset();
                data[7] = 0;
            }
            else
            {
                return;
            }
        }
        data[7] = 0;

        if (gBattleOutcome != 0 || sTcgOpponentForcePass || data[2] >= STEP_COUNT)
        {
            TcgOpponent_SubmitAction(battler);
            TcgOpponent_FinishTurnTask(taskId);
            return;
        }

        switch (data[2])
        {
        case STEP_DRAW:
            data[2]++;
            break;
        case STEP_EVOLVE:
            if (TcgOpponent_FindEvolution(&cardId, &slot)
             && TcgOpponent_StartFieldStep(battler, OPP_FIELD_EVOLVE, cardId, slot))
            {
                data[6] = 0;
                data[1] = 2;
                return;
            }
            data[2]++;
            break;
        case STEP_BENCH:
            if (TcgOpponent_FindBasic(&cardId, &slot)
             && TcgOpponent_StartFieldStep(battler, OPP_FIELD_PLAY_BASIC, cardId, slot))
            {
                data[6] = 0;
                data[1] = 2;
                return;
            }
            data[2]++;
            break;
        case STEP_POWER:
            if (TcgOpponent_TryPower(battler, &slot, &cardId)
             && TcgOpponent_StartFieldStep(battler, OPP_FIELD_POWER, cardId, slot))
            {
                data[6] = 0;
                data[1] = 2;
                return;
            }
            data[2]++;
            break;
        case STEP_TRAINERS_PRE:
            if (TcgOpponent_StartTrainerTask(battler))
            {
                data[6] = 0;
                data[1] = 2;
                return;
            }
            data[2]++;
            break;
        case STEP_ENERGY:
            if (gTcgBattleState.energyAvailable[B_SIDE_OPPONENT])
            {
                slot = TcgOpponent_ChooseEnergySlot();
                if (TcgOpponent_StartFieldStep(battler, OPP_FIELD_ATTACH_ENERGY, 0, slot))
                {
                    data[6] = 0;
                    data[1] = 2;
                    return;
                }
            }
            data[2]++;
            break;
        case STEP_RETREAT:
            {
                s8 retreatSlot = TcgOpponent_ChooseRetreatSlot();
                if (retreatSlot >= 0
                 && TcgOpponent_StartFieldStep(battler, OPP_FIELD_RETREAT, 0, retreatSlot))
                {
                    data[6] = 0;
                    data[1] = 2;
                    return;
                }
            }
            data[2]++;
            break;
        case STEP_TRAINERS_POST:
            if (TcgOpponent_StartTrainerTask(battler))
            {
                data[6] = 0;
                data[1] = 2;
                return;
            }
            data[2]++;
            break;
        case STEP_ATTACK_OR_END:
            TcgOpponent_SubmitAction(battler);
            TcgOpponent_FinishTurnTask(taskId);
            return;
        default:
            TcgOpponent_SubmitAction(battler);
            TcgOpponent_FinishTurnTask(taskId);
            return;
        }
        break;
    }
}

static void TcgOpponent_StopTurnTask(void)
{
    if (sTcgOpponentTurnTaskId < NUM_TASKS
     && gTasks[sTcgOpponentTurnTaskId].isActive
     && gTasks[sTcgOpponentTurnTaskId].func == Task_TcgOpponentTurn)
        DestroyTask(sTcgOpponentTurnTaskId);
    sTcgOpponentTurnTaskId = TASK_NONE;

    // The field/Trainer tasks own the Energy/message/animation handshake. If
    // one lost its owner it must not keep the next step or turn alive.
    for (u8 t = 0; t < NUM_TASKS; t++)
    {
        if (gTasks[t].isActive
         && (gTasks[t].func == Task_TcgOpponentFieldAction
          || gTasks[t].func == Task_OpponentTrainerCard))
            DestroyTask(t);
    }
}

static void TcgOpponent_StartTurnWatchdog(enum BattlerId battler)
{
    u8 task;

    sTcgOpponentTurnWatchdogArmed = TRUE;

    if (sTcgOpponentTurnWatchdogTaskId < NUM_TASKS
     && gTasks[sTcgOpponentTurnWatchdogTaskId].isActive
     && gTasks[sTcgOpponentTurnWatchdogTaskId].func == Task_TcgOpponentTurnWatchdog)
    {
        gTasks[sTcgOpponentTurnWatchdogTaskId].data[0] = battler;
        gTasks[sTcgOpponentTurnWatchdogTaskId].data[1] = 0;
        return;
    }

    task = CreateTask(Task_TcgOpponentTurnWatchdog, 1);
    if (task >= NUM_TASKS || !gTasks[task].isActive || gTasks[task].func != Task_TcgOpponentTurnWatchdog)
    {
        sTcgOpponentTurnWatchdogTaskId = TASK_NONE;
        sTcgOpponentTurnWatchdogArmed = FALSE;
        return;
    }

    sTcgOpponentTurnWatchdogTaskId = task;
    gTasks[task].data[0] = battler;
    gTasks[task].data[1] = 0;
}

static void Task_TcgOpponentTurnWatchdog(u8 taskId)
{
    s16 *data = gTasks[taskId].data;
    enum BattlerId battler = data[0];

    if (gBattleOutcome != 0 || !sTcgOpponentTurnWatchdogArmed)
    {
        sTcgOpponentTurnWatchdogTaskId = TASK_NONE;
        DestroyTask(taskId);
        return;
    }

    if ((data[1] % 60) == 0)
        TcgOpponent_LogState(40);

    if (++data[1] < TCG_OPPONENT_TURN_WATCHDOG_FRAMES)
        return;

    TcgOpponent_LogState(41);

    // A task/message/animation owner was lost. Stop the async driver first,
    // then guarantee that the engine receives a deterministic response.
    sTcgOpponentStopTurn = TRUE;
    sTcgOpponentActionFinished = FALSE;
    TcgOpponent_StopTurnTask();
    TcgMessage_Reset();
    TcgUi_ClearWindowWithBattleFill(B_WIN_MSG);
    TcgAnim_Reset();
    gAnimScriptActive = FALSE;
    gDoingBattleAnim = FALSE;
    // The aborted Trainer/field task may have claimed the player's controller
    // or left a stale exec bit. Release both before the pass/recovery path.
    TcgPlayer_ResumeController(GetBattlerAtPosition(B_POSITION_PLAYER_LEFT));
    MarkBattleControllerIdleOnLocal(GetBattlerAtPosition(B_POSITION_PLAYER_LEFT));

    if (gTcgBattleState.opponentOpeningTurnActive)
    {
        TcgOpponent_FinishOpeningTurn(battler);
    }
    else if (!sTcgOpponentActionSubmitted)
    {
        // The engine is still waiting for ChooseAction/ChooseMove. Complete it
        // with a pass instead of leaving the duel frozen.
        OpponentSkipTcgTurn(battler);
    }
    else
    {
        // The action is already in the engine. Do not emit a second one; just
        // release any stale controller owner so the engine can finish it.
        gBattlerControllerFuncs[battler] = OpponentBufferRunCommand;
        MarkBattleControllerIdleOnLocal(battler);
        TcgPlayer_ResumeController(GetBattlerAtPosition(B_POSITION_PLAYER_LEFT));
        TcgTurn_SetBusy(FALSE);
    }

    sTcgOpponentTurnWatchdogArmed = FALSE;
    sTcgOpponentTurnWatchdogTaskId = TASK_NONE;
    DestroyTask(taskId);
}

static void OpponentHandleChooseAction(enum BattlerId battler)
{
    u8 task;

    TcgOpponent_LogState(10);

    if (!TcgTurn_IsActiveSide(B_SIDE_OPPONENT))
    {
        OpponentSkipTcgTurn(battler);
        return;
    }

    if (TcgTurn_IsBusy())
    {
        TcgOpponent_LogState(11);
        // A turn is still running. The armed turn watchdog owns recovery; do
        // not create a second step task. If the watchdog is missing too, pass
        // deterministically instead of returning here forever.
        if (!sTcgOpponentTurnWatchdogArmed
         || sTcgOpponentTurnWatchdogTaskId >= NUM_TASKS
         || !gTasks[sTcgOpponentTurnWatchdogTaskId].isActive
         || gTasks[sTcgOpponentTurnWatchdogTaskId].func != Task_TcgOpponentTurnWatchdog)
        {
            TcgMessage_Reset();
            TcgAnim_Reset();
            TcgTurn_SetBusy(FALSE);
            sTcgOpponentActionSubmitted = TRUE;
            BtlController_EmitTwoReturnValues(battler, B_COMM_TO_ENGINE,
                                              B_ACTION_NOTHING_FAINTED, 0);
            BtlController_Complete(battler);
            return;
        }
        gBattlerControllerFuncs[battler] = OpponentHandleChooseAction;
        return;
    }

    TcgTurn_SetBusy(TRUE);
    TcgOpponent_StartTurnWatchdog(battler);
    sTcgOpponentActionFinished = FALSE;
    sTcgOpponentActionSubmitted = FALSE;
    sTcgOpponentForcePass = FALSE;
    sTcgOpponentStopTurn = FALSE;
    TcgTurn_ShowBanner(B_SIDE_OPPONENT);
    gBattlerControllerFuncs[battler] = BattleControllerDummy;
    TcgOpponent_LogState(12);
    task = CreateTask(Task_TcgOpponentTurn, 1);
    if (task >= NUM_TASKS || !gTasks[task].isActive || gTasks[task].func != Task_TcgOpponentTurn)
    {
        TcgMessage_Reset();
        TcgTurn_SetBusy(FALSE);
        OpponentSkipTcgTurn(battler);
        return;
    }
    sTcgOpponentTurnTaskId = task;
    gTasks[task].data[0] = battler;
    gTasks[task].data[1] = 0;
    gTasks[task].data[2] = STEP_DRAW;
    gTasks[task].data[6] = 0;
    gTasks[task].data[7] = 0;
    gTasks[task].data[8] = 0xFF;
    gTasks[task].data[9] = 0xFF;
    gTasks[task].data[10] = 0;
}

static void OpponentHandleChooseMove(enum BattlerId battler)
{
    u8 moveSlot = GetTcgBestAffordableMove(B_SIDE_OPPONENT, 0, NULL);

    TcgOpponent_LogState(50);

    // This command is only reached after FinishTurn() already committed to
    // B_ACTION_USE_MOVE. Answering with B_ACTION_NOTHING_FAINTED here would
    // desync the engine, so always return a valid move position.
    if (moveSlot == 0xFF)
    {
        for (u8 i = 0; i < MAX_MON_MOVES; i++)
        {
            if (gBattleMons[battler].moves[i] != MOVE_NONE)
            {
                moveSlot = i;
                break;
            }
        }
    }
    if (moveSlot == 0xFF)
        moveSlot = 0;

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
