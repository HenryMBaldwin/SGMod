---@meta

---@class UW_Expression_C : UCommonUserWidget
---@field UberGraphFrame FPointerToUberGraphFrame
---@field Text UCommonRichTextBlock
local UW_Expression_C = {}

---@param bSuccess boolean
function UW_Expression_C:BP_OnEndEntryDropOperation(bSuccess) end
---@param Operation UDragDropOperation
function UW_Expression_C:BP_OnEntryDragged(Operation) end
---@param bIsDraggingOver boolean
function UW_Expression_C:BP_OnEntryDragOverChanged(bIsDraggingOver) end
---@param Operation UDragDropOperation
function UW_Expression_C:BP_OnEntryDropped(Operation) end
function UW_Expression_C:BP_OnEntryReleased() end
---@param bIsExpanded boolean
function UW_Expression_C:BP_OnItemExpansionChanged(bIsExpanded) end
---@param bIsSelected boolean
function UW_Expression_C:BP_OnItemSelectionChanged(bIsSelected) end
---@param DropZone EUMGItemDropZone
function UW_Expression_C:BP_OnUpdateEntryDropIndicator(DropZone) end
---@param ListItemObject UObject
function UW_Expression_C:OnListItemObjectSet(ListItemObject) end
---@param Text FText
---@param Level int32
function UW_Expression_C:SetText(Text, Level) end
---@param EntryPoint int32
function UW_Expression_C:ExecuteUbergraph_W_Expression(EntryPoint) end


