---@meta

---@class UW_StatListItem_C : UCommonUserWidget
---@field UberGraphFrame FPointerToUberGraphFrame
---@field TotalStat UTextBlock
---@field StatNameText UTextBlock
---@field Shine UImage
---@field SecondAddedText UTextBlock
---@field LevelUpButton UW_MenuButton_Base_C
---@field LazyIcon UCommonLazyImage
---@field HoverState UWidgetAnimation
---@field NormalState UWidgetAnimation
---@field ClickState UWidgetAnimation
---@field FirstAdded int32
---@field SecondAdded int32
---@field Total int32
---@field ShowLevelUp boolean
---@field HasLevelUp boolean
---@field AlwaysSign boolean
---@field HideZeroStat boolean
---@field PlayerState ANG_PlayerState
---@field Attribute FGameplayAttribute
local UW_StatListItem_C = {}

function UW_StatListItem_C:Unhover() end
function UW_StatListItem_C:Hover() end
---@param MyGeometry FGeometry
---@param InFocusEvent FFocusEvent
function UW_StatListItem_C:OnFocusReceived(MyGeometry, InFocusEvent) end
---@param Index boolean
---@param HideZeroStat boolean
function UW_StatListItem_C:InitShowLevelUp(Index, HideZeroStat) end
---@param Index boolean
function UW_StatListItem_C:SetShowLevelUp(Index) end
---@param PlayerState ANG_PlayerState
function UW_StatListItem_C:OnPlayerStateReady_281806734E304F2DF998C2882149F4DF(PlayerState) end
---@param IsDesignTime boolean
function UW_StatListItem_C:PreConstruct(IsDesignTime) end
---@param Button UCommonButtonBase
function UW_StatListItem_C:BndEvt__W_StatListItem_W_MenuButton_Base_K2Node_ComponentBoundEvent_0_CommonButtonBaseClicked__DelegateSignature(Button) end
---@param Value int32
---@param InFirstAdded int32
---@param InSecondAdded int32
---@param AlwaysSign boolean
function UW_StatListItem_C:SetStat(Value, InFirstAdded, InSecondAdded, AlwaysSign) end
---@param OldLevelUps int32
---@param NewLevelUps int32
function UW_StatListItem_C:LevelUpsChanged_Event(OldLevelUps, NewLevelUps) end
function UW_StatListItem_C:ResetWidget() end
function UW_StatListItem_C:Construct() end
function UW_StatListItem_C:Destruct() end
---@param Button UCommonButtonBase
function UW_StatListItem_C:BndEvt__W_StatListItem_LevelUpButton_K2Node_ComponentBoundEvent_1_CommonButtonBaseClicked__DelegateSignature(Button) end
---@param Button UCommonButtonBase
function UW_StatListItem_C:BndEvt__W_StatListItem_LevelUpButton_K2Node_ComponentBoundEvent_2_CommonButtonBaseClicked__DelegateSignature(Button) end
---@param EntryPoint int32
function UW_StatListItem_C:ExecuteUbergraph_W_StatListItem(EntryPoint) end


