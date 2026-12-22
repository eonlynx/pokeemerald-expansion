#include "global.h"
#include "tcg.h"
#include "tcg_hand.h"
#include "tcg_field.h"
#include "tcg_turn.h"
#include "tcg_message.h"
#include "tcg_cursor.h"
#include "tcg_bench_ui.h"
#include "tcg_visual.h"
#include "tcg_trainer_rules.h"
#include "tcg_attack_rules.h"
#include "tcg_flow.h"
#include "tcg_message.h"
#include "pokemon_storage_system.h"
#include "battle.h"
#include "battle_anim.h"
#include "battle_arena.h"
#include "battle_bg.h"
#include "battle_controllers.h"
#include "battle_dome.h"
#include "battle_gfx_sfx_util.h"
#include "battle_interface.h"
#include "battle_message.h"
#include "battle_setup.h"
#include "battle_util2.h"
#include "battle_tv.h"
#include "battle_z_move.h"
#include "battle_gimmick.h"
#include "bg.h"
#include "data.h"
#include "item.h"
#include "item_menu.h"
#include "link.h"
#include "main.h"
#include "m4a.h"
#include "palette.h"
#include "party_menu.h"
#include "pokeball.h"
#include "pokemon.h"
#include "random.h"
#include "recorded_battle.h"
#include "reshow_battle_screen.h"
#include "sound.h"
#include "string_util.h"
#include "task.h"
#include "test_runner.h"
#include "text.h"
#include "trainer.h"
#include "util.h"
#include "window.h"
#include "line_break.h"
#include "constants/battle_anim.h"
#include "constants/battle_move_effects.h"
#include "constants/battle_partner.h"
#include "constants/items.h"
#include "constants/moves.h"
#include "constants/party_menu.h"
#include "constants/songs.h"
#include "constants/trainers.h"
#include "constants/rgb.h"
#include "caps.h"
#include "menu.h"
#include "pokemon_summary_screen.h"
#include "type_icons.h"
#include "pokedex.h"
#include "test/battle.h"

static void PlayerHandleLoadMonSprite(enum BattlerId battler);
static void PlayerHandleDrawTrainerPic(enum BattlerId battler);
static void PlayerHandleTrainerSlide(enum BattlerId battler);
static void PlayerHandleTrainerSlideBack(enum BattlerId battler);
static void PlayerHandlePaletteFade(enum BattlerId battler);
static void PlayerHandlePause(enum BattlerId battler);
static void PlayerHandleChooseAction(enum BattlerId battler);
static void PlayerHandleYesNoBox(enum BattlerId battler);
static void PlayerHandleChooseItem(enum BattlerId battler);
static void PlayerHandleChoosePokemon(enum BattlerId battler);
static void PlayerHandleCmd23(enum BattlerId battler);
static void PlayerHandleStatusXor(enum BattlerId battler);
static void PlayerHandleDMA3Transfer(enum BattlerId battler);
static void PlayerHandlePlayBGM(enum BattlerId battler);
static void PlayerHandleTwoReturnValues(enum BattlerId battler);
static void PlayerHandleChosenMonReturnValue(enum BattlerId battler);
static void PlayerHandleOneReturnValue(enum BattlerId battler);
static void PlayerHandleOneReturnValue_Duplicate(enum BattlerId battler);
static void PlayerHandleIntroTrainerBallThrow(enum BattlerId battler);
static void PlayerHandleDrawPartyStatusSummary(enum BattlerId battler);
static void PlayerHandleEndBounceEffect(enum BattlerId battler);
static void PlayerHandleLinkStandbyMsg(enum BattlerId battler);
static void PlayerHandleResetActionMoveSelection(enum BattlerId battler);
static void PlayerHandleEndLinkBattle(enum BattlerId battler);
static void PlayerHandleBattleDebug(enum BattlerId battler);

static void PlayerBufferRunCommand(enum BattlerId battler);
static bool8 TcgPlayer_HasUsefulActions(enum BattlerId battler);
static void TcgPlayer_ShowEndTurnConfirm(enum BattlerId battler);
static void TcgPlayer_EndTurnConfirmInput(enum BattlerId battler);
static void TcgPlayer_EndTurn(enum BattlerId battler);
static void TcgPlayer_EndTurnWait(enum BattlerId battler);
static void TcgPlayer_RebuildActionSubMenuAfterMessage(enum BattlerId battler);
static void TcgPlayer_ShowFullScreenMessage(enum BattlerId battler, const u8 *text);
static void TcgPlayer_FullScreenMessageWait(enum BattlerId battler);
static void TcgPlayer_ShowMainPrompt(enum BattlerId battler);
static void TcgFieldSelection_ShowStaticPrompt(void);
static void TcgPlayer_ClearPendingMoveCommand(enum BattlerId battler);
static bool8 TcgPlayer_PowerUsableAtSlot(u8 slot);
static void Tcg_SetBattlerSpriteInvisible(enum BattlerId battler, bool8 invisible);
static void Tcg_SetTrainerSpriteInvisible(enum BattlerId battler, bool8 invisible);
static bool8 TcgPlayer_StartPowerResolution(enum BattlerId battler, u8 slot);
static bool8 TcgPlayer_ResolvePower(enum BattlerId battler, u8 slot);
static bool8 TcgPlayer_StartPowerTargetSelection(enum BattlerId battler, u8 slot, u16 powerId);
static bool8 TcgPlayer_CanAttachEnergyNow(void);
static void TcgPlayer_ShowEnergyFightPrompt(enum BattlerId battler);
static void TcgPlayer_EnergyFightPromptInput(enum BattlerId battler);
static void Task_TcgPlayerAttachEnergyThenFight(u8 taskId);
static void Task_TcgPlayerMonitor(u8 taskId);
static void Task_TcgPlayerPowerAnimation(u8 taskId);
static void Task_TcgPlayerRetreatPresentation(u8 taskId);
static void Task_TcgTurnStartMessage(u8 taskId);
static void Tcg_ReturnPendingCardToHand(void);
static void TcgPlayer_OpenFightMenu(enum BattlerId battler);
static void TcgPlayer_EmitSelectedMove(enum BattlerId battler);
static void TcgPlayer_AttachEnergyToActive(enum BattlerId battler);
static void MoveSelectionDisplayPPNumber(enum BattlerId battler);
static void MoveSelectionDisplayPPString(enum BattlerId battler);
static void MoveSelectionDisplayMoveType(enum BattlerId battler);
static void MoveSelectionDisplayMoveNames(enum BattlerId battler);
static void TryMoveSelectionDisplayMoveDescription(enum BattlerId battler);
static void MoveSelectionDisplayMoveDescription(enum BattlerId battler);
static void WaitForMonSelection(enum BattlerId battler);
static void Tcg_StartTrainerCardFlow(enum BattlerId battler);
static void Task_TcgTrainerActivate(u8 taskId);
static void CompleteWhenChoseItem(enum BattlerId battler);
static void Task_LaunchLvlUpAnim(u8);
static void Task_PrepareToGiveExpWithExpBar(u8);
static void Task_SetControllerToWaitForString(u8);
static void Task_GiveExpWithExpBar(u8);
static void Task_UpdateLvlInHealthbox(u8);
static void PrintLinkStandbyMsg(void);

static void ReloadMoveNames(enum BattlerId battler);
static u32 CheckTypeEffectiveness(enum BattlerId battlerAtk, enum BattlerId battlerDef);
static u32 CheckTargetTypeEffectiveness(enum BattlerId battler);
static void MoveSelectionDisplayMoveEffectiveness(u32 foeEffectiveness, enum BattlerId battler);

static void (*const sPlayerBufferCommands[CONTROLLER_CMDS_COUNT])(enum BattlerId battler) =
{
    [CONTROLLER_GETMONDATA]               = BtlController_HandleGetMonData,
    [CONTROLLER_GETRAWMONDATA]            = BtlController_HandleGetRawMonData,
    [CONTROLLER_SETMONDATA]               = BtlController_HandleSetMonData,
    [CONTROLLER_SETRAWMONDATA]            = BtlController_HandleSetRawMonData,
    [CONTROLLER_LOADMONSPRITE]            = PlayerHandleLoadMonSprite,
    [CONTROLLER_SWITCHINANIM]             = BtlController_HandleSwitchInAnim,
    [CONTROLLER_RETURNMONTOBALL]          = BtlController_HandleReturnMonToBall,
    [CONTROLLER_DRAWTRAINERPIC]           = PlayerHandleDrawTrainerPic,
    [CONTROLLER_TRAINERSLIDE]             = PlayerHandleTrainerSlide,
    [CONTROLLER_TRAINERSLIDEBACK]         = PlayerHandleTrainerSlideBack,
    [CONTROLLER_FAINTANIMATION]           = BtlController_HandleFaintAnimation,
    [CONTROLLER_PALETTEFADE]              = PlayerHandlePaletteFade,
    [CONTROLLER_BALLTHROWANIM]            = BtlController_HandleBallThrowAnim,
    [CONTROLLER_PAUSE]                    = PlayerHandlePause,
    [CONTROLLER_MOVEANIMATION]            = BtlController_HandleMoveAnimation,
    [CONTROLLER_PRINTSTRING]              = BtlController_HandlePrintString,
    [CONTROLLER_PRINTSTRINGPLAYERONLY]    = BtlController_HandlePrintStringPlayerOnly,
    [CONTROLLER_CHOOSEACTION]             = PlayerHandleChooseAction,
    [CONTROLLER_YESNOBOX]                 = PlayerHandleYesNoBox,
    [CONTROLLER_CHOOSEMOVE]               = PlayerHandleChooseMove,
    [CONTROLLER_OPENBAG]                  = PlayerHandleChooseItem,
    [CONTROLLER_CHOOSEPOKEMON]            = PlayerHandleChoosePokemon,
    [CONTROLLER_23]                       = PlayerHandleCmd23,
    [CONTROLLER_HEALTHBARUPDATE]          = BtlController_HandleHealthBarUpdate,
    [CONTROLLER_EXPUPDATE]                = PlayerHandleExpUpdate,
    [CONTROLLER_STATUSICONUPDATE]         = BtlController_HandleStatusIconUpdate,
    [CONTROLLER_STATUSANIMATION]          = BtlController_HandleStatusAnimation,
    [CONTROLLER_STATUSXOR]                = PlayerHandleStatusXor,
    [CONTROLLER_DATATRANSFER]             = BtlController_Empty,
    [CONTROLLER_DMA3TRANSFER]             = PlayerHandleDMA3Transfer,
    [CONTROLLER_PLAYBGM]                  = PlayerHandlePlayBGM,
    [CONTROLLER_32]                       = BtlController_Empty,
    [CONTROLLER_TWORETURNVALUES]          = PlayerHandleTwoReturnValues,
    [CONTROLLER_CHOSENMONRETURNVALUE]     = PlayerHandleChosenMonReturnValue,
    [CONTROLLER_ONERETURNVALUE]           = PlayerHandleOneReturnValue,
    [CONTROLLER_ONERETURNVALUE_DUPLICATE] = PlayerHandleOneReturnValue_Duplicate,
    [CONTROLLER_HITANIMATION]             = BtlController_HandleHitAnimation,
    [CONTROLLER_CANTSWITCH]               = BtlController_Empty,
    [CONTROLLER_PLAYSE]                   = BtlController_HandlePlaySE,
    [CONTROLLER_PLAYFANFAREORBGM]         = BtlController_HandlePlayFanfareOrBGM,
    [CONTROLLER_FAINTINGCRY]              = BtlController_HandleFaintingCry,
    [CONTROLLER_INTROSLIDE]               = BtlController_HandleIntroSlide,
    [CONTROLLER_INTROTRAINERBALLTHROW]    = PlayerHandleIntroTrainerBallThrow,
    [CONTROLLER_DRAWPARTYSTATUSSUMMARY]   = PlayerHandleDrawPartyStatusSummary,
    [CONTROLLER_HIDEPARTYSTATUSSUMMARY]   = BtlController_HandleHidePartyStatusSummary,
    [CONTROLLER_ENDBOUNCE]                = PlayerHandleEndBounceEffect,
    [CONTROLLER_SPRITEINVISIBILITY]       = BtlController_HandleSpriteInvisibility,
    [CONTROLLER_BATTLEANIMATION]          = BtlController_HandleBattleAnimation,
    [CONTROLLER_LINKSTANDBYMSG]           = PlayerHandleLinkStandbyMsg,
    [CONTROLLER_RESETACTIONMOVESELECTION] = PlayerHandleResetActionMoveSelection,
    [CONTROLLER_ENDLINKBATTLE]            = PlayerHandleEndLinkBattle,
    [CONTROLLER_DEBUGMENU]                = PlayerHandleBattleDebug,
    [CONTROLLER_TERMINATOR_NOP]           = BtlController_TerminatorNop
};

void SetControllerToPlayer(enum BattlerId battler)
{
    TcgPlayerFlow_ResetWatchdog();
    gBattlerBattleController[battler] = BATTLE_CONTROLLER_PLAYER;
    gBattlerControllerEndFuncs[battler] = PlayerBufferExecCompleted;
    gBattlerControllerFuncs[battler] = PlayerBufferRunCommand;
    gDoingBattleAnim = FALSE;
    gPlayerDpadHoldFrames = 0;
}

