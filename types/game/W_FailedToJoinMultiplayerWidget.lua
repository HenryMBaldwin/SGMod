---@meta

---@class UW_FailedToJoinMultiplayerWidget_C : UNG_CommonActivatableWidget
---@field UberGraphFrame FPointerToUberGraphFrame
---@field W_MenuButton_Base UW_MenuButton_Base_C
---@field W_FocusInputShield UW_FocusInputShield_C
---@field W_BlurOverlay UW_BlurOverlay_C
---@field VersionText UTextBlock
---@field RichTextBlock_55 URichTextBlock
---@field Image_217 UImage
---@field Image_59 UImage
---@field ActivatedAt double
---@field MinWaitBeforeClose double
local UW_FailedToJoinMultiplayerWidget_C = {}

function UW_FailedToJoinMultiplayerWidget_C:BP_OnHandleBackAction() end
function UW_FailedToJoinMultiplayerWidget_C:BP_GetDesiredFocusTarget() end
---@param Button UCommonButtonBase
function UW_FailedToJoinMultiplayerWidget_C:BndEvt__NG_FailedToJoinMultiplayerWidget_W_MenuButton_Base_K2Node_ComponentBoundEvent_0_CommonButtonBaseClicked__DelegateSignature(Button) end
function UW_FailedToJoinMultiplayerWidget_C:OnInitialized() end
function UW_FailedToJoinMultiplayerWidget_C:BP_OnActivated() end
---@param EntryPoint int32
function UW_FailedToJoinMultiplayerWidget_C:ExecuteUbergraph_W_FailedToJoinMultiplayerWidget(EntryPoint) end


