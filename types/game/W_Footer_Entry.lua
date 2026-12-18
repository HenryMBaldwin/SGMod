---@meta

---@class UW_Footer_Entry_C : UCommonUserWidget
---@field UberGraphFrame FPointerToUberGraphFrame
---@field W_InputActionWidget UW_InputActionWidget_C
---@field Text UCommonRichTextBlock
---@field Separator UCommonRichTextBlock
local UW_Footer_Entry_C = {}

---@param bSuccess boolean
function UW_Footer_Entry_C:BP_OnEndEntryDropOperation(bSuccess) end
---@param Operation UDragDropOperation
function UW_Footer_Entry_C:BP_OnEntryDragged(Operation) end
---@param bIsDraggingOver boolean
function UW_Footer_Entry_C:BP_OnEntryDragOverChanged(bIsDraggingOver) end
---@param Operation UDragDropOperation
function UW_Footer_Entry_C:BP_OnEntryDropped(Operation) end
function UW_Footer_Entry_C:BP_OnEntryReleased() end
---@param bIsExpanded boolean
function UW_Footer_Entry_C:BP_OnItemExpansionChanged(bIsExpanded) end
---@param bIsSelected boolean
function UW_Footer_Entry_C:BP_OnItemSelectionChanged(bIsSelected) end
---@param DropZone EUMGItemDropZone
function UW_Footer_Entry_C:BP_OnUpdateEntryDropIndicator(DropZone) end
---@param ListItemObject UObject
function UW_Footer_Entry_C:OnListItemObjectSet(ListItemObject) end
---@param EntryPoint int32
function UW_Footer_Entry_C:ExecuteUbergraph_W_Footer_Entry(EntryPoint) end


