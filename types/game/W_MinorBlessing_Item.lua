---@meta

---@class UW_MinorBlessing_Item_C : UNG_CommonButtonBase
---@field UberGraphFrame FPointerToUberGraphFrame
---@field W_ExpressionsView UW_ExpressionsView_C
---@field W_ConceptList UW_ConceptList_C
---@field Image_72 UImage
---@field DescriptionText UCommonRichTextBlock
---@field CardBackground UImage
local UW_MinorBlessing_Item_C = {}

---@param bSuccess boolean
function UW_MinorBlessing_Item_C:BP_OnEndEntryDropOperation(bSuccess) end
---@param Operation UDragDropOperation
function UW_MinorBlessing_Item_C:BP_OnEntryDragged(Operation) end
---@param bIsDraggingOver boolean
function UW_MinorBlessing_Item_C:BP_OnEntryDragOverChanged(bIsDraggingOver) end
---@param Operation UDragDropOperation
function UW_MinorBlessing_Item_C:BP_OnEntryDropped(Operation) end
function UW_MinorBlessing_Item_C:BP_OnEntryReleased() end
---@param bIsExpanded boolean
function UW_MinorBlessing_Item_C:BP_OnItemExpansionChanged(bIsExpanded) end
---@param bIsSelected boolean
function UW_MinorBlessing_Item_C:BP_OnItemSelectionChanged(bIsSelected) end
---@param DropZone EUMGItemDropZone
function UW_MinorBlessing_Item_C:BP_OnUpdateEntryDropIndicator(DropZone) end
---@param ListItemObject UObject
function UW_MinorBlessing_Item_C:OnListItemObjectSet(ListItemObject) end
---@param Item UNG_BaseItemAsset
function UW_MinorBlessing_Item_C:Init(Item) end
---@param EntryPoint int32
function UW_MinorBlessing_Item_C:ExecuteUbergraph_W_MinorBlessing_Item(EntryPoint) end


