---@meta

---@class UW_InfoScreen_InventoryItem_C : UCommonUserWidget
---@field UberGraphFrame FPointerToUberGraphFrame
---@field TooltipAttachment UCommonVisualAttachment
---@field SizeBox_13 USizeBox
---@field SelectedBorder_1 UImage
---@field SelectedBorder UImage
---@field Selected UOverlay
---@field RarityBorder UImage
---@field NrOfItems UTextBlock
---@field IconLazyImage_1 UCommonLazyImage
---@field IconBackgroundLazyImage UCommonLazyImage
---@field GlowEffect UImage
---@field SelectionColor FLinearColor
---@field Level int32
---@field Item UU_InventoryObject_C
---@field ToolTip UW_InfoScreen_Tooltip_C
---@field NoRarityTags FGameplayTagContainer
local UW_InfoScreen_InventoryItem_C = {}

function UW_InfoScreen_InventoryItem_C:Get_SelectionBorder_ToolTipWidget() end
---@param Loaded UObject
function UW_InfoScreen_InventoryItem_C:OnLoaded_3C918427455589BF75569D94ACB9BFE5(Loaded) end
---@param bIsSelected boolean
function UW_InfoScreen_InventoryItem_C:BP_OnItemSelectionChanged(bIsSelected) end
---@param ListItemObject UObject
function UW_InfoScreen_InventoryItem_C:OnListItemObjectSet(ListItemObject) end
---@param DropZone EUMGItemDropZone
function UW_InfoScreen_InventoryItem_C:BP_OnUpdateEntryDropIndicator(DropZone) end
---@param bIsExpanded boolean
function UW_InfoScreen_InventoryItem_C:BP_OnItemExpansionChanged(bIsExpanded) end
function UW_InfoScreen_InventoryItem_C:BP_OnEntryReleased() end
---@param MouseEvent FPointerEvent
function UW_InfoScreen_InventoryItem_C:OnMouseLeave(MouseEvent) end
---@param Operation UDragDropOperation
function UW_InfoScreen_InventoryItem_C:BP_OnEntryDropped(Operation) end
---@param MyGeometry FGeometry
---@param MouseEvent FPointerEvent
function UW_InfoScreen_InventoryItem_C:OnMouseEnter(MyGeometry, MouseEvent) end
---@param bIsDraggingOver boolean
function UW_InfoScreen_InventoryItem_C:BP_OnEntryDragOverChanged(bIsDraggingOver) end
---@param Operation UDragDropOperation
function UW_InfoScreen_InventoryItem_C:BP_OnEntryDragged(Operation) end
---@param InFocusEvent FFocusEvent
function UW_InfoScreen_InventoryItem_C:OnRemovedFromFocusPath(InFocusEvent) end
---@param bSuccess boolean
function UW_InfoScreen_InventoryItem_C:BP_OnEndEntryDropOperation(bSuccess) end
---@param EntryPoint int32
function UW_InfoScreen_InventoryItem_C:ExecuteUbergraph_W_InfoScreen_InventoryItem(EntryPoint) end


