---@meta

---@class UW_Curse_ListViewItem_C : UCommonUserWidget
---@field UberGraphFrame FPointerToUberGraphFrame
---@field TooltipAttachment UCommonVisualAttachment
---@field SizeBox_13 USizeBox
---@field Selected UOverlay
---@field Icon UCommonLazyImage
---@field GlowEffect UImage
---@field BorderHighlight UImage
---@field Background UImage
---@field Item UNG_CurseAsset
local UW_Curse_ListViewItem_C = {}

---@param State boolean
function UW_Curse_ListViewItem_C:Highlight(State) end
function UW_Curse_ListViewItem_C:Get_SelectionBorder_ToolTipWidget() end
---@param ShowText boolean
function UW_Curse_ListViewItem_C:ToggleHelpText(ShowText) end
---@param bSuccess boolean
function UW_Curse_ListViewItem_C:BP_OnEndEntryDropOperation(bSuccess) end
---@param Operation UDragDropOperation
function UW_Curse_ListViewItem_C:BP_OnEntryDragged(Operation) end
---@param bIsDraggingOver boolean
function UW_Curse_ListViewItem_C:BP_OnEntryDragOverChanged(bIsDraggingOver) end
---@param Operation UDragDropOperation
function UW_Curse_ListViewItem_C:BP_OnEntryDropped(Operation) end
function UW_Curse_ListViewItem_C:BP_OnEntryReleased() end
---@param bIsExpanded boolean
function UW_Curse_ListViewItem_C:BP_OnItemExpansionChanged(bIsExpanded) end
---@param DropZone EUMGItemDropZone
function UW_Curse_ListViewItem_C:BP_OnUpdateEntryDropIndicator(DropZone) end
---@param ListItemObject UObject
function UW_Curse_ListViewItem_C:OnListItemObjectSet(ListItemObject) end
---@param MyGeometry FGeometry
---@param MouseEvent FPointerEvent
function UW_Curse_ListViewItem_C:OnMouseEnter(MyGeometry, MouseEvent) end
---@param MouseEvent FPointerEvent
function UW_Curse_ListViewItem_C:OnMouseLeave(MouseEvent) end
---@param bIsSelected boolean
function UW_Curse_ListViewItem_C:BP_OnItemSelectionChanged(bIsSelected) end
---@param InFocusEvent FFocusEvent
function UW_Curse_ListViewItem_C:OnAddedToFocusPath(InFocusEvent) end
---@param InFocusEvent FFocusEvent
function UW_Curse_ListViewItem_C:OnRemovedFromFocusPath(InFocusEvent) end
---@param EntryPoint int32
function UW_Curse_ListViewItem_C:ExecuteUbergraph_W_Curse_ListViewItem(EntryPoint) end


