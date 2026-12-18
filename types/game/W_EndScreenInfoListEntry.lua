---@meta

---@class UW_EndScreenInfoListEntry_C : UCommonUserWidget
---@field UberGraphFrame FPointerToUberGraphFrame
---@field ValueText UTextBlock
---@field StatNameText UTextBlock
local UW_EndScreenInfoListEntry_C = {}

---@param bSuccess boolean
function UW_EndScreenInfoListEntry_C:BP_OnEndEntryDropOperation(bSuccess) end
---@param Operation UDragDropOperation
function UW_EndScreenInfoListEntry_C:BP_OnEntryDragged(Operation) end
---@param bIsDraggingOver boolean
function UW_EndScreenInfoListEntry_C:BP_OnEntryDragOverChanged(bIsDraggingOver) end
---@param Operation UDragDropOperation
function UW_EndScreenInfoListEntry_C:BP_OnEntryDropped(Operation) end
function UW_EndScreenInfoListEntry_C:BP_OnEntryReleased() end
---@param bIsExpanded boolean
function UW_EndScreenInfoListEntry_C:BP_OnItemExpansionChanged(bIsExpanded) end
---@param bIsSelected boolean
function UW_EndScreenInfoListEntry_C:BP_OnItemSelectionChanged(bIsSelected) end
---@param DropZone EUMGItemDropZone
function UW_EndScreenInfoListEntry_C:BP_OnUpdateEntryDropIndicator(DropZone) end
---@param ListItemObject UObject
function UW_EndScreenInfoListEntry_C:OnListItemObjectSet(ListItemObject) end
---@param EntryPoint int32
function UW_EndScreenInfoListEntry_C:ExecuteUbergraph_W_EndScreenInfoListEntry(EntryPoint) end


