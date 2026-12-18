---@meta

---@class UW_CursePopup_Overview_C : UNG_CommonActivatableWidget
---@field UberGraphFrame FPointerToUberGraphFrame
---@field W_MenuButton_Base UW_MenuButton_Base_C
---@field W_FocusInputShield UW_FocusInputShield_C
---@field W_BlurOverlay UW_BlurOverlay_C
---@field ListView_49 UListView
---@field CanvasPanel_25 UCanvasPanel
---@field Show UWidgetAnimation
---@field Hide UWidgetAnimation
---@field InsideGracePeriod boolean
---@field GracePeriodDuration float
---@field curseAudio UAudioComponent
local UW_CursePopup_Overview_C = {}

function UW_CursePopup_Overview_C:BP_OnHandleBackAction() end
function UW_CursePopup_Overview_C:BP_GetDesiredFocusTarget() end
function UW_CursePopup_Overview_C:Finished_2316E2A44B81ECD0A8974A884FEF7540() end
function UW_CursePopup_Overview_C:Finished_4D69C80C42FB12A4EDC5389C80F11876() end
---@param Button UCommonButtonBase
function UW_CursePopup_Overview_C:BndEvt__W_CursePopup_Overview_W_MenuButton_Base_K2Node_ComponentBoundEvent_0_CommonButtonBaseClicked__DelegateSignature(Button) end
function UW_CursePopup_Overview_C:BP_OnActivated() end
function UW_CursePopup_Overview_C:BP_OnDeactivated() end
---@param IsDesignTime boolean
function UW_CursePopup_Overview_C:PreConstruct(IsDesignTime) end
function UW_CursePopup_Overview_C:ResetState() end
function UW_CursePopup_Overview_C:TryDeactivate() end
---@param Button UCommonButtonBase
function UW_CursePopup_Overview_C:BndEvt__W_CursePopup_Overview_W_MenuButton_Base_K2Node_ComponentBoundEvent_1_CommonButtonBaseClicked__DelegateSignature(Button) end
---@param EntryPoint int32
function UW_CursePopup_Overview_C:ExecuteUbergraph_W_CursePopup_Overview(EntryPoint) end


