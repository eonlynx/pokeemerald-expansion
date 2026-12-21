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
#include "tcg_message.h"
#include "tcg_visual.h"
#include "battle_bg.h"
#include "battle_gfx_sfx_util.h"

void Tcg_PlayerBufferRunCommand(enum BattlerId battler);

#define TCG_OPPONENT_STEP_WAIT_FRAMES 600
#define TCG_OPPONENT_HANG_FRAMES 120
#define TCG_OPPONENT_HANG_RECOVER_FRAMES 600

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
static EWRAM_DATA bool8 sTcgOpponentActionFinished;
static EWRAM_DATA bool8 sTcgOpponentActionSubmitted;
static EWRAM_DATA bool8 sTcgOpponentForcePass;
static EWRAM_DATA bool8 sTcgOpponentRevealActive;
static EWRAM_DATA bool8 sTcgOpponentRevealIntroSlide;
static EWRAM_DATA u8 sTcgOpponentRetreatSentOut[64];

// Progress-aware supervisor. H3.13 added a turn watchdog and H3.17 removed it
// because it counted from turn start and fired during a valid message/animation
// wait. This replacement only counts frames in which nothing advanced: the
// driver signature is unchanged, no message has made progress, and no TCG
// animation owns the engine.
static EWRAM_DATA u32 sTcgOpponentSupervisorSignature;
static EWRAM_DATA u16 sTcgOpponentNoProgressFrames;
static EWRAM_DATA u16 sTcgOpponentSupervisorStalls;
static EWRAM_DATA u8 sTcgOpponentMonitorTaskId;

// See battle_controller_player.c: TCG cosmetic animations must not complete a
// pending CHOOSEACTION controller command. These helpers keep the animation in
// its own task and let the action-selection handshake stay untouched.
static bool32 TcgTableAnimationActive(enum BattlerId battler)
{
    (void)battler;
    if (gAnimScriptActive)
        return TRUE;
    if (gBattleSpritesDataPtr == NULL)
        return FALSE;
    // A table animation can target the rival Active (battler 1), so checking
    // only slot 0 could let the next AI step start while its task still owns
    // the animation.
    for (u8 b = 0; b < gBattlersCount && b < MAX_BATTLERS_COUNT; b++)
        if (gBattleSpritesDataPtr->healthBoxesData[b].animFromTableActive)
            return TRUE;
    return FALSE;
}

#if TCG_DEBUG_LOGS
static void TcgOpponent_LogState(u32 tag)
{
    u32 state = 0xFF, step = 0xFF;
    u32 taskFunc = 0;

    if (sTcgOpponentTurnTaskId < NUM_TASKS && gTasks[sTcgOpponentTurnTaskId].isActive)
    {
        state = gTasks[sTcgOpponentTurnTaskId].data[1];
        step = gTasks[sTcgOpponentTurnTaskId].data[2];
        taskFunc = (u32)gTasks[sTcgOpponentTurnTaskId].func;
    }

    TCG_LOG(
        "[TCG-OPP] tag=%d task=%d/%08X state=%d step=%d fin=%d sub=%d force=%d idle=%d msg=%d anim=%d age=%u exec=%08X main=%08X script=%08X",
        tag, sTcgOpponentTurnTaskId, taskFunc, state, step,
        sTcgOpponentActionFinished, sTcgOpponentActionSubmitted,
        sTcgOpponentForcePass,
        (u32)gBattlerControllerFuncs[0] == 0,
        TcgMessage_IsBusyRaw(), TcgTableAnimationActive(0), TcgMessage_GetProgressAge(),
        gBattleControllerExecFlags, (u32)gBattleMainFunc, (u32)gBattlescriptCurrInstr);

    TcgMessage_LogState(tag);
}
#else
#define TcgOpponent_LogState(tag) ((void)0)
#endif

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
static void TcgOpponent_ArmMonitor(enum BattlerId battler);
static void Task_TcgOpponentMonitor(u8 taskId);
static void Task_TcgOpponentTurn(u8 taskId);
static void Task_TcgOpponentFieldAction(u8 taskId);
static void Task_OpponentTrainerCard(u8 taskId);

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

