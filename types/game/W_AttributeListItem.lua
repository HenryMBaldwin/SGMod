---@meta

---@class UW_AttributeListItem_C : UCommonUserWidget
---@field UberGraphFrame FPointerToUberGraphFrame
---@field ValueText UTextBlock
---@field SuffixText UTextBlock
---@field NameText UTextBlock
---@field DeltaText UTextBlock
---@field DeltaBox USizeBox
---@field Value double
---@field Attribute FGameplayAttribute
---@field Name FText
---@field Suffix FText
---@field SourceTags FGameplayTagContainer
---@field TargetTags FGameplayTagContainer
---@field AttributeAction UNG_WaitAttributeChangedWithTags
---@field UIMultiplier double
---@field MaximumFractionalDigits int32
---@field HightlightColor FLinearColor
---@field DefaultColor FLinearColor
---@field HighlightTimeElapsed double
---@field HighlightDuration double
---@field bClampMin boolean
---@field ClampMin double
---@field bClampMax boolean
---@field ClampMax double
---@field MessageTask UNG_AsyncAction_ListenForMessage
---@field MessageTask2 UNG_AsyncAction_ListenForMessage
---@field HoveredAttribute FGameplayAttribute
---@field ShowDelta boolean
---@field EvaluateWithBase boolean
---@field CustomBase double
local UW_AttributeListItem_C = {}

---@param Value double
---@param Clamped double
function UW_AttributeListItem_C:ClampValue(Value, Clamped) end
---@param Attribute FGameplayAttribute
---@param NewValue float
---@param OldValue float
function UW_AttributeListItem_C:Changed_BEF57C7542FFC482CE85828EC4644AD8(Attribute, NewValue, OldValue) end
---@param Channel FGameplayTag
---@param Attribute FGameplayAttribute
function UW_AttributeListItem_C:OnMessageReceived_E8DCDDB24FFD82447048E9930C05DD72(Channel, Attribute) end
function UW_AttributeListItem_C:Destruct() end
---@param Value double
function UW_AttributeListItem_C:UpdateValue(Value) end
function UW_AttributeListItem_C:Construct() end
---@param IsDesignTime boolean
function UW_AttributeListItem_C:PreConstruct(IsDesignTime) end
---@param MyGeometry FGeometry
---@param InDeltaTime float
function UW_AttributeListItem_C:Tick(MyGeometry, InDeltaTime) end
function UW_AttributeListItem_C:UpdateDeltaText() end
---@param InShowDelta boolean
function UW_AttributeListItem_C:SetShowDelta(InShowDelta) end
---@param EntryPoint int32
function UW_AttributeListItem_C:ExecuteUbergraph_W_AttributeListItem(EntryPoint) end


