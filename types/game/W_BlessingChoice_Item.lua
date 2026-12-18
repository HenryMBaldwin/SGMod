---@meta

---@class UW_BlessingChoice_Item_C : UNG_CommonButtonBase
---@field UberGraphFrame FPointerToUberGraphFrame
---@field W_StatScalingList UW_StatScalingList_C
---@field W_ExpressionsView UW_ExpressionsView_C
---@field W_ConceptList UW_ConceptList_C
---@field Title2 UCommonRichTextBlock
---@field Switcher UWidgetSwitcher
---@field GlowEffect UImage
---@field DescriptionText UCommonRichTextBlock
---@field CardBorderHighlight UImage
---@field CardBorder UImage
---@field CardBackground UImage
---@field AwarenessLockedText UCommonRichTextBlock
---@field AvailabilitySwitcher UWidgetSwitcher
---@field Selected UWidgetAnimation
---@field Unlock UWidgetAnimation
---@field OtherSelected UWidgetAnimation
---@field Item UNG_ItemAsset
---@field MaterialInstance UMaterialInstanceDynamic
---@field IsTargeted boolean
---@field InventoryObject UU_InventoryObject_C
---@field ForceShowConcepts boolean
---@field DisableAnimation boolean
---@field SelectedReceiver UObject
---@field ItemIndex int32
---@field WaitPlayer UNG_AsyncAction_WaitUntilPlayerStateIsReady
---@field HasUnlocked boolean
---@field Parent UW_BlessingChoice_C
---@field TitlePrefix FString
---@field Disabled boolean
---@field ShowAdvanced boolean
---@field AlwaysAllowAdvanced boolean
---@field PrayerTag FGameplayTag
---@field DisabledTint FSlateColor
---@field EnabledTint FSlateColor
local UW_BlessingChoice_Item_C = {}

function UW_BlessingChoice_Item_C:UpdateStatScalingHighlight() end
function UW_BlessingChoice_Item_C:UpdateExpressionsVisibility() end
function UW_BlessingChoice_Item_C:SetDietySpecifics() end
function UW_BlessingChoice_Item_C:PlayBlessingSound() end
UW_BlessingChoice_Item_C['Update Concepts Visibility'] = function(self) end
function UW_BlessingChoice_Item_C:Finished_66690C1B4A6567503D5C63A8CCC1E699() end
---@param bSuccess boolean
function UW_BlessingChoice_Item_C:BP_OnEndEntryDropOperation(bSuccess) end
---@param Operation UDragDropOperation
function UW_BlessingChoice_Item_C:BP_OnEntryDragged(Operation) end
---@param bIsDraggingOver boolean
function UW_BlessingChoice_Item_C:BP_OnEntryDragOverChanged(bIsDraggingOver) end
---@param Operation UDragDropOperation
function UW_BlessingChoice_Item_C:BP_OnEntryDropped(Operation) end
function UW_BlessingChoice_Item_C:BP_OnEntryReleased() end
---@param bIsExpanded boolean
function UW_BlessingChoice_Item_C:BP_OnItemExpansionChanged(bIsExpanded) end
---@param DropZone EUMGItemDropZone
function UW_BlessingChoice_Item_C:BP_OnUpdateEntryDropIndicator(DropZone) end
---@param ListItemObject UObject
function UW_BlessingChoice_Item_C:OnListItemObjectSet(ListItemObject) end
---@param bIsSelected boolean
function UW_BlessingChoice_Item_C:BP_OnItemSelectionChanged(bIsSelected) end
---@param Item UNG_ItemAsset
---@param SelectedReceiver UObject
---@param ItemIndex int32
---@param Parent UW_BlessingChoice_C
---@param PrayerTag FGameplayTag
function UW_BlessingChoice_Item_C:SetItem(Item, SelectedReceiver, ItemIndex, Parent, PrayerTag) end
function UW_BlessingChoice_Item_C:BP_OnClicked() end
function UW_BlessingChoice_Item_C:Construct() end
function UW_BlessingChoice_Item_C:Destruct() end
function UW_BlessingChoice_Item_C:UpdateVisibility() end
---@param IsEnabled boolean
function UW_BlessingChoice_Item_C:SetEnabled(IsEnabled) end
---@param Locked boolean
---@param LockedMessage FText
function UW_BlessingChoice_Item_C:SetAwarenessLocked(Locked, LockedMessage) end
---@param ShowAdvancedNumbers boolean
function UW_BlessingChoice_Item_C:CustomEvent(ShowAdvancedNumbers) end
---@param MyGeometry FGeometry
---@param MouseEvent FPointerEvent
function UW_BlessingChoice_Item_C:OnMouseEnter(MyGeometry, MouseEvent) end
---@param MouseEvent FPointerEvent
function UW_BlessingChoice_Item_C:OnMouseLeave(MouseEvent) end
---@param EntryPoint int32
function UW_BlessingChoice_Item_C:ExecuteUbergraph_W_BlessingChoice_Item(EntryPoint) end


