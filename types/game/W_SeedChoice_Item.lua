---@meta

---@class UW_SeedChoice_Item_C : UNG_CommonButtonBase
---@field UberGraphFrame FPointerToUberGraphFrame
---@field W_StatScalingList UW_StatScalingList_C
---@field W_ExpressionsView UW_ExpressionsView_C
---@field W_ConceptList UW_ConceptList_C
---@field W_BloodBox UW_BloodBox_C
---@field Title2 UCommonRichTextBlock
---@field Switcher UWidgetSwitcher
---@field Shadow UImage
---@field LevelText UCommonRichTextBlock
---@field IconImage UImage
---@field Highlight UImage
---@field GlowEffect UImage
---@field FlavorText UCommonRichTextBlock
---@field Divider_1 UImage
---@field DescriptionText UCommonRichTextBlock
---@field CommonVisualAttachment_72 UCommonVisualAttachment
---@field CardImage UImage
---@field CanvasPanel_41 UCanvasPanel
---@field Selected UWidgetAnimation
---@field Item UNG_ItemAsset
---@field IsTargeted boolean
---@field InventoryObject UU_InventoryObject_C
---@field ForceShowConcepts boolean
---@field DisableAnimation boolean
---@field ShowAdvanced boolean
---@field LevelIfPickedUp int32
---@field ItemLevelText FText
---@field AlwaysAllowAdvanced boolean
---@field CurrentBlood double
---@field WaitAttribute UAbilityAsync_WaitAttributeChanged
---@field WaitPlayerState UNG_AsyncAction_WaitUntilPlayerStateIsReady
local UW_SeedChoice_Item_C = {}

function UW_SeedChoice_Item_C:UpdateStatScalingHighlight() end
function UW_SeedChoice_Item_C:GetCardHighlightTexture() end
function UW_SeedChoice_Item_C:UpdateExpressionsVisibility() end
UW_SeedChoice_Item_C['Update Concepts Visibility'] = function(self) end
function UW_SeedChoice_Item_C:GetCardTexture() end
function UW_SeedChoice_Item_C:SetDeityIcon() end
function UW_SeedChoice_Item_C:UpdateItemLevel() end
---@param InventoryItem UU_InventoryObject_C
function UW_SeedChoice_Item_C:UpdateCost(InventoryItem) end
---@param Loaded UObject
function UW_SeedChoice_Item_C:OnLoaded_83D863904EF4DC30C2F252A6C24FCF99(Loaded) end
---@param PlayerState ANG_PlayerState
function UW_SeedChoice_Item_C:OnPlayerStateReady_E39D6DEC457D0A4E88C081A138E68C3A(PlayerState) end
---@param Attribute FGameplayAttribute
---@param NewValue float
---@param OldValue float
function UW_SeedChoice_Item_C:Changed_F45C569C43087F72DCC0248B5CA902DA(Attribute, NewValue, OldValue) end
---@param bSuccess boolean
function UW_SeedChoice_Item_C:BP_OnEndEntryDropOperation(bSuccess) end
---@param Operation UDragDropOperation
function UW_SeedChoice_Item_C:BP_OnEntryDragged(Operation) end
---@param bIsDraggingOver boolean
function UW_SeedChoice_Item_C:BP_OnEntryDragOverChanged(bIsDraggingOver) end
---@param Operation UDragDropOperation
function UW_SeedChoice_Item_C:BP_OnEntryDropped(Operation) end
function UW_SeedChoice_Item_C:BP_OnEntryReleased() end
---@param bIsExpanded boolean
function UW_SeedChoice_Item_C:BP_OnItemExpansionChanged(bIsExpanded) end
---@param DropZone EUMGItemDropZone
function UW_SeedChoice_Item_C:BP_OnUpdateEntryDropIndicator(DropZone) end
---@param ListItemObject UObject
function UW_SeedChoice_Item_C:OnListItemObjectSet(ListItemObject) end
---@param bIsSelected boolean
function UW_SeedChoice_Item_C:BP_OnItemSelectionChanged(bIsSelected) end
---@param Object UObject
function UW_SeedChoice_Item_C:SetItem(Object) end
---@param MyGeometry FGeometry
---@param InDeltaTime float
function UW_SeedChoice_Item_C:Tick(MyGeometry, InDeltaTime) end
function UW_SeedChoice_Item_C:Construct() end
function UW_SeedChoice_Item_C:Destruct() end
---@param ShowAdvancedNumbers boolean
function UW_SeedChoice_Item_C:CustomEvent(ShowAdvancedNumbers) end
function UW_SeedChoice_Item_C:UpdateCostColor() end
---@param MyGeometry FGeometry
---@param MouseEvent FPointerEvent
function UW_SeedChoice_Item_C:OnMouseEnter(MyGeometry, MouseEvent) end
---@param MouseEvent FPointerEvent
function UW_SeedChoice_Item_C:OnMouseLeave(MouseEvent) end
---@param EntryPoint int32
function UW_SeedChoice_Item_C:ExecuteUbergraph_W_SeedChoice_Item(EntryPoint) end


