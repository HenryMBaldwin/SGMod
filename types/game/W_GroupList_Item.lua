---@meta

---@class UW_GroupList_Item_C : UUserWidget
---@field UberGraphFrame FPointerToUberGraphFrame
---@field SizeBox USizeBox
---@field PlayerColor UImage
---@field Name UTextBlock
---@field Image_75 UImage
---@field Health UImage
---@field AttributeComponent UNG_PlayerAttributeComponent
---@field PlayerState ANG_PlayerState
local UW_GroupList_Item_C = {}

function UW_GroupList_Item_C:Get_ItemIcon_Brush_0() end
---@param Operation UDragDropOperation
function UW_GroupList_Item_C:BP_OnEntryDragged(Operation) end
---@param bIsDraggingOver boolean
function UW_GroupList_Item_C:BP_OnEntryDragOverChanged(bIsDraggingOver) end
---@param Operation UDragDropOperation
function UW_GroupList_Item_C:BP_OnEntryDropped(Operation) end
---@param bIsExpanded boolean
function UW_GroupList_Item_C:BP_OnItemExpansionChanged(bIsExpanded) end
---@param bIsSelected boolean
function UW_GroupList_Item_C:BP_OnItemSelectionChanged(bIsSelected) end
---@param DropZone EUMGItemDropZone
function UW_GroupList_Item_C:BP_OnUpdateEntryDropIndicator(DropZone) end
---@param ListItemObject UObject
function UW_GroupList_Item_C:OnListItemObjectSet(ListItemObject) end
---@param MyGeometry FGeometry
---@param InDeltaTime float
function UW_GroupList_Item_C:Tick(MyGeometry, InDeltaTime) end
---@param bSuccess boolean
function UW_GroupList_Item_C:BP_OnEndEntryDropOperation(bSuccess) end
function UW_GroupList_Item_C:Construct() end
function UW_GroupList_Item_C:RefreshCosmetic() end
---@param Color ENG_PlayerColor
function UW_GroupList_Item_C:OnPlayerColorChanged(Color) end
function UW_GroupList_Item_C:BP_OnEntryReleased() end
---@param EntryPoint int32
function UW_GroupList_Item_C:ExecuteUbergraph_W_GroupList_Item(EntryPoint) end