void PlayerBufferExecCompleted(enum BattlerId battler)
{
    gBattlerControllerFuncs[battler] = PlayerBufferRunCommand;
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

static void PlayerBufferRunCommand(enum BattlerId battler)
{
    if (IsBattleControllerActiveOnLocal(battler))
    {
        if (gBattleResources->bufferA[battler][0] < ARRAY_COUNT(sPlayerBufferCommands))
            sPlayerBufferCommands[gBattleResources->bufferA[battler][0]](battler);
        else
            BtlController_Complete(battler);
    }
}

// Used by the opponent controller to play a Trainer animation on the player's
// side without exposing the static dispatch table.
void Tcg_PlayerBufferRunCommand(enum BattlerId battler)
{
    PlayerBufferRunCommand(battler);
}

void TcgPlayer_ResumeController(enum BattlerId battler)
{
    if (battler < gBattlersCount)
        gBattlerControllerFuncs[battler] = PlayerBufferRunCommand;
}

static void CompleteOnBattlerSpritePosX_0(enum BattlerId battler)
{
    if (gSprites[gBattlerSpriteIds[battler]].x2 == 0)
        BtlController_Complete(battler);
}

static enum Item GetPrevBall(enum Item ballId)
{
    s32 i;
    enum PokeBall index = ItemIdToBallId(ballId);
    enum Item newBall = ITEM_NONE;

    for (i = 0; i < POKEBALL_COUNT; i++)
    {
        index--;
        if (index == -1)
            index = POKEBALL_COUNT - 1;
        newBall = gPokeBalls[index].itemId;
        if (CheckBagHasItem(newBall, 1))
            return newBall;
    }
    return ballId;
}

static enum Item GetNextBall(enum Item ballId)
{
    s32 i;
    enum PokeBall index = ItemIdToBallId(ballId);
    enum Item newBall = ITEM_NONE;

    for (i = 0; i < POKEBALL_COUNT; i++)
    {
        index++;
        if (index == POKEBALL_COUNT)
            index = 0;
        newBall = gPokeBalls[index].itemId;
        if (CheckBagHasItem(newBall, 1))
            return newBall;
    }
    return ballId;
}

static void HandleInputChooseAction(enum BattlerId battler);

// Cosmetic TCG animations must not travel through the player's action-selection
// controller command. Emitting CONTROLLER_BATTLEANIMATION while a CHOOSEACTION
// is pending made PlayerBufferRunCommand complete the action command, and the
// engine then consumed a stale bufferB action (the Professor Oak turn-end bug).
// TryHandleLaunchBattleTableAnimation() owns its own task and never touches
// bufferA or gBattleControllerExecFlags.
static bool32 TcgTableAnimationActive(enum BattlerId battler)
{
    (void)battler;
    if (gAnimScriptActive)
        return TRUE;
    if (gBattleSpritesDataPtr == NULL)
        return FALSE;
    for (u8 b = 0; b < gBattlersCount && b < MAX_BATTLERS_COUNT; b++)
        if (gBattleSpritesDataPtr->healthBoxesData[b].animFromTableActive)
            return TRUE;
    return FALSE;
}

static void TcgFlow_ReturnToMainMenu(enum BattlerId battler);

static void CompleteWhenViewedDeck(enum BattlerId battler)
{
    if (gMain.callback2 == BattleMainCB2 && !gPaletteFade.active)
    {
        TcgFlow_ReturnToMainMenu(battler);
    }
}

// The PC storage UI needs a large chunk of heap. Battle sprite graphics buffers are
// released while it is open and re-created before the battle screen is rebuilt.
static void CB2_ReturnToBattleFromDeckStorage(void)
{
    AllocateBattleGfxResources();
    AllocateMonSpritesGfx();
    CB2_SetUpReshowBattleScreenAfterMenu2();
}

static void Task_OpenDeckStorageAfterFade(enum BattlerId battler)
{
    if (!gPaletteFade.active)
    {
        gBattlerControllerFuncs[battler] = CompleteWhenViewedDeck;
        ReshowBattleScreenDummy();
        CloseMainBattleScreen();
        FreeMonSpritesGfx();
        ShowDeckStorageSystem(CB2_ReturnToBattleFromDeckStorage);
        TcgPlayerFlow_SetStage(TCG_FLOW_STAGE_UI_OPEN);
    }
}

static void OpenDeckStorageFromBattle(enum BattlerId battler)
{
    BeginNormalPaletteFade(PALETTES_ALL, 0, 0, 0x10, RGB_BLACK);
    gBattlerControllerFuncs[battler] = Task_OpenDeckStorageAfterFade;
    TcgPlayerFlow_BeginWatch(TCG_FLOW_WAIT_DECK, battler, TCG_FLOW_STAGE_FADE);
}

static void Tcg_ShowPendingPlacementMessage(void)
{
    u16 cardId = gTcgBattleState.pendingPlacedCard;
    u8 slot = gTcgBattleState.pendingPlacedSlot;
    u8 line[96];

    if (cardId == 0)
        return;

    TcgMessage_BuildPlayerPlace(cardId, slot, line);
    TcgUi_ShowMessageEx(B_WIN_MSG, line, 90);
    gTcgBattleState.pendingPlacedCard = 0;
    gTcgBattleState.pendingPlacedSlot = 0;
}

static EWRAM_DATA bool8 sPlayerInitialFieldSelectionActive = FALSE;

static void TcgFieldSelection_StartPending(enum BattlerId battler);
static void TcgFieldSelection_RefreshCursor(u8 side, u8 slot);

static void CompleteWhenUsedHand(enum BattlerId battler)
{
    if (gMain.callback2 == BattleMainCB2 && !gPaletteFade.active)
    {
        TcgField_SyncAllFromParty();
        for (u8 b = 0; b < gBattlersCount; b++)
        {
            SyncBattlerStructFromPartyMon(b);
            if (gBattlerSpriteIds[b] < MAX_SPRITES && gSprites[gBattlerSpriteIds[b]].inUse)
            {
                BattleLoadMonSpriteGfx(GetBattlerMon(b), b);
                gSprites[gBattlerSpriteIds[b]].invisible = FALSE;
            }
            if (gHealthboxSpriteIds[b] < MAX_SPRITES && gSprites[gHealthboxSpriteIds[b]].inUse)
            {
                UpdateNickInHealthbox(gHealthboxSpriteIds[b], GetBattlerMon(b));
                UpdateHealthboxAttribute(gHealthboxSpriteIds[b], GetBattlerMon(b), HEALTHBOX_ALL);
            }
        }
        UpdateTcgBenchHealthboxes();

        if (gTcgBattleState.pendingFieldAction != TCG_FIELD_ACTION_NONE)
        {
            TcgFieldSelection_StartPending(battler);
            return;
        }

        if (gTcgBattleState.pendingTrainerCard != 0)
        {
            Tcg_StartTrainerCardFlow(battler);
            return;
        }

        if (gTcgBattleState.pendingPlacedCard != 0)
        {
            // Drop the hidden battle-screen printer left by the hand view
            // before queuing the placement message.
            TcgMessage_Reset();
            Tcg_ShowPendingPlacementMessage();
        }
        TcgFlow_ReturnToMainMenu(battler);
    }
}

static void Task_OpenTcgHandAfterFade(enum BattlerId battler)
{
    if (!gPaletteFade.active)
    {
        gBattlerControllerFuncs[battler] = CompleteWhenUsedHand;
        ReshowBattleScreenDummy();
        CloseMainBattleScreen();
        // Opening Active selection: enforce the 5-card invariant again at the
        // UI boundary. A malformed/short deck or a stale battle state from a
        // previous duel can never leave the visible hand at two cards.
        if (!gTcgBattleState.activeMonPlaced)
            TcgHand_RepairOpeningHand();
        // Free the battle mon graphics while the hand party menu is open.
        FreeMonSpritesGfx();
        OpenHandPartyMenuInBattle();
        TcgPlayerFlow_SetStage(TCG_FLOW_STAGE_UI_OPEN);
    }
}

// Completion handler for the opening Active choice. Unlike the normal hand,
// this must not start the turn: it only returns control to the battle command
// dispatcher so the intro can play the Poké Ball send-out animation for the
// card the player just placed.
static void CompleteInitialActiveSelection(enum BattlerId battler)
{
    if (gMain.callback2 == BattleMainCB2 && !gPaletteFade.active)
    {
        TcgField_SyncAllFromParty();
        for (u8 b = 0; b < gBattlersCount; b++)
            SyncBattlerStructFromPartyMon(b);

        if (gTcgBattleState.pendingFieldAction == TCG_FIELD_ACTION_SETUP_ACTIVE)
        {
            TcgFieldSelection_StartPending(battler);
            return;
        }
        gBattlerControllerFuncs[battler] = PlayerBufferRunCommand;
        TcgPlayerFlow_EndWatch();
    }
}

// TRUE from the moment the opening fade starts until the hand menu replaces
// the battle screen. The intro failsafe runs in BattleMainCB1 before
// gBattlerControllerFuncs, so without this flag it sees the phase at
// CHOOSE_ACTIVE after the fade completes, resets it to INTRO and opens the hand
// a second time.
static EWRAM_DATA bool8 sPlayerInitialHandOpening = FALSE;

bool32 PlayerInitialHandIsOpening(void)
{
    // Setup now closes the hand before placing the Active. Keep the intro
    // failsafe from resetting CHOOSE_ACTIVE during the gap between the hand
    // closing and the field selector taking ownership.
    return sPlayerInitialHandOpening
        || sPlayerInitialFieldSelectionActive
        || (gTcgBattleState.pendingFieldAction == TCG_FIELD_ACTION_SETUP_ACTIVE
         && !gTcgBattleState.activeMonPlaced);
}

static void Task_OpenInitialHandAfterFade(enum BattlerId battler)
{
    if (!gPaletteFade.active)
    {
        if (TcgMessage_IsBusy())
            return;
        sPlayerInitialHandOpening = FALSE;
        gBattlerControllerFuncs[battler] = CompleteInitialActiveSelection;
        // The opening Active choice must always show the five cards drawn at
        // battle start. Repair before the menu opens so a malformed/short hand
        // cannot be filled from the deck only after the Active is placed.
        TcgHand_RepairOpeningHand();
        CloseMainBattleScreen();
        FreeMonSpritesGfx();
        OpenHandPartyMenuInBattle();
        TcgPlayerFlow_SetStage(TCG_FLOW_STAGE_UI_OPEN);
    }
}

void PlayerOpenInitialActiveHand(enum BattlerId battler)
{
#if defined(TCG_DEBUG_ASSERTS)
    assertf((gTcgBattleState.phase == TCG_PHASE_INTRO
          || gTcgBattleState.phase == TCG_PHASE_CHOOSE_ACTIVE)
         && !gTcgBattleState.activeMonPlaced,
            "opening Active hand opened outside the intro/opening Active choice");
#endif
    // H3.73: never let a stale intro/phase drive the hand open. The previous
    // fatal assert turned a recoverable rival-first ordering race into a
    // visible reset. A stale CHOOSE_ACTIVE without an active hand opening is
    // allowed to restart the fade so the opening choice cannot dead-end.
    if (gTcgBattleState.activeMonPlaced)
        return;
    if (gTcgBattleState.phase != TCG_PHASE_INTRO
     && gTcgBattleState.phase != TCG_PHASE_CHOOSE_ACTIVE)
        return;
    if (gTcgBattleState.phase == TCG_PHASE_CHOOSE_ACTIVE
     && (gPaletteFade.active || sPlayerInitialHandOpening))
        return;

    sPlayerInitialHandOpening = TRUE;
    // Opening order: draw the five-card hand, draw the Turn 1 card (six
    // total), print "drew 1 card!", then choose the Active. The intro state
    // normally performs this draw before "Choose a Basic Pok�mon!"; this
    // branch is the fail-safe. Never start the fade while that line prints.
    if (!gTcgBattleState.openingTurnDrawDone)
    {
        gTcgBattleState.openingTurnDrawDone = TRUE;
        DrawCardForPlayer();
        TcgEffect_ShowDraw(B_SIDE_PLAYER, 1, FALSE);
    }
    if (TcgMessage_IsBusy())
        return;

    gTcgBattleState.phase = TCG_PHASE_CHOOSE_ACTIVE;
    gBattlerInMenuId = battler;
    TcgPlayerFlow_BeginWatch(TCG_FLOW_WAIT_INTRO_HAND, battler, TCG_FLOW_STAGE_FADE);
    BeginNormalPaletteFade(PALETTES_ALL, 0, 0, 0x10, RGB_BLACK);
    gBattlerControllerFuncs[battler] = Task_OpenInitialHandAfterFade;
}

static void OpenTcgHandFromBattle(enum BattlerId battler)
{
    gBattlerInMenuId = battler;
    BeginNormalPaletteFade(PALETTES_ALL, 0, 0, 0x10, RGB_BLACK);
    gBattlerControllerFuncs[battler] = Task_OpenTcgHandAfterFade;
    TcgPlayerFlow_BeginWatch(TCG_FLOW_WAIT_HAND, battler, TCG_FLOW_STAGE_FADE);
}

void CB2_SetUpReshowBattleScreenAfterMenu2(void);

// The TCG main menu uses a slightly narrower second column so END TURN fits
// inside the action window. Submenus keep the vanilla 7-tile spacing.
static EWRAM_DATA bool8 sTcgMainActionMenu = FALSE;
static EWRAM_DATA u8 sTcgFieldSelectAction = TCG_FIELD_ACTION_NONE;
static EWRAM_DATA u16 sTcgFieldSelectCard;
static EWRAM_DATA u8 sTcgFieldBlinkTimer;
static EWRAM_DATA u8 sTcgBenchMoveSlot;
static EWRAM_DATA u8 sTcgMoveSelectionLock;
static EWRAM_DATA u16 sTcgActionMenuAnimWait;
static EWRAM_DATA u8 sTcgEndTurnMessage[64];
static EWRAM_DATA u8 sTcgRetreatSentOutText[64];
static EWRAM_DATA u8 sTcgFieldPrompt[96];
static EWRAM_DATA u8 sTcgFieldError[96];
static EWRAM_DATA bool8 sTcgFieldPromptNeedsRefresh;

// H4.2: one progress-aware monitor for every player-owned TCG wait. The
// opponent controller has had Task_TcgOpponentMonitor since H3.13/H3.17;
// player fades, menu callbacks and presentation tasks now share the same
// contract through TcgFlowGuard. Only frames with a static signature and no
// live message/animation owner count toward the deadline.
static EWRAM_DATA struct TcgFlowGuard sTcgPlayerFlowGuard;
static EWRAM_DATA u8 sTcgPlayerMonitorTaskId;
static EWRAM_DATA u16 sTcgPlayerFlowStalls;
static EWRAM_DATA u8 sTcgPlayerFlowLastRecoveredKind;
static EWRAM_DATA u16 sTcgPlayerFlowBudgetOverride;
static EWRAM_DATA bool8 sTcgPowerAnimationRunning = FALSE;
static EWRAM_DATA bool8 sTcgPlayerUiCallbackSeen;
static EWRAM_DATA u32 sTcgPlayerUiCallback;

static bool32 TcgPlayerFlow_TaskIsOwned(void (*func)(u8))
{
    return func == Task_TcgTrainerActivate
        || func == Task_TcgPlayerRetreatPresentation
        || func == Task_TcgPlayerPowerAnimation
        || func == Task_TcgTurnStartMessage
        || func == Task_TcgPlayerAttachEnergyThenFight;
}

static u32 TcgPlayerFlow_Signature(enum BattlerId battler)
{
    u32 sig = 0x811C9DC5;
    u32 controller = (u32)gBattlerControllerFuncs[battler];
    u32 callback = (u32)gMain.callback2;

    sig = (sig ^ controller) * 0x01000193;
    sig = (sig ^ callback) * 0x01000193;
    sig = (sig ^ (u32)gBattleControllerExecFlags) * 0x01000193;
    sig = (sig ^ (u32)(gPaletteFade.active ? 1 : 0)) * 0x01000193;
    sig = (sig ^ (u32)((gTcgBattleState.phase << 24)
                     | (gTcgBattleState.currentTurnSide << 20)
                     | (gTcgBattleState.turnStarted << 19)
                     | (gTcgBattleState.busyOwner << 16)
                     | (gTcgBattleState.pendingFieldAction << 8)
                     | gTcgBattleState.pendingTrainerTarget)) * 0x01000193;
    sig = (sig ^ (u32)((gTcgBattleState.pendingTrainerCard << 16)
                     | (gTcgBattleState.pendingFieldCard & 0xFFFF))) * 0x01000193;
    sig = (sig ^ (u32)((gTcgBattleState.pendingPromotionSide << 24)
                     | (gTcgBattleState.pendingPowerTargetSlot << 16)
                     | (gTcgBattleState.pendingPowerId << 8)
                     | gTcgBattleState.energyAttachedSide)) * 0x01000193;
    sig = (sig ^ (u32)((gTcgBattleState.selectedFieldSide << 8)
                     | gTcgBattleState.selectedFieldSlot)) * 0x01000193;
    sig = (sig ^ (u32)gBattleOutcome) * 0x01000193;

    for (u8 t = 0; t < NUM_TASKS; t++)
    {
        if (!gTasks[t].isActive || !TcgPlayerFlow_TaskIsOwned(gTasks[t].func))
            continue;
        sig = (sig ^ (u32)gTasks[t].func) * 0x01000193;
        sig = (sig ^ (u32)t) * 0x01000193;
        for (u8 i = 0; i < 10; i++)
            sig = (sig ^ (u32)(u16)gTasks[t].data[i]) * 0x01000193;
    }
    return sig;
}

static bool32 TcgPlayerFlow_IsUiWaitKind(u8 kind)
{
    return kind == TCG_FLOW_WAIT_DECK
        || kind == TCG_FLOW_WAIT_HAND
        || kind == TCG_FLOW_WAIT_SUMMARY
        || kind == TCG_FLOW_WAIT_INTRO_HAND;
}

static void TcgPlayerFlow_Recover(enum BattlerId battler)
{
    u8 kind = sTcgPlayerFlowGuard.kind;
    u8 stage = sTcgPlayerFlowGuard.stage;
    u16 stallFrames = sTcgPlayerFlowGuard.noProgressFrames;
    bool32 uiTornDown;

    (void)stallFrames;
    TCG_LOG(
        "[TCG-HANG] player-recover b=%d kind=%d stage=%d frames=%d stalls=%d ctrl=%08X cb=%08X busy=%d msg=%d anim=%d",
        battler, kind, stage, stallFrames, sTcgPlayerFlowStalls,
        (u32)gBattlerControllerFuncs[battler], (u32)gMain.callback2,
        TcgTurn_IsBusy(), TcgMessage_IsBusyRaw(), TcgAnim_IsBusy());

    uiTornDown = TcgPlayerFlow_IsUiWaitKind(kind)
              && (stage == TCG_FLOW_STAGE_UI_OPEN || stage == TCG_FLOW_STAGE_RETURNING);

    for (u8 t = 0; t < NUM_TASKS; t++)
    {
        if (gTasks[t].isActive && TcgPlayerFlow_TaskIsOwned(gTasks[t].func))
            DestroyTask(t);
    }

    // A Trainer card removed from the hand is only discarded once its effect
    // actually executes. If the task died before that stage, put it back so
    // recovery never loses a card.
    if (gTcgBattleState.pendingTrainerCard != 0
     && (kind != TCG_FLOW_WAIT_TRAINER || stage < TCG_FLOW_STAGE_RESOLVING))
        Tcg_ReturnPendingCardToHand();
    gTcgBattleState.pendingTrainerCard = 0;
    gTcgBattleState.pendingTrainerTarget = 0;
    memset(gTcgBattleState.pendingTrainerSelections, 0,
           sizeof(gTcgBattleState.pendingTrainerSelections));
    gTcgBattleState.pendingTrainerSelectionCount = 0;
    gTcgBattleState.pendingFieldCard = 0;
    gTcgBattleState.pendingFieldAction = TCG_FIELD_ACTION_NONE;
    gTcgBattleState.pendingPowerId = 0;
    gTcgBattleState.pendingPowerSourceSlot = 0;
    gTcgBattleState.pendingPowerTargetSlot = 0xFF;
    memset(gTcgBattleState.pendingPowerSelections, 0,
           sizeof(gTcgBattleState.pendingPowerSelections));
    gTcgBattleState.pendingPowerSelectionCount = 0;
    TcgBenchSniper_Clear();

    sTcgFieldSelectAction = TCG_FIELD_ACTION_NONE;
    sTcgFieldSelectCard = 0;
    sPlayerInitialFieldSelectionActive = FALSE;
    sTcgMainActionMenu = FALSE;
    sTcgFieldBlinkTimer = 0;
    sTcgBenchMoveSlot = 0xFF;
    sTcgActionMenuAnimWait = 0;
    sTcgPowerAnimationRunning = FALSE;
    sTcgFieldPromptNeedsRefresh = FALSE;

    if (TcgBattlerVisual_IsSwitchHeld(B_SIDE_PLAYER))
        TcgBattlerVisual_ReleaseSwitch(B_SIDE_PLAYER);

    TcgTurn_SetBusy(FALSE);
    TcgAnim_Reset();
    TcgMessage_Reset();
    TcgBenchUi_HideSelection();
    TcgBenchUi_HideActionCursor();
    if (gMain.callback2 == BattleMainCB2)
        TcgBench_RestoreGroupPriority();

    ResetPaletteFade();
    UnfadePlttBuffer(PALETTES_ALL);

    if (gMain.callback2 != BattleMainCB2)
    {
        // A UI/reshow callback died after tearing the battle screen down. Put
        // the battle callback back so the next frame can build the menu again.
        if (uiTornDown)
        {
            AllocateBattleGfxResources();
            AllocateMonSpritesGfx();
        }
        SetMainCallback2(BattleMainCB2);
    }

    Tcg_SetTrainerSpriteInvisible(B_BATTLER_0, FALSE);
    Tcg_SetTrainerSpriteInvisible(B_BATTLER_1, FALSE);
    if (gTcgBattleState.activeMonPlaced && gBattleOutcome == 0)
        UpdateTcgBenchHealthboxes();

    TcgFlowGuard_Disarm(&sTcgPlayerFlowGuard);
    sTcgPlayerUiCallbackSeen = FALSE;
    sTcgPlayerUiCallback = 0;
    sTcgPlayerFlowStalls++;
    sTcgPlayerFlowLastRecoveredKind = kind;

    if (!gTcgBattleState.activeMonPlaced
     || gTcgBattleState.phase == TCG_PHASE_CHOOSE_ACTIVE)
    {
        // Opening Active selection never placed: hand ownership back to the
        // intro state machine, which reopens the opening hand on its next pass.
        gTcgBattleState.phase = TCG_PHASE_INTRO;
        gTcgBattleState.pendingPromotionSide = 0xFF;
        sPlayerInitialHandOpening = FALSE;
        if (battler < gBattlersCount)
            gBattlerControllerFuncs[battler] = PlayerBufferRunCommand;
    }
    else if (gBattleOutcome != 0)
    {
        gTcgBattleState.pendingPromotionSide = 0xFF;
        if (battler < gBattlersCount)
            gBattlerControllerFuncs[battler] = PlayerBufferRunCommand;
    }
    else
    {
        // A pending KO promotion keeps its pending side: PlayerHandleChooseAction
        // rebuilds the selector instead of dropping the required replacement.
        if (battler < gBattlersCount)
            gBattlerControllerFuncs[battler] = PlayerHandleChooseAction;
    }
}

bool32 TcgPlayerFlow_TickWatchdog(enum BattlerId battler)
{
    u32 callback = (u32)gMain.callback2;
    bool32 uiCandidate;
    bool32 ownerProgressing;
    u32 sig;

    if (!sTcgPlayerFlowGuard.active)
        return FALSE;

    if (battler >= gBattlersCount)
        battler = sTcgPlayerFlowGuard.battler;

    uiCandidate = TcgPlayerFlow_IsUiWaitKind(sTcgPlayerFlowGuard.kind)
               && (sTcgPlayerFlowGuard.stage == TCG_FLOW_STAGE_UI_OPEN
                || sTcgPlayerFlowGuard.stage == TCG_FLOW_STAGE_RETURNING);
    ownerProgressing = TcgMessage_IsBusyRaw()
                    || TcgAnim_IsBusy()
                    || TcgTableAnimationActive(0);

    if (callback != (u32)BattleMainCB2)
    {
        if (uiCandidate && !gPaletteFade.active)
        {
            if (!sTcgPlayerUiCallbackSeen)
            {
                sTcgPlayerUiCallbackSeen = TRUE;
                sTcgPlayerUiCallback = callback;
            }
            if (callback == sTcgPlayerUiCallback)
                ownerProgressing = TRUE;
        }
    }
    else
    {
        sTcgPlayerUiCallbackSeen = FALSE;
        sTcgPlayerUiCallback = 0;
    }

    sig = TcgPlayerFlow_Signature(battler);
    if (TcgFlowGuard_Update(&sTcgPlayerFlowGuard, sig, ownerProgressing))
    {
        TcgPlayerFlow_Recover(battler);
        return TRUE;
    }

    if (sTcgPlayerFlowGuard.noProgressFrames == TCG_FLOW_PLAYER_HANG_FRAMES)
    {
        TCG_LOG(
            "[TCG-HANG] player-monitor b=%d kind=%d stage=%d frames=%d ctrl=%08X cb=%08X busy=%d msg=%d anim=%d",
            battler, sTcgPlayerFlowGuard.kind, sTcgPlayerFlowGuard.stage,
            sTcgPlayerFlowGuard.noProgressFrames,
            (u32)gBattlerControllerFuncs[battler], (u32)gMain.callback2,
            TcgTurn_IsBusy(), TcgMessage_IsBusyRaw(), TcgAnim_IsBusy());
    }
    return FALSE;
}

static void Task_TcgPlayerMonitor(u8 taskId)
{
    enum BattlerId battler = gTasks[taskId].data[0];

    if (!(gBattleTypeFlags & BATTLE_TYPE_TCG)
     || gBattleOutcome != 0
     || !sTcgPlayerFlowGuard.active)
    {
        if (sTcgPlayerMonitorTaskId == taskId)
            sTcgPlayerMonitorTaskId = TASK_NONE;
        DestroyTask(taskId);
        return;
    }

    if (TcgPlayerFlow_TickWatchdog(battler))
    {
        if (sTcgPlayerMonitorTaskId == taskId)
            sTcgPlayerMonitorTaskId = TASK_NONE;
        DestroyTask(taskId);
    }
}

void TcgPlayerFlow_BeginWatch(u8 kind, u8 battler, u8 stage)
{
    u8 task;
    u16 budget;

    if (kind == TCG_FLOW_WAIT_NONE)
        return;

    if (sTcgPlayerFlowGuard.active
     && sTcgPlayerFlowGuard.kind == kind
     && sTcgPlayerFlowGuard.battler == battler)
    {
        TcgPlayerFlow_SetStage(stage);
    }
    else
    {
        budget = (sTcgPlayerFlowBudgetOverride != 0)
            ? sTcgPlayerFlowBudgetOverride : TCG_FLOW_PLAYER_RECOVER_FRAMES;
        TcgFlowGuard_Arm(&sTcgPlayerFlowGuard, kind, battler, stage, budget);
        sTcgPlayerUiCallbackSeen = FALSE;
        sTcgPlayerUiCallback = 0;
    }

    if (sTcgPlayerMonitorTaskId < NUM_TASKS
     && gTasks[sTcgPlayerMonitorTaskId].isActive
     && gTasks[sTcgPlayerMonitorTaskId].func == Task_TcgPlayerMonitor)
    {
        gTasks[sTcgPlayerMonitorTaskId].data[0] = battler;
        return;
    }

    task = CreateTask(Task_TcgPlayerMonitor, 1);
    if (task >= NUM_TASKS || !gTasks[task].isActive || gTasks[task].func != Task_TcgPlayerMonitor)
    {
        sTcgPlayerMonitorTaskId = TASK_NONE;
        TcgFlowGuard_Disarm(&sTcgPlayerFlowGuard);
        return;
    }
    sTcgPlayerMonitorTaskId = task;
    gTasks[task].data[0] = battler;
}

void TcgPlayerFlow_SetStage(u8 stage)
{
    bool32 wasUi = (sTcgPlayerFlowGuard.stage == TCG_FLOW_STAGE_UI_OPEN
                 || sTcgPlayerFlowGuard.stage == TCG_FLOW_STAGE_RETURNING);

    if (!sTcgPlayerFlowGuard.active || sTcgPlayerFlowGuard.stage == stage)
        return;
    TcgFlowGuard_SetStage(&sTcgPlayerFlowGuard, stage);
    if (stage == TCG_FLOW_STAGE_UI_OPEN || stage == TCG_FLOW_STAGE_RETURNING
     || wasUi)
    {
        sTcgPlayerUiCallbackSeen = FALSE;
        sTcgPlayerUiCallback = 0;
    }
}

void TcgPlayerFlow_EndWatch(void)
{
    TcgFlowGuard_Disarm(&sTcgPlayerFlowGuard);
    sTcgPlayerUiCallbackSeen = FALSE;
    sTcgPlayerUiCallback = 0;
    if (sTcgPlayerMonitorTaskId < NUM_TASKS
     && gTasks[sTcgPlayerMonitorTaskId].isActive
     && gTasks[sTcgPlayerMonitorTaskId].func == Task_TcgPlayerMonitor)
        DestroyTask(sTcgPlayerMonitorTaskId);
    sTcgPlayerMonitorTaskId = TASK_NONE;
}

void TcgPlayerFlow_ResetWatchdog(void)
{
    TcgPlayerFlow_EndWatch();
    TcgFlowGuard_Reset(&sTcgPlayerFlowGuard);
    sTcgPlayerFlowStalls = 0;
    sTcgPlayerFlowLastRecoveredKind = TCG_FLOW_WAIT_NONE;
    sTcgPlayerFlowBudgetOverride = 0;
    sTcgPlayerUiCallbackSeen = FALSE;
    sTcgPlayerUiCallback = 0;
}

bool32 TcgPlayerFlow_IsWatching(void)
{
    return sTcgPlayerFlowGuard.active;
}

bool32 TcgPlayerFlow_IsControllerRestored(enum BattlerId battler)
{
    if (battler >= gBattlersCount)
        return FALSE;
    return gBattlerControllerFuncs[battler] == PlayerHandleChooseAction
        || gBattlerControllerFuncs[battler] == PlayerBufferRunCommand;
}

u16 TcgPlayerFlow_GetStallFrames(void)
{
    return TcgFlowGuard_GetNoProgressFrames(&sTcgPlayerFlowGuard);
}

u16 TcgPlayerFlow_GetRecoveryCount(void)
{
    return sTcgPlayerFlowStalls;
}

u8 TcgPlayerFlow_GetLastRecoveredKind(void)
{
    return sTcgPlayerFlowLastRecoveredKind;
}

u16 TcgPlayerFlow_GetBudgetFrames(void)
{
    return (sTcgPlayerFlowGuard.budgetFrames != 0)
        ? sTcgPlayerFlowGuard.budgetFrames : TCG_FLOW_PLAYER_RECOVER_FRAMES;
}

void TcgPlayerFlow_SetBudgetFrames(u16 frames)
{
    if (frames == 0)
        return;
    sTcgPlayerFlowBudgetOverride = frames;
    TcgFlowGuard_SetBudget(&sTcgPlayerFlowGuard, frames);
}

static bool8 TcgPowerSlotAllowed(u16 powerId, u8 slot);
static void TcgBenchMoveMenu_Open(enum BattlerId battler, u8 slot);
static void TcgBenchMoveMenu_HandleInput(enum BattlerId battler);

static bool8 Tcg_TrainerNeedsTarget(u16 cardId)
{
    switch (TcgTrainerRules_TargetType(cardId))
    {
    case TCG_TRAINER_TARGET_OWN_BENCH:
    case TCG_TRAINER_TARGET_OWN_ANY:
    case TCG_TRAINER_TARGET_OPP_BENCH:
    case TCG_TRAINER_TARGET_OPP_ANY:
        return TRUE;
    default:
        return FALSE;
    }
}

static u8 Tcg_TrainerTargetSide(u16 cardId)
{
    return TcgTrainerRules_TargetSide(cardId);
}

static u8 Tcg_TrainerAnimationTarget(u16 cardId, enum BattlerId user, u8 exactSlot)
{
    u8 ownerSide = (user == B_BATTLER_0) ? B_SIDE_PLAYER : B_SIDE_OPPONENT;

    return TcgTrainerRules_GetAnimationTargetBattler(cardId, ownerSide, exactSlot);
}

static bool8 Tcg_TrainerTargetIsValid(u16 cardId, u8 slot)
{
    return TcgTrainerRules_IsValidTarget(cardId, slot);
}

static u8 Tcg_FindFirstTrainerTarget(u16 cardId)
{
    u8 slot = TcgTrainerRules_FindFirstTarget(cardId);

    if (slot != 0xFF)
        return slot;

    // Selector cards must open even when no target currently satisfies the
    // effect condition. Per-target validation runs when A is pressed.
    return TcgTrainerRules_FindFirstSelectableTarget(cardId, B_SIDE_PLAYER);
}

static void Tcg_ReturnPendingCardToHand(void)
{
    if (gTcgBattleState.pendingTrainerCard != 0
     && !TcgHand_ReturnCard(gTcgBattleState.pendingTrainerCard))
        RecordDiscardedCard(B_SIDE_PLAYER, gTcgBattleState.pendingTrainerCard);
    gTcgBattleState.pendingTrainerCard = 0;
    gTcgBattleState.pendingTrainerTarget = 0;
    memset(gTcgBattleState.pendingTrainerSelections, 0,
           sizeof(gTcgBattleState.pendingTrainerSelections));
    gTcgBattleState.pendingTrainerSelectionCount = 0;
}

static void Tcg_GetSlotNickname(u8 side, u8 slot, u8 *out)
{
    struct Pokemon *party = (side == B_SIDE_PLAYER) ? gParties[B_TRAINER_PLAYER] : gParties[B_TRAINER_OPPONENT_A];

    out[0] = EOS;
    if (slot >= PARTY_SIZE || GetMonData(&party[slot], MON_DATA_SPECIES) == SPECIES_NONE)
        return;

    GetMonData(&party[slot], MON_DATA_NICKNAME, out);
    StringGet_Nickname(out);
}

#define TCG_TRAINER_PICKER_MAX 20
static EWRAM_DATA u16 sTcgTrainerPickerCards[TCG_TRAINER_PICKER_MAX];

static void TcgPlayer_TrainerPickerPrint(u16 cardId, u8 count, u8 cursor)
{
    u16 optionCardId = cardId;
    const struct TcgCardInfo *info;
    u8 line[96];
    u8 *ptr;

    (void)cardId;
    if (cursor < TCG_TRAINER_PICKER_MAX)
        optionCardId = sTcgTrainerPickerCards[cursor];
    info = GetTcgCardInfo(optionCardId);
    StringCopy(line, (info != NULL && info->name != NULL) ? info->name : COMPOUND_STRING("Card"));
    ptr = line + StringLength(line);
    *ptr++ = CHAR_SPACE;
    ptr = ConvertIntToDecimalStringN(ptr, cursor + 1, STR_CONV_MODE_LEFT_ALIGN, 2);
    *ptr++ = CHAR_SLASH;
    ConvertIntToDecimalStringN(ptr, count, STR_CONV_MODE_LEFT_ALIGN, 2);
    ptr = line + StringLength(line);
    *ptr++ = CHAR_NEWLINE;
    ptr = StringCopy(ptr, COMPOUND_STRING("A:OK  B:CANCEL"));
    *ptr = EOS;

    gBattle_BG0_X = 0;
    gBattle_BG0_Y = 0;
    TcgMessage_Print(B_WIN_MSG, line);
}

static void TcgPlayer_TrainerPickerLoad(u8 taskId, enum BattlerId battler)
{
    s16 *data = gTasks[taskId].data;
    u16 cardId = gTcgBattleState.pendingTrainerCard;
    u8 stage = (u8)data[4];
    u8 count;

    (void)battler;
    count = TcgTrainerCards_BuildSelectionList(cardId, B_SIDE_PLAYER, stage,
        gTcgBattleState.pendingTrainerSelections,
        gTcgBattleState.pendingTrainerSelectionCount,
        sTcgTrainerPickerCards, TCG_TRAINER_PICKER_MAX);
    if (count == 0)
    {
        data[0] = 2;
        return;
    }

    data[3] = count;
    data[5] = 0;
    data[6] = 4;
    data[0] = 6;
    // The picker waits for human input; do not treat an idle selection as a
    // stalled engine flow. The card remains pending in hand/limbo until A.
    TcgPlayerFlow_EndWatch();
    TcgPlayer_TrainerPickerPrint(cardId, count, 0);
}

static void TcgPlayer_CancelTrainerPicker(u8 taskId, enum BattlerId battler)
{
    PlaySE(SE_SELECT);
    TcgMessage_Reset();
    TcgUi_ClearWindowWithBattleFill(B_WIN_MSG);
    TcgTrainerCards_CancelPendingUse(B_SIDE_PLAYER);
    TcgPlayerFlow_EndWatch();
    TcgFlow_ReturnToMainMenu(battler);
    DestroyTask(taskId);
}

static void Task_TcgTrainerActivate(u8 taskId)
{
    s16 *data = gTasks[taskId].data;
    enum BattlerId battler = data[2];
    u16 cardId = gTcgBattleState.pendingTrainerCard;
    u8 target = gTcgBattleState.pendingTrainerTarget;

    switch (data[0])
    {
    case 0:
        {
            u8 line[64];
            TcgMessage_BuildPlayerPlay(cardId, line);
            gBattle_BG0_X = 0;
            gBattle_BG0_Y = 0;
            // Keep the play text visible through the animation instead of
            // letting TcgUi clear the window before the coin/result message.
            TcgMessage_Show(B_WIN_MSG, line);
            data[0]++;
        }
        break;
    case 1:
        if (TcgMessage_IsBusy())
            return;
        TcgPlayerFlow_SetStage(TCG_FLOW_STAGE_RUNNING);
        {
            u8 targetBattler = Tcg_TrainerAnimationTarget(cardId, battler, target);

            if (targetBattler != 0xFF)
                TcgAnim_StartTablePair(battler, targetBattler,
                                           TcgTrainerRules_GetAnimation(cardId));
        }
        data[3] = 0;
        data[0] = 5;
        break;
    case 5:
        if (!TcgTableAnimationActive(0) || ++data[3] > 180)
        {
            u16 animId = TcgTrainerRules_GetAnimation(cardId);

            if (data[3] > 180)
                TcgAnim_Reset();
            // Only animations that actually change the background reload the
            // textbox. The helper also rebuilds B_WIN_MSG after a background
            // reload so its window tiles never become a black interior.
            TcgAnim_RestoreBattleLayerForAnimation(animId);
            TcgBattlerVisual_Settle(B_SIDE_PLAYER);
            TcgBattlerVisual_Settle(B_SIDE_OPPONENT);
            TcgMessage_PrepareWindow(B_WIN_MSG);
            if (TcgTrainerCards_SelectionRequired(cardId))
            {
                data[4] = 0; // selector stage
                data[5] = 0; // cursor
                data[6] = 0; // input lock
                memset(gTcgBattleState.pendingTrainerSelections, 0,
                       sizeof(gTcgBattleState.pendingTrainerSelections));
                gTcgBattleState.pendingTrainerSelectionCount = 0;
                TcgPlayer_TrainerPickerLoad(taskId, battler);
            }
            else
            {
                data[0] = 2;
            }
        }
        break;
    case 6:
        {
            u8 count = data[3];
            u8 cursor = data[5];
            u8 stage = data[4];

            if (data[6] > 0)
            {
                data[6]--;
                return;
            }
            if (JOY_NEW(DPAD_LEFT | DPAD_UP))
            {
                cursor = (cursor == 0) ? count - 1 : cursor - 1;
                PlaySE(SE_SELECT);
                data[5] = cursor;
                TcgPlayer_TrainerPickerPrint(cardId, count, cursor);
            }
            else if (JOY_NEW(DPAD_RIGHT | DPAD_DOWN))
            {
                cursor = (cursor + 1 >= count) ? 0 : cursor + 1;
                PlaySE(SE_SELECT);
                data[5] = cursor;
                TcgPlayer_TrainerPickerPrint(cardId, count, cursor);
            }
            else if (JOY_NEW(A_BUTTON))
            {
                PlaySE(SE_SELECT);
                if (gTcgBattleState.pendingTrainerSelectionCount < TCG_TRAINER_MAX_SELECTIONS)
                {
                    gTcgBattleState.pendingTrainerSelections[gTcgBattleState.pendingTrainerSelectionCount++] =
                        sTcgTrainerPickerCards[cursor];
                }
                stage++;
                data[4] = stage;
                if (stage >= TcgTrainerCards_GetSelectionStageCount(cardId))
                    data[0] = 2;
                else
                    TcgPlayer_TrainerPickerLoad(taskId, battler);
            }
            else if (JOY_NEW(B_BUTTON))
            {
                TcgPlayer_CancelTrainerPicker(taskId, battler);
            }
        }
        break;
    case 2:
        {
            u8 targetSide = Tcg_TrainerTargetSide(cardId);
            u8 targetNick[POKEMON_NAME_LENGTH + 8];
            TcgMessage_GetSlotName(targetSide, target, targetNick);
            // From this point the card may be in the discard pile; recovery
            // must never return it to hand after the effect executed.
            TcgPlayerFlow_SetStage(TCG_FLOW_STAGE_RESOLVING);
            bool8 success = TcgTrainerRules_ExecutePlayer(cardId, battler, target);
            TcgClampHandState();
            TcgSanitizeBattleSpecies();
            TcgHandleDirectFaints();
            TcgField_RefreshVisuals();
            CalculatePlayerPartyCount();

            enum BattlerId targetBattler = (targetSide == B_SIDE_PLAYER)
                ? (target == 0 ? B_BATTLER_0 : B_BATTLER_2)
                : (target == 0 ? B_BATTLER_1 : B_BATTLER_3);

            if (targetBattler == B_BATTLER_0 || targetBattler == B_BATTLER_1)
            {
                if (gBattlerSpriteIds[targetBattler] < MAX_SPRITES && gSprites[gBattlerSpriteIds[targetBattler]].inUse)
                    DoBounceEffect(targetBattler, BOUNCE_MON, 7, 1);
            }
            else if (gHealthboxSpriteIds[targetBattler] < MAX_SPRITES && gSprites[gHealthboxSpriteIds[targetBattler]].inUse)
            {
                DoBounceEffect(targetBattler, BOUNCE_HEALTHBOX, 7, 1);
            }

            u8 line[64];
            if (!success)
            {
                PlaySE(SE_FAILURE);
                StringCopy(line, TCG_TEXT_NO_EFFECT);
                if (!TcgTrainerRules_ShouldConsume(cardId, FALSE))
                    Tcg_ReturnPendingCardToHand();
            }
            else
            {
                PlaySE(SE_USE_ITEM);
                TcgMessage_BuildPlayerTrainerResult(cardId, target, targetNick, line);
            }
            TcgUi_ShowMessageEx(B_WIN_MSG, line, 90);
            data[0]++;
        }
        break;
    case 3:
        if (TcgMessage_IsBusy())
            return;
        gTcgBattleState.pendingTrainerCard = 0;
        gTcgBattleState.pendingTrainerTarget = 0;
        memset(gTcgBattleState.pendingTrainerSelections, 0,
               sizeof(gTcgBattleState.pendingTrainerSelections));
        gTcgBattleState.pendingTrainerSelectionCount = 0;
        gTcgBattleState.pendingFieldCard = 0;
        gTcgBattleState.pendingFieldAction = TCG_FIELD_ACTION_NONE;
        gTcgBattleState.fieldTargetBlinkState = 0;
        TcgTurn_SetBusy(FALSE);
        UpdateTcgBenchHealthboxes();
        if (gBattleOutcome != 0)
        {
            TcgPlayerFlow_EndWatch();
            BtlController_EmitTwoReturnValues(battler, B_COMM_TO_ENGINE, B_ACTION_NOTHING_FAINTED, 0);
            BtlController_Complete(battler);
        }
        else if (cardId == CARD_COMPUTER_ERROR)
        {
            // Computer Error ends the turn without an attack.
            TcgPlayerFlow_EndWatch();
            BtlController_EmitTwoReturnValues(battler, B_COMM_TO_ENGINE, B_ACTION_NOTHING_FAINTED, 0);
            BtlController_Complete(battler);
        }
        else
        {
            TcgFlow_ReturnToMainMenu(battler);
        }
        DestroyTask(taskId);
        break;
    }
}

static void Tcg_TrainerCannotBeUsed(enum BattlerId battler)
{
    u16 cardId = gTcgBattleState.pendingTrainerCard;
    const u8 *failure = TcgTrainerRules_GetFailureText(cardId, B_SIDE_PLAYER);

    Tcg_ReturnPendingCardToHand();
    TcgTurn_SetBusy(FALSE);
    TcgUi_ShowMessageEx(B_WIN_MSG,
                        failure != NULL ? failure : TCG_TEXT_TRAINER_GENERIC, 90);
    TcgFlow_ReturnToMainMenu(battler);
}

static void Tcg_StartTrainerCardFlow(enum BattlerId battler)
{
    u16 cardId = gTcgBattleState.pendingTrainerCard;
    const struct TcgCardInfo *cardInfo = GetTcgCardInfo(cardId);

    if (cardInfo == NULL || !TcgTrainerRules_CanUse(cardId, B_SIDE_PLAYER))
    {
        Tcg_TrainerCannotBeUsed(battler);
        return;
    }

    TcgTurn_SetBusy(TRUE);
    gTcgBattleState.fieldTargetBlinkState = 0;
    memset(gTcgBattleState.pendingTrainerSelections, 0,
           sizeof(gTcgBattleState.pendingTrainerSelections));
    gTcgBattleState.pendingTrainerSelectionCount = 0;

    if (Tcg_TrainerNeedsTarget(cardId))
    {
        u8 firstTarget = Tcg_FindFirstTrainerTarget(cardId);
        if (firstTarget == 0xFF)
        {
            Tcg_TrainerCannotBeUsed(battler);
            return;
        }

        gTcgBattleState.pendingFieldCard = cardId;
        gTcgBattleState.pendingFieldAction = TCG_FIELD_ACTION_TRAINER_TARGET;
        TcgFieldSelection_StartPending(battler);
    }
    else
    {
        gTcgBattleState.pendingTrainerTarget = 0;
        gBattlerControllerFuncs[battler] = BattleControllerDummy;
        u8 task = CreateTask(Task_TcgTrainerActivate, 1);
        if (task >= NUM_TASKS || !gTasks[task].isActive || gTasks[task].func != Task_TcgTrainerActivate)
        {
            Tcg_TrainerCannotBeUsed(battler);
            return;
        }
        gTasks[task].data[0] = 0;
        gTasks[task].data[1] = 0;
        gTasks[task].data[2] = battler;
        TcgPlayerFlow_BeginWatch(TCG_FLOW_WAIT_TRAINER, battler, TCG_FLOW_STAGE_MESSAGE);
    }
}

static const u8 sTcgEnergyNames[NUM_ENERGY_TYPES][12] = {
    [ENERGY_GRASS]     = _("Grass"),
    [ENERGY_FIRE]      = _("Fire"),
    [ENERGY_WATER]     = _("Water"),
    [ENERGY_LIGHTNING] = _("Lightning"),
    [ENERGY_PSYCHIC]   = _("Psychic"),
    [ENERGY_FIGHTING]  = _("Fighting"),
    [ENERGY_DARKNESS]  = _("Darkness"),
    [ENERGY_METAL]     = _("Metal"),
    [ENERGY_COLORLESS] = _("Colorless"),
};

static void CompleteWhenViewedSummary(enum BattlerId battler)
{
    if (gMain.callback2 == BattleMainCB2 && !gPaletteFade.active)
    {
        TcgFlow_ReturnToMainMenu(battler);
    }
}

static void Task_OpenSummaryAfterFade(enum BattlerId battler)
{
    if (!gPaletteFade.active)
    {
        gBattlerControllerFuncs[battler] = CompleteWhenViewedSummary;
        ReshowBattleScreenDummy();
        CloseMainBattleScreen();
        u8 side = gTcgBattleState.selectedFieldSide;
        u8 slot = gTcgBattleState.selectedFieldSlot;
        enum BattleTrainer trainer = (side == B_SIDE_PLAYER) ? B_TRAINER_PLAYER : B_TRAINER_OPPONENT_A;
        u8 maxSlot = (gPartiesCount[trainer] > 0) ? (gPartiesCount[trainer] - 1) : 0;
        if (slot > maxSlot)
            slot = maxSlot;
        ShowPokemonSummaryScreen(SUMMARY_MODE_LOCK_MOVES, gParties[trainer], slot, maxSlot, CB2_SetUpReshowBattleScreenAfterMenu2);
        TcgPlayerFlow_SetStage(TCG_FLOW_STAGE_UI_OPEN);
    }
}

static void OpenSummaryFromBattle(enum BattlerId battler)
{
    BeginNormalPaletteFade(PALETTES_ALL, 0, 0, 0x10, RGB_BLACK);
    gBattlerControllerFuncs[battler] = Task_OpenSummaryAfterFade;
    TcgPlayerFlow_BeginWatch(TCG_FLOW_WAIT_SUMMARY, battler, TCG_FLOW_STAGE_FADE);
}

static void Task_HandleFieldSelection(enum BattlerId battler);
static void Task_TcgPlayerRetreatPresentation(u8 taskId);

static bool8 TcgPowerSlotAllowed(u16 powerId, u8 slot)
{
    if (slot == 0 && (powerId == 52 || powerId == 59))
        return FALSE; // Helping Hand / Step In are Bench-only.
    if (slot > 0 && powerId == 18)
        return FALSE; // Cowardice is Active-only.
    return TRUE;
}

static bool8 TcgPlayer_TryUsePower(enum BattlerId battler, u8 slot);

// H4.4: player picker for Matter Exchange, Reel In and Special Delivery. It
// reuses the same message-window list UI as the Trainer picker; the picked
// card IDs are stored in pendingPowerSelections and consumed by
// ExecutePokemonPower. If no card is selectable the Power falls back to its
// deterministic resolution path.
#define TCG_POWER_PICKER_MAX 20
static EWRAM_DATA u16 sTcgPowerPickerCards[TCG_POWER_PICKER_MAX];

static u16 TcgPlayer_TaskPowerId(u8 taskId)
{
    u8 slot = gTasks[taskId].data[2];
    const struct TcgCardInfo *info;

    if (slot >= PARTY_SIZE)
        return 0;
    info = GetTcgCardInfo(GetMonCardId(&gParties[B_TRAINER_PLAYER][slot]));
    return (info != NULL) ? info->pokemonPowerId : 0;
}

static void TcgPlayer_PowerPickerPrint(u16 powerId, u8 count, u8 cursor)
{
    const struct TcgCardInfo *info = GetTcgCardInfo(sTcgPowerPickerCards[cursor]);
    u8 line[96];
    u8 *ptr;

    (void)powerId;
    StringCopy(line, (info != NULL && info->name != NULL) ? info->name : COMPOUND_STRING("Card"));
    ptr = line + StringLength(line);
    *ptr++ = CHAR_SPACE;
    ptr = ConvertIntToDecimalStringN(ptr, cursor + 1, STR_CONV_MODE_LEFT_ALIGN, 2);
    *ptr++ = CHAR_SLASH;
    ConvertIntToDecimalStringN(ptr, count, STR_CONV_MODE_LEFT_ALIGN, 2);
    ptr = line + StringLength(line);
    *ptr++ = CHAR_NEWLINE;
    ptr = StringCopy(ptr, COMPOUND_STRING("A:OK  B:CANCEL"));
    *ptr = EOS;

    gBattle_BG0_X = 0;
    gBattle_BG0_Y = 0;
    TcgMessage_Print(B_WIN_MSG, line);
}

static bool8 TcgPlayer_PowerPickerLoad(u8 taskId, enum BattlerId battler)
{
    s16 *data = gTasks[taskId].data;
    u16 powerId = TcgPlayer_TaskPowerId(taskId);
    u8 stage = (u8)data[6];
    u8 count;

    (void)battler;
    count = TcgPower_BuildSelectionList(powerId, B_SIDE_PLAYER, stage,
        gTcgBattleState.pendingPowerSelections,
        gTcgBattleState.pendingPowerSelectionCount,
        sTcgPowerPickerCards, TCG_POWER_PICKER_MAX);
    if (count == 0)
        return FALSE;

    data[8] = count; // option count
    data[7] = 0;     // cursor
    data[9] = 4;     // input lock
    data[0] = 3;     // picker input state
    TcgPlayerFlow_EndWatch();
    TcgPlayer_PowerPickerPrint(powerId, count, 0);
    return TRUE;
}

static void Task_TcgPlayerPowerAnimation(u8 taskId)
{
    s16 *data = gTasks[taskId].data;
    enum BattlerId battler = data[1];
    u8 slot = data[2];

    switch (data[0])
    {
    case 0:
        TcgPlayerFlow_SetStage(TCG_FLOW_STAGE_RUNNING);
        gBattlerControllerFuncs[battler] = BattleControllerDummy;
        if (slot == 0)
        {
            // data[4] already holds the mapped Power animation id.
            TcgAnim_StartTablePair(battler, battler, data[4]);
        }
        else
        {
            // A Bench Power is represented only by its own bench-slot
            // feedback; do not animate the visible Active.
            if (gHealthboxSpriteIds[2] < MAX_SPRITES && gSprites[gHealthboxSpriteIds[2]].inUse)
                DoBounceEffect(2, BOUNCE_HEALTHBOX, 7, 1);
        }
        data[0] = 1;
        break;
    case 1:
        TcgPlayerFlow_SetStage(TCG_FLOW_STAGE_RUNNING);
        if (TcgTableAnimationActive(0))
        {
            if (++data[5] < 180)
                return;
            TcgAnim_Reset();
            data[5] = 0;
        }
        TcgAnim_RestoreBattleLayerForAnimation(data[4]);
        TcgField_RefreshVisuals();
        if (TcgPower_SelectionRequired(TcgPlayer_TaskPowerId(taskId)))
        {
            data[6] = 0; // stage
            data[7] = 0; // cursor
            data[8] = 0; // option count
            data[9] = 0; // input lock
            memset(gTcgBattleState.pendingPowerSelections, 0,
                   sizeof(gTcgBattleState.pendingPowerSelections));
            gTcgBattleState.pendingPowerSelectionCount = 0;
            if (TcgPlayer_PowerPickerLoad(taskId, battler))
                break;
        }
        data[0] = 2;
        break;
    case 3:
        {
            u16 powerId = TcgPlayer_TaskPowerId(taskId);
            u8 count = data[8];
            u8 cursor = data[7];
            u8 stage = data[6];

            if (data[9] > 0)
            {
                data[9]--;
                return;
            }
            if (JOY_NEW(DPAD_LEFT | DPAD_UP))
            {
                cursor = (cursor == 0) ? count - 1 : cursor - 1;
                PlaySE(SE_SELECT);
                data[7] = cursor;
                TcgPlayer_PowerPickerPrint(powerId, count, cursor);
            }
            else if (JOY_NEW(DPAD_RIGHT | DPAD_DOWN))
            {
                cursor = (cursor + 1 >= count) ? 0 : cursor + 1;
                PlaySE(SE_SELECT);
                data[7] = cursor;
                TcgPlayer_PowerPickerPrint(powerId, count, cursor);
            }
            else if (JOY_NEW(A_BUTTON))
            {
                PlaySE(SE_SELECT);
                if (gTcgBattleState.pendingPowerSelectionCount < TCG_TRAINER_MAX_SELECTIONS)
                {
                    gTcgBattleState.pendingPowerSelections[gTcgBattleState.pendingPowerSelectionCount++] =
                        sTcgPowerPickerCards[cursor];
                }
                stage++;
                data[6] = stage;
                if (stage >= TcgPower_GetSelectionStageCount(powerId)
                 || !TcgPlayer_PowerPickerLoad(taskId, battler))
                    data[0] = 2;
            }
            else if (JOY_NEW(B_BUTTON))
            {
                PlaySE(SE_SELECT);
                TcgMessage_Reset();
                TcgUi_ClearWindowWithBattleFill(B_WIN_MSG);
                TcgPower_CancelPendingUse(B_SIDE_PLAYER);
                TcgPlayerFlow_EndWatch();
                TcgFlow_ReturnToMainMenu(battler);
                DestroyTask(taskId);
            }
        }
        break;
    case 2:
        TcgPlayerFlow_SetStage(TCG_FLOW_STAGE_RESOLVING);
        sTcgPowerAnimationRunning = TRUE;
        TcgPlayer_ResolvePower(battler, slot);
        sTcgPowerAnimationRunning = FALSE;
        if (gBattleOutcome == 0)
        {
            TcgFlow_ReturnToMainMenu(battler);
        }
        else
        {
            TcgPlayerFlow_EndWatch();
        }
        DestroyTask(taskId);
        break;
    }
}

static bool8 TcgPlayer_TryUsePower(enum BattlerId battler, u8 slot)
{
    u16 cardId;
    const struct TcgCardInfo *info;
    enum BattlerId active = GetBattlerAtPosition(B_POSITION_PLAYER_LEFT);

    if (slot >= PARTY_SIZE)
        return FALSE;

    cardId = GetMonCardId(&gParties[B_TRAINER_PLAYER][slot]);
    info = GetTcgCardInfo(cardId);
    if (info == NULL || info->pokemonPowerId == 0)
        return FALSE;

    if (!TcgPowerIsManuallyActivatable(info->pokemonPowerId)
     || !TcgPowerSlotAllowed(info->pokemonPowerId, slot))
    {
        PlaySE(SE_FAILURE);
        TcgUi_ShowMessage(B_WIN_MSG, TCG_TEXT_PASSIVE_POWER);
        return FALSE;
    }

    if (slot == 0
     && ((gBattleMons[active].status1 & (STATUS1_SLEEP | STATUS1_PARALYSIS))
      || gBattleMons[active].volatiles.confusionTimer > 0))
    {
        PlaySE(SE_FAILURE);
        TcgUi_ShowMessage(B_WIN_MSG, TCG_TEXT_POWER_BLOCKED_STATUS);
        return FALSE;
    }

    if (gTcgBattleState.goopGasActive[B_SIDE_PLAYER]
     || gTcgBattleState.goopGasActive[B_SIDE_OPPONENT])
    {
        PlaySE(SE_FAILURE);
        TcgUi_ShowMessage(B_WIN_MSG, TCG_TEXT_POWER_BLOCKED_GLOBAL);
        return FALSE;
    }

    if (gTcgBattleState.powerUsedThisTurn[slot])
    {
        PlaySE(SE_FAILURE);
        TcgUi_ShowMessage(B_WIN_MSG, TCG_TEXT_POWER_ALREADY);
        return FALSE;
    }

    if (!TcgPower_CanActivate(B_SIDE_PLAYER, slot, info->pokemonPowerId))
    {
        PlaySE(SE_FAILURE);
        TcgUi_ShowMessage(B_WIN_MSG, TcgPower_GetBlockText(info->pokemonPowerId));
        return FALSE;
    }

    // H4.4: Shift falls back to any opponent non-Colorless Pok mon when the
    // own field has no valid type target.
    if (info->pokemonPowerId == 10 && gTcgBattleState.pendingPowerTargetSlot == 0xFF)
    {
        bool8 hasOwnTarget = FALSE;
        gTcgBattleState.pendingPowerSourceSlot = slot;
        for (u8 s = 0; s < MAX_FIELD_POKEMON; s++)
        {
            if (TcgPower_IsValidTarget(B_SIDE_PLAYER, s, 10))
            {
                hasOwnTarget = TRUE;
                break;
            }
        }
        if (!hasOwnTarget)
            return TcgPlayer_StartPowerResolution(battler, slot);
    }

    // H3.85: a Power whose card text lets the player choose the field target
    // opens the selector before its animation/resolution. The selector stores
    // the slot and calls TcgPlayer_StartPowerResolution().
    if (TcgPower_NeedsFieldTarget(info->pokemonPowerId)
     && gTcgBattleState.pendingPowerTargetSlot == 0xFF)
        return TcgPlayer_StartPowerTargetSelection(battler, slot, info->pokemonPowerId);

    return TcgPlayer_StartPowerResolution(battler, slot);
}

static bool8 TcgPlayer_StartPowerResolution(enum BattlerId battler, u8 slot)
{
    const struct TcgCardInfo *info = GetTcgCardInfo(GetMonCardId(&gParties[B_TRAINER_PLAYER][slot]));

    if (info == NULL)
        return FALSE;

    if (!sTcgPowerAnimationRunning)
    {
        u8 task = CreateTask(Task_TcgPlayerPowerAnimation, 1);
        if (task < NUM_TASKS && gTasks[task].isActive && gTasks[task].func == Task_TcgPlayerPowerAnimation)
        {
            gBattlerControllerFuncs[battler] = BattleControllerDummy;
            gTasks[task].data[0] = 0;
            gTasks[task].data[1] = battler;
            gTasks[task].data[2] = slot;
            gTasks[task].data[3] = info->cardId;
            gTasks[task].data[4] = TcgPowerAnimation(info->pokemonPowerId);
            TcgPlayerFlow_BeginWatch(TCG_FLOW_WAIT_POWER, battler, TCG_FLOW_STAGE_RUNNING);
            return TRUE;
        }
    }

    return TcgPlayer_ResolvePower(battler, slot);
}

static bool8 TcgPlayer_ResolvePower(enum BattlerId battler, u8 slot)
{
    u16 cardId = GetMonCardId(&gParties[B_TRAINER_PLAYER][slot]);
    const struct TcgCardInfo *info = GetTcgCardInfo(cardId);

    if (info == NULL)
        return FALSE;

    // Queue the Power announcement before resolving the effect. Coin flips and
    // the result message are appended after it, so the player reads
    // Power -> coin -> result in that order.
    PlaySE(SE_USE_ITEM);
    if (info->powerName != NULL && info->powerName[0] != EOS)
    {
        u8 line[48];
        u8 *ptr = line;

        GetMonData(&gParties[B_TRAINER_PLAYER][slot], MON_DATA_NICKNAME, ptr);
        StringGet_Nickname(ptr);
        ptr = StringCopy(ptr + StringLength(ptr), TCG_TEXT_POWER_POSSESSIVE);
        ptr = StringCopy(ptr, info->powerName);
        ptr = StringCopy(ptr, TCG_TEXT_POWER_SUFFIX);
        *ptr = EOS;
        TcgUi_ShowMessage(B_WIN_MSG, line);
    }

    if (!ExecutePokemonPower(cardId, slot, battler))
    {
        PlaySE(SE_FAILURE);
        return FALSE;
    }

    TcgHandleDirectFaints();
    if (gBattleOutcome != 0)
    {
        BtlController_EmitTwoReturnValues(battler, B_COMM_TO_ENGINE, B_ACTION_NOTHING_FAINTED, 0);
        BtlController_Complete(battler);
        return TRUE;
    }

    TcgField_RefreshVisuals();
    return TRUE;
}

static bool8 TcgPlayer_StartPowerTargetSelection(enum BattlerId battler, u8 slot, u16 powerId)
{
    u8 target = 0xFF;

    gTcgBattleState.pendingPowerSourceSlot = slot;
    for (u8 s = 0; s < MAX_FIELD_POKEMON; s++)
    {
        if (TcgPower_IsValidTarget(B_SIDE_PLAYER, s, powerId))
        {
            target = s;
            break;
        }
    }

    if (target == 0xFF)
    {
        PlaySE(SE_FAILURE);
        TcgUi_ShowMessage(B_WIN_MSG, TCG_TEXT_POWER_TARGET_INVALID);
        return FALSE;
    }

    gTcgBattleState.pendingPowerId = powerId;
    gTcgBattleState.pendingPowerSourceSlot = slot;
    gTcgBattleState.pendingPowerTargetSlot = 0xFF;

    TryToHideMoveInfoWindow();
    PlaySE(SE_SELECT);
    sTcgFieldSelectAction = TCG_FIELD_ACTION_POWER_TARGET;
    sTcgFieldSelectCard = GetMonCardId(&gParties[B_TRAINER_PLAYER][slot]);
    sTcgMainActionMenu = FALSE;
    sTcgFieldBlinkTimer = 0;
    gTcgBattleState.selectedFieldSide = B_SIDE_PLAYER;
    gTcgBattleState.selectedFieldSlot = target;
    gTcgBattleState.fieldTargetBlinkState = 0;
    Tcg_SetTrainerSpriteInvisible(B_BATTLER_0, FALSE);
    Tcg_SetBattlerSpriteInvisible(B_BATTLER_0, FALSE);
    Tcg_SetBattlerSpriteInvisible(B_BATTLER_1, FALSE);
    TcgBenchUi_HideActionCursor();
    TcgBenchUi_HideSelection();
    for (u32 i = 0; i < 4; i++)
        ActionSelectionDestroyCursorAt(i);

    StringCopy(sTcgFieldPrompt, (powerId == 8)
        ? TCG_TEXT_HEAL_TARGET_PROMPT : TCG_TEXT_POWER_TARGET_PROMPT);
    TcgFieldSelection_ShowStaticPrompt();
    TcgFieldSelection_RefreshCursor(B_SIDE_PLAYER, target);
    TcgPlayerFlow_EndWatch();
    gBattlerControllerFuncs[battler] = Task_HandleFieldSelection;
    return TRUE;
}

static void Task_HandlePokemonActionSubMenu(enum BattlerId battler)
{
    u8 side = gTcgBattleState.selectedFieldSide;
    u8 slot = gTcgBattleState.selectedFieldSlot;

    if (TcgMessage_IsBusy())
        return;

    if (JOY_NEW(DPAD_LEFT))
    {
        if (gActionSelectionCursor[battler] & 1)
        {
            PlaySE(SE_SELECT);
            ActionSelectionDestroyCursorAt(gActionSelectionCursor[battler]);
            gActionSelectionCursor[battler] ^= 1;
            ActionSelectionCreateCursorAt(gActionSelectionCursor[battler], 0);
        }
    }
    else if (JOY_NEW(DPAD_RIGHT))
    {
        if (!(gActionSelectionCursor[battler] & 1))
        {
            PlaySE(SE_SELECT);
            ActionSelectionDestroyCursorAt(gActionSelectionCursor[battler]);
            gActionSelectionCursor[battler] ^= 1;
            ActionSelectionCreateCursorAt(gActionSelectionCursor[battler], 0);
        }
    }
    else if (JOY_NEW(DPAD_UP))
    {
        if (gActionSelectionCursor[battler] & 2)
        {
            PlaySE(SE_SELECT);
            ActionSelectionDestroyCursorAt(gActionSelectionCursor[battler]);
            gActionSelectionCursor[battler] ^= 2;
            ActionSelectionCreateCursorAt(gActionSelectionCursor[battler], 0);
        }
    }
    else if (JOY_NEW(DPAD_DOWN))
    {
        if (!(gActionSelectionCursor[battler] & 2))
        {
            PlaySE(SE_SELECT);
            ActionSelectionDestroyCursorAt(gActionSelectionCursor[battler]);
            gActionSelectionCursor[battler] ^= 2;
            ActionSelectionCreateCursorAt(gActionSelectionCursor[battler], 0);
        }
    }
    else if (JOY_NEW(B_BUTTON))
    {
        PlaySE(SE_SELECT);
        ActionSelectionDestroyCursorAt(gActionSelectionCursor[battler]);
        StringCopy(sTcgFieldPrompt, TCG_TEXT_SELECT_PKMN);
        sTcgMainActionMenu = FALSE;
        TcgFieldSelection_ShowStaticPrompt();
        gBattlerControllerFuncs[battler] = Task_HandleFieldSelection;
    }
    else if (JOY_NEW(A_BUTTON))
    {
        u8 cursor = gActionSelectionCursor[battler];
        switch (cursor)
        {
        case 0: // FIGHT (Active) / POWER (Bench)
            if (side == B_SIDE_OPPONENT)
            {
                PlaySE(SE_FAILURE);
                TcgPlayer_ShowFullScreenMessage(battler, TCG_TEXT_FOE_FIELD);
                return;
            }
            if (slot > 0)
            {
                // Bench FIGHT uses the same four-slot selector as the Active.
                // The selector itself grays every non-Power slot, including a
                // Power that is currently blocked, so the player can still
                // inspect it and receive the specific block message.
                PlaySE(SE_SELECT);
                ActionSelectionDestroyCursorAt(gActionSelectionCursor[battler]);
                TcgBenchUi_HideSelection();
                TcgBenchMoveMenu_Open(battler, slot);
                return;
            }
            if (gBattleTurnCounter == 0 && gTcgBattleState.firstTurnFirstPlayer
             && !TcgPlayer_PowerUsableAtSlot(0))
            {
                PlaySE(SE_FAILURE);
                TcgPlayer_ShowFullScreenMessage(battler, TCG_TEXT_TURN1_NO_ATTACK);
                return;
            }
            if (gTcgBattleState.energyAvailable[B_SIDE_PLAYER]
             && gTcgBattleState.energyAttachedSide != B_SIDE_PLAYER)
            {
                TcgPlayer_ShowEnergyFightPrompt(battler);
                return;
            }
            TcgPlayer_OpenFightMenu(battler);
            return;

        case 1: // ENERGY
            if (side == B_SIDE_OPPONENT)
            {
                PlaySE(SE_FAILURE);
                TcgPlayer_ShowFullScreenMessage(battler, TCG_TEXT_FOE_FIELD);
                return;
            }
            if (gBattleTurnCounter == 0 && gTcgBattleState.firstTurnFirstPlayer)
            {
                PlaySE(SE_FAILURE);
                TcgPlayer_ShowFullScreenMessage(battler, TCG_TEXT_TURN1_NO_ENERGY);
                return;
            }
            if (gTcgBattleState.energyAttachedSide == B_SIDE_PLAYER)
            {
                PlaySE(SE_FAILURE);
                TcgPlayer_ShowFullScreenMessage(battler, TCG_TEXT_ENERGY_ALREADY);
                return;
            }
            if (!gTcgBattleState.energyAvailable[B_SIDE_PLAYER])
            {
                PlaySE(SE_FAILURE);
                TcgPlayer_ShowFullScreenMessage(battler, TCG_TEXT_NO_ENERGY_AVAILABLE);
                return;
            }
            AttachTurnEnergyToSlot(B_SIDE_PLAYER, slot);
            TcgEnergy_PlayAttachAnimation(B_SIDE_PLAYER, slot,
                gTcgBattleState.lastAttachedEnergyType[B_SIDE_PLAYER]);
            PlaySE(SE_M_STAT_INCREASE);
            if (slot == 0)
                DoBounceEffect(0, BOUNCE_MON, 7, 1);
            else if (gHealthboxSpriteIds[2] < MAX_SPRITES && gSprites[gHealthboxSpriteIds[2]].inUse)
                DoBounceEffect(2, BOUNCE_HEALTHBOX, 7, 1);
            UpdateTcgBenchHealthboxes();
            {
                u8 eType = gTcgBattleState.lastGeneratedEnergyType[B_SIDE_PLAYER];
                if (eType >= NUM_ENERGY_TYPES)
                    eType = ENERGY_COLORLESS;
                u8 nick[POKEMON_NAME_LENGTH + 1];
                GetMonData(&gParties[B_TRAINER_PLAYER][slot], MON_DATA_NICKNAME, nick);
                StringGet_Nickname(nick);
                u8 lineBuf[48];
                u8 *ptr = StringCopy(lineBuf, TCG_TEXT_ATTACHED);
                ptr = StringCopy(ptr, sTcgEnergyNames[eType]);
                ptr = StringCopy(ptr, TCG_TEXT_ENERGY_TO);
                ptr = StringCopy(ptr, nick);
                *ptr++ = CHAR_EXCL_MARK;
                *ptr = EOS;
                TcgUi_ShowMessageEx(B_WIN_MSG, lineBuf, 70);
            }
            TcgPlayerFlow_BeginWatch(TCG_FLOW_WAIT_ACTION_MENU, battler, TCG_FLOW_STAGE_MESSAGE);
            gBattlerControllerFuncs[battler] = TcgPlayer_RebuildActionSubMenuAfterMessage;
            return;

        case 2: // SUMMARY
            PlaySE(SE_SELECT);
            ActionSelectionDestroyCursorAt(gActionSelectionCursor[battler]);
            TcgBenchUi_HideSelection();
            OpenSummaryFromBattle(battler);
            return;

        case 3: // DONE
            PlaySE(SE_SELECT);
            ActionSelectionDestroyCursorAt(gActionSelectionCursor[battler]);
            TcgBenchUi_HideSelection();
            TcgFlow_ReturnToMainMenu(battler);
            return;
        }
    }
}

static bool8 TcgPlayer_CanAttachEnergyNow(void)
{
    return gTcgBattleState.energyAvailable[B_SIDE_PLAYER]
        && gTcgBattleState.energyAttachedSide != B_SIDE_PLAYER;
}

static void InitPokemonActionSubMenu(enum BattlerId battler)
{
    u8 side = gTcgBattleState.selectedFieldSide;
    u8 slot = gTcgBattleState.selectedFieldSlot;
    bool8 canAttachEnergy = TcgPlayer_CanAttachEnergyNow();
    bool8 energyGray = !canAttachEnergy;
    bool8 fightGray;
    const u8 *menu;

    // Field prompts now live in the full-width message row. Returning to the
    // Pokémon action sub-menu must move BG0 back to the menu row and clear the
    // old message, or FIGHT/ENERGY/SUMMARY/DONE and the left prompt are drawn
    // off-screen.
    gBattle_BG0_X = 0;
    gBattle_BG0_Y = DISPLAY_HEIGHT;
    TcgUi_ClearWindowWithBattleFill(B_WIN_MSG);

    if (slot == 0)
    {
        // The first-turn player cannot attack. FIGHT stays available only to
        // reach a manually activatable Power.
        fightGray = (gBattleTurnCounter == 0 && gTcgBattleState.firstTurnFirstPlayer
                  && !TcgPlayer_PowerUsableAtSlot(0));
    }
    else
    {
        // Bench FIGHT always opens the four-slot selector. The selector shows
        // the Power slot as disabled when it cannot be used; the menu entry
        // itself stays white so it can always be opened for inspection.
        fightGray = FALSE;
    }

    if (side == B_SIDE_PLAYER)
    {
        TcgMessage_Show(B_WIN_ACTION_PROMPT, TCG_TEXT_DO_WHAT_WITH);
        if (slot == 0)
        {
            if (fightGray && energyGray)
                menu = TCG_TEXT_ACTION_MENU_ACTIVE_BOTH_GRAY;
            else if (fightGray)
                menu = TCG_TEXT_ACTION_MENU_ACTIVE_FIGHT_GRAY;
            else if (energyGray)
                menu = TCG_TEXT_ACTION_MENU_ACTIVE_GRAY;
            else
                menu = TCG_TEXT_ACTION_MENU_ACTIVE;
        }
        else
        {
            if (fightGray && energyGray)
                menu = TCG_TEXT_ACTION_MENU_BENCH_BOTH_GRAY;
            else if (fightGray)
                menu = TCG_TEXT_ACTION_MENU_BENCH_FIGHT_GRAY;
            else if (energyGray)
                menu = TCG_TEXT_ACTION_MENU_BENCH_GRAY;
            else
                menu = TCG_TEXT_ACTION_MENU_BENCH;
        }
        TcgMessage_Show(B_WIN_ACTION_MENU, menu);
        gActionSelectionCursor[battler] = 0;
    }
    else
    {
        TcgMessage_Show(B_WIN_ACTION_PROMPT, TCG_TEXT_FOE_IN_PLAY);
        TcgMessage_Show(B_WIN_ACTION_MENU, TCG_TEXT_ACTION_MENU_FOE);
        gActionSelectionCursor[battler] = 2;
    }

    sTcgMainActionMenu = FALSE;
    TcgBenchUi_HideActionCursor();
    ActionSelectionCreateCursorAt(gActionSelectionCursor[battler], 0);
    TcgPlayerFlow_EndWatch();
    gBattlerControllerFuncs[battler] = Task_HandlePokemonActionSubMenu;
}

static void TcgPlayer_RebuildActionSubMenuAfterMessage(enum BattlerId battler)
{
    if (TcgMessage_IsBusy())
        return;

    // The Energy attach path queues a cosmetic animation. Do not re-open the
    // action menu while that animation still owns BG0/palettes and the table
    // animation task; doing so left the menu and the animation fighting and
    // produced an apparent softlock after Attach Energy. Wait for it, with a
    // bounded watchdog, then restore the battle presentation before input.
    if (TcgAnim_IsBusy() || !IsBattleAnimScriptIdle())
    {
        if (++sTcgActionMenuAnimWait < 300)
            return;
        TcgAnim_Reset();
        sTcgActionMenuAnimWait = 0;
    }
    else
    {
        sTcgActionMenuAnimWait = 0;
    }

    // Only rebuild BG0/textbox for Energy animations that actually change the
    // background (Gather Fire / Fire generation). The old unconditional
    // reload deadlocked the message owner after Attach Energy and Drew Cards.
    TcgAnim_RestoreBattleLayerForAnimation(TcgEnergy_GetAnimation(
        gTcgBattleState.lastAttachedEnergyType[B_SIDE_PLAYER]));
    // Re-open the submenu so ENERGY reflects the just-consumed attachment.
    InitPokemonActionSubMenu(battler);
}

static void TcgPlayer_ShowFullScreenMessage(enum BattlerId battler, const u8 *text)
{
    sTcgMainActionMenu = FALSE;

    TcgBenchUi_HideActionCursor();
    TcgBenchUi_HideSelection();
    for (u32 i = 0; i < 4; i++)
        ActionSelectionDestroyCursorAt(i);

    // Informative/error notices own the whole message box; the side windows
    // live on the other BG0 row and stay off-screen while BG0_Y is zero.
    TcgUi_ShowMessage(B_WIN_MSG, text);
    TcgPlayerFlow_BeginWatch(TCG_FLOW_WAIT_ACTION_MENU, battler, TCG_FLOW_STAGE_MESSAGE);
    gBattlerControllerFuncs[battler] = TcgPlayer_FullScreenMessageWait;
}

static void TcgPlayer_FullScreenMessageWait(enum BattlerId battler)
{
    if (TcgMessage_IsBusy())
        return;

    TcgUi_ClearWindowWithBattleFill(B_WIN_MSG);
    TcgPlayerFlow_EndWatch();
    PlayerHandleChooseAction(battler);
}

// H3.69: two-line Retreat presentation. TcgForceSwitchSide() swaps the party
// data and starts the switch transition on hold after its return-to-ball half,
// so "<old>, that's enough! Come back!" shows only the outgoing Active leaving.
// This task releases the hold when that line ends, then prints
// "Go! <new>!" so the incoming sprite, healthbox, name, HP and energies are
// committed together with the second line.
static void Task_TcgPlayerRetreatPresentation(u8 taskId)
{
    s16 *data = gTasks[taskId].data;
    enum BattlerId battler = data[0];
    u8 slot = data[1];

    switch (data[2])
    {
    case 0:
        TcgPlayerFlow_SetStage(TCG_FLOW_STAGE_MESSAGE);
        if (TcgMessage_IsBusy())
            return;

        TcgBattlerVisual_ReleaseSwitch(B_SIDE_PLAYER);
        TcgUi_ShowMessageEx(B_WIN_MSG, sTcgRetreatSentOutText, 60);
        TcgPlayerFlow_SetStage(TCG_FLOW_STAGE_RUNNING);
        data[2] = 1;
        break;
    case 1:
        TcgPlayerFlow_SetStage(TCG_FLOW_STAGE_RUNNING);
        if (TcgMessage_IsBusy())
            return;

        // Retreat triggers keep their original order after both Retreat lines.
        TcgHandleManualRetreatTriggers(B_SIDE_PLAYER, slot);
        data[2] = 2;
        break;
    case 2:
        TcgPlayerFlow_SetStage(TCG_FLOW_STAGE_RETURNING);
        if (TcgMessage_IsBusy())
            return;

        TcgFlow_ReturnToMainMenu(battler);
        DestroyTask(taskId);
        break;
    }
}

static void Tcg_SetBattlerSpriteInvisible(enum BattlerId battler, bool8 invisible)
{
    if (battler < gBattlersCount
     && gBattlerSpriteIds[battler] < MAX_SPRITES
     && gSprites[gBattlerSpriteIds[battler]].inUse)
        gSprites[gBattlerSpriteIds[battler]].invisible = invisible;
}

static void Tcg_SetTrainerSpriteInvisible(enum BattlerId battler, bool8 invisible)
{
    u8 spriteId;

    if (battler >= MAX_BATTLERS_COUNT)
        return;

    spriteId = gBattleStruct->trainerSlideSpriteIds[battler];
    if (spriteId < MAX_SPRITES && gSprites[spriteId].inUse)
        gSprites[spriteId].invisible = invisible;
}

static void TcgFieldSelection_ShowStaticPrompt(void)
{
    if (sTcgFieldPrompt[0] == EOS)
        return;

    // Field selection is not a side-button menu. Use the normal full-width
    // message box on the message row, hide the side windows and keep the prompt
    // until the player confirms or cancels.
    gBattle_BG0_X = 0;
    gBattle_BG0_Y = 0;
    TcgMessage_Print(B_WIN_MSG, sTcgFieldPrompt);
    sTcgFieldPromptNeedsRefresh = FALSE;
}

static void TcgFieldSelection_ShowMessage(u8 windowId, const u8 *text)
{
    // Full-screen error/informative notice. TcgUi saves the current BG0 scroll
    // (the prompt row), moves to the message row and restores it afterwards.
    TcgUi_ShowMessageEx(windowId, text, 70);
}

static void TcgFieldSelection_SetCardPrompt(u16 cardId, const u8 *prefix, const u8 *suffix)
{
    const struct TcgCardInfo *info = GetTcgCardInfo(cardId);
    u8 *ptr;

    sTcgFieldPrompt[0] = EOS;
    ptr = StringCopy(sTcgFieldPrompt, prefix);
    ptr = StringCopy(ptr, (info != NULL && info->name != NULL) ? info->name : TCG_TEXT_A_CARD);
    ptr = StringCopy(ptr, suffix);
    *ptr = EOS;
}

static void TcgFieldSelection_ShowErrorAndPrompt(const u8 *text)
{
    // Show the error in the full-width box; Task_HandleFieldSelection will
    // redraw the static prompt once the message queue drains.
    sTcgFieldPromptNeedsRefresh = TRUE;
    TcgFieldSelection_ShowMessage(B_WIN_MSG, text);
}

static void TcgFieldSelection_ShowEvolveError(u8 slot, u16 cardId)
{
    const struct TcgCardInfo *info = GetTcgCardInfo(cardId);
    u8 nick[POKEMON_NAME_LENGTH + 1];
    u8 *ptr;

    Tcg_GetSlotNickname(B_SIDE_PLAYER, slot, nick);
    if (nick[0] == EOS)
    {
        TcgFieldSelection_ShowErrorAndPrompt(TCG_TEXT_NO_PKMN_EVOLVE);
        return;
    }

    ptr = StringCopy(sTcgFieldError, nick);
    ptr = StringCopy(ptr, TCG_TEXT_CANNOT_EVOLVE_INTO_SUFFIX);
    ptr = StringCopy(ptr, (info != NULL && info->name != NULL) ? info->name : TCG_TEXT_A_CARD);
    *ptr++ = CHAR_EXCL_MARK;
    *ptr = EOS;
    TcgFieldSelection_ShowErrorAndPrompt(sTcgFieldError);
}

static void TcgFieldSelection_RefreshCursor(u8 side, u8 slot)
{
    if (slot >= 1 && slot <= 3)
    {
        TcgBenchUi_HideActionCursor();
        TcgBenchUi_SetSelection(side, slot);
        return;
    }

    TcgBenchUi_HideSelection();
    if (slot == 0)
    {
        u8 battler = (side == B_SIDE_PLAYER) ? B_BATTLER_0 : B_BATTLER_1;

        // Active slots never use the bench arrow. Their indicator is the
        // blink handled by Task_HandleFieldSelection().
        if (sTcgFieldSelectAction == TCG_FIELD_ACTION_SETUP_ACTIVE
         && side == B_SIDE_PLAYER
         && !gTcgBattleState.activeMonPlaced)
        {
            u8 trainerId = gBattleStruct->trainerSlideSpriteIds[B_BATTLER_0];

            if (trainerId < MAX_SPRITES && gSprites[trainerId].inUse)
                gSprites[trainerId].invisible = FALSE;
            return;
        }

        Tcg_SetBattlerSpriteInvisible(battler, FALSE);
    }
}

static bool8 TcgPlayer_BenchSlotAlive(u8 slot)
{
    struct Pokemon *mon = &gParties[B_TRAINER_PLAYER][slot];

    return slot >= 1 && slot < MAX_FIELD_POKEMON
        && GetMonData(mon, MON_DATA_SPECIES) != SPECIES_NONE
        && GetMonData(mon, MON_DATA_HP) > 0;
}

static u8 TcgPlayer_FindFirstLivingBench(void)
{
    for (u8 slot = 1; slot < MAX_FIELD_POKEMON; slot++)
    {
        if (TcgPlayer_BenchSlotAlive(slot))
            return slot;
    }

    return 0xFF;
}

// H3.72: the rival side is selectable only after its Active was placed and
// revealed. During the player's opening turn the rival field is intentionally
// empty, so cursor navigation must stay on the player's own slots.
static bool32 TcgOpponentFieldIsSelectable(void)
{
    struct Pokemon *active = &gParties[B_TRAINER_OPPONENT_A][0];

    if (!gTcgBattleState.opponentActiveRevealed)
        return FALSE;
    return GetMonData(active, MON_DATA_SPECIES) != SPECIES_NONE
        && GetMonData(active, MON_DATA_HP) > 0;
}

static u8 TcgPlayer_FindPowerTargetAway(u8 current, s8 direction, u16 powerId)
{
    u8 slot = current;

    for (u8 i = 0; i < MAX_FIELD_POKEMON; i++)
    {
        if (direction > 0)
            slot = (slot + 1 >= MAX_FIELD_POKEMON) ? 0 : slot + 1;
        else
            slot = (slot == 0) ? MAX_FIELD_POKEMON - 1 : slot - 1;

        if (TcgPower_IsValidTarget(B_SIDE_PLAYER, slot, powerId))
            return slot;
    }

    return current;
}

static u8 TcgPlayer_FindBenchSniperAway(u8 current, s8 direction, u8 side)
{
    u8 slot = current;

    for (u8 i = 0; i < MAX_FIELD_POKEMON - 1; i++)
    {
        if (direction > 0)
            slot = (slot >= MAX_FIELD_POKEMON - 1) ? 1 : slot + 1;
        else
            slot = (slot <= 1) ? MAX_FIELD_POKEMON - 1 : slot - 1;

        if (TcgBenchSniper_IsValidTarget(side, slot))
            return slot;
    }

    return current;
}

static u8 TcgPlayer_FindLivingBenchAway(u8 current, s8 direction)
{
    u8 slot = current;

    for (u8 i = 0; i < MAX_FIELD_POKEMON - 1; i++)
    {
        if (direction > 0)
            slot = (slot >= MAX_FIELD_POKEMON - 1) ? 1 : slot + 1;
        else
            slot = (slot <= 1) ? MAX_FIELD_POKEMON - 1 : slot - 1;

        if (TcgPlayer_BenchSlotAlive(slot))
            return slot;
    }

    return current;
}

bool8 TcgPlayer_StartRetreatSelection(enum BattlerId battler)
{
    u8 slot = TcgPlayer_FindFirstLivingBench();

    if (slot == 0xFF)
    {
        PlaySE(SE_FAILURE);
        TcgUi_ShowMessage(B_WIN_MSG, TCG_TEXT_NO_BENCH);
        return FALSE;
    }

    TryToHideMoveInfoWindow();
    PlaySE(SE_SELECT);
    sTcgFieldSelectAction = TCG_FIELD_ACTION_RETREAT;
    sTcgFieldSelectCard = 0;
    sTcgMainActionMenu = FALSE;
    sTcgFieldBlinkTimer = 0;
    gTcgBattleState.selectedFieldSide = B_SIDE_PLAYER;
    gTcgBattleState.selectedFieldSlot = slot;
    gTcgBattleState.fieldTargetBlinkState = 0;
    Tcg_SetTrainerSpriteInvisible(B_BATTLER_0, FALSE);
    Tcg_SetBattlerSpriteInvisible(B_BATTLER_0, FALSE);
    Tcg_SetBattlerSpriteInvisible(B_BATTLER_1, FALSE);
    TcgBenchUi_HideActionCursor();
    TcgBenchUi_HideSelection();
    for (u32 i = 0; i < 4; i++)
        ActionSelectionDestroyCursorAt(i);

    StringCopy(sTcgFieldPrompt, TCG_TEXT_RETREAT_CHOOSE_BENCH);
    TcgFieldSelection_ShowStaticPrompt();
    TcgFieldSelection_RefreshCursor(B_SIDE_PLAYER, slot);
    TcgPlayerFlow_EndWatch();
    gBattlerControllerFuncs[battler] = Task_HandleFieldSelection;
    return TRUE;
}

bool8 TcgPlayer_StartFaintPromotionSelection(void)
{
    enum BattlerId battler = GetBattlerAtPosition(B_POSITION_PLAYER_LEFT);
    u8 slot;

    if (gTcgBattleState.pendingPromotionSide != B_SIDE_PLAYER)
    {
        TCG_LOG("[TCG-PROMO] open-reject pending=%d", gTcgBattleState.pendingPromotionSide);
        return FALSE;
    }

    if (sTcgFieldSelectAction == TCG_FIELD_ACTION_PROMOTE_ACTIVE)
        return TRUE;

    slot = TcgPlayer_FindFirstLivingBench();
    TCG_LOG("[TCG-PROMO] open pending=%d action=%d slot=%d outcome=%d",
            gTcgBattleState.pendingPromotionSide, sTcgFieldSelectAction, slot, gBattleOutcome);
    if (slot == 0xFF)
        return FALSE;

    sTcgFieldSelectAction = TCG_FIELD_ACTION_PROMOTE_ACTIVE;
    sTcgFieldSelectCard = 0;
    sTcgMainActionMenu = FALSE;
    sTcgFieldBlinkTimer = 0;
    gTcgBattleState.selectedFieldSide = B_SIDE_PLAYER;
    gTcgBattleState.selectedFieldSlot = slot;
    gTcgBattleState.fieldTargetBlinkState = 0;

    Tcg_SetTrainerSpriteInvisible(B_BATTLER_0, FALSE);
    Tcg_SetBattlerSpriteInvisible(B_BATTLER_0, FALSE);
    Tcg_SetBattlerSpriteInvisible(B_BATTLER_1, FALSE);
    TcgBenchUi_HideActionCursor();
    TcgBenchUi_HideSelection();
    for (u32 i = 0; i < 4; i++)
        ActionSelectionDestroyCursorAt(i);

    StringCopy(sTcgFieldPrompt, TCG_TEXT_CHOOSE_NEW_ACTIVE);
    TcgFieldSelection_ShowStaticPrompt();
    TcgFieldSelection_RefreshCursor(B_SIDE_PLAYER, slot);
    TcgPlayerFlow_EndWatch();
    gBattlerControllerFuncs[battler] = Task_HandleFieldSelection;

    return TRUE;
}

bool8 TcgPlayer_StartBenchSniperSelection(void)
{
    enum BattlerId battler = GetBattlerAtPosition(B_POSITION_PLAYER_LEFT);
    u8 side = gTcgBattleState.pendingBenchSniperSide ^ 1;
    u8 slot;

    if (!TcgBenchSniper_IsPending())
        return FALSE;
    if (sTcgFieldSelectAction == TCG_FIELD_ACTION_BENCH_SNIPER)
        return TRUE;

    slot = TcgBenchSniper_FindFirstTarget(side);
    if (slot == 0xFF)
        return FALSE;

    sTcgFieldSelectAction = TCG_FIELD_ACTION_BENCH_SNIPER;
    sTcgFieldSelectCard = 0;
    sTcgMainActionMenu = FALSE;
    sTcgFieldBlinkTimer = 0;
    gTcgBattleState.selectedFieldSide = side;
    gTcgBattleState.selectedFieldSlot = slot;
    gTcgBattleState.fieldTargetBlinkState = 0;

    Tcg_SetTrainerSpriteInvisible(B_BATTLER_0, FALSE);
    Tcg_SetBattlerSpriteInvisible(B_BATTLER_0, FALSE);
    Tcg_SetBattlerSpriteInvisible(B_BATTLER_1, FALSE);
    TcgBenchUi_HideActionCursor();
    TcgBenchUi_HideSelection();
    for (u32 i = 0; i < 4; i++)
        ActionSelectionDestroyCursorAt(i);

    StringCopy(sTcgFieldPrompt, TCG_TEXT_BENCH_SNIPER_PROMPT);
    TcgFieldSelection_ShowStaticPrompt();
    TcgFieldSelection_RefreshCursor(side, slot);
    TcgPlayerFlow_EndWatch();
    gBattlerControllerFuncs[battler] = Task_HandleFieldSelection;
    return TRUE;
}

static void TcgFieldSelection_StartPending(enum BattlerId battler)
{
    u8 action = gTcgBattleState.pendingFieldAction;
    u16 cardId = gTcgBattleState.pendingFieldCard;
    const struct TcgCardInfo *info;
    u8 slot = 0;
    u8 targetSide = B_SIDE_PLAYER;
    u32 i;

    if (action == TCG_FIELD_ACTION_NONE || cardId == 0)
        return;

    sTcgFieldSelectAction = action;
    sTcgFieldSelectCard = cardId;
    info = GetTcgCardInfo(cardId);
    sTcgFieldPrompt[0] = EOS;

    gTcgBattleState.selectedFieldSide = B_SIDE_PLAYER;
    switch (action)
    {
    case TCG_FIELD_ACTION_PLACE_BASIC:
        slot = TcgField_FindBenchSlot(B_SIDE_PLAYER);
        if (slot == 0xFF)
            slot = 1;
        TcgFieldSelection_SetCardPrompt(cardId, TCG_TEXT_WHERE_SHOULD_PREFIX,
                                        TCG_TEXT_WHERE_SHOULD_SUFFIX);
        break;
    case TCG_FIELD_ACTION_EVOLVE:
        slot = (info != NULL) ? TcgField_FindEvolveSlot(B_SIDE_PLAYER, info) : 0xFF;
        if (slot == 0xFF)
            slot = 0;
        TcgFieldSelection_SetCardPrompt(cardId, TCG_TEXT_WHO_EVOLVE_PREFIX,
                                        TCG_TEXT_WHO_EVOLVE_SUFFIX);
        break;
    case TCG_FIELD_ACTION_SETUP_ACTIVE:
        slot = 0;
        sPlayerInitialFieldSelectionActive = TRUE;
        TcgFieldSelection_SetCardPrompt(cardId, TCG_TEXT_WHERE_SHOULD_PREFIX,
                                        TCG_TEXT_WHERE_SHOULD_SUFFIX);
        break;
    case TCG_FIELD_ACTION_TRAINER_TARGET:
        targetSide = Tcg_TrainerTargetSide(cardId);
        slot = Tcg_FindFirstTrainerTarget(cardId);
        if (slot == 0xFF)
            return;
        {
            u8 *ptr = StringCopy(sTcgFieldPrompt, (targetSide == B_SIDE_OPPONENT)
                ? TCG_TEXT_CHOOSE_FOE_PKMN
                : TCG_TEXT_CHOOSE_PKMN);
            ptr = StringCopy(ptr, info ? info->name : COMPOUND_STRING(""));
            *ptr = EOS;
        }
        break;
    default:
        return;
    }

    gTcgBattleState.selectedFieldSide = targetSide;
    gTcgBattleState.selectedFieldSlot = slot;
    sTcgMainActionMenu = FALSE;
    sTcgFieldBlinkTimer = 0;
    gTcgBattleState.fieldTargetBlinkState = 0;
    Tcg_SetTrainerSpriteInvisible(B_BATTLER_0, FALSE);
    Tcg_SetBattlerSpriteInvisible(B_BATTLER_0, FALSE);
    Tcg_SetBattlerSpriteInvisible(B_BATTLER_1, FALSE);
    TcgBenchUi_HideActionCursor();
    TcgBenchUi_HideSelection();
    for (i = 0; i < 4; i++)
        ActionSelectionDestroyCursorAt(i);
    // Field selection prompts stay in the left bottom prompt window; the
    // right-hand action menu is not meaningful while a target is chosen.
    TcgFieldSelection_ShowStaticPrompt();
    TcgFieldSelection_RefreshCursor(targetSide, slot);
    // The opening setup starts with no Active healthbox. The lower healthbox
    // and the bench frames must already be part of the visible group so the
    // player can inspect/select bench slots before placing the Active.
    UpdateTcgBenchHealthboxes();
    TcgPlayerFlow_EndWatch();
    gBattlerControllerFuncs[battler] = Task_HandleFieldSelection;
}

static void TcgPlayer_UseWildShortcut(enum BattlerId battler, u8 slot)
{
    gTcgBattleState.fieldTargetBlinkState = 0;
    Tcg_SetBattlerSpriteInvisible(B_BATTLER_0, FALSE);
    Tcg_SetBattlerSpriteInvisible(B_BATTLER_1, FALSE);
    Tcg_SetTrainerSpriteInvisible(B_BATTLER_0, FALSE);
    TcgBenchUi_HideSelection();
    TcgBenchUi_HideActionCursor();
    TcgMessage_Reset();

    sTcgFieldSelectAction = TCG_FIELD_ACTION_NONE;
    sTcgFieldSelectCard = 0;
    sPlayerInitialFieldSelectionActive = FALSE;
    gTcgBattleState.pendingFieldCard = 0;
    gTcgBattleState.pendingFieldAction = TCG_FIELD_ACTION_NONE;

    PlaySE(SE_SELECT);
    TryHideLastUsedBall();
    if (slot == 1)
    {
        // Berry Pouch opens the Bag directly on the Poké Balls pocket.
        gBagPosition.pocket = POCKET_POKE_BALLS;
        BtlController_EmitTwoReturnValues(battler, B_COMM_TO_ENGINE, B_ACTION_USE_ITEM, 0);
    }
    else
    {
        // Escape Rope is a direct Run action.
        BtlController_EmitTwoReturnValues(battler, B_COMM_TO_ENGINE, B_ACTION_RUN, 0);
    }
    BtlController_Complete(battler);
}

static void Task_HandleFieldSelection(enum BattlerId battler)
{
    u8 side = gTcgBattleState.selectedFieldSide;
    u8 slot = gTcgBattleState.selectedFieldSlot;

    if (TcgMessage_IsBusy())
        return;

    // H3.72: before the rival's Active exists/is revealed, no rival slot may
    // be selected. Clamp a stale opponent-side Play cursor back to the
    // player's Active so field browsing never enters an empty rival field.
    if (sTcgFieldSelectAction == TCG_FIELD_ACTION_NONE
     && side == B_SIDE_OPPONENT
     && !TcgOpponentFieldIsSelectable())
    {
        side = B_SIDE_PLAYER;
        slot = 0;
        gTcgBattleState.selectedFieldSide = side;
        gTcgBattleState.selectedFieldSlot = slot;
        TcgFieldSelection_RefreshCursor(side, slot);
    }

    if (sTcgFieldPromptNeedsRefresh)
        TcgFieldSelection_ShowStaticPrompt();

    if (++sTcgFieldBlinkTimer >= 16)
    {
        sTcgFieldBlinkTimer = 0;
        gTcgBattleState.fieldTargetBlinkState ^= 1;
        if (slot == 0)
        {
            if (sTcgFieldSelectAction == TCG_FIELD_ACTION_SETUP_ACTIVE
             && side == B_SIDE_PLAYER
             && !gTcgBattleState.activeMonPlaced)
                Tcg_SetTrainerSpriteInvisible(B_BATTLER_0, gTcgBattleState.fieldTargetBlinkState);
            else
            {
                u8 bId = (side == B_SIDE_PLAYER) ? B_BATTLER_0 : B_BATTLER_1;
                Tcg_SetBattlerSpriteInvisible(bId, gTcgBattleState.fieldTargetBlinkState);
            }
        }
        else
        {
            UpdateTcgBenchHealthboxes();
        }
    }

    if (JOY_NEW(B_BUTTON))
    {
        if (sTcgFieldSelectAction == TCG_FIELD_ACTION_PROMOTE_ACTIVE)
        {
            // A knocked-out Active must be replaced: Cancel is not allowed.
            PlaySE(SE_FAILURE);
            TcgFieldSelection_ShowErrorAndPrompt(TCG_TEXT_MUST_CHOOSE_ACTIVE);
            TcgFieldSelection_RefreshCursor(B_SIDE_PLAYER, slot);
            return;
        }

        if (sTcgFieldSelectAction == TCG_FIELD_ACTION_BENCH_SNIPER)
        {
            // H3.94: the Bench target is chosen before the attack, so B is a
            // clean cancel back to the FIGHT move list. The move, its cost and
            // the turn are not spent.
            PlaySE(SE_SELECT);
            TcgBenchSniper_Clear();
            sTcgFieldSelectAction = TCG_FIELD_ACTION_NONE;
            sTcgFieldSelectCard = 0;
            sTcgMainActionMenu = FALSE;
            gTcgBattleState.fieldTargetBlinkState = 0;
            Tcg_SetBattlerSpriteInvisible(B_BATTLER_0, FALSE);
            Tcg_SetBattlerSpriteInvisible(B_BATTLER_1, FALSE);
            Tcg_SetTrainerSpriteInvisible(B_BATTLER_0, FALSE);
            TcgBenchUi_HideSelection();
            TcgBenchUi_HideActionCursor();
            UpdateTcgBenchHealthboxes();
            TcgAnim_RestoreBattleVisuals();
            TcgUi_ClearWindowWithBattleFill(B_WIN_MSG);
            TcgPlayerFlow_EndWatch();
            PlayerHandleChooseMove(battler);
            return;
        }

        gTcgBattleState.fieldTargetBlinkState = 0;
        Tcg_SetBattlerSpriteInvisible(B_BATTLER_0, FALSE);
        Tcg_SetBattlerSpriteInvisible(B_BATTLER_1, FALSE);
        Tcg_SetTrainerSpriteInvisible(B_BATTLER_0, FALSE);
        TcgBenchUi_HideSelection();
        TcgBenchUi_HideActionCursor();
        UpdateTcgBenchHealthboxes();

        if (sTcgFieldSelectAction == TCG_FIELD_ACTION_SETUP_ACTIVE)
        {
            PlaySE(SE_FAILURE);
            TcgFieldSelection_ShowErrorAndPrompt(TCG_TEXT_MUST_PLACE_ACTIVE);
            TcgFieldSelection_RefreshCursor(B_SIDE_PLAYER, slot);
            return;
        }

        PlaySE(SE_SELECT);

        if (sTcgFieldSelectAction == TCG_FIELD_ACTION_PLACE_BASIC
         || sTcgFieldSelectAction == TCG_FIELD_ACTION_EVOLVE)
            TcgHand_AddCard(sTcgFieldSelectCard);
        else if (sTcgFieldSelectAction == TCG_FIELD_ACTION_TRAINER_TARGET)
        {
            Tcg_ReturnPendingCardToHand();
            TcgTurn_SetBusy(FALSE);
        }
        else if (sTcgFieldSelectAction == TCG_FIELD_ACTION_POWER_TARGET)
        {
            TcgPower_CancelPendingUse(B_SIDE_PLAYER);
            TcgMessage_Reset();
            TcgUi_ClearWindowWithBattleFill(B_WIN_MSG);
        }

        gTcgBattleState.pendingFieldCard = 0;
        gTcgBattleState.pendingFieldAction = TCG_FIELD_ACTION_NONE;
        sTcgFieldSelectAction = TCG_FIELD_ACTION_NONE;
        sTcgFieldSelectCard = 0;
        sPlayerInitialFieldSelectionActive = FALSE;
        TcgFlow_ReturnToMainMenu(battler);
        return;
    }

    if ((sTcgFieldSelectAction == TCG_FIELD_ACTION_PLACE_BASIC
      || sTcgFieldSelectAction == TCG_FIELD_ACTION_EVOLVE
      || sTcgFieldSelectAction == TCG_FIELD_ACTION_SETUP_ACTIVE
      || sTcgFieldSelectAction == TCG_FIELD_ACTION_PROMOTE_ACTIVE
      || sTcgFieldSelectAction == TCG_FIELD_ACTION_RETREAT
      || sTcgFieldSelectAction == TCG_FIELD_ACTION_POWER_TARGET)
     && JOY_NEW(DPAD_LEFT | DPAD_RIGHT | DPAD_UP | DPAD_DOWN))
    {
        // Own-side placement/evolution/setup/retreat never leaves the
        // player's field. Left/Right walks the player's Bench.
        u8 newSlot = slot;

        if (sTcgFieldSelectAction == TCG_FIELD_ACTION_POWER_TARGET)
        {
            s8 direction = JOY_NEW(DPAD_LEFT) ? -1 : 1;

            newSlot = TcgPlayer_FindPowerTargetAway(slot, direction,
                gTcgBattleState.pendingPowerId);
        }
        else if (sTcgFieldSelectAction == TCG_FIELD_ACTION_PROMOTE_ACTIVE
         || sTcgFieldSelectAction == TCG_FIELD_ACTION_RETREAT)
        {
            // Promotion is restricted to living Bench slots 1..3.
            if (JOY_NEW(DPAD_RIGHT))
                newSlot = TcgPlayer_FindLivingBenchAway(slot, 1);
            else if (JOY_NEW(DPAD_LEFT))
                newSlot = TcgPlayer_FindLivingBenchAway(slot, -1);
        }
        else if (sTcgFieldSelectAction == TCG_FIELD_ACTION_PLACE_BASIC)
        {
            if (JOY_NEW(DPAD_RIGHT) && slot < 3)
                newSlot = slot + 1;
            else if (JOY_NEW(DPAD_LEFT) && slot > 1)
                newSlot = slot - 1;
        }
        else
        {
            if (JOY_NEW(DPAD_RIGHT) && slot < 3)
                newSlot = slot + 1;
            else if (JOY_NEW(DPAD_LEFT) && slot > 0)
                newSlot = slot - 1;
        }

        if (newSlot != slot)
        {
            gTcgBattleState.selectedFieldSlot = newSlot;
            sTcgFieldBlinkTimer = 0;
            gTcgBattleState.fieldTargetBlinkState = 0;
            Tcg_SetBattlerSpriteInvisible(B_BATTLER_0, FALSE);
            Tcg_SetBattlerSpriteInvisible(B_BATTLER_1, FALSE);
            Tcg_SetTrainerSpriteInvisible(B_BATTLER_0, FALSE);
            UpdateTcgBenchHealthboxes();
            TcgFieldSelection_RefreshCursor(B_SIDE_PLAYER, newSlot);
            PlaySE(SE_SELECT);
        }
    }
    else if (sTcgFieldSelectAction == TCG_FIELD_ACTION_TRAINER_TARGET
          && JOY_NEW(DPAD_LEFT | DPAD_RIGHT | DPAD_UP | DPAD_DOWN))
    {
        // Trainer targets keep the cursor on the card's target side and use
        // the same bench traversal as PLAY: Left/Right walks the Bench,
        // Up/Down toggles between the Active and the Bench.
        u8 newSlot = slot;

        if (slot == 0)
        {
            if (JOY_NEW(DPAD_RIGHT | DPAD_DOWN))
                newSlot = 1;
        }
        else
        {
            if (JOY_NEW(DPAD_RIGHT) && slot < 3)
                newSlot = slot + 1;
            else if (JOY_NEW(DPAD_LEFT) && slot > 1)
                newSlot = slot - 1;
            else if (JOY_NEW(DPAD_UP))
                newSlot = 0;
        }

        if (newSlot != slot)
        {
            gTcgBattleState.selectedFieldSlot = newSlot;
            sTcgFieldBlinkTimer = 0;
            gTcgBattleState.fieldTargetBlinkState = 0;
            Tcg_SetBattlerSpriteInvisible(B_BATTLER_0, FALSE);
            Tcg_SetBattlerSpriteInvisible(B_BATTLER_1, FALSE);
            UpdateTcgBenchHealthboxes();
            TcgFieldSelection_RefreshCursor(side, newSlot);
            PlaySE(SE_SELECT);
        }
    }
    else if (sTcgFieldSelectAction == TCG_FIELD_ACTION_BENCH_SNIPER
          && JOY_NEW(DPAD_LEFT | DPAD_RIGHT | DPAD_UP | DPAD_DOWN))
    {
        s8 direction = (JOY_NEW(DPAD_LEFT) || JOY_NEW(DPAD_UP)) ? -1 : 1;
        u8 newSlot = TcgPlayer_FindBenchSniperAway(slot, direction, side);

        if (newSlot != slot)
        {
            gTcgBattleState.selectedFieldSlot = newSlot;
            sTcgFieldBlinkTimer = 0;
            gTcgBattleState.fieldTargetBlinkState = 0;
            Tcg_SetBattlerSpriteInvisible(B_BATTLER_0, FALSE);
            Tcg_SetBattlerSpriteInvisible(B_BATTLER_1, FALSE);
            UpdateTcgBenchHealthboxes();
            TcgFieldSelection_RefreshCursor(side, newSlot);
            PlaySE(SE_SELECT);
        }
    }
    else if (sTcgFieldSelectAction == TCG_FIELD_ACTION_NONE
          && Tcg_IsWildBattle()
          && side == B_SIDE_OPPONENT
          && JOY_NEW(DPAD_LEFT | DPAD_RIGHT | DPAD_UP | DPAD_DOWN))
    {
        u8 newSide = side;
        u8 newSlot = slot;
        bool32 moved = FALSE;

        if (slot == 0)
        {
            if (JOY_NEW(DPAD_LEFT))
            {
                // The wild rival has no bench; Left moves onto its two
                // shortcut icons (Berry Pouch at slot 1, Escape Rope at 2).
                newSlot = 2;
                moved = TRUE;
            }
            else if (JOY_NEW(DPAD_RIGHT | DPAD_UP | DPAD_DOWN))
            {
                newSide = B_SIDE_PLAYER;
                newSlot = 0;
                moved = TRUE;
            }
        }
        else if (JOY_NEW(DPAD_LEFT))
        {
            // Clamp at Berry Pouch: Left must not wrap back to the wild
            // Active. Right still walks back towards the wild Active.
            if (slot > 1)
            {
                newSlot = 1;
                moved = TRUE;
            }
        }
        else if (JOY_NEW(DPAD_RIGHT))
        {
            newSlot = (slot < 2) ? 2 : 0;
            moved = TRUE;
        }

        if (moved)
        {
            side = newSide;
            slot = newSlot;
            gTcgBattleState.selectedFieldSide = side;
            gTcgBattleState.selectedFieldSlot = slot;
            Tcg_SetBattlerSpriteInvisible(B_BATTLER_0, FALSE);
            Tcg_SetBattlerSpriteInvisible(B_BATTLER_1, FALSE);
            sTcgFieldBlinkTimer = 0;
            gTcgBattleState.fieldTargetBlinkState = 0;
            UpdateTcgBenchHealthboxes();
            TcgFieldSelection_RefreshCursor(side, slot);
            PlaySE(SE_SELECT);
        }
    }
    else if (JOY_NEW(DPAD_LEFT | DPAD_RIGHT | DPAD_UP | DPAD_DOWN))
    {
        u8 newSide = side;
        u8 newSlot = slot;
        bool32 moved = FALSE;

        if (slot == 0)
        {
            if (side == B_SIDE_PLAYER)
            {
                if (JOY_NEW(DPAD_RIGHT))
                {
                    newSlot = 1;
                    moved = TRUE;
                }
                else if (JOY_NEW(DPAD_LEFT | DPAD_UP | DPAD_DOWN))
                {
                    // H3.72: do not enter the rival field until its Active is
                    // placed and revealed.
                    if (TcgOpponentFieldIsSelectable())
                    {
                        newSide = B_SIDE_OPPONENT;
                        newSlot = 0;
                        moved = TRUE;
                    }
                }
            }
            else
            {
                if (JOY_NEW(DPAD_LEFT))
                {
                    newSlot = 3;
                    moved = TRUE;
                }
                else if (JOY_NEW(DPAD_RIGHT | DPAD_UP | DPAD_DOWN))
                {
                    newSide = B_SIDE_PLAYER;
                    newSlot = 0;
                    moved = TRUE;
                }
            }
        }
        else if (JOY_NEW(DPAD_LEFT | DPAD_RIGHT))
        {
            // Up/Down do nothing on the bench. Player: right advances through
            // slots 1..3. Opponent: left advances (3, 2, 1).
            if (side == B_SIDE_PLAYER)
            {
                if (JOY_NEW(DPAD_RIGHT) && slot < 3)
                {
                    newSlot = slot + 1;
                    moved = TRUE;
                }
                else if (JOY_NEW(DPAD_LEFT))
                {
                    newSlot = slot - 1;
                    moved = TRUE;
                }
            }
            else
            {
                if (JOY_NEW(DPAD_LEFT) && slot > 1)
                {
                    newSlot = slot - 1;
                    moved = TRUE;
                }
                else if (JOY_NEW(DPAD_RIGHT))
                {
                    // Right walks back toward the opponent Active (slot 0).
                    newSlot = (slot < 3) ? slot + 1 : 0;
                    moved = TRUE;
                }
            }
        }

        if (moved)
        {
            side = newSide;
            slot = newSlot;
            gTcgBattleState.selectedFieldSide = side;
            gTcgBattleState.selectedFieldSlot = slot;
            Tcg_SetBattlerSpriteInvisible(B_BATTLER_0, FALSE);
            Tcg_SetBattlerSpriteInvisible(B_BATTLER_1, FALSE);
            sTcgFieldBlinkTimer = 0;
            gTcgBattleState.fieldTargetBlinkState = 0;
            UpdateTcgBenchHealthboxes();
            TcgFieldSelection_RefreshCursor(side, slot);
            PlaySE(SE_SELECT);
        }
    }
    else if (JOY_NEW(A_BUTTON))
    {
        if (sTcgFieldSelectAction == TCG_FIELD_ACTION_BENCH_SNIPER)
        {
            if (side != (gTcgBattleState.pendingBenchSniperSide ^ 1)
             || !TcgBenchSniper_IsValidTarget(side, slot))
            {
                PlaySE(SE_FAILURE);
                return;
            }

            // H3.94: store the chosen slot, close the selector and only now
            // announce the attack. The post-animation step applies the Bench
            // damage to this exact slot.
            PlaySE(SE_SELECT);
            TcgBenchSniper_SetTarget(slot);
            sTcgFieldSelectAction = TCG_FIELD_ACTION_NONE;
            sTcgFieldSelectCard = 0;
            sTcgMainActionMenu = FALSE;
            gTcgBattleState.fieldTargetBlinkState = 0;
            Tcg_SetBattlerSpriteInvisible(B_BATTLER_0, FALSE);
            Tcg_SetBattlerSpriteInvisible(B_BATTLER_1, FALSE);
            Tcg_SetTrainerSpriteInvisible(B_BATTLER_0, FALSE);
            TcgBenchUi_HideSelection();
            TcgBenchUi_HideActionCursor();
            UpdateTcgBenchHealthboxes();
            TcgPlayer_EmitSelectedMove(battler);
            return;
        }

        if (sTcgFieldSelectAction == TCG_FIELD_ACTION_NONE
         && Tcg_IsWildBattle()
         && side == B_SIDE_OPPONENT
         && (slot == 1 || slot == 2))
        {
            TcgPlayer_UseWildShortcut(battler, slot);
            return;
        }

        if (sTcgFieldSelectAction == TCG_FIELD_ACTION_POWER_TARGET)
        {
            u8 sourceSlot = gTcgBattleState.pendingPowerSourceSlot;

            if (side != B_SIDE_PLAYER
             || !TcgPower_IsValidTarget(B_SIDE_PLAYER, slot, gTcgBattleState.pendingPowerId))
            {
                PlaySE(SE_FAILURE);
                TcgFieldSelection_ShowErrorAndPrompt(TCG_TEXT_POWER_TARGET_INVALID);
                return;
            }

            PlaySE(SE_SELECT);
            gTcgBattleState.pendingPowerTargetSlot = slot;
            sTcgFieldSelectAction = TCG_FIELD_ACTION_NONE;
            sTcgFieldSelectCard = 0;
            sTcgMainActionMenu = FALSE;
            gTcgBattleState.fieldTargetBlinkState = 0;
            Tcg_SetBattlerSpriteInvisible(B_BATTLER_0, FALSE);
            Tcg_SetBattlerSpriteInvisible(B_BATTLER_1, FALSE);
            Tcg_SetTrainerSpriteInvisible(B_BATTLER_0, FALSE);
            TcgBenchUi_HideSelection();
            TcgBenchUi_HideActionCursor();
            UpdateTcgBenchHealthboxes();
            TcgPlayer_StartPowerResolution(battler, sourceSlot);
            return;
        }

        if (sTcgFieldSelectAction == TCG_FIELD_ACTION_RETREAT)
        {
            u8 cost = GetTcgPlayerRetreatCost();

            if (side != B_SIDE_PLAYER || !TcgPlayer_BenchSlotAlive(slot))
            {
                PlaySE(SE_FAILURE);
                TcgFieldSelection_ShowErrorAndPrompt(TCG_TEXT_NO_BENCH);
                return;
            }
            if (!CanPlayerRetreatThisTurn())
            {
                PlaySE(SE_FAILURE);
                TcgFieldSelection_ShowErrorAndPrompt(gTcgBattleState.retreatedThisTurn
                    ? TCG_TEXT_RETREAT_ALREADY : TCG_TEXT_CANNOT_RETREAT);
                return;
            }
            if (gTcgBattleState.slotEnergyCount[B_SIDE_PLAYER][0] < cost)
            {
                PlaySE(SE_FAILURE);
                TcgFieldSelection_ShowErrorAndPrompt(TCG_TEXT_NOT_ENOUGH_ENERGY);
                return;
            }
            if (gBattleMons[B_BATTLER_0].status1 & STATUS1_SLEEP)
            {
                PlaySE(SE_FAILURE);
                TcgFieldSelection_ShowErrorAndPrompt(TCG_TEXT_ATTACK_ASLEEP);
                return;
            }
            if (gBattleMons[B_BATTLER_0].status1 & STATUS1_PARALYSIS)
            {
                PlaySE(SE_FAILURE);
                TcgFieldSelection_ShowErrorAndPrompt(TCG_TEXT_ATTACK_PARALYZED);
                return;
            }

            if (cost > 0)
                DiscardEnergyFromSlot(B_SIDE_PLAYER, 0, cost);

            {
                u8 comeBack[64];
                u8 go[64];

                // Names are read before the swap: party[0] is still the
                // outgoing Active and party[slot] the incoming one.
                TcgMessage_BuildPlayerRetreat(slot, comeBack, go);
                StringCopy(sTcgRetreatSentOutText, go);

                // H3.69: hold the switch after its return-to-ball half. Phase 1
                // runs during the "Come back!" line; the presentation task
                // releases the send-out when "Go! <new>!" starts.
                TcgBattlerVisual_HoldSwitchAfterReturn(B_SIDE_PLAYER);
                if (!TcgForceSwitchSide(B_SIDE_PLAYER, slot))
                {
                    TcgBattlerVisual_ReleaseSwitch(B_SIDE_PLAYER);
                    PlaySE(SE_FAILURE);
                    TcgFieldSelection_ShowErrorAndPrompt(TCG_TEXT_CANNOT_RETREAT);
                    return;
                }
                TcgUi_ShowMessageEx(B_WIN_MSG, comeBack, 60);
            }

            gTcgBattleState.retreatedThisTurn = TRUE;
            PlaySE(SE_SELECT);
            sTcgFieldSelectAction = TCG_FIELD_ACTION_NONE;
            sTcgFieldSelectCard = 0;
            sPlayerInitialFieldSelectionActive = FALSE;
            gTcgBattleState.pendingFieldCard = 0;
            gTcgBattleState.pendingFieldAction = TCG_FIELD_ACTION_NONE;
            gTcgBattleState.fieldTargetBlinkState = 0;
            Tcg_SetBattlerSpriteInvisible(B_BATTLER_1, FALSE);
            Tcg_SetTrainerSpriteInvisible(B_BATTLER_0, FALSE);
            TcgBenchUi_HideSelection();
            TcgBenchUi_HideActionCursor();
            UpdateTcgBenchHealthboxes();

            {
                u8 taskId = CreateTask(Task_TcgPlayerRetreatPresentation, 1);

                if (taskId >= NUM_TASKS
                 || !gTasks[taskId].isActive
                 || gTasks[taskId].func != Task_TcgPlayerRetreatPresentation)
                {
                    // Never leave the switch held if the task table is full.
                    TcgBattlerVisual_ReleaseSwitch(B_SIDE_PLAYER);
                    TcgHandleManualRetreatTriggers(B_SIDE_PLAYER, slot);
                    TcgFlow_ReturnToMainMenu(battler);
                    return;
                }
                gTasks[taskId].data[0] = battler;
                gTasks[taskId].data[1] = slot;
                gTasks[taskId].data[2] = 0;
                gBattlerControllerFuncs[battler] = BattleControllerDummy;
                TcgPlayerFlow_BeginWatch(TCG_FLOW_WAIT_RETREAT, battler, TCG_FLOW_STAGE_MESSAGE);
            }
            return;
        }

        if (sTcgFieldSelectAction == TCG_FIELD_ACTION_PROMOTE_ACTIVE)
        {
            struct Pokemon *mon = &gParties[B_TRAINER_PLAYER][slot];

            TCG_LOG("[TCG-PROMO] confirm side=%d slot=%d pending=%d action=%d outcome=%d species=%d hp=%d",
                    side, slot, gTcgBattleState.pendingPromotionSide, sTcgFieldSelectAction,
                    gBattleOutcome, GetMonData(mon, MON_DATA_SPECIES), GetMonData(mon, MON_DATA_HP));

            if (side != B_SIDE_PLAYER
             || slot < 1 || slot >= MAX_FIELD_POKEMON
             || GetMonData(mon, MON_DATA_SPECIES) == SPECIES_NONE
             || GetMonData(mon, MON_DATA_HP) == 0)
            {
                PlaySE(SE_FAILURE);
                TcgFieldSelection_ShowErrorAndPrompt(TCG_TEXT_MUST_CHOOSE_ACTIVE);
                return;
            }

            // H3.89: the selector only opens for the player's own KO
            // promotion. If a stale cleanup cleared the pending side, restore
            // it before the confirm so a valid Bench pick cannot bounce back
            // into "Choose your new Active Pokemon!" forever.
            if (gTcgBattleState.pendingPromotionSide == 0xFF && gBattleOutcome == 0)
                gTcgBattleState.pendingPromotionSide = B_SIDE_PLAYER;

            if (!TcgPromotion_SelectBenchSlot(slot))
            {
                // Never loop on a failed promotion: retry with the first legal
                // Bench slot before showing the error.
                u8 fallback = TcgPlayer_FindFirstLivingBench();

                TCG_LOG("[TCG-PROMO] select-failed slot=%d fallback=%d", slot, fallback);
                if (fallback == 0xFF || !TcgPromotion_SelectBenchSlot(fallback))
                {
                    TCG_LOG("[TCG-PROMO] select-failed-all slot=%d fallback=%d", slot, fallback);
                    PlaySE(SE_FAILURE);
                    TcgFieldSelection_ShowErrorAndPrompt(TCG_TEXT_MUST_CHOOSE_ACTIVE);
                    return;
                }
            }

            PlaySE(SE_SELECT);
            sTcgFieldSelectAction = TCG_FIELD_ACTION_NONE;
            sTcgFieldSelectCard = 0;
            sPlayerInitialFieldSelectionActive = FALSE;
            gTcgBattleState.fieldTargetBlinkState = 0;
            Tcg_SetBattlerSpriteInvisible(B_BATTLER_0, FALSE);
            Tcg_SetBattlerSpriteInvisible(B_BATTLER_1, FALSE);
            Tcg_SetTrainerSpriteInvisible(B_BATTLER_0, FALSE);
            TcgBenchUi_HideSelection();
            TcgBenchUi_HideActionCursor();
            UpdateTcgBenchHealthboxes();

            // Let BattleScript_TcgFaintedMon own the switch-in presentation.
            // The controller must be able to answer the getswitchedmondata /
            // switchinanim commands emitted by that script; BattleControllerDummy
            // would drop them and leave the battle waiting forever.
            TcgMessage_Reset();
            gBattlerControllerFuncs[battler] = PlayerBufferRunCommand;
            TcgPromotion_ContinueFaint();
            return;
        }

        if (sTcgFieldSelectAction == TCG_FIELD_ACTION_PLACE_BASIC)
        {
            if (side != B_SIDE_PLAYER || slot == 0
             || !TcgField_CanPlayBasic(B_SIDE_PLAYER, slot))
            {
                PlaySE(SE_FAILURE);
                TcgFieldSelection_ShowErrorAndPrompt(TCG_TEXT_BENCH_OCCUPIED);
                return;
            }

            if (!TcgField_PlayBasic(B_SIDE_PLAYER, sTcgFieldSelectCard, slot))
            {
                PlaySE(SE_FAILURE);
                TcgFieldSelection_ShowErrorAndPrompt(TCG_TEXT_CARD_PLAY_FAILED);
                return;
            }

            PlaySE(SE_BALL_THROW);
            gTcgBattleState.pendingPlacedCard = sTcgFieldSelectCard;
            gTcgBattleState.pendingPlacedSlot = slot;
            gTcgBattleState.pendingFieldCard = 0;
            gTcgBattleState.pendingFieldAction = TCG_FIELD_ACTION_NONE;
            sTcgFieldSelectAction = TCG_FIELD_ACTION_NONE;
            sTcgFieldSelectCard = 0;
            TcgBenchUi_HideSelection();
            TcgBenchUi_HideActionCursor();
            UpdateTcgBenchHealthboxes();
            TcgMessage_Reset();
            Tcg_ShowPendingPlacementMessage();
            TcgFlow_ReturnToMainMenu(battler);
            return;
        }

        if (sTcgFieldSelectAction == TCG_FIELD_ACTION_EVOLVE)
        {
            const struct TcgCardInfo *info = GetTcgCardInfo(sTcgFieldSelectCard);
            u8 reason = TcgField_EvolveFailureReason(B_SIDE_PLAYER, slot, info);

            if (side != B_SIDE_PLAYER || reason != TCG_EVOLVE_OK)
            {
                PlaySE(SE_FAILURE);
                switch (reason)
                {
                case TCG_EVOLVE_FIRST_TURN:
                    TcgFieldSelection_ShowErrorAndPrompt(TCG_TEXT_EVOLVE_FIRST_TURN);
                    break;
                case TCG_EVOLVE_SAME_TURN:
                    TcgFieldSelection_ShowErrorAndPrompt(TCG_TEXT_EVOLVE_SAME_TURN);
                    break;
                case TCG_EVOLVE_ALREADY_EVOLVED:
                    TcgFieldSelection_ShowErrorAndPrompt(TCG_TEXT_EVOLVE_ALREADY);
                    break;
                case TCG_EVOLVE_POWER_BLOCKED:
                    TcgFieldSelection_ShowErrorAndPrompt(TCG_TEXT_EVOLVE_POWER_BLOCKED);
                    break;
                case TCG_EVOLVE_NO_MATCH:
                    TcgFieldSelection_ShowEvolveError(slot, sTcgFieldSelectCard);
                    break;
                default:
                    TcgFieldSelection_ShowErrorAndPrompt(TCG_TEXT_CANNOT_EVOLVE_TARGET);
                    break;
                }
                return;
            }

            if (!TcgField_Evolve(B_SIDE_PLAYER, slot, sTcgFieldSelectCard))
            {
                PlaySE(SE_FAILURE);
                TcgFieldSelection_ShowErrorAndPrompt(TCG_TEXT_CARD_PLAY_FAILED);
                return;
            }

            PlaySE(SE_SELECT);
            gTcgBattleState.pendingFieldCard = 0;
            gTcgBattleState.pendingFieldAction = TCG_FIELD_ACTION_NONE;
            sTcgFieldSelectAction = TCG_FIELD_ACTION_NONE;
            sTcgFieldSelectCard = 0;
            TcgBenchUi_HideSelection();
            TcgBenchUi_HideActionCursor();
            TcgFlow_ReturnToMainMenu(battler);
            return;
        }

        if (sTcgFieldSelectAction == TCG_FIELD_ACTION_SETUP_ACTIVE)
        {
            if (side != B_SIDE_PLAYER || slot != 0)
            {
                PlaySE(SE_FAILURE);
                TcgFieldSelection_ShowErrorAndPrompt(TCG_TEXT_MUST_PLACE_ACTIVE);
                return;
            }

            if (!TcgField_PlayBasic(B_SIDE_PLAYER, sTcgFieldSelectCard, 0))
            {
                PlaySE(SE_FAILURE);
                TcgFieldSelection_ShowErrorAndPrompt(TCG_TEXT_CARD_PLAY_FAILED);
                return;
            }

            gTcgBattleState.pendingFieldCard = 0;
            gTcgBattleState.pendingFieldAction = TCG_FIELD_ACTION_NONE;
            sTcgFieldSelectAction = TCG_FIELD_ACTION_NONE;
            sTcgFieldSelectCard = 0;
            sPlayerInitialFieldSelectionActive = FALSE;
            sTcgFieldBlinkTimer = 0;
            gTcgBattleState.fieldTargetBlinkState = 0;
            Tcg_SetTrainerSpriteInvisible(B_BATTLER_0, FALSE);
            TcgBenchUi_HideSelection();
            TcgBenchUi_HideActionCursor();
            gBattlerControllerFuncs[battler] = PlayerBufferRunCommand;
            return;
        }

        if (sTcgFieldSelectAction == TCG_FIELD_ACTION_TRAINER_TARGET)
        {
            if (!Tcg_TrainerTargetIsValid(gTcgBattleState.pendingTrainerCard, slot))
            {
                const u8 *failure = TcgTrainerRules_GetTargetFailureText(
                    gTcgBattleState.pendingTrainerCard, B_SIDE_PLAYER, slot);

                PlaySE(SE_FAILURE);
                TcgFieldSelection_ShowErrorAndPrompt(failure != NULL
                    ? failure : TCG_TEXT_TRAINER_GENERIC);
                return;
            }

            gTcgBattleState.pendingTrainerTarget = slot;
            gTcgBattleState.pendingFieldCard = 0;
            gTcgBattleState.pendingFieldAction = TCG_FIELD_ACTION_NONE;
            sTcgFieldSelectAction = TCG_FIELD_ACTION_NONE;
            sTcgFieldSelectCard = 0;
            TcgBenchUi_HideSelection();
            TcgBenchUi_HideActionCursor();
            Tcg_SetBattlerSpriteInvisible(B_BATTLER_0, FALSE);
            Tcg_SetBattlerSpriteInvisible(B_BATTLER_1, FALSE);

            {
                u8 newTask = CreateTask(Task_TcgTrainerActivate, 1);
                if (newTask >= NUM_TASKS || !gTasks[newTask].isActive || gTasks[newTask].func != Task_TcgTrainerActivate)
                {
                    Tcg_ReturnPendingCardToHand();
                    TcgTurn_SetBusy(FALSE);
                    gBattlerControllerFuncs[battler] = PlayerBufferRunCommand;
                    TcgFlow_ReturnToMainMenu(battler);
                    return;
                }
                gTasks[newTask].data[0] = 0;
                gTasks[newTask].data[1] = 0;
                gTasks[newTask].data[2] = battler;
                gBattlerControllerFuncs[battler] = BattleControllerDummy;
                TcgPlayerFlow_BeginWatch(TCG_FLOW_WAIT_TRAINER, battler, TCG_FLOW_STAGE_MESSAGE);
            }
            return;
        }

        if (slot > 0)
        {
            enum BattleTrainer trainer = (side == B_SIDE_PLAYER) ? B_TRAINER_PLAYER : B_TRAINER_OPPONENT_A;
            struct Pokemon *mon = &gParties[trainer][slot];

            if (GetMonData(mon, MON_DATA_SPECIES) == SPECIES_NONE
             || GetMonData(mon, MON_DATA_HP) == 0)
            {
                PlaySE(SE_FAILURE);
                TcgFieldSelection_ShowErrorAndPrompt(TCG_TEXT_BENCH_EMPTY);
                return;
            }
        }

        PlaySE(SE_SELECT);
        gTcgBattleState.fieldTargetBlinkState = 0;
        Tcg_SetBattlerSpriteInvisible(B_BATTLER_0, FALSE);
        Tcg_SetBattlerSpriteInvisible(B_BATTLER_1, FALSE);
        UpdateTcgBenchHealthboxes();
        InitPokemonActionSubMenu(battler);
    }
}

static void InitFieldSelection(enum BattlerId battler)
{
    if (GetMonData(&gParties[B_TRAINER_PLAYER][0], MON_DATA_SPECIES) == SPECIES_NONE
     || gBattleMons[battler].hp == 0)
    {
        PlaySE(SE_FAILURE);
        TcgPlayer_ShowFullScreenMessage(battler, TCG_TEXT_NO_ACTIVE);
        return;
    }
    TcgPlayerFlow_EndWatch();

    PlaySE(SE_SELECT);
    ActionSelectionDestroyCursorAt(gActionSelectionCursor[battler]);

    gTcgBattleState.selectedFieldSide = B_SIDE_PLAYER;
    gTcgBattleState.selectedFieldSlot = 0;
    gTcgBattleState.fieldTargetBlinkState = 0;
    TcgBenchUi_HideSelection();
    sTcgFieldSelectAction = TCG_FIELD_ACTION_NONE;
    sTcgFieldSelectCard = 0;
    sTcgMainActionMenu = FALSE;
    StringCopy(sTcgFieldPrompt, TCG_TEXT_SELECT_PKMN);
    TcgFieldSelection_ShowStaticPrompt();
    gBattlerControllerFuncs[battler] = Task_HandleFieldSelection;
}

static void TcgPlayer_EndTurn(enum BattlerId battler)
{
    u8 *ptr;

    TcgBenchUi_HideActionCursor();
    ActionSelectionDestroyCursorAt(gActionSelectionCursor[battler]);
    TcgBenchUi_HideSelection();

    ptr = StringCopy(sTcgEndTurnMessage, gSaveBlock2Ptr->playerName);
    ptr = StringCopy(ptr, COMPOUND_STRING(" ended\nthe turn!"));
    *ptr = EOS;

    // Keep the message on screen until it is fully read; only then release the
    // engine action. This prevents the next battle print from overwriting the
    // player-name line mid-print.
    gBattle_BG0_X = 0;
    gBattle_BG0_Y = 0;
    TcgUi_ShowMessageEx(B_WIN_MSG, sTcgEndTurnMessage, 70);
    TcgPlayerFlow_BeginWatch(TCG_FLOW_WAIT_ACTION_MENU, battler, TCG_FLOW_STAGE_MESSAGE);
    gBattlerControllerFuncs[battler] = TcgPlayer_EndTurnWait;
}

static void TcgPlayer_EndTurnWait(enum BattlerId battler)
{
    if (TcgMessage_IsBusy())
        return;

    TcgUi_ClearWindowWithBattleFill(B_WIN_MSG);
    TcgPlayerFlow_EndWatch();
    BtlController_EmitTwoReturnValues(battler, B_COMM_TO_ENGINE,
                                      B_ACTION_NOTHING_FAINTED, 0);
    BtlController_Complete(battler);
}

static void TcgPlayer_ShowEndTurnConfirm(enum BattlerId battler)
{
    TcgBenchUi_HideActionCursor();
    ActionSelectionDestroyCursorAt(gActionSelectionCursor[battler]);
    TcgBenchUi_HideSelection();

    // BG0 is priority 0, but BG2/BG3 use 1/3. Priority 2 would push the
    // sprite behind the battlefield. Priority 1 is behind BG0 (the Yes/No
    // window) and still in front of the field background.
    TcgBench_SetGroupPriority(1);

    gBattle_BG0_X = 0;
    gBattle_BG0_Y = 0;
    TcgMessage_PrepareWindow(B_WIN_YESNO);
    TcgCursor_LoadPalette();
    TcgMessage_Show(B_WIN_MSG, TCG_TEXT_END_TURN_CONFIRM);

    HandleBattleWindow(YESNOBOX_X_Y, 0);
    BattlePutTextOnWindow(gText_BattleYesNoChoice, B_WIN_YESNO);
    gMultiUsePlayerCursor = 1;
    BattleCreateYesNoCursorAt(1);

    gBattlerControllerFuncs[battler] = TcgPlayer_EndTurnConfirmInput;
}

static void TcgPlayer_EndTurnConfirmInput(enum BattlerId battler)
{
    if (TcgMessage_IsBusy())
        return;

    if (JOY_NEW(DPAD_UP) && gMultiUsePlayerCursor != 0)
    {
        PlaySE(SE_SELECT);
        BattleDestroyYesNoCursorAt(gMultiUsePlayerCursor);
        gMultiUsePlayerCursor = 0;
        BattleCreateYesNoCursorAt(0);
    }
    if (JOY_NEW(DPAD_DOWN) && gMultiUsePlayerCursor == 0)
    {
        PlaySE(SE_SELECT);
        BattleDestroyYesNoCursorAt(gMultiUsePlayerCursor);
        gMultiUsePlayerCursor = 1;
        BattleCreateYesNoCursorAt(1);
    }
    if (JOY_NEW(A_BUTTON))
    {
        u8 choice = gMultiUsePlayerCursor;

        TcgBench_RestoreGroupPriority();
        HandleBattleWindow(YESNOBOX_X_Y, WINDOW_CLEAR);
        PlaySE(SE_SELECT);
        TcgMessage_Reset();

        if (choice == 0)
        {
            TcgPlayer_EndTurn(battler);
        }
        else
        {
            TcgUi_ClearWindowWithBattleFill(B_WIN_MSG);
            TcgFlow_ReturnToMainMenu(battler);
        }
        return;
    }
    if (JOY_NEW(B_BUTTON))
    {
        TcgBench_RestoreGroupPriority();
        HandleBattleWindow(YESNOBOX_X_Y, WINDOW_CLEAR);
        PlaySE(SE_SELECT);
        TcgMessage_Reset();
        TcgUi_ClearWindowWithBattleFill(B_WIN_MSG);
        TcgFlow_ReturnToMainMenu(battler);
    }
}

static void TcgPlayer_OpenFightMenu(enum BattlerId battler)
{
    PlaySE(SE_SELECT);
    ActionSelectionDestroyCursorAt(gActionSelectionCursor[battler]);
    TcgBenchUi_HideSelection();
    TcgPlayerFlow_EndWatch();
    BtlController_EmitTwoReturnValues(battler, B_COMM_TO_ENGINE, B_ACTION_USE_MOVE, 0);
    BtlController_Complete(battler);
}

static void TcgPlayer_AttachEnergyToActive(enum BattlerId battler)
{
    u8 energyType;
    u8 nick[POKEMON_NAME_LENGTH + 1];
    u8 line[48];
    u8 *ptr;

    AttachTurnEnergyToSlot(B_SIDE_PLAYER, 0);
    TcgEnergy_PlayAttachAnimation(B_SIDE_PLAYER, 0,
        gTcgBattleState.lastAttachedEnergyType[B_SIDE_PLAYER]);
    PlaySE(SE_M_STAT_INCREASE);
    DoBounceEffect(0, BOUNCE_MON, 7, 1);
    UpdateTcgBenchHealthboxes();

    energyType = gTcgBattleState.lastGeneratedEnergyType[B_SIDE_PLAYER];
    if (energyType >= NUM_ENERGY_TYPES)
        energyType = ENERGY_COLORLESS;
    GetMonData(&gParties[B_TRAINER_PLAYER][0], MON_DATA_NICKNAME, nick);
    StringGet_Nickname(nick);
    ptr = StringCopy(line, TCG_TEXT_ATTACHED);
    ptr = StringCopy(ptr, sTcgEnergyNames[energyType]);
    ptr = StringCopy(ptr, TCG_TEXT_ENERGY_TO);
    ptr = StringCopy(ptr, nick);
    *ptr++ = CHAR_EXCL_MARK;
    *ptr = EOS;
    TcgUi_ShowMessageEx(B_WIN_MSG, line, 70);
}

static void Task_TcgPlayerAttachEnergyThenFight(u8 taskId)
{
    s16 *data = gTasks[taskId].data;

    switch (data[0])
    {
    case 0:
        TcgPlayerFlow_SetStage(TCG_FLOW_STAGE_MESSAGE);
        TcgPlayer_AttachEnergyToActive(data[1]);
        data[0] = 1;
        break;
    case 1:
        if (TcgMessage_IsBusy())
            return;
        TcgPlayerFlow_SetStage(TCG_FLOW_STAGE_RUNNING);
        // H3.75: the Energy-attach animation can change the battle background
        // and BG palettes. Let it finish before the engine builds the move
        // windows, otherwise its late background restore paints the freshly
        // printed B_WIN_MOVE_NAME_* windows black.
        if (TcgAnim_IsBusy() || !IsBattleAnimScriptIdle())
        {
            if (++data[2] < 180)
                return;
            data[2] = 0;
            TcgAnim_Reset();
        }
        // H3.75/H3.79: rebuild the BG0 textbox/window layer only when the
        // attach animation actually changed the background. Reloading the
        // base textbox for Aqua Ring Heal etc. wiped the visible message
        // window and produced a black B_WIN_MSG interior.
        TcgAnim_RestoreBattleLayerForAnimation(TcgEnergy_GetAnimation(
            gTcgBattleState.lastAttachedEnergyType[B_SIDE_PLAYER]));
        TcgPlayer_OpenFightMenu(data[1]);
        DestroyTask(taskId);
        break;
    }
}

static void TcgPlayer_ShowEnergyFightPrompt(enum BattlerId battler)
{
    u8 nick[POKEMON_NAME_LENGTH + 1];
    u8 line[64];
    u8 *ptr;

    TcgBenchUi_HideActionCursor();
    ActionSelectionDestroyCursorAt(gActionSelectionCursor[battler]);
    TcgBenchUi_HideSelection();
    TcgBench_SetGroupPriority(1);

    GetMonData(&gParties[B_TRAINER_PLAYER][0], MON_DATA_NICKNAME, nick);
    StringGet_Nickname(nick);
    ptr = StringCopy(line, COMPOUND_STRING("Energy unused! Attach\nto "));
    ptr = StringCopy(ptr, nick);
    ptr = StringCopy(ptr, COMPOUND_STRING(" first?"));
    *ptr = EOS;

    gBattle_BG0_X = 0;
    gBattle_BG0_Y = 0;
    TcgMessage_PrepareWindow(B_WIN_YESNO);
    TcgCursor_LoadPalette();
    TcgMessage_Show(B_WIN_MSG, line);

    HandleBattleWindow(YESNOBOX_X_Y, 0);
    BattlePutTextOnWindow(gText_BattleYesNoChoice, B_WIN_YESNO);
    // Default to YES: attaching the unused Energy before FIGHT is the common
    // intent, so A immediately attaches and continues to the move menu.
    gMultiUsePlayerCursor = 0;
    BattleCreateYesNoCursorAt(0);

    gBattlerControllerFuncs[battler] = TcgPlayer_EnergyFightPromptInput;
}

static void TcgPlayer_EnergyFightPromptInput(enum BattlerId battler)
{
    if (TcgMessage_IsBusy())
        return;

    if (JOY_NEW(DPAD_UP) && gMultiUsePlayerCursor != 0)
    {
        PlaySE(SE_SELECT);
        BattleDestroyYesNoCursorAt(gMultiUsePlayerCursor);
        gMultiUsePlayerCursor = 0;
        BattleCreateYesNoCursorAt(0);
    }
    if (JOY_NEW(DPAD_DOWN) && gMultiUsePlayerCursor == 0)
    {
        PlaySE(SE_SELECT);
        BattleDestroyYesNoCursorAt(gMultiUsePlayerCursor);
        gMultiUsePlayerCursor = 1;
        BattleCreateYesNoCursorAt(1);
    }
    if (JOY_NEW(A_BUTTON))
    {
        u8 choice = gMultiUsePlayerCursor;

        TcgBench_RestoreGroupPriority();
        HandleBattleWindow(YESNOBOX_X_Y, WINDOW_CLEAR);
        PlaySE(SE_SELECT);
        TcgMessage_Reset();

        if (choice == 0)
        {
            u8 task = CreateTask(Task_TcgPlayerAttachEnergyThenFight, 1);

            if (task < NUM_TASKS && gTasks[task].isActive
             && gTasks[task].func == Task_TcgPlayerAttachEnergyThenFight)
            {
                gBattlerControllerFuncs[battler] = BattleControllerDummy;
                gTasks[task].data[0] = 0;
                gTasks[task].data[1] = battler;
                gTasks[task].data[2] = 0;
                TcgPlayerFlow_BeginWatch(TCG_FLOW_WAIT_ATTACH, battler, TCG_FLOW_STAGE_MESSAGE);
            }
            else
            {
                TcgPlayer_AttachEnergyToActive(battler);
                // No task slot: finish the animation now and restore the BG
                // layer before the move menu is built.
                TcgAnim_Reset();
                TcgAnim_RestoreBattleLayerForAnimation(TcgEnergy_GetAnimation(
                    gTcgBattleState.lastAttachedEnergyType[B_SIDE_PLAYER]));
                TcgPlayer_OpenFightMenu(battler);
            }
        }
        else
        {
            TcgUi_ClearWindowWithBattleFill(B_WIN_MSG);
            TcgPlayer_OpenFightMenu(battler);
        }
        return;
    }
    if (JOY_NEW(B_BUTTON))
    {
        TcgBench_RestoreGroupPriority();
        HandleBattleWindow(YESNOBOX_X_Y, WINDOW_CLEAR);
        PlaySE(SE_SELECT);
        TcgMessage_Reset();
        TcgUi_ClearWindowWithBattleFill(B_WIN_MSG);
        TcgPlayer_OpenFightMenu(battler);
    }
}

static void HandleInputChooseAction(enum BattlerId battler)
{
    if (TcgMessage_IsBusy())
        return;

    if (TcgPromotion_IsPending())
    {
        // Do not let a fainted Active open the normal action menu. The field
        // selector owns input until the player confirms a Bench replacement.
        TcgPlayer_StartFaintPromotionSelection();
        return;
    }

    // Clefairy Doll may use Hypno's attacks while Hypno is in play.
    TcgRefreshPuppetMasterMoves();

    enum Item itemId = gBattleResources->bufferA[battler][2] | (gBattleResources->bufferA[battler][3] << 8);

    DoBounceEffect(battler, BOUNCE_HEALTHBOX, 7, 1);
    DoBounceEffect(battler, BOUNCE_MON, 7, 1);

    if (JOY_REPEAT(DPAD_ANY) && gSaveBlock2Ptr->optionsButtonMode == OPTIONS_BUTTON_MODE_L_EQUALS_A)
        gPlayerDpadHoldFrames++;
    else
        gPlayerDpadHoldFrames = 0;

    if (B_LAST_USED_BALL == TRUE && B_LAST_USED_BALL_CYCLE == TRUE
    && !(B_LAST_USED_BALL_BUTTON == L_BUTTON && gSaveBlock2Ptr->optionsButtonMode == OPTIONS_BUTTON_MODE_L_EQUALS_A))
    {
        if (!gLastUsedBallMenuPresent)
        {
            gBattleStruct->ackBallUseBtn = FALSE;
        }
        else if (JOY_NEW(B_LAST_USED_BALL_BUTTON))
        {
            gBattleStruct->ackBallUseBtn = TRUE;
            gBattleStruct->ballSwapped = FALSE;
            ArrowsChangeColorLastBallCycle(TRUE);
        }

        if (gBattleStruct->ackBallUseBtn)
        {
            if (JOY_HELD(B_LAST_USED_BALL_BUTTON) && (JOY_NEW(DPAD_DOWN) || JOY_NEW(DPAD_RIGHT)))
            {
                bool32 sameBall = FALSE;
                u32 nextBall = GetNextBall(gBallToDisplay);
                gBattleStruct->ballSwapped = TRUE;
                if (gBallToDisplay == nextBall)
                    sameBall = TRUE;
                else
                    gBallToDisplay = nextBall;
                SwapBallToDisplay(sameBall);
                PlaySE(SE_SELECT);
            }
            else if (JOY_HELD(B_LAST_USED_BALL_BUTTON) && (JOY_NEW(DPAD_UP) || JOY_NEW(DPAD_LEFT)))
            {
                bool32 sameBall = FALSE;
                u32 prevBall = GetPrevBall(gBallToDisplay);
                gBattleStruct->ballSwapped = TRUE;
                if (gBallToDisplay == prevBall)
                    sameBall = TRUE;
                else
                    gBallToDisplay = prevBall;
                SwapBallToDisplay(sameBall);
                PlaySE(SE_SELECT);
            }
            else if (JOY_NEW(B_BUTTON) || (!JOY_HELD(B_LAST_USED_BALL_BUTTON) && gBattleStruct->ballSwapped))
            {
                gBattleStruct->ackBallUseBtn = FALSE;
                gBattleStruct->ballSwapped = FALSE;
                ArrowsChangeColorLastBallCycle(FALSE);
            }
            else if (!JOY_HELD(B_LAST_USED_BALL_BUTTON) && CanThrowLastUsedBall())
            {
                gBattleStruct->ackBallUseBtn = FALSE;
                PlaySE(SE_SELECT);
                ArrowsChangeColorLastBallCycle(FALSE);
                TryHideLastUsedBall();
                BtlController_EmitTwoReturnValues(battler, B_COMM_TO_ENGINE, B_ACTION_THROW_BALL, 0);
                BtlController_Complete(battler);
            }
            return;
        }
    }

    if (JOY_NEW(A_BUTTON))
    {
        PlaySE(SE_SELECT);
        TryHideLastUsedBall();

        switch (gActionSelectionCursor[battler])
        {
        case 0: // Top left - PLAY
            TcgBenchUi_HideActionCursor();
            InitFieldSelection(battler);
            return;
        case 1: // Top right - DECK
            TcgBenchUi_HideActionCursor();
            OpenDeckStorageFromBattle(battler);
            return;
        case 2: // Bottom left - HAND
            TcgBenchUi_HideActionCursor();
            OpenTcgHandFromBattle(battler);
            return;
        case 3: // Bottom right - END TURN
            if (GetMonData(&gParties[B_TRAINER_PLAYER][0], MON_DATA_SPECIES) == SPECIES_NONE || gBattleMons[battler].hp == 0)
            {
                PlaySE(SE_FAILURE);
                TcgPlayer_ShowFullScreenMessage(battler, TCG_TEXT_NO_ACTIVE);
                return;
            }
            if (TcgPlayer_HasUsefulActions(battler))
            {
                TcgPlayer_ShowEndTurnConfirm(battler);
                return;
            }
            TcgPlayer_EndTurn(battler);
            return;
        }
    }
    else if (JOY_NEW(DPAD_LEFT))
    {
        if (gActionSelectionCursor[battler] & 1) // if is B_ACTION_USE_ITEM or B_ACTION_RUN
        {
            PlaySE(SE_SELECT);
            ActionSelectionDestroyCursorAt(gActionSelectionCursor[battler]);
            gActionSelectionCursor[battler] ^= 1;
            ActionSelectionCreateCursorAt(gActionSelectionCursor[battler], 0);
        }
    }
    else if (JOY_NEW(DPAD_RIGHT))
    {
        if (!(gActionSelectionCursor[battler] & 1)) // if is B_ACTION_USE_MOVE or B_ACTION_SWITCH
        {
            PlaySE(SE_SELECT);
            ActionSelectionDestroyCursorAt(gActionSelectionCursor[battler]);
            gActionSelectionCursor[battler] ^= 1;
            ActionSelectionCreateCursorAt(gActionSelectionCursor[battler], 0);
        }
    }
    else if (JOY_NEW(DPAD_UP))
    {
        if (gActionSelectionCursor[battler] & 2) // if is B_ACTION_SWITCH or B_ACTION_RUN
        {
            PlaySE(SE_SELECT);
            ActionSelectionDestroyCursorAt(gActionSelectionCursor[battler]);
            gActionSelectionCursor[battler] ^= 2;
            ActionSelectionCreateCursorAt(gActionSelectionCursor[battler], 0);
        }
    }
    else if (JOY_NEW(DPAD_DOWN))
    {
        if (!(gActionSelectionCursor[battler] & 2)) // if is B_ACTION_USE_MOVE or B_ACTION_USE_ITEM
        {
            PlaySE(SE_SELECT);
            ActionSelectionDestroyCursorAt(gActionSelectionCursor[battler]);
            gActionSelectionCursor[battler] ^= 2;
            ActionSelectionCreateCursorAt(gActionSelectionCursor[battler], 0);
        }
    }
    else if (JOY_NEW(B_BUTTON) || gPlayerDpadHoldFrames > 59)
    {
        if (IsDoubleBattle()
         && GetBattlerPosition(battler) == B_POSITION_PLAYER_RIGHT
         && !(gAbsentBattlerFlags & (1u << GetBattlerAtPosition(B_POSITION_PLAYER_LEFT)))
         && !(gBattleTypeFlags & BATTLE_TYPE_MULTI))
        {
            // Return item to bag if partner had selected one (if consumable).
            if (gBattleResources->bufferA[battler][1] == B_ACTION_USE_ITEM && GetItemConsumability(itemId))
            {
                AddBagItem(itemId, 1);
            }
            PlaySE(SE_SELECT);
            BtlController_EmitTwoReturnValues(battler, B_COMM_TO_ENGINE, B_ACTION_CANCEL_PARTNER, 0);
            BtlController_Complete(battler);
        }
        else if (B_QUICK_MOVE_CURSOR_TO_RUN)
        {
            if (!(gBattleTypeFlags & BATTLE_TYPE_TRAINER)) // If wild battle, pressing B moves cursor to "Run".
            {
                PlaySE(SE_SELECT);
                ActionSelectionDestroyCursorAt(gActionSelectionCursor[battler]);
                gActionSelectionCursor[battler] = 3;
                ActionSelectionCreateCursorAt(gActionSelectionCursor[battler], 0);
            }
        }
    }
    else if (JOY_NEW(START_BUTTON))
    {
        SwapHpBarsWithHpText();
    }
    else if (DEBUG_BATTLE_MENU == TRUE && JOY_NEW(SELECT_BUTTON))
    {
        BtlController_EmitTwoReturnValues(battler, B_COMM_TO_ENGINE, B_ACTION_DEBUG, 0);
        BtlController_Complete(battler);
    }
    else if (B_LAST_USED_BALL == TRUE && B_LAST_USED_BALL_CYCLE == FALSE
             && JOY_NEW(B_LAST_USED_BALL_BUTTON) && CanThrowLastUsedBall())
    {
        PlaySE(SE_SELECT);
        TryHideLastUsedBall();
        BtlController_EmitTwoReturnValues(battler, B_COMM_TO_ENGINE, B_ACTION_THROW_BALL, 0);
        BtlController_Complete(battler);
    }
}

void HandleInputChooseTarget(enum BattlerId battler)
{
    enum BattlerId i;
    static const enum BattlerPosition identities[MAX_BATTLERS_COUNT] =
    {
        B_POSITION_PLAYER_LEFT,
        B_POSITION_PLAYER_RIGHT,
        B_POSITION_OPPONENT_RIGHT,
        B_POSITION_OPPONENT_LEFT,
    };
    enum Move move = GetMonData(GetBattlerMon(battler), MON_DATA_MOVE1 + gMoveSelectionCursor[battler]);
    enum MoveTarget moveTarget = GetBattlerMoveSelectionTargetType(battler, move);

    DoBounceEffect(gMultiUsePlayerCursor, BOUNCE_HEALTHBOX, 15, 1);
    for (i = 0; i < gBattlersCount; i++)
    {
        if (i != gMultiUsePlayerCursor)
            EndBounceEffect(i, BOUNCE_HEALTHBOX);
    }

    if (JOY_HELD(DPAD_ANY) && gSaveBlock2Ptr->optionsButtonMode == OPTIONS_BUTTON_MODE_L_EQUALS_A)
        gPlayerDpadHoldFrames++;
    else
        gPlayerDpadHoldFrames = 0;

    if (JOY_NEW(A_BUTTON))
    {
        PlaySE(SE_SELECT);
        gSprites[gBattlerSpriteIds[gMultiUsePlayerCursor]].callback = SpriteCB_HideAsMoveTarget;
        if (gBattleStruct->gimmick.playerSelect)
            BtlController_EmitTwoReturnValues(battler, B_COMM_TO_ENGINE, B_ACTION_EXEC_SCRIPT, gMoveSelectionCursor[battler] | RET_GIMMICK | (gMultiUsePlayerCursor << 8));
        else
            BtlController_EmitTwoReturnValues(battler, B_COMM_TO_ENGINE, B_ACTION_EXEC_SCRIPT, gMoveSelectionCursor[battler] | (gMultiUsePlayerCursor << 8));
        EndBounceEffect(gMultiUsePlayerCursor, BOUNCE_HEALTHBOX);
        TryHideLastUsedBall();
        HideGimmickTriggerSprite();
        BtlController_Complete(battler);
    }
    else if (JOY_NEW(B_BUTTON) || gPlayerDpadHoldFrames > 59)
    {
        PlaySE(SE_SELECT);
        gSprites[gBattlerSpriteIds[gMultiUsePlayerCursor]].callback = SpriteCB_HideAsMoveTarget;
        gBattlerControllerFuncs[battler] = HandleInputChooseMove;
        if (gBattleStruct->gimmick.playerSelect == 1 && gBattleStruct->gimmick.usableGimmick[battler] == GIMMICK_Z_MOVE)
        {
            gBattleStruct->gimmick.playerSelect = 0;
            gBattleStruct->zmove.viewing = TRUE;
            ReloadMoveNames(battler);
        }
        TryToAddMoveInfoWindow();
        DoBounceEffect(battler, BOUNCE_HEALTHBOX, 7, 1);
        DoBounceEffect(battler, BOUNCE_MON, 7, 1);
        EndBounceEffect(gMultiUsePlayerCursor, BOUNCE_HEALTHBOX);
    }
    else if (JOY_NEW(DPAD_LEFT | DPAD_UP))
    {
        PlaySE(SE_SELECT);
        gSprites[gBattlerSpriteIds[gMultiUsePlayerCursor]].callback = SpriteCB_HideAsMoveTarget;

        if (moveTarget == TARGET_USER_OR_ALLY)
        {
            gMultiUsePlayerCursor ^= BIT_FLANK;
        }
        else
        {
            bool32 validTarget = FALSE;
            do
            {
                enum BattlerPosition currSelIdentity = GetBattlerPosition(gMultiUsePlayerCursor);

                for (i = 0; i < MAX_BATTLERS_COUNT; i++)
                {
                    if (currSelIdentity == identities[i])
                        break;
                }
                do
                {
                    if (i == 0)
                        i = MAX_BATTLERS_COUNT - 1;
                    else
                        i--;
                    gMultiUsePlayerCursor = GetBattlerAtPosition(identities[i]);
                } while (gMultiUsePlayerCursor >= gBattlersCount);

                switch (GetBattlerPosition(gMultiUsePlayerCursor))
                {
                case B_POSITION_PLAYER_LEFT:
                case B_POSITION_PLAYER_RIGHT:
                    if (battler != gMultiUsePlayerCursor)
                        validTarget = TRUE;
                    break;
                case B_POSITION_OPPONENT_LEFT:
                case B_POSITION_OPPONENT_RIGHT:
                    validTarget = TRUE;
                    break;
                default:
                    break;
                }

                if (!CanTargetBattler(battler, gMultiUsePlayerCursor, move)
                 || (moveTarget == TARGET_OPPONENT && IsOnPlayerSide(gMultiUsePlayerCursor)))
                    validTarget = FALSE;

                if (B_SHOW_EFFECTIVENESS && validTarget)
                    MoveSelectionDisplayMoveEffectiveness(CheckTypeEffectiveness(battler, gMultiUsePlayerCursor), battler);

            } while (!validTarget);
        }
        gSprites[gBattlerSpriteIds[gMultiUsePlayerCursor]].callback = SpriteCB_ShowAsMoveTarget;
    }
    else if (JOY_NEW(DPAD_RIGHT | DPAD_DOWN))
    {
        PlaySE(SE_SELECT);
        gSprites[gBattlerSpriteIds[gMultiUsePlayerCursor]].callback = SpriteCB_HideAsMoveTarget;

        if (moveTarget == TARGET_USER_OR_ALLY)
        {
            gMultiUsePlayerCursor ^= BIT_FLANK;
        }
        else
        {
            do
            {
                enum BattlerPosition currSelIdentity = GetBattlerPosition(gMultiUsePlayerCursor);

                for (i = 0; i < MAX_BATTLERS_COUNT; i++)
                {
                    if (currSelIdentity == identities[i])
                        break;
                }
                do
                {
                    if (++i > 3)
                        i = 0;
                    gMultiUsePlayerCursor = GetBattlerAtPosition(identities[i]);
                } while (gMultiUsePlayerCursor == gBattlersCount);

                i = 0;
                switch (GetBattlerPosition(gMultiUsePlayerCursor))
                {
                case B_POSITION_PLAYER_LEFT:
                case B_POSITION_PLAYER_RIGHT:
                    if (battler != gMultiUsePlayerCursor)
                        i++;
                    break;
                case B_POSITION_OPPONENT_LEFT:
                case B_POSITION_OPPONENT_RIGHT:
                    i++;
                    break;
                default:
                    break;
                }
                if (B_SHOW_EFFECTIVENESS)
                    MoveSelectionDisplayMoveEffectiveness(CheckTypeEffectiveness(battler, gMultiUsePlayerCursor), battler);

                if (!CanTargetBattler(battler, gMultiUsePlayerCursor, move)
                 || (moveTarget == TARGET_OPPONENT && IsOnPlayerSide(gMultiUsePlayerCursor)))
                    i = 0;
            } while (i == 0);
        }

        gSprites[gBattlerSpriteIds[gMultiUsePlayerCursor]].callback = SpriteCB_ShowAsMoveTarget;
    }
}

static void HideAllTargets(void)
{
    for (enum BattlerId i = 0; i < MAX_BATTLERS_COUNT; i++)
    {
        if (ShouldHideBattler(i))
        {
            gSprites[gBattlerSpriteIds[i]].callback = SpriteCB_HideAsMoveTarget;
            EndBounceEffect(i, BOUNCE_HEALTHBOX);
        }
    }
}

void HandleInputShowEntireFieldTargets(enum BattlerId battler)
{
    if (JOY_HELD(DPAD_ANY) && gSaveBlock2Ptr->optionsButtonMode == OPTIONS_BUTTON_MODE_L_EQUALS_A)
        gPlayerDpadHoldFrames++;
    else
        gPlayerDpadHoldFrames = 0;

    if (JOY_NEW(A_BUTTON))
    {
        PlaySE(SE_SELECT);
        HideAllTargets();
        if (gBattleStruct->gimmick.playerSelect)
            BtlController_EmitTwoReturnValues(battler, B_COMM_TO_ENGINE, B_ACTION_EXEC_SCRIPT, gMoveSelectionCursor[battler] | RET_GIMMICK | (gMultiUsePlayerCursor << 8));
        else
            BtlController_EmitTwoReturnValues(battler, B_COMM_TO_ENGINE, B_ACTION_EXEC_SCRIPT, gMoveSelectionCursor[battler] | (gMultiUsePlayerCursor << 8));
        HideGimmickTriggerSprite();
        BtlController_Complete(battler);
    }
    else if (JOY_NEW(B_BUTTON) || gPlayerDpadHoldFrames > 59)
    {
        PlaySE(SE_SELECT);
        HideAllTargets();
        gBattlerControllerFuncs[battler] = HandleInputChooseMove;
        DoBounceEffect(battler, BOUNCE_HEALTHBOX, 7, 1);
        DoBounceEffect(battler, BOUNCE_MON, 7, 1);
    }
}

void HandleInputShowTargets(enum BattlerId battler)
{
    if (JOY_HELD(DPAD_ANY) && gSaveBlock2Ptr->optionsButtonMode == OPTIONS_BUTTON_MODE_L_EQUALS_A)
        gPlayerDpadHoldFrames++;
    else
        gPlayerDpadHoldFrames = 0;

    if (JOY_NEW(A_BUTTON))
    {
        PlaySE(SE_SELECT);
        HideAllTargets();
        if (gBattleStruct->gimmick.playerSelect)
            BtlController_EmitTwoReturnValues(battler, B_COMM_TO_ENGINE, B_ACTION_EXEC_SCRIPT, gMoveSelectionCursor[battler] | RET_GIMMICK | (gMultiUsePlayerCursor << 8));
        else
            BtlController_EmitTwoReturnValues(battler, B_COMM_TO_ENGINE, B_ACTION_EXEC_SCRIPT, gMoveSelectionCursor[battler] | (gMultiUsePlayerCursor << 8));
        HideGimmickTriggerSprite();
        TryHideLastUsedBall();
        BtlController_Complete(battler);
    }
    else if (JOY_NEW(B_BUTTON) || gPlayerDpadHoldFrames > 59)
    {
        PlaySE(SE_SELECT);
        HideAllTargets();
        gBattlerControllerFuncs[battler] = HandleInputChooseMove;
        DoBounceEffect(battler, BOUNCE_HEALTHBOX, 7, 1);
        DoBounceEffect(battler, BOUNCE_MON, 7, 1);
    }
}

static void TryShowAsTarget(enum BattlerId battler)
{
    if (IsBattlerAlive(battler))
    {
        DoBounceEffect(battler, BOUNCE_HEALTHBOX, 15, 1);
        gSprites[gBattlerSpriteIds[battler]].callback = SpriteCB_ShowAsMoveTarget;
    }
}

static bool32 CanSelectBattler(enum MoveTarget target)
{
    switch (target)
    {
    case TARGET_RANDOM:
    case TARGET_BOTH:
    case TARGET_DEPENDS:
    case TARGET_FOES_AND_ALLY:
    case TARGET_OPPONENTS_FIELD:
    case TARGET_USER:
    case TARGET_ALLY:
    case TARGET_USER_OR_ALLY:
    case TARGET_USER_AND_ALLY:
        return TRUE;
    default:
        break;
    }

    return FALSE;
}

// H3.94: single owner for committing the move currently selected in FIGHT.
// The normal path calls it after validating cost/status; the pre-attack Bench
// selector calls it after the player confirms the rival Bench target, so the
// "used move" line and animation only start once the target is known.
static void TcgPlayer_EmitSelectedMove(enum BattlerId battler)
{
    u32 canSelectTarget = 0;
    struct ChooseMoveStruct *moveInfo = (struct ChooseMoveStruct *)(&gBattleResources->bufferA[battler][4]);

    TryToHideMoveInfoWindow();
    PlaySE(SE_SELECT);

    enum MoveTarget moveTarget = GetBattlerMoveSelectionTargetType(battler, moveInfo->moves[gMoveSelectionCursor[battler]]);
    bool32 isUserOrAlly = moveTarget == TARGET_USER || moveTarget == TARGET_USER_OR_ALLY || moveTarget == TARGET_USER_AND_ALLY;

    if (gBattleStruct->zmove.viewing)
    {
        gBattleStruct->zmove.viewing = FALSE;
        if (GetMoveCategory(moveInfo->moves[gMoveSelectionCursor[battler]]) != DAMAGE_CATEGORY_STATUS)
            moveTarget = TARGET_SELECTED;  //damaging z moves always have selected target
    }

    // Status moves turn into Max Guard when Dynamaxed, targets user.
    if (GetActiveGimmick(battler) == GIMMICK_DYNAMAX || IsGimmickSelected(battler, GIMMICK_DYNAMAX))
        moveTarget = GetMoveTarget(GetMaxMove(battler, moveInfo->moves[gMoveSelectionCursor[battler]]));

    gMultiUsePlayerCursor = GetDefaultSelectionTarget(battler, moveTarget);

    enum BattlerId partner = GetPartnerBattler(battler);

    if (gBattleResources->bufferA[battler][1]) // a double battle
    {
        if (!CanSelectBattler(moveTarget))
            canSelectTarget = 1; // either selected or user
        if (moveTarget == TARGET_USER_OR_ALLY && IsBattlerAlive(partner))
            canSelectTarget = 1;

        if (moveInfo->currentPP[gMoveSelectionCursor[battler]] == 0)
        {
            canSelectTarget = 0;
        }
        else if (isUserOrAlly && !IsBattlerAlive(partner))
        {
            gMultiUsePlayerCursor = battler;
            canSelectTarget = 0;
        }

        if (B_SHOW_TARGETS == TRUE)
        {
            // Show all available targets for multi-target moves
            if (moveTarget == TARGET_ALL_BATTLERS || moveTarget == TARGET_FIELD)
            {
                for (enum BattlerId i = 0; i < gBattlersCount; i++)
                    TryShowAsTarget(i);

                canSelectTarget = 3;
            }
            else if (IsSpreadMove(moveTarget) || moveTarget == TARGET_OPPONENTS_FIELD || moveTarget == TARGET_USER_AND_ALLY)
            {
                TryShowAsTarget(gMultiUsePlayerCursor);
                TryShowAsTarget(GetPartnerBattler(gMultiUsePlayerCursor));
                if (moveTarget == TARGET_FOES_AND_ALLY)
                    TryShowAsTarget(GetPartnerBattler(battler));
                canSelectTarget = 2;
            }
        }
    }

    switch (canSelectTarget)
    {
    case 0:
    default:
        if (gBattleStruct->gimmick.playerSelect)
            BtlController_EmitTwoReturnValues(battler, B_COMM_TO_ENGINE, B_ACTION_EXEC_SCRIPT, gMoveSelectionCursor[battler] | RET_GIMMICK | (gMultiUsePlayerCursor << 8));
        else
            BtlController_EmitTwoReturnValues(battler, B_COMM_TO_ENGINE, B_ACTION_EXEC_SCRIPT, gMoveSelectionCursor[battler] | (gMultiUsePlayerCursor << 8));
        HideGimmickTriggerSprite();
        TryHideLastUsedBall();
        BtlController_Complete(battler);
        break;
    case 1:
        gBattlerControllerFuncs[battler] = HandleInputChooseTarget;

        if (moveTarget == TARGET_USER || moveTarget == TARGET_USER_OR_ALLY)
            gMultiUsePlayerCursor = battler;
        else if (!IsBattlerAlive(GetBattlerAtPosition(B_POSITION_OPPONENT_LEFT)))
            gMultiUsePlayerCursor = GetBattlerAtPosition(B_POSITION_OPPONENT_RIGHT);
        else
            gMultiUsePlayerCursor = GetBattlerAtPosition(B_POSITION_OPPONENT_LEFT);
        if (B_SHOW_EFFECTIVENESS)
            MoveSelectionDisplayMoveEffectiveness(CheckTypeEffectiveness(battler, gMultiUsePlayerCursor), battler);

        gSprites[gBattlerSpriteIds[gMultiUsePlayerCursor]].callback = SpriteCB_ShowAsMoveTarget;
        break;
    case 2:
        gBattlerControllerFuncs[battler] = HandleInputShowTargets;
        break;
    case 3: // Entire field
        gBattlerControllerFuncs[battler] = HandleInputShowEntireFieldTargets;
        break;
    }
}

// H4.5: a Power selected from the engine-driven move list must finish the
// pending CONTROLLER_CHOSEMOVE handshake before returning to the action menu.
// Otherwise the engine stays in STATE_WAIT_ACTION_CASE_CHOSEN and the next
// FIGHT reply (B_ACTION_USE_MOVE with data 0) is parsed as the result of the
// stale move selection, executing slot 0 instead of opening a fresh move list.
void TcgPlayer_CancelPendingMoveSelection(enum BattlerId battler)
{
    void (*nextFunc)(enum BattlerId);

    if (battler >= MAX_BATTLERS_COUNT)
        return;

    nextFunc = gBattlerControllerFuncs[battler];
    BtlController_EmitTwoReturnValues(battler, B_COMM_TO_ENGINE, B_ACTION_EXEC_SCRIPT, 0xFFFF);
    BtlController_Complete(battler);
    // Complete() resets the controller to PlayerBufferRunCommand. Keep the
    // owner installed by the Power (field selector, animation task, or the move
    // input itself for an immediate resolution).
    gBattlerControllerFuncs[battler] = nextFunc;
}

// H4.5: every exit from the move list/Power selector must drop the "L MOVE
// INFO" hint and the move-menu transient state, otherwise the hint sprite can
// stay on screen in the main action menu.
void TcgPlayer_HideMoveSelectionUi(void)
{
    TryToHideMoveInfoWindow();
    if (gBattleStruct == NULL)
        return;

    gBattleStruct->descriptionSubmenu = FALSE;
    gBattleStruct->zmove.viewing = FALSE;
    gBattleStruct->gimmick.playerSelect = FALSE;

    if (gCategoryIconSpriteId != 0xFF
     && gCategoryIconSpriteId < MAX_SPRITES
     && gSprites[gCategoryIconSpriteId].inUse)
        DestroySprite(&gSprites[gCategoryIconSpriteId]);
    gCategoryIconSpriteId = 0xFF;

    if (IsGimmickTriggerSpriteActive())
        HideGimmickTriggerSprite();
}

void HandleInputChooseMove(enum BattlerId battler)
{
    struct ChooseMoveStruct *moveInfo = (struct ChooseMoveStruct *)(&gBattleResources->bufferA[battler][4]);

    if (TcgUi_IsSuspended() || TcgMessage_IsBusy())
        return;

    // The action-menu A press can still be held/repeated on the first frame
    // this menu opens. Without this lock that stale edge immediately confirms
    // whatever cursor was left over, which is how a move that is not in the
    // card's move list (for example Giant Tail) could be executed.
    if (sTcgMoveSelectionLock != 0)
    {
        sTcgMoveSelectionLock--;
        return;
    }

    if (gMoveSelectionCursor[battler] >= MAX_MON_MOVES)
        gMoveSelectionCursor[battler] = 0;

    if (JOY_HELD(DPAD_ANY) && gSaveBlock2Ptr->optionsButtonMode == OPTIONS_BUTTON_MODE_L_EQUALS_A)
        gPlayerDpadHoldFrames++;
    else
        gPlayerDpadHoldFrames = 0;

    if (JOY_NEW(A_BUTTON) && !gBattleStruct->descriptionSubmenu)
    {
        u8 slot = gMoveSelectionCursor[battler];
        u16 activeCardId = GetMonData(&gParties[B_TRAINER_PLAYER][0], MON_DATA_EXP);
        const struct TcgCardInfo *activeCardInfo = GetTcgCardInfo(activeCardId);
        const struct TcgCardInfo *cardInfo = activeCardInfo;
        u8 costEnergySlot = 0;
        bool8 puppetMaster = FALSE;
        u16 tcgEffect = 0;
        u16 tcgDamage = 0;

        if (activeCardInfo != NULL && activeCardInfo->cardId == CARD_CLEFAIRY_DOLL)
        {
            s8 hypnoSlot = GetTcgPuppetMasterHypnoSlot(B_SIDE_PLAYER);
            if (hypnoSlot >= 0)
            {
                const struct TcgCardInfo *hypno = GetTcgCardInfo(GetMonCardId(&gParties[B_TRAINER_PLAYER][hypnoSlot]));
                if (hypno != NULL)
                {
                    cardInfo = hypno;
                    costEnergySlot = hypnoSlot;
                    puppetMaster = TRUE;
                }
            }
        }

        // TCG Pocket Rule: Pokémon Power in Slot 1 cannot be used while Asleep, Paralyzed, or Confused
        if (slot == 0 && activeCardInfo && activeCardInfo->pokemonPowerId != 0)
        {
            if (TcgPlayer_TryUsePower(battler, 0))
            {
                bool8 returnToMainMenu = (gBattlerControllerFuncs[battler] == HandleInputChooseMove);

                TcgPlayer_HideMoveSelectionUi();
                if (gBattleOutcome == 0)
                {
                    TcgPlayer_CancelPendingMoveSelection(battler);
                    if (returnToMainMenu)
                        TcgFlow_ReturnToMainMenu(battler);
                }
            }
            return;
        }
        else if (cardInfo != NULL)
        {
            enum Move move = moveInfo->moves[slot];

            if (!TcgMove_CanUse(B_SIDE_PLAYER, cardInfo, slot))
            {
                PlaySE(SE_FAILURE);
                TcgUi_ShowMessage(B_WIN_MSG, TCG_TEXT_MOVE_BLOCKED);
                return;
            }

            if (move == MOVE_RETREAT)
            {
                u8 retreatCost = GetTcgPlayerRetreatCost();
                bool8 hasBench = FALSE;

                for (u8 i = 1; i < MAX_FIELD_POKEMON; i++)
                {
                    if (GetMonData(&gParties[B_TRAINER_PLAYER][i], MON_DATA_SPECIES) != SPECIES_NONE
                     && GetMonData(&gParties[B_TRAINER_PLAYER][i], MON_DATA_HP) > 0)
                    {
                        hasBench = TRUE;
                        break;
                    }
                }

                // Energy has priority over the Bench check: a player without
                // enough Energy must see the real reason even when the Bench
                // is empty.
                if (gTcgBattleState.slotEnergyCount[B_SIDE_PLAYER][0] < retreatCost)
                {
                    PlaySE(SE_FAILURE);
                    TcgUi_ShowMessage(B_WIN_MSG, TCG_TEXT_NOT_ENOUGH_ENERGY);
                    return;
                }
                if (!hasBench)
                {
                    PlaySE(SE_FAILURE);
                    TcgUi_ShowMessage(B_WIN_MSG, TCG_TEXT_NO_BENCH);
                    return;
                }
                if (!CanPlayerRetreatThisTurn())
                {
                    PlaySE(SE_FAILURE);
                    TcgUi_ShowMessage(B_WIN_MSG, gTcgBattleState.retreatedThisTurn
                        ? TCG_TEXT_RETREAT_ALREADY : TCG_TEXT_CANNOT_RETREAT);
                    return;
                }
                if (gBattleMons[battler].status1 & STATUS1_SLEEP)
                {
                    PlaySE(SE_FAILURE);
                    TcgUi_ShowMessage(B_WIN_MSG, TCG_TEXT_ATTACK_ASLEEP);
                    return;
                }
                if (gBattleMons[battler].status1 & STATUS1_PARALYSIS)
                {
                    PlaySE(SE_FAILURE);
                    TcgUi_ShowMessage(B_WIN_MSG, TCG_TEXT_ATTACK_PARALYZED);
                    return;
                }

                // Retreat is a TCG field action. It must never emit
                // B_ACTION_SWITCH or open the vanilla party menu: the party
                // menu and Cmd_getswitchedmondata would swap the party and the
                // attached Energy a second time.
                // H4.5: Retreat is chosen from the engine-driven move list, so
                // its CONTROLLER_CHOSEMOVE reply must be cancelled before the
                // field selector takes over. Otherwise the next FIGHT reply is
                // parsed as this move selection and skips the Bench selector.
                if (TcgPlayer_StartRetreatSelection(battler))
                    TcgPlayer_CancelPendingMoveSelection(battler);
                return;
            }
            else if (move != MOVE_NONE)
            {
                const struct TcgAttackCost *cost = NULL;

                // TCG Pocket Rule: only the player going first cannot attack
                // on turn 1. Powers and Retreat remain available.
                if (gBattleTurnCounter == 0 && gTcgBattleState.firstTurnFirstPlayer)
                {
                    PlaySE(SE_FAILURE);
                    TcgUi_ShowMessage(B_WIN_MSG, TCG_TEXT_TURN1_NO_ATTACK);
                    return;
                }

                if (gBattleMons[battler].status1 & STATUS1_SLEEP)
                {
                    PlaySE(SE_FAILURE);
                    TcgUi_ShowMessage(B_WIN_MSG, TCG_TEXT_ATTACK_ASLEEP);
                    return;
                }

                if (gBattleMons[battler].status1 & STATUS1_PARALYSIS)
                {
                    PlaySE(SE_FAILURE);
                    TcgUi_ShowMessage(B_WIN_MSG, TCG_TEXT_ATTACK_PARALYZED);
                    return;
                }

                if (puppetMaster)
                {
                    if (slot == 0 && cardInfo->move1 != MOVE_NONE)
                        cost = &cardInfo->move1Cost;
                    else if (slot == 1 && cardInfo->move2 != MOVE_NONE)
                        cost = &cardInfo->move2Cost;
                }
                else
                {
                    cost = GetTcgMoveCost(cardInfo, slot);
                }

                if (cost == NULL)
                {
                    PlaySE(SE_FAILURE);
                    TcgUi_ShowMessage(B_WIN_MSG, TCG_TEXT_MOVE_BLOCKED);
                    return;
                }

                if (!HasEnoughEnergyForAttack(B_SIDE_PLAYER, costEnergySlot, cost))
                {
                    PlaySE(SE_FAILURE);
                    TcgUi_ShowMessage(B_WIN_MSG, TCG_TEXT_NOT_ENOUGH_ENERGY);
                    return;
                }
            }
        }

        // H3.94/H4.5 Rule 1: both the legacy single-target Bench sniper and the
        // rule-driven choose-Bench post effects pick their rival Bench slot
        // before the "used move" line and animation. B cancels cleanly back to
        // FIGHT without spending the attack or the turn.
        {
            bool8 wantsBenchTarget = FALSE;
            bool8 benchOnly = FALSE;
            u8 benchDamage = 10;
            u8 ruleSlot = 0xFF;
            const struct TcgAttackRule *benchRule = NULL;

            if (cardInfo != NULL
             && !TcgBenchSniper_IsConfirmed()
             && TcgMove_GetCardEffect(battler, moveInfo->moves[gMoveSelectionCursor[battler]],
                                      &tcgEffect, &tcgDamage))
            {
                if (tcgEffect == EFFECT_TCG_BENCH_SNIPER)
                {
                    wantsBenchTarget = TRUE;
                    benchDamage = 10;
                    benchOnly = (tcgDamage == 0);
                }
                else if (activeCardInfo != NULL)
                {
                    ruleSlot = TcgMove_GetCardMoveSlot(battler,
                        moveInfo->moves[gMoveSelectionCursor[battler]]);
                    if (ruleSlot != 0xFF)
                        benchRule = TcgAttackRules_Get(activeCardInfo->cardId, ruleSlot);
                    if (benchRule != NULL && benchRule->postKind == TCG_POST_BENCH_CHOOSE)
                    {
                        wantsBenchTarget = TRUE;
                        benchDamage = benchRule->pp[0];
                        benchOnly = TcgAttackRules_IsBenchOnly(activeCardInfo->cardId, ruleSlot);
                    }
                }
            }
            if (wantsBenchTarget && !TcgBenchSniper_HasLegalTarget(B_SIDE_OPPONENT))
            {
                // A Bench-only attack cannot resolve without a target and must
                // not play an Active-only animation. Group A still hits the
                // Active; its post-animation step prints "no effect".
                if (benchOnly)
                {
                    PlaySE(SE_FAILURE);
                    TcgUi_ShowMessage(B_WIN_MSG, TCG_TEXT_NO_EFFECT);
                    return;
                }
            }
            else if (wantsBenchTarget)
            {
                TcgBenchSniper_Begin(B_SIDE_PLAYER, benchDamage);
                if (TcgPlayer_StartBenchSniperSelection())
                    return;
                TcgBenchSniper_Clear();
            }
        }

        TcgPlayer_EmitSelectedMove(battler);

    }
    else if ((JOY_NEW(B_BUTTON) || gPlayerDpadHoldFrames > 59)  && !gBattleStruct->descriptionSubmenu)
    {
        PlaySE(SE_SELECT);
        gBattleStruct->gimmick.playerSelect = FALSE;
        if (gBattleStruct->zmove.viewing)
        {
            ReloadMoveNames(battler);
            ChangeGimmickTriggerSprite(gBattleStruct->gimmick.triggerSpriteId, gBattleStruct->gimmick.playerSelect);
        }
        else
        {
            BtlController_EmitTwoReturnValues(battler, B_COMM_TO_ENGINE, B_ACTION_EXEC_SCRIPT, 0xFFFF);
            HideGimmickTriggerSprite();
            BtlController_Complete(battler);
            TcgPlayer_HideMoveSelectionUi();
        }
    }
    else if (JOY_NEW(DPAD_LEFT) && !gBattleStruct->zmove.viewing)
    {
        u8 newCursor = gMoveSelectionCursor[battler];
        if (gMoveSelectionCursor[battler] == 3)
            newCursor = 0;
        else if (gMoveSelectionCursor[battler] & 1)
            newCursor = gMoveSelectionCursor[battler] ^ 1;

        if (newCursor != gMoveSelectionCursor[battler] && moveInfo->moves[newCursor] != MOVE_NONE)
        {
            MoveSelectionDestroyCursorAt(gMoveSelectionCursor[battler]);
            gMoveSelectionCursor[battler] = newCursor;
            PlaySE(SE_SELECT);
            MoveSelectionCreateCursorAt(gMoveSelectionCursor[battler], 0);
            if (B_SHOW_EFFECTIVENESS)
                MoveSelectionDisplayMoveEffectiveness(CheckTargetTypeEffectiveness(battler), battler);
            MoveSelectionDisplayPPNumber(battler);
            MoveSelectionDisplayMoveType(battler);
            TryMoveSelectionDisplayMoveDescription(battler);
            TryChangeZTrigger(battler, gMoveSelectionCursor[battler]);
        }
    }
    else if (JOY_NEW(DPAD_RIGHT) && !gBattleStruct->zmove.viewing)
    {
        u8 newCursor = gMoveSelectionCursor[battler];
        if (gMoveSelectionCursor[battler] == 0)
        {
            if (moveInfo->moves[1] != MOVE_NONE)
                newCursor = 1;
            else if (moveInfo->moves[3] != MOVE_NONE)
                newCursor = 3;
        }
        else if (gMoveSelectionCursor[battler] == 2 && moveInfo->moves[3] != MOVE_NONE)
        {
            newCursor = 3;
        }

        if (newCursor != gMoveSelectionCursor[battler] && moveInfo->moves[newCursor] != MOVE_NONE)
        {
            MoveSelectionDestroyCursorAt(gMoveSelectionCursor[battler]);
            gMoveSelectionCursor[battler] = newCursor;
            PlaySE(SE_SELECT);
            MoveSelectionCreateCursorAt(gMoveSelectionCursor[battler], 0);
            if (B_SHOW_EFFECTIVENESS)
                MoveSelectionDisplayMoveEffectiveness(CheckTargetTypeEffectiveness(battler), battler);
            MoveSelectionDisplayPPNumber(battler);
            MoveSelectionDisplayMoveType(battler);
            TryMoveSelectionDisplayMoveDescription(battler);
            TryChangeZTrigger(battler, gMoveSelectionCursor[battler]);
        }
    }
    else if (JOY_NEW(DPAD_UP) && !gBattleStruct->zmove.viewing)
    {
        u8 newCursor = gMoveSelectionCursor[battler];
        if (gMoveSelectionCursor[battler] == 3)
        {
            if (moveInfo->moves[1] != MOVE_NONE)
                newCursor = 1;
            else
                newCursor = 0;
        }
        else if (gMoveSelectionCursor[battler] == 2)
        {
            newCursor = 0;
        }

        if (newCursor != gMoveSelectionCursor[battler] && moveInfo->moves[newCursor] != MOVE_NONE)
        {
            MoveSelectionDestroyCursorAt(gMoveSelectionCursor[battler]);
            gMoveSelectionCursor[battler] = newCursor;
            PlaySE(SE_SELECT);
            MoveSelectionCreateCursorAt(gMoveSelectionCursor[battler], 0);
            if (B_SHOW_EFFECTIVENESS)
                MoveSelectionDisplayMoveEffectiveness(CheckTargetTypeEffectiveness(battler), battler);
            MoveSelectionDisplayPPNumber(battler);
            MoveSelectionDisplayMoveType(battler);
            TryMoveSelectionDisplayMoveDescription(battler);
            TryChangeZTrigger(battler, gMoveSelectionCursor[battler]);
        }
    }
    else if (JOY_NEW(DPAD_DOWN) && !gBattleStruct->zmove.viewing)
    {
        u8 newCursor = gMoveSelectionCursor[battler];
        if (moveInfo->moves[3] != MOVE_NONE)
            newCursor = 3;
        else if (moveInfo->moves[2] != MOVE_NONE)
            newCursor = 2;

        if (newCursor != gMoveSelectionCursor[battler] && moveInfo->moves[newCursor] != MOVE_NONE)
        {
            MoveSelectionDestroyCursorAt(gMoveSelectionCursor[battler]);
            gMoveSelectionCursor[battler] = newCursor;
            PlaySE(SE_SELECT);
            MoveSelectionCreateCursorAt(gMoveSelectionCursor[battler], 0);
            if (B_SHOW_EFFECTIVENESS)
                MoveSelectionDisplayMoveEffectiveness(CheckTargetTypeEffectiveness(battler), battler);
            MoveSelectionDisplayPPNumber(battler);
            MoveSelectionDisplayMoveType(battler);
            TryMoveSelectionDisplayMoveDescription(battler);
            TryChangeZTrigger(battler, gMoveSelectionCursor[battler]);
        }
    }
    else if (B_MOVE_REARRANGEMENT_IN_BATTLE < GEN_4 && JOY_NEW(SELECT_BUTTON) && !gBattleStruct->zmove.viewing && !gBattleStruct->descriptionSubmenu)
    {
        if (gNumberOfMovesToChoose > 1 && !(gBattleTypeFlags & BATTLE_TYPE_LINK))
        {
            MoveSelectionCreateCursorAt(gMoveSelectionCursor[battler], 29);

            if (gMoveSelectionCursor[battler] != 0)
                gMultiUsePlayerCursor = 0;
            else
                gMultiUsePlayerCursor = gMoveSelectionCursor[battler] + 1;

            MoveSelectionCreateCursorAt(gMultiUsePlayerCursor, 27);
            BattlePutTextOnWindow(gText_BattleSwitchWhich, B_WIN_SWITCH_PROMPT);
            gBattlerControllerFuncs[battler] = HandleMoveSwitching;
        }
    }
    else if (gBattleStruct->descriptionSubmenu)
    {
        if (JOY_NEW(B_MOVE_DESCRIPTION_BUTTON) || JOY_NEW(A_BUTTON) || JOY_NEW(B_BUTTON))
        {
            gBattleStruct->descriptionSubmenu = FALSE;
            if (gCategoryIconSpriteId != 0xFF)
            {
                DestroySprite(&gSprites[gCategoryIconSpriteId]);
                gCategoryIconSpriteId = 0xFF;
            }

            FillWindowPixelBuffer(B_WIN_MOVE_DESCRIPTION, BattleGetWindowFillValue(B_WIN_MOVE_DESCRIPTION));
            ClearStdWindowAndFrame(B_WIN_MOVE_DESCRIPTION, FALSE);
            CopyWindowToVram(B_WIN_MOVE_DESCRIPTION, COPYWIN_GFX);
            PlaySE(SE_SELECT);
            if (B_SHOW_EFFECTIVENESS)
                MoveSelectionDisplayMoveEffectiveness(CheckTargetTypeEffectiveness(battler), battler);
            MoveSelectionDisplayPPNumber(battler);
            MoveSelectionDisplayMoveType(battler);
        }
    }
    else if (JOY_NEW(B_MOVE_DESCRIPTION_BUTTON) &&
        !(B_MOVE_DESCRIPTION_BUTTON == L_BUTTON && gSaveBlock2Ptr->optionsButtonMode == OPTIONS_BUTTON_MODE_L_EQUALS_A))
    {
        gBattleStruct->descriptionSubmenu = TRUE;
        TryMoveSelectionDisplayMoveDescription(battler);
    }
    else if (JOY_NEW(START_BUTTON))
    {
        if (gBattleStruct->gimmick.usableGimmick[battler] != GIMMICK_NONE
            && !HasTrainerUsedGimmick(battler, gBattleStruct->gimmick.usableGimmick[battler])
            && !(gBattleStruct->gimmick.usableGimmick[battler] == GIMMICK_Z_MOVE
                 && GetUsableZMove(battler, moveInfo->moves[gMoveSelectionCursor[battler]]) == MOVE_NONE))
        {
            gBattleStruct->gimmick.playerSelect ^= 1;
            ReloadMoveNames(battler);
            ChangeGimmickTriggerSprite(gBattleStruct->gimmick.triggerSpriteId, gBattleStruct->gimmick.playerSelect);
            PlaySE(SE_SELECT);
        }
    }
}

static void ReloadMoveNames(enum BattlerId battler)
{
    if (gBattleStruct->zmove.viable && !gBattleStruct->zmove.viewing)
    {
        struct ChooseMoveStruct *moveInfo = (struct ChooseMoveStruct *)(&gBattleResources->bufferA[battler][4]);
        MoveSelectionDisplayZMove(GetUsableZMove(battler, moveInfo->moves[gMoveSelectionCursor[battler]]), battler);
    }
    else
    {
        gBattleStruct->zmove.viewing = FALSE;
        MoveSelectionDestroyCursorAt(battler);
        MoveSelectionDisplayMoveNames(battler);
        MoveSelectionCreateCursorAt(gMoveSelectionCursor[battler], 0);
        if (B_SHOW_EFFECTIVENESS)
            MoveSelectionDisplayMoveEffectiveness(CheckTargetTypeEffectiveness(battler), battler);
        MoveSelectionDisplayPPNumber(battler);
        MoveSelectionDisplayMoveType(battler);
    }
}

static u32 UNUSED HandleMoveInputUnused(enum BattlerId battler)
{
    u32 var = 0;

    if (JOY_NEW(A_BUTTON))
    {
        PlaySE(SE_SELECT);
        var = 1;
    }
    if (JOY_NEW(B_BUTTON))
    {
        PlaySE(SE_SELECT);
        gBattle_BG0_X = 0;
        gBattle_BG0_Y = DISPLAY_HEIGHT * 2;
        var = 0xFF;
    }
    if (JOY_NEW(DPAD_LEFT) && gMoveSelectionCursor[battler] & 1)
    {
        MoveSelectionDestroyCursorAt(gMoveSelectionCursor[battler]);
        gMoveSelectionCursor[battler] ^= 1;
        PlaySE(SE_SELECT);
        MoveSelectionCreateCursorAt(gMoveSelectionCursor[battler], 0);
    }
    if (JOY_NEW(DPAD_RIGHT) && !(gMoveSelectionCursor[battler] & 1)
        && (gMoveSelectionCursor[battler] ^ 1) < gNumberOfMovesToChoose)
    {
        MoveSelectionDestroyCursorAt(gMoveSelectionCursor[battler]);
        gMoveSelectionCursor[battler] ^= 1;
        PlaySE(SE_SELECT);
        MoveSelectionCreateCursorAt(gMoveSelectionCursor[battler], 0);
    }
    if (JOY_NEW(DPAD_UP) && gMoveSelectionCursor[battler] & 2)
    {
        MoveSelectionDestroyCursorAt(gMoveSelectionCursor[battler]);
        gMoveSelectionCursor[battler] ^= 2;
        PlaySE(SE_SELECT);
        MoveSelectionCreateCursorAt(gMoveSelectionCursor[battler], 0);
    }
    if (JOY_NEW(DPAD_DOWN) && !(gMoveSelectionCursor[battler] & 2)
        && (gMoveSelectionCursor[battler] ^ 2) < gNumberOfMovesToChoose)
    {
        MoveSelectionDestroyCursorAt(gMoveSelectionCursor[battler]);
        gMoveSelectionCursor[battler] ^= 2;
        PlaySE(SE_SELECT);
        MoveSelectionCreateCursorAt(gMoveSelectionCursor[battler], 0);
    }

    return var;
}

void HandleMoveSwitching(enum BattlerId battler)
{
    u8 perMovePPBonuses[MAX_MON_MOVES];
    struct ChooseMoveStruct moveStruct;
    u8 totalPPBonuses;

    if (JOY_NEW(A_BUTTON | SELECT_BUTTON))
    {
        struct ChooseMoveStruct *moveInfo = (struct ChooseMoveStruct *)(&gBattleResources->bufferA[battler][4]);
        PlaySE(SE_SELECT);

        if (gMoveSelectionCursor[battler] != gMultiUsePlayerCursor)
        {
            struct ChooseMoveStruct *moveInfo = (struct ChooseMoveStruct *)(&gBattleResources->bufferA[battler][4]);
            s32 i;

            // swap moves and pp
            i = moveInfo->moves[gMoveSelectionCursor[battler]];
            moveInfo->moves[gMoveSelectionCursor[battler]] = moveInfo->moves[gMultiUsePlayerCursor];
            moveInfo->moves[gMultiUsePlayerCursor] = i;

            i = moveInfo->currentPP[gMoveSelectionCursor[battler]];
            moveInfo->currentPP[gMoveSelectionCursor[battler]] = moveInfo->currentPP[gMultiUsePlayerCursor];
            moveInfo->currentPP[gMultiUsePlayerCursor] = i;

            i = moveInfo->maxPP[gMoveSelectionCursor[battler]];
            moveInfo->maxPP[gMoveSelectionCursor[battler]] = moveInfo->maxPP[gMultiUsePlayerCursor];
            moveInfo->maxPP[gMultiUsePlayerCursor] = i;

            if (gBattleMons[battler].volatiles.mimickedMoves & (1u << gMoveSelectionCursor[battler]))
            {
                gBattleMons[battler].volatiles.mimickedMoves &= ~(1u << gMoveSelectionCursor[battler]);
                gBattleMons[battler].volatiles.mimickedMoves |= 1u << gMultiUsePlayerCursor;
            }

            MoveSelectionDisplayMoveNames(battler);

            for (i = 0; i < MAX_MON_MOVES; i++)
                perMovePPBonuses[i] = (gBattleMons[battler].ppBonuses & (3 << (i * 2))) >> (i * 2);

            totalPPBonuses = perMovePPBonuses[gMoveSelectionCursor[battler]];
            perMovePPBonuses[gMoveSelectionCursor[battler]] = perMovePPBonuses[gMultiUsePlayerCursor];
            perMovePPBonuses[gMultiUsePlayerCursor] = totalPPBonuses;

            totalPPBonuses = 0;
            for (i = 0; i < MAX_MON_MOVES; i++)
                totalPPBonuses |= perMovePPBonuses[i] << (i * 2);

            gBattleMons[battler].ppBonuses = totalPPBonuses;

            for (i = 0; i < MAX_MON_MOVES; i++)
            {
                gBattleMons[battler].moves[i] = moveInfo->moves[i];
                gBattleMons[battler].pp[i] = moveInfo->currentPP[i];
            }

            if (!(gBattleMons[battler].volatiles.transformed))
            {
                for (i = 0; i < MAX_MON_MOVES; i++)
                {
                    moveStruct.moves[i] = GetMonData(GetBattlerMon(battler), MON_DATA_MOVE1 + i);
                    moveStruct.currentPP[i] = GetMonData(GetBattlerMon(battler), MON_DATA_PP1 + i);
                }

                totalPPBonuses = GetMonData(GetBattlerMon(battler), MON_DATA_PP_BONUSES);
                for (i = 0; i < MAX_MON_MOVES; i++)
                    perMovePPBonuses[i] = (totalPPBonuses & (3 << (i * 2))) >> (i * 2);

                i = moveStruct.moves[gMoveSelectionCursor[battler]];
                moveStruct.moves[gMoveSelectionCursor[battler]] = moveStruct.moves[gMultiUsePlayerCursor];
                moveStruct.moves[gMultiUsePlayerCursor] = i;

                i = moveStruct.currentPP[gMoveSelectionCursor[battler]];
                moveStruct.currentPP[gMoveSelectionCursor[battler]] = moveStruct.currentPP[gMultiUsePlayerCursor];
                moveStruct.currentPP[gMultiUsePlayerCursor] = i;

                totalPPBonuses = perMovePPBonuses[gMoveSelectionCursor[battler]];
                perMovePPBonuses[gMoveSelectionCursor[battler]] = perMovePPBonuses[gMultiUsePlayerCursor];
                perMovePPBonuses[gMultiUsePlayerCursor] = totalPPBonuses;

                totalPPBonuses = 0;
                for (i = 0; i < MAX_MON_MOVES; i++)
                    totalPPBonuses |= perMovePPBonuses[i] << (i * 2);

                for (i = 0; i < MAX_MON_MOVES; i++)
                {
                    SetMonData(GetBattlerMon(battler), MON_DATA_MOVE1 + i, &moveStruct.moves[i]);
                    SetMonData(GetBattlerMon(battler), MON_DATA_PP1 + i, &moveStruct.currentPP[i]);
                }

                SetMonData(GetBattlerMon(battler), MON_DATA_PP_BONUSES, &totalPPBonuses);
            }
        }

        if (IS_FRLG && gBattleTypeFlags & BATTLE_TYPE_FIRST_BATTLE)
            gBattlerControllerFuncs[battler] = OakOldManHandleInputChooseMove;
        else
            gBattlerControllerFuncs[battler] = HandleInputChooseMove;
        gMoveSelectionCursor[battler] = gMultiUsePlayerCursor;
        MoveSelectionCreateCursorAt(gMoveSelectionCursor[battler], 0);
        if (B_SHOW_EFFECTIVENESS)
            MoveSelectionDisplayMoveEffectiveness(CheckTargetTypeEffectiveness(battler), battler);
        else
            MoveSelectionDisplayPPString(battler);
        MoveSelectionDisplayPPNumber(battler);
        MoveSelectionDisplayMoveType(battler);
        AssignUsableZMoves(battler, moveInfo->moves);
    }
    else if (JOY_NEW(B_BUTTON | SELECT_BUTTON))
    {
        PlaySE(SE_SELECT);
        MoveSelectionDestroyCursorAt(gMultiUsePlayerCursor);
        MoveSelectionCreateCursorAt(gMoveSelectionCursor[battler], 0);

        if (gBattleTypeFlags & BATTLE_TYPE_FIRST_BATTLE)
            gBattlerControllerFuncs[battler] = OakOldManHandleInputChooseMove;
        else
            gBattlerControllerFuncs[battler] = HandleInputChooseMove;

        if (B_SHOW_EFFECTIVENESS)
            MoveSelectionDisplayMoveEffectiveness(CheckTargetTypeEffectiveness(battler), battler);
        else
            MoveSelectionDisplayPPString(battler);
        MoveSelectionDisplayPPNumber(battler);
        MoveSelectionDisplayMoveType(battler);
    }
    else if (JOY_NEW(DPAD_LEFT))
    {
        if (gMultiUsePlayerCursor & 1)
        {
            if (gMultiUsePlayerCursor == gMoveSelectionCursor[battler])
                MoveSelectionCreateCursorAt(gMoveSelectionCursor[battler], 29);
            else
                MoveSelectionDestroyCursorAt(gMultiUsePlayerCursor);

            gMultiUsePlayerCursor ^= 1;
            PlaySE(SE_SELECT);

            if (gMultiUsePlayerCursor == gMoveSelectionCursor[battler])
                MoveSelectionCreateCursorAt(gMultiUsePlayerCursor, 0);
            else
                MoveSelectionCreateCursorAt(gMultiUsePlayerCursor, 27);
        }
    }
    else if (JOY_NEW(DPAD_RIGHT))
    {
        if (!(gMultiUsePlayerCursor & 1) && (gMultiUsePlayerCursor ^ 1) < gNumberOfMovesToChoose)
        {
            if (gMultiUsePlayerCursor == gMoveSelectionCursor[battler])
                MoveSelectionCreateCursorAt(gMoveSelectionCursor[battler], 29);
            else
                MoveSelectionDestroyCursorAt(gMultiUsePlayerCursor);

            gMultiUsePlayerCursor ^= 1;
            PlaySE(SE_SELECT);

            if (gMultiUsePlayerCursor == gMoveSelectionCursor[battler])
                MoveSelectionCreateCursorAt(gMultiUsePlayerCursor, 0);
            else
                MoveSelectionCreateCursorAt(gMultiUsePlayerCursor, 27);
        }
    }
    else if (JOY_NEW(DPAD_UP))
    {
        if (gMultiUsePlayerCursor & 2)
        {
            if (gMultiUsePlayerCursor == gMoveSelectionCursor[battler])
                MoveSelectionCreateCursorAt(gMoveSelectionCursor[battler], 29);
            else
                MoveSelectionDestroyCursorAt(gMultiUsePlayerCursor);

            gMultiUsePlayerCursor ^= 2;
            PlaySE(SE_SELECT);

            if (gMultiUsePlayerCursor == gMoveSelectionCursor[battler])
                MoveSelectionCreateCursorAt(gMultiUsePlayerCursor, 0);
            else
                MoveSelectionCreateCursorAt(gMultiUsePlayerCursor, 27);
        }
    }
    else if (JOY_NEW(DPAD_DOWN))
    {
        if (!(gMultiUsePlayerCursor & 2) && (gMultiUsePlayerCursor ^ 2) < gNumberOfMovesToChoose)
        {
            if (gMultiUsePlayerCursor == gMoveSelectionCursor[battler])
                MoveSelectionCreateCursorAt(gMoveSelectionCursor[battler], 29);
            else
                MoveSelectionDestroyCursorAt(gMultiUsePlayerCursor);

            gMultiUsePlayerCursor ^= 2;
            PlaySE(SE_SELECT);

            if (gMultiUsePlayerCursor == gMoveSelectionCursor[battler])
                MoveSelectionCreateCursorAt(gMultiUsePlayerCursor, 0);
            else
                MoveSelectionCreateCursorAt(gMultiUsePlayerCursor, 27);
        }
    }
}

static void SetLinkBattleEndCallbacks(enum BattlerId battler)
{
    if (gWirelessCommType == 0)
    {
        if (!gReceivedRemoteLinkPlayers)
        {
            m4aSongNumStop(SE_LOW_HEALTH);
            gMain.inBattle = FALSE;
            gMain.callback1 = gPreBattleCallback1;
            SetMainCallback2(CB2_InitEndLinkBattle);
            if (gBattleOutcome == B_OUTCOME_WON)
                TryPutLinkBattleTvShowOnAir();
            FreeAllWindowBuffers();
        }
    }
    else
    {
        if (IsLinkTaskFinished())
        {
            m4aSongNumStop(SE_LOW_HEALTH);
            gMain.inBattle = FALSE;
            gMain.callback1 = gPreBattleCallback1;
            SetMainCallback2(CB2_InitEndLinkBattle);
            if (gBattleOutcome == B_OUTCOME_WON)
                TryPutLinkBattleTvShowOnAir();
            FreeAllWindowBuffers();
        }
    }
}

// Despite handling link battles separately, this is only ever used by link battles
void SetBattleEndCallbacks(enum BattlerId battler)
{
    if (!gPaletteFade.active)
    {
        if (gBattleTypeFlags & BATTLE_TYPE_LINK)
        {
            if (IsLinkTaskFinished())
            {
                if (gWirelessCommType == 0)
                    SetCloseLinkCallback();
                else
                    SetLinkStandbyCallback();

                gBattlerControllerFuncs[battler] = SetLinkBattleEndCallbacks;
            }
        }
        else
        {
            m4aSongNumStop(SE_LOW_HEALTH);
            gMain.inBattle = FALSE;
            gMain.callback1 = gPreBattleCallback1;
            SetMainCallback2(gMain.savedCallback);
        }
    }
}

static void Intro_WaitForShinyAnimAndHealthbox(enum BattlerId battler)
{
    bool8 healthboxAnimDone = FALSE;

    // Check if healthbox has finished sliding in
    if (TwoPlayerIntroMons(battler) && !(gBattleTypeFlags & BATTLE_TYPE_MULTI))
    {
        if (gSprites[gHealthboxSpriteIds[battler]].callback == SpriteCallbackDummy
         && gSprites[gHealthboxSpriteIds[GetPartnerBattler(battler)]].callback == SpriteCallbackDummy)
            healthboxAnimDone = TRUE;
    }
    else
    {
        if (gSprites[gHealthboxSpriteIds[battler]].callback == SpriteCallbackDummy)
            healthboxAnimDone = TRUE;
    }

    // If healthbox and shiny anim are done
    if (healthboxAnimDone && gBattleSpritesDataPtr->healthBoxesData[battler].finishedShinyMonAnim
        && gBattleSpritesDataPtr->healthBoxesData[GetPartnerBattler(battler)].finishedShinyMonAnim)
    {
        // Reset shiny anim (even if it didn't occur)
        gBattleSpritesDataPtr->healthBoxesData[battler].triedShinyMonAnim = FALSE;
        gBattleSpritesDataPtr->healthBoxesData[battler].finishedShinyMonAnim = FALSE;
        gBattleSpritesDataPtr->healthBoxesData[GetPartnerBattler(battler)].triedShinyMonAnim = FALSE;
        gBattleSpritesDataPtr->healthBoxesData[GetPartnerBattler(battler)].finishedShinyMonAnim = FALSE;
        FreeShinyStars();

        HandleLowHpMusicChange(GetBattlerMon(battler), battler);

        if (TwoPlayerIntroMons(battler))
            HandleLowHpMusicChange(GetBattlerMon(GetPartnerBattler(battler)), GetPartnerBattler(battler));

        gBattleSpritesDataPtr->healthBoxesData[battler].introEndDelay = 3;
        gBattlerControllerFuncs[battler] = BtlController_Intro_DelayAndEnd;
    }
}

static void Intro_TryShinyAnimShowHealthbox(enum BattlerId battler)
{
    bool32 bgmRestored = FALSE;
    bool32 battlerAnimsDone = FALSE;

    // Start shiny animation if applicable for 1st Pokémon
    if (!gBattleSpritesDataPtr->healthBoxesData[battler].triedShinyMonAnim
     && !gBattleSpritesDataPtr->healthBoxesData[battler].ballAnimActive)
        TryShinyAnimation(battler, GetBattlerMon(battler));

    // Start shiny animation if applicable for 2nd Pokémon
    if (!gBattleSpritesDataPtr->healthBoxesData[GetPartnerBattler(battler)].triedShinyMonAnim
     && !gBattleSpritesDataPtr->healthBoxesData[GetPartnerBattler(battler)].ballAnimActive)
        TryShinyAnimation(GetPartnerBattler(battler), GetBattlerMon(GetPartnerBattler(battler)));

    // Show healthbox after ball anim
    if (!gBattleSpritesDataPtr->healthBoxesData[battler].ballAnimActive
     && !gBattleSpritesDataPtr->healthBoxesData[GetPartnerBattler(battler)].ballAnimActive)
    {
        if (!gBattleSpritesDataPtr->healthBoxesData[battler].healthboxSlideInStarted)
        {
            if (TwoPlayerIntroMons(battler) && !(gBattleTypeFlags & BATTLE_TYPE_MULTI))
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

    // Restore bgm after cry has played and healthbox anim is started
    if (!gBattleSpritesDataPtr->healthBoxesData[battler].waitForCry
        && gBattleSpritesDataPtr->healthBoxesData[battler].healthboxSlideInStarted
        && !gBattleSpritesDataPtr->healthBoxesData[GetPartnerBattler(battler)].waitForCry
        && !IsCryPlayingOrClearCrySongs())
    {
        if (!gBattleSpritesDataPtr->healthBoxesData[battler].bgmRestored)
        {
            if (gBattleTypeFlags & BATTLE_TYPE_MULTI && gBattleTypeFlags & BATTLE_TYPE_LINK)
                m4aMPlayContinue(&gMPlayInfo_BGM);
            else
                m4aMPlayVolumeControl(&gMPlayInfo_BGM, TRACKS_ALL, 0x100);
        }
        gBattleSpritesDataPtr->healthBoxesData[battler].bgmRestored = TRUE;
        bgmRestored = TRUE;
    }

    // Wait for battler anims
    if (TwoPlayerIntroMons(battler) && !(gBattleTypeFlags & BATTLE_TYPE_MULTI))
    {
        if (gSprites[gBattleControllerData[battler]].callback == SpriteCallbackDummy
            && gSprites[gBattlerSpriteIds[battler]].callback == SpriteCallbackDummy
            && gSprites[gBattleControllerData[GetPartnerBattler(battler)]].callback == SpriteCallbackDummy
            && gSprites[gBattlerSpriteIds[GetPartnerBattler(battler)]].callback == SpriteCallbackDummy)
        {
            battlerAnimsDone = TRUE;
        }
    }
    else
    {
        if (gSprites[gBattleControllerData[battler]].callback == SpriteCallbackDummy
            && gSprites[gBattlerSpriteIds[battler]].callback == SpriteCallbackDummy)
        {
            battlerAnimsDone = TRUE;
        }
    }

    // Clean up
    if (bgmRestored && battlerAnimsDone)
    {
        if (TwoPlayerIntroMons(battler) && !(gBattleTypeFlags & BATTLE_TYPE_MULTI))
            DestroySprite(&gSprites[gBattleControllerData[GetPartnerBattler(battler)]]);
        DestroySprite(&gSprites[gBattleControllerData[battler]]);

        gBattleSpritesDataPtr->animationData->introAnimActive = FALSE;
        gBattleSpritesDataPtr->healthBoxesData[battler].bgmRestored = FALSE;
        gBattleSpritesDataPtr->healthBoxesData[battler].healthboxSlideInStarted = FALSE;

        gBattlerControllerFuncs[battler] = Intro_WaitForShinyAnimAndHealthbox;
    }
}

void Task_PlayerController_RestoreBgmAfterCry(u8 taskId)
{
    if (!IsCryPlayingOrClearCrySongs())
    {
        m4aMPlayVolumeControl(&gMPlayInfo_BGM, TRACKS_ALL, 0x100);
        DestroyTask(taskId);
    }
}

#define tExpTask_monId          data[0]
#define tExpTask_battler        data[2]
#define tExpTask_gainedExp_1    data[3]
#define tExpTask_gainedExp_2    data[4] // Stored as two half-words containing a word.
#define tExpTask_frames         data[10]

static void DynamaxModifyHPLevelUp(struct Pokemon *mon, enum BattlerId battler, u32 oldMaxHP)
{
    ApplyDynamaxHPMultiplier(mon);
    gBattleScripting.levelUpHP = GetMonData(mon, MON_DATA_MAX_HP) - oldMaxHP; // overwrite levelUpHP since it overflows
    gBattleMons[battler].hp += gBattleScripting.levelUpHP;
    TcgCard_SetHp(mon, gBattleMons[battler].hp);
}

static s32 GetTaskExpValue(u8 taskId)
{
    return (u16)(gTasks[taskId].tExpTask_gainedExp_1) | (gTasks[taskId].tExpTask_gainedExp_2 << 16);
}

static void Task_GiveExpToMon(u8 taskId)
{
    u32 monId = (u8)(gTasks[taskId].tExpTask_monId);
    enum BattlerId battler = gTasks[taskId].tExpTask_battler;
    s32 gainedExp = GetTaskExpValue(taskId);

    if (GetBattlerCoordsIndex(battler) == BATTLE_COORDS_DOUBLES || monId != gBattlerPartyIndexes[battler]) // Give exp without moving the expbar.
    {
        struct Pokemon *mon = &gParties[B_TRAINER_PLAYER][monId];
        enum Species species = GetMonData(mon, MON_DATA_SPECIES);
        u8 level = GetMonData(mon, MON_DATA_LEVEL);
        u32 currExp = GetMonData(mon, MON_DATA_EXP);
        u32 nextLvlExp = gExperienceTables[gSpeciesInfo[species].growthRate][level + 1];
        u32 expAfterGain = currExp + gainedExp;
        u32 oldMaxHP = GetMonData(mon, MON_DATA_MAX_HP);

        if (expAfterGain >= nextLvlExp)
        {
            SetMonData(mon, MON_DATA_EXP, (B_LEVEL_UP_NOTIFICATION >= GEN_9) ? &expAfterGain : &nextLvlExp);

            CalculateMonStats(mon);

            // Reapply Dynamax HP multiplier after stats are recalculated.
            if (GetActiveGimmick(battler) == GIMMICK_DYNAMAX && monId == gBattlerPartyIndexes[battler])
                DynamaxModifyHPLevelUp(mon, battler, oldMaxHP);

            gainedExp -= nextLvlExp - currExp;
            BtlController_EmitTwoReturnValues(battler, B_COMM_TO_ENGINE, RET_VALUE_LEVELED_UP, (B_LEVEL_UP_NOTIFICATION >= GEN_9) ? 0 : gainedExp);

            if (IsDoubleBattle() == TRUE
             && (monId == gBattlerPartyIndexes[battler] || monId == gBattlerPartyIndexes[GetPartnerBattler(battler)]))
                gTasks[taskId].func = Task_LaunchLvlUpAnim;
            else
                gTasks[taskId].func = Task_SetControllerToWaitForString;
        }
        else
        {
            currExp += gainedExp;
            SetMonData(mon, MON_DATA_EXP, &currExp);
            gBattlerControllerFuncs[battler] = Controller_WaitForString;
            DestroyTask(taskId);
        }
    }
    else
    {
        gTasks[taskId].func = Task_PrepareToGiveExpWithExpBar;
    }
}

static void Task_PrepareToGiveExpWithExpBar(u8 taskId)
{
    u8 monIndex = gTasks[taskId].tExpTask_monId;
    s32 gainedExp = GetTaskExpValue(taskId);
    enum BattlerId battler = gTasks[taskId].tExpTask_battler;
    struct Pokemon *mon = &gParties[B_TRAINER_PLAYER][monIndex];
    u8 level = GetMonData(mon, MON_DATA_LEVEL);
    enum Species species = GetMonData(mon, MON_DATA_SPECIES);
    u32 exp = GetMonData(mon, MON_DATA_EXP);
    u32 currLvlExp = gExperienceTables[gSpeciesInfo[species].growthRate][level];
    u32 expToNextLvl;

    exp -= currLvlExp;
    expToNextLvl = gExperienceTables[gSpeciesInfo[species].growthRate][level + 1] - currLvlExp;
    SetBattleBarStruct(battler, gHealthboxSpriteIds[battler], expToNextLvl, exp, -gainedExp);
    TestRunner_Battle_RecordExp(battler, exp, -gainedExp);
    PlaySE(SE_EXP);
    gTasks[taskId].func = Task_GiveExpWithExpBar;
}

static void Task_GiveExpWithExpBar(u8 taskId)
{
    u32 level, expAfterGain;
    enum Species species;
    u32 oldMaxHP;
    s32 currExp, expOnNextLvl, newExpPoints;

    if (gTasks[taskId].tExpTask_frames < 13)
    {
        gTasks[taskId].tExpTask_frames++;
    }
    else
    {
        u8 monId = gTasks[taskId].tExpTask_monId;
        s32 gainedExp = GetTaskExpValue(taskId);
        enum BattlerId battler = gTasks[taskId].tExpTask_battler;
        struct Pokemon *mon = &gParties[B_TRAINER_PLAYER][monId];

        newExpPoints = MoveBattleBar(battler, gHealthboxSpriteIds[battler], EXP_BAR, 0);
        SetHealthboxSpriteVisible(gHealthboxSpriteIds[battler]);
        if (newExpPoints == -1) // The bar has been filled with given exp points.
        {
            m4aSongNumStop(SE_EXP);
            level = GetMonData(mon, MON_DATA_LEVEL);
            currExp = GetMonData(mon, MON_DATA_EXP);
            species = GetMonData(mon, MON_DATA_SPECIES);
            oldMaxHP = GetMonData(mon, MON_DATA_MAX_HP);
            expOnNextLvl = gExperienceTables[gSpeciesInfo[species].growthRate][level + 1];

            expAfterGain = currExp + gainedExp;
            if (expAfterGain >= expOnNextLvl)
            {
                if (B_LEVEL_UP_NOTIFICATION >= GEN_9)
                    SetMonData(mon, MON_DATA_EXP, &expAfterGain);
                else
                    SetMonData(mon, MON_DATA_EXP, &expOnNextLvl);

                CalculateMonStats(mon);

                // Reapply Dynamax HP multiplier after stats are recalculated.
                if (GetActiveGimmick(battler) == GIMMICK_DYNAMAX && monId == gBattlerPartyIndexes[battler])
                    DynamaxModifyHPLevelUp(mon, battler, oldMaxHP);

                gainedExp -= expOnNextLvl - currExp;
                BtlController_EmitTwoReturnValues(battler, B_COMM_TO_ENGINE, RET_VALUE_LEVELED_UP, (B_LEVEL_UP_NOTIFICATION >= GEN_9) ? 0 : gainedExp);
                gTasks[taskId].func = Task_LaunchLvlUpAnim;
            }
            else
            {
                currExp += gainedExp;
                SetMonData(mon, MON_DATA_EXP, &currExp);
                gBattlerControllerFuncs[battler] = Controller_WaitForString;
                DestroyTask(taskId);
            }
        }
    }
}

static void Task_LaunchLvlUpAnim(u8 taskId)
{
    enum BattlerId battler = gTasks[taskId].tExpTask_battler;
    u8 monIndex = gTasks[taskId].tExpTask_monId;

    if (IsDoubleBattle() == TRUE && monIndex == gBattlerPartyIndexes[GetPartnerBattler(battler)])
        battler ^= BIT_FLANK;

    InitAndLaunchSpecialAnimation(battler, battler, battler, B_ANIM_LVL_UP);
    gTasks[taskId].func = Task_UpdateLvlInHealthbox;
}

static void Task_UpdateLvlInHealthbox(u8 taskId)
{
    enum BattlerId battler = gTasks[taskId].tExpTask_battler;

    if (!gBattleSpritesDataPtr->healthBoxesData[battler].specialAnimActive)
    {
        u8 monIndex = gTasks[taskId].tExpTask_monId;

        if (IsDoubleBattle() == TRUE && monIndex == gBattlerPartyIndexes[GetPartnerBattler(battler)])
            UpdateHealthboxAttribute(gHealthboxSpriteIds[GetPartnerBattler(battler)], &gParties[B_TRAINER_PLAYER][monIndex], HEALTHBOX_ALL);
        else
            UpdateHealthboxAttribute(gHealthboxSpriteIds[battler], &gParties[B_TRAINER_PLAYER][monIndex], HEALTHBOX_ALL);

        gTasks[taskId].func = Task_SetControllerToWaitForString;
    }
}

static void Task_SetControllerToWaitForString(u8 taskId)
{
    enum BattlerId battler = gTasks[taskId].tExpTask_battler;
    gBattlerControllerFuncs[battler] = Controller_WaitForString;
    DestroyTask(taskId);
}

static void OpenPartyMenuToChooseMon(enum BattlerId battler)
{
    if (!gPaletteFade.active)
    {
        u8 caseId;

        gBattlerControllerFuncs[battler] = WaitForMonSelection;
        caseId = gTasks[gBattleControllerData[battler]].data[0];
        DestroyTask(gBattleControllerData[battler]);
        CloseMainBattleScreen();
        FreeMonSpritesGfx();
        OpenPartyMenuInBattle(caseId);
    }
}

static void WaitForMonSelection(enum BattlerId battler)
{
    if (gMain.callback2 == BattleMainCB2 && !gPaletteFade.active)
    {
        if (gPartyMenuUseExitCallback == TRUE)
            BtlController_EmitChosenMonReturnValue(battler, B_COMM_TO_ENGINE, gSelectedMonPartyId, gBattlePartyCurrentOrder);
        else
            BtlController_EmitChosenMonReturnValue(battler, B_COMM_TO_ENGINE, PARTY_SIZE, NULL);

        if (gBattleResources->bufferA[battler][1] == PARTY_ACTION_SEND_OUT)
            PrintLinkStandbyMsg();

        BtlController_Complete(battler);
    }
}

static void OpenBagAndChooseItem(enum BattlerId battler)
{
    if (!gPaletteFade.active)
    {
        gBattlerControllerFuncs[battler] = CompleteWhenChoseItem;
        ReshowBattleScreenDummy();
        CloseMainBattleScreen();
        if (gBattleStruct->victoryCatchState == VICTORY_CATCH_OPEN_BAG)
            CB2_ChooseBall();
        else
            CB2_BagMenuFromBattle();
    }
}

static void CompleteWhenChoseItem(enum BattlerId battler)
{
    if (gMain.callback2 == BattleMainCB2 && !gPaletteFade.active)
    {
        BtlController_EmitOneReturnValue(battler, B_COMM_TO_ENGINE, gSpecialVar_ItemId);
        BtlController_Complete(battler);
    }
}

static void PlayerHandleYesNoInput(enum BattlerId battler)
{
    if (JOY_NEW(DPAD_UP) && gMultiUsePlayerCursor != 0)
    {
        PlaySE(SE_SELECT);
        BattleDestroyYesNoCursorAt(gMultiUsePlayerCursor);
        gMultiUsePlayerCursor = 0;
        BattleCreateYesNoCursorAt(0);
    }
    if (JOY_NEW(DPAD_DOWN) && gMultiUsePlayerCursor == 0)
    {
        PlaySE(SE_SELECT);
        BattleDestroyYesNoCursorAt(gMultiUsePlayerCursor);
        gMultiUsePlayerCursor = 1;
        BattleCreateYesNoCursorAt(1);
    }
    if (JOY_NEW(A_BUTTON))
    {
        TcgBench_RestoreGroupPriority();
        HandleBattleWindow(YESNOBOX_X_Y, WINDOW_CLEAR);
        PlaySE(SE_SELECT);

        if (gMultiUsePlayerCursor != 0)
            BtlController_EmitTwoReturnValues(battler, B_COMM_TO_ENGINE, B_ACTION_UNK_14, 0);
        else
            BtlController_EmitTwoReturnValues(battler, B_COMM_TO_ENGINE, B_ACTION_NOTHING_FAINTED, 0);

        BtlController_Complete(battler);
    }
    if (JOY_NEW(B_BUTTON))
    {
        TcgBench_RestoreGroupPriority();
        HandleBattleWindow(YESNOBOX_X_Y, WINDOW_CLEAR);
        PlaySE(SE_SELECT);
        BtlController_Complete(battler);
    }
}

static const struct TcgCardInfo *TcgPlayer_GetMoveInfo(u8 *costEnergySlot, bool8 *puppetMaster)
{
    u16 cardId = GetMonData(&gParties[B_TRAINER_PLAYER][0], MON_DATA_EXP);
    const struct TcgCardInfo *info = GetTcgCardInfo(cardId);

    *costEnergySlot = 0;
    *puppetMaster = FALSE;

    if (info != NULL && info->cardId == CARD_CLEFAIRY_DOLL)
    {
        s8 hypnoSlot = GetTcgPuppetMasterHypnoSlot(B_SIDE_PLAYER);

        if (hypnoSlot >= 0)
        {
            const struct TcgCardInfo *hypno =
                GetTcgCardInfo(GetMonCardId(&gParties[B_TRAINER_PLAYER][hypnoSlot]));

            if (hypno != NULL)
            {
                *costEnergySlot = hypnoSlot;
                *puppetMaster = TRUE;
                return hypno;
            }
        }
    }

    return info;
}

static bool8 TcgPlayer_PowerUsableAtSlot(u8 slot)
{
    u16 cardId;
    const struct TcgCardInfo *info;
    enum BattlerId active;

    if (slot >= PARTY_SIZE)
        return FALSE;

    cardId = GetMonCardId(&gParties[B_TRAINER_PLAYER][slot]);
    info = GetTcgCardInfo(cardId);
    if (info == NULL || info->pokemonPowerId == 0)
        return FALSE;
    if (!TcgPowerIsManuallyActivatable(info->pokemonPowerId)
     || !TcgPowerSlotAllowed(info->pokemonPowerId, slot))
        return FALSE;

    if (gTcgBattleState.goopGasActive[B_SIDE_PLAYER]
     || gTcgBattleState.goopGasActive[B_SIDE_OPPONENT])
        return FALSE;

    if (TcgToxicGasActive())
        return FALSE;

    if (gTcgBattleState.powerUsedThisTurn[B_SIDE_PLAYER * PARTY_SIZE + slot])
        return FALSE;

    if (slot == 0)
    {
        active = GetBattlerAtPosition(B_POSITION_PLAYER_LEFT);
        if ((gBattleMons[active].status1 & (STATUS1_SLEEP | STATUS1_PARALYSIS))
         || gBattleMons[active].volatiles.confusionTimer > 0)
            return FALSE;
    }

    // Effect-level precondition (target/resource). This is the same predicate
    // the execution guard and the rival AI use, so gray state and behavior can
    // never disagree.
    return TcgPower_CanActivate(B_SIDE_PLAYER, slot, info->pokemonPowerId);
}

static bool8 TcgPlayer_RetreatUsable(enum BattlerId battler)
{
    if (!CanPlayerRetreatThisTurn())
        return FALSE;
    if (gBattleMons[battler].status1 & (STATUS1_SLEEP | STATUS1_PARALYSIS))
        return FALSE;
    if (gTcgBattleState.slotEnergyCount[B_SIDE_PLAYER][0] < GetTcgPlayerRetreatCost())
        return FALSE;

    for (u8 i = 1; i < MAX_FIELD_POKEMON; i++)
    {
        if (GetMonData(&gParties[B_TRAINER_PLAYER][i], MON_DATA_SPECIES) != SPECIES_NONE
         && GetMonData(&gParties[B_TRAINER_PLAYER][i], MON_DATA_HP) > 0)
            return TRUE;
    }

    return FALSE;
}

static bool8 TcgPlayer_AttackUsable(enum BattlerId battler, u8 slot,
                                    const struct TcgCardInfo *info, u8 costEnergySlot)
{
    const struct TcgAttackCost *cost;

    if (info == NULL)
        return FALSE;
    if (gBattleTurnCounter == 0 && gTcgBattleState.firstTurnFirstPlayer)
        return FALSE;
    if (gBattleMons[battler].status1 & (STATUS1_SLEEP | STATUS1_PARALYSIS))
        return FALSE;

    cost = GetTcgMoveCost(info, slot);
    if (cost == NULL)
        return FALSE;
    if (!TcgMove_CanUse(B_SIDE_PLAYER, info, slot))
        return FALSE;

    return HasEnoughEnergyForAttack(B_SIDE_PLAYER, costEnergySlot, cost);
}

static bool8 TcgPlayer_HasUsableAttack(enum BattlerId battler)
{
    struct ChooseMoveStruct *moveInfo = (struct ChooseMoveStruct *)(&gBattleResources->bufferA[battler][4]);
    u8 costEnergySlot = 0;
    bool8 puppetMaster = FALSE;
    const struct TcgCardInfo *info = TcgPlayer_GetMoveInfo(&costEnergySlot, &puppetMaster);

    (void)puppetMaster;

    if (info == NULL)
        return FALSE;

    for (u8 slot = 0; slot < MAX_MON_MOVES; slot++)
    {
        enum Move move = moveInfo->moves[slot];

        if (move == MOVE_NONE || move == MOVE_RETREAT || move == MOVE_HELPING_HAND)
            continue;
        if (TcgPlayer_AttackUsable(battler, slot, info, costEnergySlot))
            return TRUE;
    }

    return FALSE;
}

static bool8 TcgPlayer_HasUsefulActions(enum BattlerId battler)
{
    if (TcgPlayer_CanAttachEnergyNow())
        return TRUE;

    for (u8 slot = 0; slot < MAX_FIELD_POKEMON; slot++)
    {
        if (TcgPlayer_PowerUsableAtSlot(slot))
            return TRUE;
    }

    return TcgPlayer_HasUsableAttack(battler);
}

static enum Move TcgBenchMoveAt(const struct TcgCardInfo *info, u8 slot)
{
    if (info == NULL)
        return MOVE_NONE;

    if (info->pokemonPowerId != 0)
    {
        if (slot == 0)
            return MOVE_HELPING_HAND;
        if (slot == 1)
            return info->move1 != MOVE_NONE ? info->move1 : MOVE_TACKLE;
        if (slot == 2)
            return info->move2;
        return MOVE_RETREAT;
    }

    if (slot == 0)
        return info->move1 != MOVE_NONE ? info->move1 : MOVE_TACKLE;
    if (slot == 1)
        return info->move2;
    if (slot == 2)
        return MOVE_NONE;
    return MOVE_RETREAT;
}

static void MoveSelectionDisplayMoveNames(enum BattlerId battler)
{
    s32 i;
    struct ChooseMoveStruct *moveInfo = (struct ChooseMoveStruct *)(&gBattleResources->bufferA[battler][4]);
    bool8 bench = (sTcgBenchMoveSlot < PARTY_SIZE);
    u8 benchSlot = sTcgBenchMoveSlot;
    u8 costEnergySlot = 0;
    bool8 puppetMaster = FALSE;
    const struct TcgCardInfo *info = bench
        ? GetTcgCardInfo(GetMonCardId(&gParties[B_TRAINER_PLAYER][benchSlot]))
        : TcgPlayer_GetMoveInfo(&costEnergySlot, &puppetMaster);
    u8 name[64];
    gNumberOfMovesToChoose = 0;

    for (i = 0; i < MAX_MON_MOVES; i++)
    {
        enum Move move = bench ? TcgBenchMoveAt(info, i) : moveInfo->moves[i];
        bool8 gray = FALSE;

        MoveSelectionDestroyCursorAt(i);

        if (move == MOVE_NONE)
            StringCopy(name, GetMoveName(MOVE_NONE));
        else if (move == MOVE_RETREAT)
            StringCopy(name, TCG_TEXT_RETREAT_LABEL);
        else if (info != NULL)
        {
            // Resolve by the actual move ID in this slot. Using the card's
            // Power flags to choose the name made cards without a Power read
            // move1Name for both attack slots.
            if (move == MOVE_HELPING_HAND && info->powerName != NULL && info->powerName[0] != EOS)
                StringCopy(name, info->powerName);
            else if (info->move1Name != NULL && info->move1Name[0] != EOS && move == info->move1)
                StringCopy(name, info->move1Name);
            else if (info->move2Name != NULL && info->move2Name[0] != EOS && move == info->move2)
                StringCopy(name, info->move2Name);
            else
                StringCopy(name, GetMoveName(move));
        }
        else
        {
            StringCopy(name, GetMoveName(move));
        }

        if (bench)
        {
            // Bench Pokémon cannot use their normal attacks or Retreat. Only
            // a manually activatable Power in slot 0 stays selectable.
            if (i == 0 && info != NULL && info->pokemonPowerId != 0)
                gray = !TcgPlayer_PowerUsableAtSlot(benchSlot);
            else if (move != MOVE_NONE)
                gray = TRUE;
        }
        else if (move == MOVE_RETREAT)
        {
            gray = !TcgPlayer_RetreatUsable(battler);
        }
        else if (!puppetMaster && i == 0 && info != NULL && info->pokemonPowerId != 0)
        {
            gray = !TcgPlayer_PowerUsableAtSlot(0);
        }
        else if (move != MOVE_NONE && move != MOVE_HELPING_HAND)
        {
            gray = !TcgPlayer_AttackUsable(battler, i, info, costEnergySlot);
        }

        if (gray)
        {
            u8 raw[64];
            u8 *ptr;

            StringCopy(raw, name);
            ptr = StringCopy(gDisplayedStringBattle, TCG_TEXT_DISABLED_PREFIX);
            StringCopy(ptr, raw);
        }
        else
        {
            StringCopy(gDisplayedStringBattle, name);
        }

        // Prints on windows B_WIN_MOVE_NAME_1, B_WIN_MOVE_NAME_2, B_WIN_MOVE_NAME_3, B_WIN_MOVE_NAME_4
        BattlePutTextOnWindow(gDisplayedStringBattle, i + B_WIN_MOVE_NAME_1);
        if (move != MOVE_NONE)
            gNumberOfMovesToChoose++;
    }
}

static bool8 TcgBenchMoveVisible(u8 slot)
{
    const struct TcgCardInfo *info;
    enum Move move;

    if (sTcgBenchMoveSlot >= PARTY_SIZE || slot >= MAX_MON_MOVES)
        return FALSE;

    info = GetTcgCardInfo(GetMonCardId(&gParties[B_TRAINER_PLAYER][sTcgBenchMoveSlot]));
    move = TcgBenchMoveAt(info, slot);
    return move != MOVE_NONE;
}

static void TcgBenchMoveMenu_CloseMoveInfo(enum BattlerId battler)
{
    if (!gBattleStruct->descriptionSubmenu)
        return;

    gBattleStruct->descriptionSubmenu = FALSE;
    if (gCategoryIconSpriteId != 0xFF)
    {
        DestroySprite(&gSprites[gCategoryIconSpriteId]);
        gCategoryIconSpriteId = 0xFF;
    }

    FillWindowPixelBuffer(B_WIN_MOVE_DESCRIPTION, BattleGetWindowFillValue(B_WIN_MOVE_DESCRIPTION));
    ClearStdWindowAndFrame(B_WIN_MOVE_DESCRIPTION, FALSE);
    CopyWindowToVram(B_WIN_MOVE_DESCRIPTION, COPYWIN_GFX);
    MoveSelectionDisplayPPNumber(battler);
    MoveSelectionDisplayMoveType(battler);
}

static void TcgBenchMoveMenu_Close(enum BattlerId battler)
{
    u8 i;

    TcgBenchMoveMenu_CloseMoveInfo(battler);
    for (i = 0; i < MAX_MON_MOVES; i++)
        MoveSelectionDestroyCursorAt(i);

    TcgPlayer_HideMoveSelectionUi();
    sTcgBenchMoveSlot = 0xFF;
    gBattle_BG0_X = 0;
    gBattle_BG0_Y = DISPLAY_HEIGHT;
    InitPokemonActionSubMenu(battler);
}

static void TcgBenchMoveMenu_HandleInput(enum BattlerId battler)
{
    u8 cursor = gMoveSelectionCursor[battler];
    u8 next = cursor;
    const struct TcgCardInfo *info = NULL;

    if (TcgMessage_IsBusy())
        return;

    if (gBattleStruct->descriptionSubmenu)
    {
        if (JOY_NEW(B_MOVE_DESCRIPTION_BUTTON) || JOY_NEW(A_BUTTON) || JOY_NEW(B_BUTTON))
        {
            PlaySE(SE_SELECT);
            TcgBenchMoveMenu_CloseMoveInfo(battler);
        }
        return;
    }

    if (JOY_NEW(B_BUTTON))
    {
        PlaySE(SE_SELECT);
        TcgBenchMoveMenu_Close(battler);
        return;
    }

    if (JOY_NEW(B_MOVE_DESCRIPTION_BUTTON)
     && !(B_MOVE_DESCRIPTION_BUTTON == L_BUTTON && gSaveBlock2Ptr->optionsButtonMode == OPTIONS_BUTTON_MODE_L_EQUALS_A))
    {
        gBattleStruct->descriptionSubmenu = TRUE;
        TryMoveSelectionDisplayMoveDescription(battler);
        return;
    }

    if (JOY_NEW(DPAD_LEFT))
    {
        if (cursor == 3)
            next = 0;
        else if (cursor & 1)
            next = cursor ^ 1;
    }
    else if (JOY_NEW(DPAD_RIGHT))
    {
        if (!(cursor & 1))
            next = cursor ^ 1;
        else if (cursor == 3)
            next = 0;
    }
    else if (JOY_NEW(DPAD_UP | DPAD_DOWN))
    {
        next = cursor ^ 2;
    }

    if (next != cursor && !TcgBenchMoveVisible(next))
    {
        u8 fallback = next ^ 1;

        if (TcgBenchMoveVisible(fallback))
            next = fallback;
        else
            next = cursor;
    }

    if (next != cursor)
    {
        PlaySE(SE_SELECT);
        MoveSelectionDestroyCursorAt(cursor);
        gMoveSelectionCursor[battler] = next;
        MoveSelectionCreateCursorAt(next, 0);
        MoveSelectionDisplayPPNumber(battler);
        MoveSelectionDisplayMoveType(battler);
        TryMoveSelectionDisplayMoveDescription(battler);
        return;
    }

    if (JOY_NEW(A_BUTTON))
    {
        if (sTcgBenchMoveSlot < PARTY_SIZE)
            info = GetTcgCardInfo(GetMonCardId(&gParties[B_TRAINER_PLAYER][sTcgBenchMoveSlot]));

        if (cursor == 0 && info != NULL && info->pokemonPowerId != 0)
        {
            PlaySE(SE_SELECT);
            if (TcgPlayer_TryUsePower(battler, sTcgBenchMoveSlot))
            {
                // A successful Power owns its resolution (immediate or
                // animation task). Clear the bench selector state before the
                // normal action-menu return.
                TcgPlayer_HideMoveSelectionUi();
                sTcgBenchMoveSlot = 0xFF;
                if (gBattlerControllerFuncs[battler] == TcgBenchMoveMenu_HandleInput)
                    TcgFlow_ReturnToMainMenu(battler);
            }
            // A rejected Power has already shown its specific block message;
            // keep the four-slot selector open so the player can retry or back out.
            return;
        }

        PlaySE(SE_FAILURE);
        TcgUi_ShowMessage(B_WIN_MSG, (TcgBenchMoveAt(info, cursor) == MOVE_RETREAT)
            ? TCG_TEXT_BENCH_CANNOT_RETREAT : TCG_TEXT_BENCH_CANNOT_ATTACK);
    }
}

static void TcgBenchMoveMenu_Open(enum BattlerId battler, u8 slot)
{
    sTcgBenchMoveSlot = slot;
    gBattleStruct->descriptionSubmenu = FALSE;
    gMoveSelectionCursor[battler] = 0;
    gBattle_BG0_X = 0;
    gBattle_BG0_Y = DISPLAY_HEIGHT * 2;

    MoveSelectionDisplayMoveNames(battler);
    MoveSelectionCreateCursorAt(0, 0);
    MoveSelectionDisplayPPNumber(battler);
    MoveSelectionDisplayMoveType(battler);
    TryToAddMoveInfoWindow();

    TcgPlayerFlow_EndWatch();
    gBattlerControllerFuncs[battler] = TcgBenchMoveMenu_HandleInput;
}

static const u8 sText_Free[] = _("FREE");
static const u8 sText_CostSlash[] = _("COST/");
static const u8 sText_Dash[] = _("-");
static const u8 sText_Colorless[] = _("C");

static const u8 sEnergyLabels[NUM_ENERGY_TYPES][3] = {
    [ENERGY_GRASS]     = _("G"),
    [ENERGY_FIRE]      = _("F"),
    [ENERGY_WATER]     = _("W"),
    [ENERGY_LIGHTNING] = _("L"),
    [ENERGY_PSYCHIC]   = _("P"),
    [ENERGY_FIGHTING]  = _("Ft"),
    [ENERGY_DARKNESS]  = _("D"),
    [ENERGY_METAL]     = _("M"),
    [ENERGY_COLORLESS] = _("C"),
};

static void FormatTcgAttackCost(const struct TcgAttackCost *cost, u8 *dst)
{
    u8 *ptr = dst;
    bool8 hasAny = FALSE;

    for (u32 t = 0; t < NUM_ENERGY_TYPES; t++)
    {
        if (cost->energyCount[t] > 0)
        {
            if (hasAny)
                *(ptr)++ = CHAR_PLUS;
            ConvertIntToDecimalStringN(ptr, cost->energyCount[t], STR_CONV_MODE_LEFT_ALIGN, 1);
            ptr += StringLength(ptr);
            ptr = StringCopy(ptr, sEnergyLabels[t]);
            hasAny = TRUE;
        }
    }

    if (!hasAny)
        StringCopy(dst, sText_Free);
    else
        *ptr = EOS;
}

static void MoveSelectionDisplayPPString(enum BattlerId battler)
{
    struct ChooseMoveStruct *moveInfo = (struct ChooseMoveStruct *)(&gBattleResources->bufferA[battler][4]);
    bool8 bench = (sTcgBenchMoveSlot < PARTY_SIZE);
    u8 slot = gMoveSelectionCursor[battler];
    u8 costEnergySlot = 0;
    bool8 puppetMaster = FALSE;
    const struct TcgCardInfo *info = bench
        ? GetTcgCardInfo(GetMonCardId(&gParties[B_TRAINER_PLAYER][sTcgBenchMoveSlot]))
        : TcgPlayer_GetMoveInfo(&costEnergySlot, &puppetMaster);
    enum Move move = bench ? TcgBenchMoveAt(info, slot) : moveInfo->moves[slot];

    (void)puppetMaster;
    (void)costEnergySlot;

    StringCopy(gDisplayedStringBattle, TCG_TEXT_COST_PREFIX);
    u8 *ptr = gDisplayedStringBattle + 5;

    if (move == MOVE_NONE)
    {
        StringCopy(ptr, sText_Dash);
    }
    else if (move == MOVE_RETREAT)
    {
        u8 retreatCost = GetTcgPlayerRetreatCost();
        if (retreatCost > 0)
        {
            ConvertIntToDecimalStringN(ptr, retreatCost, STR_CONV_MODE_LEFT_ALIGN, 1);
            ptr += StringLength(ptr);
            StringCopy(ptr, sText_Colorless);
        }
        else
        {
            StringCopy(ptr, sText_Free);
        }
    }
    else if (move == MOVE_HELPING_HAND)
    {
        StringCopy(ptr, sText_Dash);
    }
    else if (info != NULL && move == info->move1)
    {
        FormatTcgAttackCost(&info->move1Cost, ptr);
    }
    else if (info != NULL && move == info->move2)
    {
        FormatTcgAttackCost(&info->move2Cost, ptr);
    }
    else
    {
        StringCopy(ptr, sText_Free);
    }

    BattlePutTextOnWindow(gDisplayedStringBattle, B_WIN_PP);
}

static void MoveSelectionDisplayPPNumber(enum BattlerId battler)
{
    MoveSelectionDisplayPPString(battler);
    gDisplayedStringBattle[0] = EOS;
    BattlePutTextOnWindow(gDisplayedStringBattle, B_WIN_PP_REMAINING);
}

static void MoveSelectionDisplayMoveType(enum BattlerId battler)
{
    struct ChooseMoveStruct *moveInfo = (struct ChooseMoveStruct *)(&gBattleResources->bufferA[battler][4]);
    bool8 bench = (sTcgBenchMoveSlot < PARTY_SIZE);
    u8 slot = gMoveSelectionCursor[battler];
    u8 costEnergySlot = 0;
    bool8 puppetMaster = FALSE;
    const struct TcgCardInfo *info = bench
        ? GetTcgCardInfo(GetMonCardId(&gParties[B_TRAINER_PLAYER][sTcgBenchMoveSlot]))
        : TcgPlayer_GetMoveInfo(&costEnergySlot, &puppetMaster);
    enum Move move = bench ? TcgBenchMoveAt(info, slot) : moveInfo->moves[slot];
    u32 dmg = 0;

    (void)puppetMaster;
    (void)costEnergySlot;

    if (info != NULL && move != MOVE_RETREAT && move != MOVE_NONE)
    {
        if (move == info->move1)
            dmg = info->move1Damage;
        else if (move == info->move2)
            dmg = info->move2Damage;
    }

    if (dmg > 0)
    {
        u8 *ptr = ConvertIntToDecimalStringN(gDisplayedStringBattle, dmg, STR_CONV_MODE_LEFT_ALIGN, 3);
        StringCopy(ptr, TCG_TEXT_DAMAGE_SUFFIX);
    }
    else
    {
        StringCopy(gDisplayedStringBattle, sText_Dash);
    }

    BattlePutTextOnWindow(gDisplayedStringBattle, B_WIN_MOVE_TYPE);
}

static void TryMoveSelectionDisplayMoveDescription(enum BattlerId battler)
{
    if (!B_SHOW_MOVE_DESCRIPTION)
        return;

    if (gBattleStruct->descriptionSubmenu)
        MoveSelectionDisplayMoveDescription(battler);
}

static void MoveSelectionDisplayMoveDescription(enum BattlerId battler)
{
    struct ChooseMoveStruct *moveInfo = (struct ChooseMoveStruct*)(&gBattleResources->bufferA[battler][4]);
    bool8 bench = (sTcgBenchMoveSlot < PARTY_SIZE);
    u8 slot = gMoveSelectionCursor[battler];
    u8 costEnergySlot = 0;
    bool8 puppetMaster = FALSE;
    const struct TcgCardInfo *info = bench
        ? GetTcgCardInfo(GetMonCardId(&gParties[B_TRAINER_PLAYER][sTcgBenchMoveSlot]))
        : TcgPlayer_GetMoveInfo(&costEnergySlot, &puppetMaster);
    enum Move move = bench ? TcgBenchMoveAt(info, slot) : moveInfo->moves[slot];
    u16 pwr = GetMovePower(move);
    u16 acc = GetMoveAccuracy(move);
    enum DamageCategory cat = GetBattleMoveCategory(move);
    const u8 *desc = GetMoveDescription(move);

    (void)costEnergySlot;
    (void)puppetMaster;

    if (move == MOVE_RETREAT)
    {
        pwr = 0;
        acc = 0;
        desc = COMPOUND_STRING("Switch Active POKéMON with\na Bench POKéMON.");
    }
    else if (info != NULL && move != MOVE_NONE)
    {
        bool8 hasPower = (info->pokemonPowerId != 0);
        u8 move1Slot = hasPower ? 1 : 0;
        u8 move2Slot = hasPower ? 2 : 1;

        // Map the cursor slot to the card's actual layout. A card with a
        // Pokemon Power uses slot 0 for the Power, slot 1 for move 1 and slot
        // 2 for move 2; a card without a Power uses slots 0 and 1 for its two
        // attacks. The move-ID checks keep Puppet Master-style cards correct
        // if their projected move list does not follow that layout.
        if (slot == 0 && hasPower)
        {
            pwr = 0;
            if (info->powerDescription != NULL && info->powerDescription[0] != EOS)
                desc = info->powerDescription;
        }
        else if (slot == move1Slot || move == info->move1)
        {
            pwr = info->move1Damage;
            if (info->move1Description != NULL && info->move1Description[0] != EOS)
                desc = info->move1Description;
        }
        else if (slot == move2Slot || move == info->move2)
        {
            pwr = info->move2Damage;
            if (info->move2Description != NULL && info->move2Description[0] != EOS)
                desc = info->move2Description;
        }
    }

    u8 pwr_num[3], acc_num[3];
    u8 cat_desc[7] = _("CAT: ");
    u8 pwr_desc[7] = _("DMG: ");
    u8 acc_desc[7] = _("ACC: ");
    u8 cat_start[] = _("{CLEAR_TO 3}");
    u8 pwr_start[] = _("{CLEAR_TO 56}");
    u8 acc_start[] = _("{CLEAR_TO 108}");
    LoadMessageBoxAndBorderGfx();
    DrawStdWindowFrame(B_WIN_MOVE_DESCRIPTION, FALSE);
    if (pwr == 0)
        StringCopy(pwr_num, gText_BattleSwitchWhich5);
    else
        ConvertIntToDecimalStringN(pwr_num, pwr, STR_CONV_MODE_LEFT_ALIGN, 3);
    if (acc < 2)
        StringCopy(acc_num, gText_BattleSwitchWhich5);
    else
        ConvertIntToDecimalStringN(acc_num, acc, STR_CONV_MODE_LEFT_ALIGN, 3);
    StringCopy(gDisplayedStringBattle, cat_start);
    StringAppend(gDisplayedStringBattle, cat_desc);
    StringAppend(gDisplayedStringBattle, pwr_start);
    StringAppend(gDisplayedStringBattle, pwr_desc);
    StringAppend(gDisplayedStringBattle, pwr_num);
    StringAppend(gDisplayedStringBattle, acc_start);
    StringAppend(gDisplayedStringBattle, acc_desc);
    StringAppend(gDisplayedStringBattle, acc_num);
    u8 *descStart = StringAppend(gDisplayedStringBattle, gText_NewLine);
    u8 *descEnd = StringAppend(gDisplayedStringBattle, desc);
    WrapFontIdToFit(descStart, descEnd, FONT_NORMAL, WindowWidthPx(B_WIN_MOVE_DESCRIPTION));
    BattlePutTextOnWindow(gDisplayedStringBattle, B_WIN_MOVE_DESCRIPTION);

    if (gCategoryIconSpriteId == 0xFF)
        gCategoryIconSpriteId = CreateSprite(&gSpriteTemplate_CategoryIcons, 38, 64, 1);

    StartSpriteAnim(&gSprites[gCategoryIconSpriteId], cat);

    CopyWindowToVram(B_WIN_MOVE_DESCRIPTION, COPYWIN_FULL);
}

void MoveSelectionCreateCursorAt(u8 cursorPosition, u8 baseTileNum)
{
    u16 src[2];
    u8 palette = TcgCursor_GetPalette();
    src[0] = baseTileNum + 1;
    src[1] = baseTileNum + 2;

    CopyToBgTilemapBufferRect_ChangePalette(0, src, 9 * (cursorPosition & 1) + 1, 55 + (cursorPosition & 2), 1, 2, palette);
    CopyBgTilemapBufferToVram(0);
}

void MoveSelectionDestroyCursorAt(u8 cursorPosition)
{
    u16 src[2];
    u8 palette = TcgCursor_GetPalette();
    src[0] = 0x1016;
    src[1] = 0x1016;

    CopyToBgTilemapBufferRect_ChangePalette(0, src, 9 * (cursorPosition & 1) + 1, 55 + (cursorPosition & 2), 1, 2, palette);
    CopyBgTilemapBufferToVram(0);
}

static u8 TcgActionCursorX(u8 cursorPosition)
{
    // The TCG main menu uses the old 7-tile column layout again; the original
    // BG tile arrow sits immediately left of each column.
    return 7 * (cursorPosition & 1) + 16;
}

void ActionSelectionCreateCursorAt(u8 cursorPosition, u8 baseTileNum)
{
    u16 src[2];
    u8 palette = TcgCursor_GetPalette();
    src[0] = 1;
    src[1] = 2;

    // Original BG tile cursor arrow, with the white-background TCG palette.
    CopyToBgTilemapBufferRect_ChangePalette(0, src, TcgActionCursorX(cursorPosition), 35 + (cursorPosition & 2), 1, 2, palette);
    CopyBgTilemapBufferToVram(0);
}

void ActionSelectionDestroyCursorAt(u8 cursorPosition)
{
    u16 src[2];
    u8 palette = TcgCursor_GetPalette();
    src[0] = 0x1016;
    src[1] = 0x1016;

    CopyToBgTilemapBufferRect_ChangePalette(0, src, TcgActionCursorX(cursorPosition), 35 + (cursorPosition & 2), 1, 2, palette);
    CopyBgTilemapBufferToVram(0);
}

void CB2_SetUpReshowBattleScreenAfterMenu(void)
{
    SetMainCallback2(ReshowBattleScreenAfterMenu);
}

void CB2_SetUpReshowBattleScreenAfterMenu2(void)
{
    SetMainCallback2(ReshowBattleScreenAfterMenu);
}

static void PrintLinkStandbyMsg(void)
{
    if (gBattleTypeFlags & BATTLE_TYPE_LINK)
    {
        gBattle_BG0_X = 0;
        gBattle_BG0_Y = 0;
        BattlePutTextOnWindow(gText_LinkStandby, B_WIN_MSG);
    }
}

static void PlayerHandleLoadMonSprite(enum BattlerId battler)
{
    BattleLoadMonSpriteGfx(GetBattlerMon(battler), battler);
    gSprites[gBattlerSpriteIds[battler]].oam.paletteNum = battler;
    gBattlerControllerFuncs[battler] = CompleteOnBattlerSpritePosX_0;
}

enum TrainerPicID LinkPlayerGetTrainerPicId(u32 multiplayerId)
{
    u8 gender = gLinkPlayers[multiplayerId].gender;
    enum GameVersion version = gLinkPlayers[multiplayerId].version & 0xFF;

    return GetPlayerTrainerPic(gender, version);
}

static enum TrainerPicID PlayerGetTrainerBackPicId(void)
{
    enum TrainerPicID trainerPicId;

    if (gBattleTypeFlags & BATTLE_TYPE_LINK)
        trainerPicId = LinkPlayerGetTrainerPicId(GetMultiplayerId());
    else
        trainerPicId = GetPlayerTrainerPic(gSaveBlock2Ptr->playerGender, GAME_VERSION);

    return trainerPicId;
}

// In emerald it's possible to have a tag battle in the battle frontier facilities with AI
// which use the front sprite for both the player and the partner as opposed to any other battles (including the one with Steven)
// that use an animated back pic.
static void PlayerHandleDrawTrainerPic(enum BattlerId battler)
{
    bool32 isFrontPic;
    s16 xPos, yPos;
    enum TrainerPicID trainerPicId;

    if (TESTING)
    {
        trainerPicId = TRAINER_PIC_BRENDAN;
        if (gBattleTypeFlags & BATTLE_TYPE_INGAME_PARTNER)
            xPos = 32;
        else
            xPos = 80;
        yPos = (8 - GetTrainerBackPicCoords(trainerPicId)->size) * 4 + 80;
    }
    else
    {
        trainerPicId = PlayerGetTrainerBackPicId();

        if (gBattleTypeFlags & BATTLE_TYPE_MULTI)
        {
            if ((GetBattlerPosition(battler) & BIT_FLANK) != B_FLANK_LEFT) // Second mon, on the right.
                xPos = 90;
            else // First mon, on the left.
                xPos = 32;

            if (gBattleTypeFlags & BATTLE_TYPE_INGAME_PARTNER && gPartnerTrainerId < TRAINER_PARTNER(PARTNER_NONE))
            {
                xPos = 90;
                yPos = 80;
            }
            else
            {
                yPos = (8 - GetTrainerBackPicCoords(trainerPicId)->size) * 4 + 80;
            }
        }
        else
        {
            xPos = 80;
            yPos = (8 - GetTrainerBackPicCoords(trainerPicId)->size) * 4 + 80;
        }
    }

    // Use front pic table for any tag battles unless your partner is Steven or a custom partner.
    if (gBattleTypeFlags & BATTLE_TYPE_INGAME_PARTNER && gPartnerTrainerId < TRAINER_PARTNER(PARTNER_NONE))
    {
        trainerPicId = PlayerGenderToFrontTrainerPicId(gSaveBlock2Ptr->playerGender);
        isFrontPic = TRUE;
    }
    else // Use back pic in all the other usual circumstances.
    {
        isFrontPic = FALSE;
    }

    BtlController_HandleDrawTrainerPic(battler, trainerPicId, isFrontPic, xPos, yPos, -1);
}

static void PlayerHandleTrainerSlide(enum BattlerId battler)
{
    enum TrainerPicID trainerPicId = PlayerGetTrainerBackPicId();
    BtlController_HandleTrainerSlide(battler, trainerPicId);
}

static void PlayerHandleTrainerSlideBack(enum BattlerId battler)
{
    BtlController_HandleTrainerSlideBack(battler, 50, TRUE);
}

static void PlayerHandlePaletteFade(enum BattlerId battler)
{
    BeginNormalPaletteFade(PALETTES_ALL, 2, 0, 16, RGB_BLACK);
    BtlController_Complete(battler);
}

static void PlayerHandlePause(enum BattlerId battler)
{
    u8 timer = gBattleResources->bufferA[battler][1];

    while (timer != 0)
        timer--;

    BtlController_Complete(battler);
}

static void HandleChooseActionAfterDma3(enum BattlerId battler)
{
    if (!IsDma3ManagerBusyWithBgCopy())
    {
        if (!TcgUi_IsSuspended())
        {
            gBattle_BG0_X = 0;
            gBattle_BG0_Y = DISPLAY_HEIGHT;
        }
        if (gBattleStruct->aiDelayTimer != 0)
        {
            if (DEBUG_AI_DELAY_TIMER)
            {
                static const u8 sFramesText[] = _(" frames thinking\n");
                static const u8 sCyclesText[] = _(" cycles");
                ConvertIntToDecimalStringN(gDisplayedStringBattle, gBattleStruct->aiDelayFrames, STR_CONV_MODE_RIGHT_ALIGN, 3);
                u8* end = StringAppend(gDisplayedStringBattle, sFramesText);
                ConvertIntToDecimalStringN(end, gBattleStruct->aiDelayCycles, STR_CONV_MODE_RIGHT_ALIGN, 8);
                // Clear old result once read out
                gBattleStruct->aiDelayCycles = 0;
                StringAppend(gDisplayedStringBattle, sCyclesText);
                BattlePutTextOnWindow(gDisplayedStringBattle, B_WIN_ACTION_PROMPT);
            }
            gBattleStruct->aiDelayTimer = 0;
            gBattleStruct->aiDelayFrames = 0;
        }

        if (sTcgMainActionMenu)
            TcgPlayer_ShowMainPrompt(battler);

        TcgPlayerFlow_EndWatch();
        gBattlerControllerFuncs[battler] = HandleInputChooseAction;
    }
}

// H3.72: no Prize text is shown. The counters still reset so the internal
// prize race and the vanilla victory handler remain authoritative.
static void Tcg_ClearPrizeCounters(void)
{
    gTcgBattleState.pendingPlayerPrizes = 0;
    gTcgBattleState.pendingOpponentPrizes = 0;
    gTcgBattleState.pendingPlayerAllPrizes = FALSE;
    gTcgBattleState.pendingOpponentAllPrizes = FALSE;
}

static void Task_TcgTurnStartMessage(u8 taskId)
{
    s16 *data = gTasks[taskId].data;
    enum BattlerId battler = data[2];
    u8 line[64];
    bool8 showGeneratedEnergy = FALSE;

    switch (data[0])
    {
    case 0:
        TcgPlayerFlow_SetStage(TCG_FLOW_STAGE_MESSAGE);
        // The turn banner is queued by PlayerHandleChooseAction() before
        // TcgTurn_Begin() queues the draw line, so this wait covers both.
        if (TcgMessage_IsBusy())
            return;

        Tcg_ClearPrizeCounters();
        if (gBattleTurnCounter == 0 && gTcgBattleState.firstTurnFirstPlayer)
        {
            StringCopy(line, TCG_TEXT_TURN1_NO_ENERGY_MSG);
        }
        else if (gTcgBattleState.lastGeneratedEnergyType[B_SIDE_PLAYER] < NUM_ENERGY_TYPES)
        {
            u8 *ptr = StringCopy(line, TCG_TEXT_ENERGY_GENERATED);
            ptr = StringCopy(ptr, sTcgEnergyNames[gTcgBattleState.lastGeneratedEnergyType[B_SIDE_PLAYER]]);
            ptr = StringCopy(ptr, TCG_TEXT_ENERGY_GENERATED_SUFFIX);
            showGeneratedEnergy = TRUE;
        }
        else
        {
            data[0] = 2;
            break;
        }
        // The rival-first opening means the player's first turn already
        // generates Energy while gBattleTurnCounter is still 0. Drive the
        // animation from the message itself, not from the engine turn number,
        // so that first generated Energy is visible too.
        if (showGeneratedEnergy)
        {
            PlaySE(SE_M_STAT_INCREASE);
            DoBounceEffect(0, BOUNCE_MON, 7, 1);
            TcgEnergy_PlayGenerateAnimation(B_SIDE_PLAYER,
                gTcgBattleState.lastGeneratedEnergyType[B_SIDE_PLAYER]);
        }
        TcgUi_ShowMessageEx(B_WIN_MSG, line, 70);
        data[8] = showGeneratedEnergy;
        data[0] = 1;
        break;
    case 1:
        if (TcgMessage_IsBusy())
            return;
        TcgPlayerFlow_SetStage(TCG_FLOW_STAGE_RUNNING);
        // The generated-Energy animation is queued before its message. Let it
        // actually play (and release the table owner) before opening the next
        // message/menu, otherwise the turn banner can hide it completely.
        if (TcgAnim_IsBusy() || !IsBattleAnimScriptIdle())
        {
            if (++data[7] < 180)
                return;
            data[7] = 0;
        }
        if (data[8])
        {
            data[8] = 0;
            TcgAnim_RestoreBattleLayerForAnimation(TcgEnergy_GetAnimation(
                gTcgBattleState.lastGeneratedEnergyType[B_SIDE_PLAYER]));
        }
        // H3.71: the opponent's Energy attachment is announced during the
        // opponent's own turn. H3.72: no Prize text is emitted here either.
        data[0] = 4;
        break;
    case 4:
        TcgFlow_ReturnToMainMenu(battler);
        DestroyTask(taskId);
        break;
    }
}

static void TcgPlayer_ShowMainPrompt(enum BattlerId battler)
{
    // (main prompt is rebuilt with the action menu; flow watch stays armed
    // until HandleChooseActionAfterDma3 releases it for user input.)
    enum BattlerId partner = GetBattlerAtPosition(B_POSITION_PLAYER_RIGHT);

    gBattle_BG0_X = 0;
    gBattle_BG0_Y = DISPLAY_HEIGHT;

    if (B_SHOW_PARTNER_TARGET && gBattleTypeFlags & BATTLE_TYPE_INGAME_PARTNER && IsBattlerAlive(partner))
    {
        StringCopy(gStringVar1, TCG_TEXT_PARTNER_PREFIX);
        enum Move move = GetBattlerChosenMove(partner);
        StringAppend(gStringVar1, GetMoveName(move));
        enum MoveTarget moveTarget = GetBattlerMoveSelectionTargetType(partner, move);
        if (moveTarget == TARGET_SELECTED || moveTarget == TARGET_SMART)
        {
            if (gAiBattleData->chosenTarget[partner] == B_POSITION_OPPONENT_LEFT)
                StringAppend(gStringVar1, COMPOUND_STRING(" -{UP_ARROW}"));
            else if (gAiBattleData->chosenTarget[partner] == B_POSITION_OPPONENT_RIGHT)
                StringAppend(gStringVar1, COMPOUND_STRING(" {UP_ARROW}-"));
            else if (gAiBattleData->chosenTarget[partner] == B_POSITION_PLAYER_LEFT)
                StringAppend(gStringVar1, COMPOUND_STRING(" {DOWN_ARROW}-"));
            else if (gAiBattleData->chosenTarget[partner] == B_POSITION_PLAYER_RIGHT)
                StringAppend(gStringVar1, COMPOUND_STRING(" -{DOWN_ARROW}"));
        }
        else if (moveTarget == TARGET_USER_AND_ALLY)
        {
            StringAppend(gStringVar1, COMPOUND_STRING(" {DOWN_ARROW}{DOWN_ARROW}"));
        }
        else if (moveTarget == TARGET_BOTH)
        {
            StringAppend(gStringVar1, COMPOUND_STRING(" {UP_ARROW}{UP_ARROW}"));
        }
        else if (moveTarget == TARGET_FOES_AND_ALLY)
        {
            StringAppend(gStringVar1, COMPOUND_STRING(" {V_D_ARROW}{UP_ARROW}"));
        }
        else if (moveTarget == TARGET_ALL_BATTLERS || moveTarget == TARGET_FIELD)
        {
            StringAppend(gStringVar1, COMPOUND_STRING(" {V_D_ARROW}{V_D_ARROW}"));
        }
        TcgMessage_Print(B_WIN_ACTION_PROMPT, gStringVar1);
        return;
    }

    StringCopy(gStringVar4, TCG_TEXT_WHAT_WILL);
    StringAppend(gStringVar4, gSaveBlock2Ptr->playerName);
    StringAppend(gStringVar4, TCG_TEXT_DO);
    TcgMessage_Print(B_WIN_ACTION_PROMPT, gStringVar4);
}

// H3.85: no Power, Trainer or item may leave a move command behind. A stale
// gChosenMoveByBattler / bufferB move index made the next FIGHT press execute
// an unrelated card attack (for example Giant Tail) before the move menu.
static void TcgPlayer_ClearPendingMoveCommand(enum BattlerId battler)
{
    if (battler >= MAX_BATTLERS_COUNT)
        return;

    gChosenMoveByBattler[battler] = MOVE_NONE;
    gCurrentMove = MOVE_NONE;
    gMoveSelectionCursor[battler] = 0;
    if (gBattleStruct != NULL)
        gBattleStruct->chosenMovePositions[battler] = 0;
    // H3.89b: do not rewrite bufferB here. The engine and the faint/switch-in
    // script still use the pending action handshake; clearing it in the common
    // menu-return path broke the post-KO promotion confirm.
}

static void TcgFlow_ReturnToMainMenu(enum BattlerId battler)
{
    // Single return point from every TCG submenu/target/Trainer task. The
    // caller owns and destroys its own task; this function only normalizes the
    // presentation and hands control back to the action-menu controller.
    TcgPlayer_HideMoveSelectionUi();
    TcgBenchUi_HideSelection();
    TcgBenchUi_HideActionCursor();
    gTcgBattleState.fieldTargetBlinkState = 0;
    // Menus tear the battle screen down and leave the Active healthbox
    // invisible. Every return path (Hand/Bag/PC cancel included) must restore
    // it before the bench pairing can become visible again.
    for (u8 b = 0; b < gBattlersCount; b++)
    {
        if (gHealthboxSpriteIds[b] < MAX_SPRITES
         && gSprites[gHealthboxSpriteIds[b]].inUse
         && IsBattlerAlive(b)
         && (GetBattlerSide(b) == B_SIDE_PLAYER || gTcgBattleState.opponentActiveRevealed))
            SetHealthboxSpriteVisible(gHealthboxSpriteIds[b]);
    }
    UpdateTcgBenchHealthboxes();
    TcgPlayerFlow_EndWatch();
    PlayerHandleChooseAction(battler);
}

static void PlayerHandleChooseAction(enum BattlerId battler)
{
    s32 i;

    // The opening Active is placed by BATTLE_INTRO_STATE_TCG_CHOOSE_ACTIVE.
    // A stale CHOOSE_ACTIVE after placement is normalized; a live opening
    // choice restarts the hand fade instead of returning from a controller
    // callback without programming gBattlerControllerFuncs (H4.2).
#if defined(TCG_DEBUG_ASSERTS)
    assertf(gTcgBattleState.phase == TCG_PHASE_BATTLE
         || !gTcgBattleState.activeMonPlaced,
            "TCG action menu reached during the opening Active choice");
#endif
    if (gTcgBattleState.phase == TCG_PHASE_CHOOSE_ACTIVE
     || (gTcgBattleState.phase == TCG_PHASE_INTRO && !gTcgBattleState.activeMonPlaced))
    {
        if (gTcgBattleState.activeMonPlaced)
        {
            gTcgBattleState.phase = TCG_PHASE_BATTLE;
        }
        else
        {
            gBattlerControllerFuncs[battler] = PlayerHandleChooseAction;
            TcgPlayerFlow_BeginWatch(TCG_FLOW_WAIT_INTRO_HAND, battler, TCG_FLOW_STAGE_MESSAGE);
            if (!sPlayerInitialHandOpening && !gPaletteFade.active)
                gTcgBattleState.phase = TCG_PHASE_INTRO;
            PlayerOpenInitialActiveHand(battler);
            return;
        }
    }

    if (TcgPromotion_IsPending())
    {
        // A pending KO promotion owns the player input. Build the Bench
        // selector instead of the normal action menu.
        if (TcgPlayer_StartFaintPromotionSelection())
            return;

        // Pending side gone stale or no legal Bench: resolve the faint state
        // deterministically instead of spinning on the same action command.
        gTcgBattleState.pendingPromotionSide = 0xFF;
        TcgHandleDirectFaints();
        if (gBattleOutcome != 0)
        {
            TcgPlayerFlow_EndWatch();
            BtlController_EmitTwoReturnValues(battler, B_COMM_TO_ENGINE, B_ACTION_NOTHING_FAINTED, 0);
            BtlController_Complete(battler);
        }
        else
        {
            gBattlerControllerFuncs[battler] = PlayerHandleChooseAction;
        }
        return;
    }

    // H3.89b: clear stale move state only when the normal action menu is
    // actually built. Doing it in the shared menu-return path ran during the
    // KO promotion selector and broke the promotion confirm.
    TcgPlayer_ClearPendingMoveCommand(battler);

    // TCG Pocket alternates turns. The inactive side simply passes.
    if (!TcgTurn_IsActiveSide(B_SIDE_PLAYER))
    {
        TcgPlayerFlow_EndWatch();
        BtlController_EmitTwoReturnValues(battler, B_COMM_TO_ENGINE, B_ACTION_NOTHING_FAINTED, 0);
        BtlController_Complete(battler);
        return;
    }

    // An opponent Trainer sequence or message must finish before the player
    // menu is built. Retry next frame instead of opening a concurrent menu.
    // The watchdog owns recovery if TcgTurn_IsBusy() is left set without a
    // live task/message/animation owner.
    if (TcgTurn_IsBusy() || TcgMessage_IsBusy())
    {
        gBattlerControllerFuncs[battler] = PlayerHandleChooseAction;
        TcgPlayerFlow_BeginWatch(TCG_FLOW_WAIT_ACTION_MENU, battler,
            TcgMessage_IsBusy() ? TCG_FLOW_STAGE_MESSAGE : TCG_FLOW_STAGE_RUNNING);
        return;
    }

    // Show the turn banner and the Energy Zone / opponent attachment as their
    // own sequential messages before the action menu. H3.71: the banner must
    // be queued before TcgTurn_Begin() (which queues the draw line) so every
    // turn reads "<side>'s turn!" -> "<side> drew 1 card!".
    bool8 turnWillStart = !gTcgBattleState.turnStarted;
    bool8 turnJustStarted;

    if (turnWillStart)
        TcgTurn_ShowBanner(B_SIDE_PLAYER);
    turnJustStarted = TcgTurn_Begin(B_SIDE_PLAYER);
    if (turnJustStarted)
    {
        u8 task;

        task = CreateTask(Task_TcgTurnStartMessage, 1);
        if (task < NUM_TASKS && gTasks[task].isActive && gTasks[task].func == Task_TcgTurnStartMessage)
        {
            gBattlerControllerFuncs[battler] = BattleControllerDummy;
            gTasks[task].data[0] = 0;
            gTasks[task].data[1] = 0;
            gTasks[task].data[2] = battler;
            TcgPlayerFlow_BeginWatch(TCG_FLOW_WAIT_TURN_START, battler, TCG_FLOW_STAGE_MESSAGE);
            return;
        }
        // Task table exhausted: drop the optional banner/messages so the duel
        // cannot softlock, then continue to the action menu.
        TcgMessage_Reset();
    }

    gBattlerControllerFuncs[battler] = HandleChooseActionAfterDma3;
    TcgPlayerFlow_BeginWatch(TCG_FLOW_WAIT_ACTION_MENU, battler, TCG_FLOW_STAGE_RUNNING);
    BattleTv_ClearExplosionFaintCause();
    TcgBenchUi_HideSelection();
    sTcgMainActionMenu = TRUE;

    // Put BG0 on the action-menu row before drawing the cursor so the arrow is
    // never created while the message box scroll is still active.
    if (!TcgUi_IsSuspended())
    {
        gBattle_BG0_X = 0;
        gBattle_BG0_Y = DISPLAY_HEIGHT;
    }
    TcgMessage_Show(B_WIN_ACTION_MENU, TCG_TEXT_ACTION_MENU_MAIN);

    for (i = 0; i < 4; i++)
        ActionSelectionDestroyCursorAt(i);

    TryRestoreLastUsedBall();
    ActionSelectionCreateCursorAt(gActionSelectionCursor[battler], 0);
    TcgPlayer_ShowMainPrompt(battler);
}

static void PlayerHandleYesNoBox(enum BattlerId battler)
{
    if (IsOnPlayerSide(battler))
    {
        // Keep the bench group behind BG0 (the Yes/No window) without pushing
        // it behind the BG2/BG3 battlefield layers.
        TcgBench_SetGroupPriority(1);
        HandleBattleWindow(YESNOBOX_X_Y, 0);
        BattlePutTextOnWindow(gText_BattleYesNoChoice, B_WIN_YESNO);
        gMultiUsePlayerCursor = 1;
        BattleCreateYesNoCursorAt(1);
        gBattlerControllerFuncs[battler] = PlayerHandleYesNoInput;
    }
    else
    {
        BtlController_Complete(battler);
    }
}

void HandleChooseMoveAfterDma3(enum BattlerId battler)
{
    if (!IsDma3ManagerBusyWithBgCopy())
    {
        if (!TcgUi_IsSuspended())
        {
            gBattle_BG0_X = 0;
            gBattle_BG0_Y = DISPLAY_HEIGHT * 2;
        }
        gBattlerControllerFuncs[battler] = HandleInputChooseMove;
    }
}

// arenaMindPoints is used here as a placeholder for a timer.

static void PlayerChooseMoveInBattlePalace(enum BattlerId battler)
{
    if (--gBattleStruct->arenaMindPoints[battler] == 0)
    {
        gBattlePalaceMoveSelectionRngValue = gRngValue;
        BtlController_EmitTwoReturnValues(battler, B_COMM_TO_ENGINE, B_ACTION_EXEC_SCRIPT, ChooseMoveAndTargetInBattlePalace(battler));
        BtlController_Complete(battler);
    }
}

void PlayerHandleChooseMove(enum BattlerId battler)
{
    if (gBattleTypeFlags & BATTLE_TYPE_PALACE)
    {
        gBattleStruct->arenaMindPoints[battler] = 8;
        gBattlerControllerFuncs[battler] = PlayerChooseMoveInBattlePalace;
    }
    else
    {
        struct ChooseMoveStruct *moveInfo = (struct ChooseMoveStruct *)(&gBattleResources->bufferA[battler][4]);

        sTcgBenchMoveSlot = 0xFF;
        sTcgMoveSelectionLock = 2;
        gMoveSelectionCursor[battler] = 0;
        gChosenMoveByBattler[battler] = MOVE_NONE;
        gCurrentMove = MOVE_NONE;
        InitMoveSelectionsVarsAndStrings(battler);
        gBattleStruct->gimmick.playerSelect = FALSE;
        TryToAddMoveInfoWindow();

        AssignUsableZMoves(battler, moveInfo->moves);
        gBattleStruct->zmove.viable = (gBattleStruct->zmove.possibleZMoves[battler] & (1u << gMoveSelectionCursor[battler])) != 0;

        if (!IsGimmickTriggerSpriteActive())
            gBattleStruct->gimmick.triggerSpriteId = 0xFF;
        else if (!IsGimmickTriggerSpriteMatchingBattler(battler))
            DestroyGimmickTriggerSprite();
        if (!(gBattleStruct->gimmick.usableGimmick[battler] == GIMMICK_Z_MOVE && !gBattleStruct->zmove.viable))
            CreateGimmickTriggerSprite(battler);

        gBattlerControllerFuncs[battler] = HandleChooseMoveAfterDma3;
    }
}

void InitMoveSelectionsVarsAndStrings(enum BattlerId battler)
{
    LoadTypeIcons(battler);
    MoveSelectionDisplayMoveNames(battler);
    gMultiUsePlayerCursor = 0xFF;
    MoveSelectionCreateCursorAt(gMoveSelectionCursor[battler], 0);
    if (B_SHOW_EFFECTIVENESS)
        MoveSelectionDisplayMoveEffectiveness(CheckTargetTypeEffectiveness(battler), battler);
    else
        MoveSelectionDisplayPPString(battler);
    MoveSelectionDisplayPPNumber(battler);
    MoveSelectionDisplayMoveType(battler);
}

static void PlayerHandleChooseItem(enum BattlerId battler)
{
    s32 i;

    BeginNormalPaletteFade(PALETTES_ALL, 0, 0, 0x10, RGB_BLACK);
    gBattlerControllerFuncs[battler] = OpenBagAndChooseItem;
    gBattlerInMenuId = battler;

    for (i = 0; i < ARRAY_COUNT(gBattlePartyCurrentOrder); i++)
        gBattlePartyCurrentOrder[i] = gBattleResources->bufferA[battler][1 + i];
}

static void PlayerHandleChoosePokemon(enum BattlerId battler)
{
    s32 i;

    for (i = 0; i < ARRAY_COUNT(gBattlePartyCurrentOrder); i++)
        gBattlePartyCurrentOrder[i] = gBattleResources->bufferA[battler][4 + i];

    memcpy(gBattleStruct->battlerPartyOrders[battler], gBattlePartyCurrentOrder, sizeof(gBattlePartyCurrentOrder));

    if (gBattleTypeFlags & BATTLE_TYPE_ARENA && gBattleResources->bufferA[battler][1] != PARTY_ACTION_CANT_SWITCH
        && gBattleResources->bufferA[battler][1] != PARTY_ACTION_CHOOSE_FAINTED_MON
        && gBattleResources->bufferA[battler][1] != PARTY_ACTION_SEND_MON_TO_BOX)
    {
        BtlController_EmitChosenMonReturnValue(battler, B_COMM_TO_ENGINE, gBattlerPartyIndexes[battler] + 1, gBattlePartyCurrentOrder);
        BtlController_Complete(battler);
    }
    else
    {
        gBattleControllerData[battler] = CreateTask(TaskDummy, 0xFF);
        if (gBattleControllerData[battler] >= NUM_TASKS
         || gTasks[gBattleControllerData[battler]].func != TaskDummy)
        {
            // No task slot: keep the current Pokémon instead of writing
            // through task 0 or opening a party menu without controller data.
            BtlController_EmitChosenMonReturnValue(battler, B_COMM_TO_ENGINE,
                gBattlerPartyIndexes[battler] + 1, gBattlePartyCurrentOrder);
            BtlController_Complete(battler);
            return;
        }
        gTasks[gBattleControllerData[battler]].data[0] = gBattleResources->bufferA[battler][1];
        *(&gBattleStruct->battlerPreventingSwitchout) = gBattleResources->bufferA[battler][8];
        *(&gBattleStruct->prevSelectedPartySlot) = gBattleResources->bufferA[battler][2];
        *(&gBattleStruct->abilityPreventingSwitchout) = (gBattleResources->bufferA[battler][3] & 0xFF) | (gBattleResources->bufferA[battler][7] << 8);
        BeginNormalPaletteFade(PALETTES_ALL, 0, 0, 0x10, RGB_BLACK);
        gBattlerControllerFuncs[battler] = OpenPartyMenuToChooseMon;
        gBattlerInMenuId = battler;
    }
}

static void PlayerHandleCmd23(enum BattlerId battler)
{
    BattleStopLowHpSound();
    BeginNormalPaletteFade(PALETTES_ALL, 2, 0, 16, RGB_BLACK);
    BtlController_Complete(battler);
}

void PlayerHandleExpUpdate(enum BattlerId battler)
{
    u8 monId = gBattleResources->bufferA[battler][1];
    s32 taskId, expPointsToGive;

    if (GetMonData(&gParties[B_TRAINER_PLAYER][monId], MON_DATA_LEVEL) >= MAX_LEVEL)
    {
        BtlController_Complete(battler);
    }
    else
    {
        LoadBattleBarGfx(1);
        expPointsToGive = T1_READ_32(&gBattleResources->bufferA[battler][2]);
        taskId = CreateTask(Task_GiveExpToMon, 10);
        if (taskId >= NUM_TASKS || gTasks[taskId].func != Task_GiveExpToMon)
        {
            // Skip the EXP animation rather than corrupting task 0.
            BtlController_Complete(battler);
            return;
        }
        gTasks[taskId].tExpTask_monId = monId;
        gTasks[taskId].tExpTask_gainedExp_1 = expPointsToGive;
        gTasks[taskId].tExpTask_gainedExp_2 = expPointsToGive >> 16;
        gTasks[taskId].tExpTask_battler = battler;
        gBattlerControllerFuncs[battler] = BattleControllerDummy;
    }
}

#undef tExpTask_monId
#undef tExpTask_battler
#undef tExpTask_gainedExp_1
#undef tExpTask_gainedExp_2
#undef tExpTask_frames

static void PlayerHandleStatusXor(enum BattlerId battler)
{
    u32 val = GetMonData(GetBattlerMon(battler), MON_DATA_STATUS) ^ gBattleResources->bufferA[battler][1];

    SetMonData(GetBattlerMon(battler), MON_DATA_STATUS, &val);
    BtlController_Complete(battler);
}

static void PlayerHandleDMA3Transfer(enum BattlerId battler)
{
    u32 dstArg = gBattleResources->bufferA[battler][1]
            | (gBattleResources->bufferA[battler][2] << 8)
            | (gBattleResources->bufferA[battler][3] << 16)
            | (gBattleResources->bufferA[battler][4] << 24);
    u16 sizeArg = gBattleResources->bufferA[battler][5] | (gBattleResources->bufferA[battler][6] << 8);

    DmaCopyLarge16(3, &gBattleResources->bufferA[battler][7], (void *)dstArg, sizeArg, 0x1000);
    BtlController_Complete(battler);
}

static void PlayerHandlePlayBGM(enum BattlerId battler)
{
    PlayBGM(gBattleResources->bufferA[battler][1] | (gBattleResources->bufferA[battler][2] << 8));
    BtlController_Complete(battler);
}

static void PlayerHandleTwoReturnValues(enum BattlerId battler)
{
    BtlController_EmitTwoReturnValues(battler, B_COMM_TO_ENGINE, B_ACTION_USE_MOVE, 0);
    BtlController_Complete(battler);
}

static void PlayerHandleChosenMonReturnValue(enum BattlerId battler)
{
    BtlController_EmitChosenMonReturnValue(battler, B_COMM_TO_ENGINE, 0, NULL);
    BtlController_Complete(battler);
}

static void PlayerHandleOneReturnValue(enum BattlerId battler)
{
    BtlController_EmitOneReturnValue(battler, B_COMM_TO_ENGINE, 0);
    BtlController_Complete(battler);
}

static void PlayerHandleOneReturnValue_Duplicate(enum BattlerId battler)
{
    BtlController_EmitOneReturnValue_Duplicate(battler, B_COMM_TO_ENGINE, 0);
    BtlController_Complete(battler);
}

static void PlayerHandleIntroTrainerBallThrow(enum BattlerId battler)
{
    enum TrainerPicID trainerPicID = PlayerGetTrainerBackPicId();
    const u16 *trainerPal = GetTrainerBackPicPalette(trainerPicID);
    BtlController_HandleIntroTrainerBallThrow(battler, 0xD6F8, trainerPal, 31, Intro_TryShinyAnimShowHealthbox);
}

static void PlayerHandleDrawPartyStatusSummary(enum BattlerId battler)
{
    BtlController_HandleDrawPartyStatusSummary(battler, B_SIDE_PLAYER, TRUE);
}

static void PlayerHandleEndBounceEffect(enum BattlerId battler)
{
    EndBounceEffect(battler, BOUNCE_HEALTHBOX);
    EndBounceEffect(battler, BOUNCE_MON);
    BtlController_Complete(battler);
}

static void PlayerHandleLinkStandbyMsg(enum BattlerId battler)
{
    RecordedBattle_RecordAllBattlerData(&gBattleResources->bufferA[battler][2]);
    switch (gBattleResources->bufferA[battler][1])
    {
    case LINK_STANDBY_MSG_STOP_BOUNCE:
        PrintLinkStandbyMsg();
        // fall through
    case LINK_STANDBY_STOP_BOUNCE_ONLY:
        EndBounceEffect(battler, BOUNCE_HEALTHBOX);
        EndBounceEffect(battler, BOUNCE_MON);
        break;
    case LINK_STANDBY_MSG_ONLY:
        PrintLinkStandbyMsg();
        break;
    }
    BtlController_Complete(battler);
}

static void PlayerHandleResetActionMoveSelection(enum BattlerId battler)
{
    switch (gBattleResources->bufferA[battler][1])
    {
    case RESET_ACTION_MOVE_SELECTION:
        gActionSelectionCursor[battler] = 0;
        gMoveSelectionCursor[battler] = 0;
        break;
    case RESET_ACTION_SELECTION:
        gActionSelectionCursor[battler] = 0;
        break;
    case RESET_MOVE_SELECTION:
        gMoveSelectionCursor[battler] = 0;
        break;
    }
    BtlController_Complete(battler);
}

static void PlayerHandleEndLinkBattle(enum BattlerId battler)
{
    RecordedBattle_RecordAllBattlerData(&gBattleResources->bufferA[battler][4]);
    gBattleOutcome = gBattleResources->bufferA[battler][1];
    gSaveBlock2Ptr->frontier.disableRecordBattle = gBattleResources->bufferA[battler][2];
    FadeOutMapMusic(5);
    BeginFastPaletteFade(3);
    BtlController_Complete(battler);
    gBattlerControllerFuncs[battler] = SetBattleEndCallbacks;
}

static void Controller_WaitForDebug(enum BattlerId battler)
{
    if (gMain.callback2 == BattleMainCB2 && !gPaletteFade.active)
    {
        BtlController_Complete(battler);
    }
}

static void PlayerHandleBattleDebug(enum BattlerId battler)
{
    BeginNormalPaletteFade(-1, 0, 0, 0x10, 0);
    SetMainCallback2(CB2_BattleDebugMenu);
    gBattlerControllerFuncs[battler] = Controller_WaitForDebug;
}

// Order based numerically, with EFFECTIVENESS_CANNOT_VIEW at 0 to always prioritize any other effectiveness during comparison
enum
{
    EFFECTIVENESS_CANNOT_VIEW,
    EFFECTIVENESS_NO_EFFECT,
    EFFECTIVENESS_MOSTLY_INEFFECTIVE,
    EFFECTIVENESS_NOT_VERY_EFFECTIVE,
    EFFECTIVENESS_NORMAL,
    EFFECTIVENESS_SUPER_EFFECTIVE,
    EFFECTIVENESS_EXTREMELY_EFFECTIVE,
};

static bool32 ShouldShowTypeEffectiveness(u32 targetId)
{
    if (IsGhostBattleWithoutScope())
        return FALSE;

    if (B_SHOW_EFFECTIVENESS == SHOW_EFFECTIVENESS_CAUGHT)
        return GetSetPokedexFlag(SpeciesToNationalPokedexNum(gBattleMons[targetId].species), FLAG_GET_CAUGHT);

    if (B_SHOW_EFFECTIVENESS == SHOW_EFFECTIVENESS_SEEN)
        return GetSetPokedexFlag(SpeciesToNationalPokedexNum(gBattleMons[targetId].species), FLAG_GET_SEEN);

    return TRUE;
}

static u32 CheckTypeEffectiveness(enum BattlerId battlerAtk, enum BattlerId battlerDef)
{
    struct ChooseMoveStruct *moveInfo = (struct ChooseMoveStruct *)(&gBattleResources->bufferA[battlerAtk][4]);
    struct DamageContext ctx = {0};
    ctx.battlerAtk = battlerAtk;
    ctx.battlerDef = battlerDef;
    ctx.move = moveInfo->moves[gMoveSelectionCursor[battlerAtk]];
    ctx.moveType = CheckDynamicMoveType(GetBattlerMon(battlerAtk), ctx.move, battlerAtk, MON_IN_BATTLE);
    ctx.updateFlags = FALSE;
    ctx.weather = GetWeather();
    ctx.terrain = gFieldTimers.terrain;
    ctx.abilities[ctx.battlerAtk] = GetBattlerAbility(battlerAtk);
    ctx.abilities[ctx.battlerDef] = GetBattlerAbility(battlerDef);
    ctx.holdEffects[ctx.battlerAtk] = GetBattlerHoldEffect(battlerAtk);
    ctx.holdEffects[ctx.battlerDef] = GetBattlerHoldEffect(battlerDef);

    uq4_12_t modifier = CalcTypeEffectivenessMultiplier(&ctx);

    if (!ShouldShowTypeEffectiveness(battlerDef))
        return EFFECTIVENESS_CANNOT_VIEW;

    if (modifier == UQ_4_12(0.0))
        return EFFECTIVENESS_NO_EFFECT; // No effect
    else if (modifier <= UQ_4_12(0.25))
        return EFFECTIVENESS_MOSTLY_INEFFECTIVE; // Mostly ineffective
    else if (modifier <= UQ_4_12(0.5))
        return EFFECTIVENESS_NOT_VERY_EFFECTIVE; // Not very effective
    else if (modifier >= UQ_4_12(4.0))
        return EFFECTIVENESS_EXTREMELY_EFFECTIVE; // Extremely effective
    else if (modifier >= UQ_4_12(2.0))
        return EFFECTIVENESS_SUPER_EFFECTIVE; // Super effective
    return EFFECTIVENESS_NORMAL; // Normal effectiveness
}

static u32 CheckTargetTypeEffectiveness(enum BattlerId battler)
{
    enum BattlerId battlerFoe = GetOppositeBattler(battler);
    u32 foeEffectiveness = CheckTypeEffectiveness(battler, battlerFoe);

    if (IsDoubleBattle())
    {
        enum BattlerId partnerFoe = GetPartnerBattler(battlerFoe);
        u32 partnerFoeEffectiveness = CheckTypeEffectiveness(battler, partnerFoe);
        if (!IsBattlerAlive(battlerFoe))
            return partnerFoeEffectiveness;
        if (IsBattlerAlive(battlerFoe) && IsBattlerAlive(partnerFoe)
         && partnerFoeEffectiveness > foeEffectiveness)
            return partnerFoeEffectiveness;
    }
    return foeEffectiveness; // fallthrough for any other circumstance
}

static void MoveSelectionDisplayMoveEffectiveness(u32 foeEffectiveness, enum BattlerId battler)
{
    static const u8 noIcon[] =  _("");
    static const u8 effectiveIcon[] =  _("{CIRCLE_HOLLOW}");
    static const u8 extremeleyEffectiveIcon[] =  _("{STAR}");
    static const u8 superEffectiveIcon[] =  _("{CIRCLE_DOT}");
    static const u8 notVeryEffectiveIcon[] =  _("{TRIANGLE}");
    static const u8 mostlyIneffectiveIcon[] =  _("{TRIANGLE_UPSIDE_DOWN}");
    static const u8 immuneIcon[] =  _("{BIG_MULT_X}");
    struct ChooseMoveStruct *moveInfo = (struct ChooseMoveStruct *)(&gBattleResources->bufferA[battler][4]);
    u8 *txtPtr;

    txtPtr = StringCopy(gDisplayedStringBattle, sText_CostSlash);

    if (!IsBattleMoveStatus(moveInfo->moves[gMoveSelectionCursor[battler]]))
    {
        switch (foeEffectiveness)
        {
        case EFFECTIVENESS_EXTREMELY_EFFECTIVE:
            StringCopy(txtPtr, extremeleyEffectiveIcon);
            break;
        case EFFECTIVENESS_SUPER_EFFECTIVE:
            StringCopy(txtPtr, superEffectiveIcon);
            break;
        case EFFECTIVENESS_NOT_VERY_EFFECTIVE:
            StringCopy(txtPtr, notVeryEffectiveIcon);
            break;
        case EFFECTIVENESS_MOSTLY_INEFFECTIVE:
            StringCopy(txtPtr, mostlyIneffectiveIcon);
            break;
        case EFFECTIVENESS_NO_EFFECT:
            StringCopy(txtPtr, immuneIcon);
            break;
        case EFFECTIVENESS_NORMAL:
            StringCopy(txtPtr, effectiveIcon);
            break;
        default:
        case EFFECTIVENESS_CANNOT_VIEW:
            StringCopy(txtPtr, noIcon);
            break;
        }
    }

    BattlePutTextOnWindow(gDisplayedStringBattle, B_WIN_PP);
}

#if TESTING
bool8 Test_TcgPlayer_IsFieldSelectionOwner(enum BattlerId battler)
{
    return battler < MAX_BATTLERS_COUNT
        && gBattlerControllerFuncs[battler] == Task_HandleFieldSelection;
}

void Test_TcgPlayer_ShowEnergyFightPrompt(enum BattlerId battler)
{
    TcgPlayer_ShowEnergyFightPrompt(battler);
}
#endif