// The first opponent turn can begin before the rival Active has been revealed.
// The reveal reuses the intro send-out, whose final delay normally calls
// BtlController_Complete(). That would clear the CHOOSEACTION exec bit while
// the TCG turn task is still deciding its action, so the engine would stop
// waiting for the rival and the turn would softlock. This variant finishes the
// cosmetic delay without touching the controller handshake; the TCG task
// completes it later when it submits the action.
static void TcgOpponent_RevealDelayAndEnd(enum BattlerId battler)
{
    if (--gBattleSpritesDataPtr->healthBoxesData[battler].introEndDelay == (u8)-1)
    {
        gBattleSpritesDataPtr->healthBoxesData[battler].introEndDelay = 0;
        gBattlerControllerFuncs[battler] = BattleControllerDummy;
    }
}

static void Intro_WaitForShinyAnimAndHealthbox(enum BattlerId battler)
{
    bool8 healthboxAnimDone = FALSE;
    bool8 twoMons;
    u8 healthboxId = gHealthboxSpriteIds[battler];

    twoMons = TwoOpponentIntroMons(battler);
    if (!twoMons || ((twoMons && (gBattleTypeFlags & BATTLE_TYPE_MULTI) && !BATTLE_TWO_VS_ONE_OPPONENT) || (gBattleTypeFlags & BATTLE_TYPE_TWO_OPPONENTS)))
    {
        // H3.80: a missing/invalid healthbox must not leave the intro waiting
        // forever; treat it as an animation that already finished.
        if (healthboxId >= MAX_SPRITES || !gSprites[healthboxId].inUse
         || gSprites[healthboxId].callback == SpriteCallbackDummy)
            healthboxAnimDone = TRUE;
        twoMons = FALSE;
    }
    else
    {
        u8 partnerBox = gHealthboxSpriteIds[GetPartnerBattler(battler)];

        if ((healthboxId >= MAX_SPRITES || !gSprites[healthboxId].inUse
          || gSprites[healthboxId].callback == SpriteCallbackDummy)
         && (partnerBox >= MAX_SPRITES || !gSprites[partnerBox].inUse
          || gSprites[partnerBox].callback == SpriteCallbackDummy))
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
        if (sTcgOpponentRevealActive)
        {
            sTcgOpponentRevealActive = FALSE;
            gBattlerControllerFuncs[battler] = TcgOpponent_RevealDelayAndEnd;
        }
        else
        {
            gBattlerControllerFuncs[battler] = BtlController_Intro_DelayAndEnd;
        }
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
    TcgOpponent_LogState(16);
    sTcgOpponentActionSubmitted = FALSE;
}

void TcgOpponent_CancelPendingTasks(void)
{
    for (u8 t = 0; t < NUM_TASKS; t++)
    {
        if (gTasks[t].isActive
         && (gTasks[t].func == Task_TcgOpponentTurn
          || gTasks[t].func == Task_TcgOpponentFieldAction
          || gTasks[t].func == Task_OpponentTrainerCard
          || gTasks[t].func == Task_TcgOpponentMonitor))
            DestroyTask(t);
    }
    sTcgOpponentTurnTaskId = TASK_NONE;
    sTcgOpponentMonitorTaskId = TASK_NONE;
    sTcgOpponentActionFinished = FALSE;
    sTcgOpponentActionSubmitted = FALSE;
    sTcgOpponentRevealIntroSlide = FALSE;
    sTcgOpponentSupervisorSignature = 0;
    sTcgOpponentNoProgressFrames = 0;
}

static void TcgOpponent_JoinAndFinish(enum BattlerId battler)
{
    TcgOpponent_LogState(15);
    // Join every owner before returning to the intro: the step task may have
    // died, an animation may still hold gAnimScriptActive, and the engine may
    // still have a controller command marked. None of them may survive this
    // boundary or the Basic prompt never becomes interactive.
    sTcgOpponentActionSubmitted = FALSE;
    sTcgOpponentActionFinished = FALSE;
    sTcgOpponentRevealActive = FALSE;
    sTcgOpponentRevealIntroSlide = FALSE;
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
    TCG_LOG("[TCG-BOOT] finish-opening-turn active=%d done=%d pIdx=%d oIdx=%d",
            gTcgBattleState.activeMonPlaced, gTcgBattleState.opponentOpeningTurnDone,
            gBattlerPartyIndexes[0], gBattlerPartyIndexes[1]);
    TcgOpponent_LogState(14);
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

    TCG_LOG("[TCG-BOOT] start-opening-turn battler=%d active=%d done=%d pIdx=%d oIdx=%d",
            battler, gTcgBattleState.activeMonPlaced, gTcgBattleState.opponentOpeningTurnDone,
            gBattlerPartyIndexes[0], gBattlerPartyIndexes[1]);
    if (gTcgBattleState.opponentOpeningTurnDone
     || gTcgBattleState.opponentOpeningTurnActive)
        return;

    gTcgBattleState.opponentOpeningTurnActive = TRUE;
    gTcgBattleState.opponentOpeningTurnDone = FALSE;
    gTcgBattleState.opponentActiveRevealed = TRUE;
    TcgOpponent_LogState(13);

    // The intro has already sent out the rival Active. Enable the battle
    // presentation (bench UI/animations) while the AI plays its first turn.
    gTcgBattleState.phase = TCG_PHASE_BATTLE;
    TcgTurn_SetBusy(TRUE);
    sTcgOpponentActionFinished = FALSE;
    sTcgOpponentActionSubmitted = FALSE;
    sTcgOpponentForcePass = FALSE;
    // The vanilla intro send-out text already announced the rival Active for
    // this opening turn (the shared string carries the H3.72 wording).
    gTcgBattleState.opponentSentOutAnnounced = TRUE;
    // H3.76/H3.77: the rival's opening send-out must also retire the player's
    // vanilla party-ball tray, because the player has not sent out an Active
    // yet. Both hide tasks then let TcgBench_IsVisible expose the Bench.
    BtlController_HideAllPartyStatusSummaries();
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
    // The opening turn defers its sent-out line and banner to the task so the
    // intro frame never queues TCG messages itself.
    gTasks[task].data[11] = 0;
    // Arm after the driver exists so the monitor can never take the last task
    // slot and prevent the turn from starting.
    TcgOpponent_ArmMonitor(battler);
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

    if (sTcgOpponentActionSubmitted
     && (gBattleControllerExecFlags & (1u << battler)))
        return;
    sTcgOpponentActionSubmitted = TRUE;
    TcgTurn_SetBusy(FALSE);
    TCG_LOG("[TCG-OPP] submit pass b=%d", battler);
    // A Trainer animation or target task may have left the player controller
    // on BattleControllerDummy. Restore it before the engine moves to the
    // player's next action, otherwise a valid pass still looks like a freeze.
    TcgPlayer_ResumeController(GetBattlerAtPosition(B_POSITION_PLAYER_LEFT));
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

static void Task_OpponentTrainerCard(u8 taskId)
{
    s16 *data = gTasks[taskId].data;
    u16 cardId = data[3];
    u8 line[64];

    if (gTcgBattleState.currentTurnSide != B_SIDE_OPPONENT)
    {
        // The card left the rival's hand before this task started. If the
        // turn ended before state 2 executed the effect, return it so the
        // 20-card invariant survives the cancelled task.
        if (data[0] < 2 && cardId != 0)
        {
            if (!TcgOpponentHandAdd(cardId))
                RecordDiscardedCard(B_SIDE_OPPONENT, cardId);
        }
        DestroyTask(taskId);
        return;
    }

    if (data[11] != data[0])
    {
        data[11] = data[0];
        data[10] = 0;
        TCG_LOG(
            "[TCG-ACT] trainer-state card=%d state=%d", cardId, data[0]);
        TcgOpponent_LogState(32);
    }
    else if (++data[10] >= 60)
    {
        data[10] = 0;
        TcgOpponent_LogState(33);
    }

    switch (data[0])
    {
    case 0:
        {
            TcgMessage_BuildOpponentPlay(cardId, line);
            gBattle_BG0_X = 0;
            gBattle_BG0_Y = 0;
            TcgMessage_Show(B_WIN_MSG, line);
            data[0]++;
        }
        break;
    case 1:
        if (TcgMessage_IsBusy())
        {
            if (data[6] == TCG_OPPONENT_HANG_FRAMES)
            {
                TCG_LOG(
                    "[TCG-HANG] trainer-announce card=%d finished=%d submitted=%d msg=%d anim=%d exec=%08X main=%08X script=%08X",
                    cardId, sTcgOpponentActionFinished, sTcgOpponentActionSubmitted,
                    TcgMessage_IsBusyRaw(), TcgTableAnimationActive(0),
                    gBattleControllerExecFlags,
                    (u32)gBattleMainFunc, (u32)gBattlescriptCurrInstr);
            }
            if (++data[6] > TCG_OPPONENT_STEP_WAIT_FRAMES)
            {
                TCG_LOG(
                    "[TCG-HANG] trainer-announce-timeout card=%d", cardId);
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
            TcgAnim_StartTablePair(B_BATTLER_1, animTarget,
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
            TcgAnim_RestoreBattleLayerForAnimation(animId);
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
            TcgClampHandState();
            TcgSanitizeBattleSpecies();
            TcgHandleDirectFaints();
            TcgField_RefreshVisuals();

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
                TcgMessage_BuildOpponentTrainerResult(cardId, line);
            }
            else
            {
                PlaySE(SE_FAILURE);
                if (!TcgTrainerRules_ShouldConsume(cardId, FALSE))
                {
                    if (!TcgOpponentHandAdd(cardId))
                        RecordDiscardedCard(B_SIDE_OPPONENT, cardId);
                }
                StringCopy(line, TCG_TEXT_NO_EFFECT);
            }
            TcgUi_ShowMessageEx(B_WIN_MSG, line, 90);
            data[0]++;
        }
        break;
    case 3:
        if (TcgMessage_IsBusy())
        {
            if (data[6] == TCG_OPPONENT_HANG_FRAMES)
            {
                TCG_LOG(
                    "[TCG-HANG] trainer-msg card=%d finished=%d submitted=%d msg=%d anim=%d exec=%08X main=%08X script=%08X",
                    cardId, sTcgOpponentActionFinished, sTcgOpponentActionSubmitted,
                    TcgMessage_IsBusyRaw(), TcgTableAnimationActive(0),
                    gBattleControllerExecFlags,
                    (u32)gBattleMainFunc, (u32)gBattlescriptCurrInstr);
            }
            if (++data[6] > TCG_OPPONENT_STEP_WAIT_FRAMES)
            {
                TcgMessage_Reset();
                TcgAnim_Reset();
                sTcgOpponentActionSubmitted = FALSE;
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
        TCG_LOG(
            "[TCG-MSG] trainer-result-done card=%d finished=%d msg=%d",
            cardId, sTcgOpponentActionFinished, TcgMessage_IsBusyRaw());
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
        sTcgOpponentRevealActive = TRUE;
        // Intro_TryShinyAnimShowHealthbox already calls
        // StartHealthboxSlideIn(); remember that so FinishActiveReveal does
        // not start a second overlapping slide-in.
        sTcgOpponentRevealIntroSlide = TRUE;
        BtlController_HandleIntroTrainerBallThrow(battler, 0, NULL, 0,
                                                  Intro_TryShinyAnimShowHealthbox);
        return;
    }

    sTcgOpponentRevealActive = FALSE;
    sTcgOpponentRevealIntroSlide = FALSE;
    StartSendOutAnim(battler, FALSE, FALSE, FALSE);
}

static void TcgOpponent_FinishActiveReveal(enum BattlerId battler)
{
    if (gHealthboxSpriteIds[battler] < MAX_SPRITES
     && gSprites[gHealthboxSpriteIds[battler]].inUse)
    {
        UpdateHealthboxAttribute(gHealthboxSpriteIds[battler], GetBattlerMon(battler), HEALTHBOX_ALL);
        if (!sTcgOpponentRevealIntroSlide)
            StartHealthboxSlideIn(battler);
        SetHealthboxSpriteVisible(gHealthboxSpriteIds[battler]);
        TrySetBattlerShadowSpriteCallback(battler);
    }
    sTcgOpponentRevealIntroSlide = FALSE;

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

    if (!CanSideRetreatThisTurn(B_SIDE_OPPONENT))
        return -1;
    if ((gBattleMons[GetBattlerAtPosition(B_POSITION_OPPONENT_LEFT)].status1
       | GetMonData(&party[0], MON_DATA_STATUS)) & (STATUS1_SLEEP | STATUS1_PARALYSIS))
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

    // The effect precondition is shared with the player FIGHT menu and the
    // execution guard. The AI only adds strategic thresholds on top of it.
    if (!TcgPower_CanActivate(B_SIDE_OPPONENT, slot, powerId))
        return FALSE;

    switch (powerId)
    {
    case 18: // Cowardice: only when the Active is low enough to justify it
        {
            u16 hp = GetMonData(&own[0], MON_DATA_HP);
            u16 maxHp = GetMonData(&own[0], MON_DATA_MAX_HP);
            return maxHp > 0 && hp * 100 / maxHp <= 40;
        }
    default:
        return TRUE;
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
    if (TcgToxicGasActive())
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
        if (!TcgPower_CanActivate(B_SIDE_OPPONENT, slot, info->pokemonPowerId))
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
    if (gTcgBattleState.currentTurnSide != B_SIDE_OPPONENT)
    {
        DestroyTask(taskId);
        return;
    }
    s16 *data = gTasks[taskId].data;
    enum BattlerId battler = data[2];
    u8 action = data[1];
    u16 cardId = data[3];
    u8 slot = data[4];
    u8 line[64];
    u8 line2[64];

    if (data[11] != data[0])
    {
        data[11] = data[0];
        data[10] = 0;
        TCG_LOG("[TCG-ACT] field-state action=%d state=%d card=%d slot=%d",
            action, data[0], cardId, slot);
        TcgOpponent_LogState(30);
    }
    else if (++data[10] >= 60)
    {
        data[10] = 0;
        TcgOpponent_LogState(31);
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
                    u8 cost = GetTcgRetreatCost(B_SIDE_OPPONENT);
                    if (CanSideRetreatThisTurn(B_SIDE_OPPONENT)
                     && gTcgBattleState.slotEnergyCount[B_SIDE_OPPONENT][0] >= cost)
                    {
                        DiscardEnergyFromSlot(B_SIDE_OPPONENT, 0, cost);
                        // H3.83: same two-half retreat as the player. The swap
                        // runs on hold after the return-to-ball half; the
                        // sent-out line releases the incoming sprite/healthbox.
                        TcgBattlerVisual_HoldSwitchAfterReturn(B_SIDE_OPPONENT);
                        if (TcgForceSwitchSide(B_SIDE_OPPONENT, slot))
                        {
                            gTcgBattleState.retreatedThisTurn = TRUE;
                            TcgHandleManualRetreatTriggers(B_SIDE_OPPONENT, slot);
                            success = TRUE;
                        }
                        else
                        {
                            TcgBattlerVisual_ReleaseSwitch(B_SIDE_OPPONENT);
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
                        TcgAnim_StartTablePair(B_BATTLER_1, B_BATTLER_1,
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
                    if (slot > 0)
                        TcgMessage_BuildOpponentPlace(cardId, line);
                    else
                        TcgMessage_BuildOpponentPlay(cardId, line);
                    break;
                case OPP_FIELD_EVOLVE:
                    TcgMessage_BuildOpponentEvolve(slot, line);
                    break;
                case OPP_FIELD_ATTACH_ENERGY:
                    {
                        u8 *ptr = line;
                        TcgMessage_GetSideName(B_SIDE_OPPONENT, line);
                        ptr = line + StringLength(line);
                        StringCopy(ptr, COMPOUND_STRING(" attached\nan Energy card!"));
                    }
                    break;
                case OPP_FIELD_RETREAT:
                    TcgMessage_BuildOpponentRetreat(slot, line, line2);
                    break;
                }
                if (action == OPP_FIELD_RETREAT)
                {
                    // H3.83: show only the withdrawal half first. State 7
                    // releases the hold and prints "sent out <new>!".
                    StringCopy(sTcgOpponentRetreatSentOut, line2);
                    TcgUi_ShowMessageEx(B_WIN_MSG, line, 60);
                    data[5] = 1;
                    data[0] = 7;
                }
                else
                {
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
        {
            const struct TcgCardInfo *powerInfo = GetTcgCardInfo(cardId);
            bool8 powerSuccess;

            TcgAnim_RestoreBattleLayerForAnimation(
                TcgPowerAnimation(powerInfo != NULL ? powerInfo->pokemonPowerId : 0));
            gBattlerControllerFuncs[0] = Tcg_PlayerBufferRunCommand;
            TcgField_RefreshVisuals();

            // Announce before resolving so coin flips and results append after
            // the Power name in the message queue.
            {
                u8 *ptr = line;
                TcgMessage_GetSlotName(B_SIDE_OPPONENT, 0, line);
                ptr = line + StringLength(line);
                StringCopy(ptr, COMPOUND_STRING(" used\n"));
                if (powerInfo != NULL && powerInfo->powerName != NULL)
                    StringCopy(line + StringLength(line), powerInfo->powerName);
                StringCopy(line + StringLength(line), COMPOUND_STRING("!"));
            }
            TcgUi_ShowMessage(B_WIN_MSG, line);

            powerSuccess = ExecutePokemonPower(cardId, slot, battler);

            if (powerSuccess)
            {
                TcgHandleDirectFaints();
                TcgField_RefreshVisuals();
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
    case 7:
        // H3.83: the withdrawal line has finished. Release the second half of
        // the rival switch and show the sent-out line with the incoming
        // sprite, healthbox, HP and Energy already committed.
        if (TcgMessage_IsBusy())
            return;
        TcgBattlerVisual_ReleaseSwitch(B_SIDE_OPPONENT);
        TcgUi_ShowMessageEx(B_WIN_MSG, sTcgOpponentRetreatSentOut, 60);
        data[0] = 8;
        break;
    case 8:
        if (TcgMessage_IsBusy())
            return;
        data[0] = 1;
        break;
    case 1:
        if (action == OPP_FIELD_ATTACH_ENERGY)
        {
            // H3.71: wait for the printer and its minimum hold before clearing
            // B_WIN_MSG. The old fixed 60-frame timer could cut a longer line
            // such as "Rival Terry attached\nan Energy card!" mid-print and
            // leave the textbox empty for several seconds.
            if (TcgMessage_IsBusy())
                return;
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
        // animation is still queued or owns the animation engine. Evolution
        // uses the TCG animation queue (TcgAnim_IsBusy), not only the table
        // task, so a queued Form Change must finish before the AI can submit
        // its attack.
        if (TcgTableAnimationActive(0) || TcgAnim_IsBusy() || !IsBattleAnimScriptIdle())
        {
            if (++data[9] < 180)
                return;
            TcgAnim_Reset();
            data[9] = 0;
        }
        TcgField_RefreshVisuals();
        sTcgOpponentActionFinished = TRUE;
        DestroyTask(taskId);
        break;
    }
}

static bool32 TcgOpponent_CanAttack(void);

static void TcgOpponent_SubmitAction(enum BattlerId battler)
{
    TcgOpponent_LogState(17);
    sTcgOpponentRevealActive = FALSE;
    if (gTcgBattleState.opponentOpeningTurnActive)
    {
        TcgOpponent_FinishOpeningTurn(battler);
        return;
    }

    // Never emit two actions for one turn if a previous submit path already
    // answered the engine and the engine still has the controller command
    // marked. If the bit is gone, the previous submit died before completion;
    // clear the stale handshake and submit now instead of deadlocking.
    if (sTcgOpponentActionSubmitted
     && (gBattleControllerExecFlags & (1u << battler)))
        return;
    sTcgOpponentActionSubmitted = FALSE;

    if (gBattleOutcome != 0 || sTcgOpponentForcePass || !TcgOpponent_CanAttack())
    {
        sTcgOpponentForcePass = FALSE;
        OpponentSkipTcgTurn(battler);
        return;
    }

    sTcgOpponentActionSubmitted = TRUE;
    TcgTurn_SetBusy(FALSE);
    TCG_LOG("[TCG-OPP] submit attack b=%d", battler);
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
    if ((gBattleMons[battler].status1 | GetMonData(GetBattlerMon(battler), MON_DATA_STATUS))
        & (STATUS1_SLEEP | STATUS1_PARALYSIS))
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
            TcgOpponentHandAdd(cardId);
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
    if (gTcgBattleState.currentTurnSide != B_SIDE_OPPONENT)
    {
        TcgOpponent_CancelPendingTasks();
        return;
    }
    s16 *data = gTasks[taskId].data;
    enum BattlerId battler = data[0];
    u16 cardId;
    u8 slot;

    if (data[8] != data[1] || data[9] != data[2])
    {
        data[8] = data[1];
        data[9] = data[2];
        data[10] = 0;
        TCG_LOG("[TCG-AI] state=%d step=%d", data[1], data[2]);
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
        // H3.72: announce the Active send-out once, then the turn banner, then
        // the draw. The intro's vanilla send-out text is suppressed for TCG so
        // this is the only copy of the line.
        if (!gTcgBattleState.opponentSentOutAnnounced)
        {
            gTcgBattleState.opponentSentOutAnnounced = TRUE;
            if (gBattleTypeFlags & BATTLE_TYPE_TRAINER)
            {
                u8 line[64];
                TcgMessage_BuildOpponentSentOut(line);
                TcgUi_ShowMessageEx(B_WIN_MSG, line, 70);
                return;
            }
        }
        if (data[11] == 0)
        {
            TcgTurn_ShowBanner(B_SIDE_OPPONENT);
            data[11] = 1;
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
        if (sTcgOpponentActionFinished
         && !TcgMessage_IsBusy()
         && !TcgTableAnimationActive(0)
         && !TcgAnim_IsBusy()
         && IsBattleAnimScriptIdle())
        {
            sTcgOpponentActionFinished = FALSE;
            data[6] = 0;
            data[2]++;
            data[1] = 1;
            return;
        }
        if (data[6] == TCG_OPPONENT_HANG_FRAMES)
        {
            TCG_LOG(
                "[TCG-HANG] ai-step step=%d finished=%d submitted=%d msg=%d anim=%d exec=%08X main=%08X script=%08X",
                data[2], sTcgOpponentActionFinished, sTcgOpponentActionSubmitted,
                TcgMessage_IsBusyRaw(), TcgTableAnimationActive(0),
                gBattleControllerExecFlags,
                (u32)gBattleMainFunc, (u32)gBattlescriptCurrInstr);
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
            // If the lost task had already marked an action as submitted but
            // never completed the controller callback, every later SubmitAction
            // would return early. Clear the handshake so the turn can continue.
            sTcgOpponentActionSubmitted = FALSE;
            data[6] = 0;
            data[2]++;
            data[1] = 1;
        }
        return;
    case 1:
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

static u32 TcgOpponent_TurnSignature(void)
{
    u32 sig = 0x80000000;

    if (sTcgOpponentTurnTaskId < NUM_TASKS
     && gTasks[sTcgOpponentTurnTaskId].isActive
     && gTasks[sTcgOpponentTurnTaskId].func == Task_TcgOpponentTurn)
    {
        sig = ((u32)(u16)gTasks[sTcgOpponentTurnTaskId].data[1] << 8)
            | (u32)(u16)gTasks[sTcgOpponentTurnTaskId].data[2];
    }

    if (sTcgOpponentActionFinished)
        sig |= 0x01000000;
    if (sTcgOpponentActionSubmitted)
        sig |= 0x02000000;

    return sig;
}

static void TcgOpponent_ForceEndStalledTurn(enum BattlerId battler)
{
    TCG_LOG(
        "[TCG-HANG] supervisor-recover b=%d stalls=%d fin=%d sub=%d msg=%d anim=%d exec=%08X main=%08X script=%08X",
        battler, sTcgOpponentSupervisorStalls,
        sTcgOpponentActionFinished, sTcgOpponentActionSubmitted,
        TcgMessage_IsBusyRaw(), TcgTableAnimationActive(0),
        gBattleControllerExecFlags, (u32)gBattleMainFunc, (u32)gBattlescriptCurrInstr);
    TcgOpponent_LogState(42);

    for (u8 t = 0; t < NUM_TASKS; t++)
    {
        if (gTasks[t].isActive
         && (gTasks[t].func == Task_TcgOpponentTurn
          || gTasks[t].func == Task_TcgOpponentFieldAction
          || gTasks[t].func == Task_OpponentTrainerCard))
            DestroyTask(t);
    }

    sTcgOpponentTurnTaskId = TASK_NONE;
    sTcgOpponentActionFinished = FALSE;
    sTcgOpponentActionSubmitted = FALSE;
    TcgMessage_Reset();
    TcgAnim_Reset();
    gAnimScriptActive = FALSE;
    gDoingBattleAnim = FALSE;
    TcgPlayer_ResumeController(GetBattlerAtPosition(B_POSITION_PLAYER_LEFT));

    sTcgOpponentSupervisorStalls++;
    if (gTcgBattleState.opponentOpeningTurnActive)
        TcgOpponent_FinishOpeningTurn(battler);
    else
        OpponentSkipTcgTurn(battler);

    sTcgOpponentNoProgressFrames = 0;
    sTcgOpponentSupervisorSignature = 0;
}

static void Task_TcgOpponentMonitor(u8 taskId)
{
    s16 *data = gTasks[taskId].data;
    enum BattlerId battler = data[0];
    u32 sig = TcgOpponent_TurnSignature();
    bool32 progressing;

    if (!TcgTurn_IsBusy() || gBattleOutcome != 0)
    {
        if (sTcgOpponentMonitorTaskId == taskId)
            sTcgOpponentMonitorTaskId = TASK_NONE;
        DestroyTask(taskId);
        return;
    }

    // Message and animation owners have their own bounded watches. While one
    // exists, the turn is still making progress; the monitor only counts frames
    // in which no owner and no driver transition exists at all.
    progressing = (sig != sTcgOpponentSupervisorSignature)
               || TcgMessage_IsBusyRaw()
               || TcgAnim_IsBusy()
               || TcgTableAnimationActive(0);

    if (progressing)
    {
        sTcgOpponentSupervisorSignature = sig;
        data[1] = 0;
        sTcgOpponentNoProgressFrames = 0;
        return;
    }

    data[1]++;
    sTcgOpponentNoProgressFrames = data[1];

    if (data[1] == TCG_OPPONENT_HANG_FRAMES)
    {
        TCG_LOG(
            "[TCG-HANG] monitor b=%d frames=%d fin=%d sub=%d msg=%d anim=%d exec=%08X main=%08X script=%08X",
            battler, data[1], sTcgOpponentActionFinished, sTcgOpponentActionSubmitted,
            TcgMessage_IsBusyRaw(), TcgTableAnimationActive(0),
            gBattleControllerExecFlags, (u32)gBattleMainFunc, (u32)gBattlescriptCurrInstr);
        TcgOpponent_LogState(41);
    }

    if (data[1] > TCG_OPPONENT_HANG_RECOVER_FRAMES)
    {
        TcgOpponent_ForceEndStalledTurn(battler);
        if (sTcgOpponentMonitorTaskId == taskId)
            sTcgOpponentMonitorTaskId = TASK_NONE;
        DestroyTask(taskId);
    }
}

static void TcgOpponent_ArmMonitor(enum BattlerId battler)
{
    u8 task;

    sTcgOpponentSupervisorSignature = 0;
    sTcgOpponentNoProgressFrames = 0;

    if (sTcgOpponentMonitorTaskId < NUM_TASKS
     && gTasks[sTcgOpponentMonitorTaskId].isActive
     && gTasks[sTcgOpponentMonitorTaskId].func == Task_TcgOpponentMonitor)
    {
        gTasks[sTcgOpponentMonitorTaskId].data[0] = battler;
        gTasks[sTcgOpponentMonitorTaskId].data[1] = 0;
        return;
    }

    task = CreateTask(Task_TcgOpponentMonitor, 1);
    if (task >= NUM_TASKS || !gTasks[task].isActive || gTasks[task].func != Task_TcgOpponentMonitor)
    {
        sTcgOpponentMonitorTaskId = TASK_NONE;
        return;
    }

    sTcgOpponentMonitorTaskId = task;
    gTasks[task].data[0] = battler;
    gTasks[task].data[1] = 0;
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
        // The linear task and its per-field/Trainer timeouts own the turn.
        // The progress-aware monitor owns recovery if every owner is lost.
        TcgOpponent_LogState(11);
        gBattlerControllerFuncs[battler] = OpponentHandleChooseAction;
        return;
    }

    TcgTurn_SetBusy(TRUE);
    sTcgOpponentActionFinished = FALSE;
    sTcgOpponentActionSubmitted = FALSE;
    sTcgOpponentForcePass = FALSE;
    // H3.72: if the rival Active is already on the field, the banner is queued
    // here as before. When it still has to be revealed, the task reveals it,
    // prints the sent-out line and then queues the banner.
    if (gTcgBattleState.opponentActiveRevealed)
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
    sTcgOpponentTurnTaskId = task;
    gTasks[task].data[0] = battler;
    gTasks[task].data[1] = 0;
    gTasks[task].data[2] = STEP_DRAW;
    gTasks[task].data[6] = 0;
    gTasks[task].data[7] = 0;
    gTasks[task].data[8] = 0xFF;
    gTasks[task].data[9] = 0xFF;
    gTasks[task].data[10] = 0;
    gTasks[task].data[11] = gTcgBattleState.opponentActiveRevealed ? 1 : 0;
    // Arm after the driver exists so the monitor can never take the last task
    // slot and prevent the turn from starting.
    TcgOpponent_ArmMonitor(battler);
}

static void OpponentHandleChooseMove(enum BattlerId battler)
{
    u8 moveSlot = GetTcgBestAffordableMove(B_SIDE_OPPONENT, 0, NULL);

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
