---@meta

---@class UW_EndScreen_C : UNG_CommonActivatableWidget
---@field UberGraphFrame FPointerToUberGraphFrame
---@field W_MenuButton_Base_1 UW_MenuButton_Base_C
---@field W_FocusInputShield UW_FocusInputShield_C
---@field W_EndScreenInfoList UW_EndScreenInfoList_C
---@field W_DeathPopup UW_DeathPopup_C
---@field W_BlurOverlay_1 UW_BlurOverlay_C
---@field VictoryTextBlock UTextBlock
---@field VictoryScreen UImage
---@field Title UCommonTextBlock
---@field Image_140 UImage
---@field Image_1 UImage
---@field Image UImage
---@field EndScreenPanel UCanvasPanel
---@field DefeatTextBlock UTextBlock
---@field DefeatScreen UImage
---@field ContinueSwitcher UWidgetSwitcher
---@field CircularThrobber_449 UCircularThrobber
---@field BackgroundImageSwitcher UWidgetSwitcher
---@field FadeIn UWidgetAnimation
---@field Deactivate UWidgetAnimation
---@field WorkingObject UU_EndScreenInfoObject_C
---@field FinishedAnimatingIn boolean
---@field Gate FNG_ReadyUpGateHandle
---@field VictoryState ENG_VictoryState
---@field PlayerStats FNG_RunStats
---@field RunInfo FNG_RunInfo
---@field LoadingScreenVisible boolean
---@field NoLoadingScreenBackup FTimerHandle
local UW_EndScreen_C = {}

---@param W_DeathPopup UW_DeathPopup_C
function UW_EndScreen_C:SequenceEvent__ENTRYPOINTW_EndScreen(W_DeathPopup) end
function UW_EndScreen_C:BP_GetDesiredFocusTarget() end
function UW_EndScreen_C:Finished_76DFE9AD496B14022FB714882165C9C6() end
function UW_EndScreen_C:Finished_45924B9F498EA4BD35E746B57D4A4433() end
function UW_EndScreen_C:Finished_DF8FBB5B450B108952C2D596E1535009() end
---@param W_DeathPopup UW_DeathPopup_C
---@param Instant boolean
function UW_EndScreen_C:W_DeathPopup_Event(W_DeathPopup, Instant) end
function UW_EndScreen_C:HideEndScreen() end
---@param StatName FText
---@param StatValue FText
function UW_EndScreen_C:AddStat(StatName, StatValue) end
function UW_EndScreen_C:BP_OnDeactivated() end
---@param RunStats FNG_RunStats
---@param RunInfo FNG_RunInfo
function UW_EndScreen_C:Init(RunStats, RunInfo) end
---@param IsDesignTime boolean
function UW_EndScreen_C:PreConstruct(IsDesignTime) end
function UW_EndScreen_C:BP_OnActivated() end
function UW_EndScreen_C:Construct() end
---@param Visible boolean
function UW_EndScreen_C:LoadingScreenVisibilityChanged_Event(Visible) end
function UW_EndScreen_C:ResetCloseButtonDoOnce() end
---@param CurrentLevel FNG_LevelLoadingData
function UW_EndScreen_C:OnLevelStarted_Event(CurrentLevel) end
function UW_EndScreen_C:HandleNoLoadingScreenEvent() end
---@param Button UCommonButtonBase
function UW_EndScreen_C:BndEvt__W_EndScreen_W_MenuButton_Base_1_K2Node_ComponentBoundEvent_2_CommonButtonBaseClicked__DelegateSignature(Button) end
---@param Button UCommonButtonBase
function UW_EndScreen_C:BndEvt__W_EndScreen_W_MenuButton_Base_1_K2Node_ComponentBoundEvent_3_CommonButtonBaseClicked__DelegateSignature(Button) end
---@param EntryPoint int32
function UW_EndScreen_C:ExecuteUbergraph_W_EndScreen(EntryPoint) end


