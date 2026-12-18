---@meta

---@class UW_StatScalingItem_C : UCommonUserWidget
---@field UberGraphFrame FPointerToUberGraphFrame
---@field SelectedBorder UImage
---@field Image UImage
---@field WaitPlayer UNG_AsyncAction_WaitUntilPlayerStateIsReady
---@field Attribute UNG_AttributeAsset
---@field MaxScaling float
---@field HSVTint FLinearColor
---@field MessageTask UNG_AsyncAction_ListenForMessage
local UW_StatScalingItem_C = {}

---@param Loaded UObject
function UW_StatScalingItem_C:OnLoaded_97C0CABD47A3A0C9A4B58D9639E3A225(Loaded) end
---@param bSuccess boolean
function UW_StatScalingItem_C:BP_OnEndEntryDropOperation(bSuccess) end
---@param Operation UDragDropOperation
function UW_StatScalingItem_C:BP_OnEntryDragged(Operation) end
---@param bIsDraggingOver boolean
function UW_StatScalingItem_C:BP_OnEntryDragOverChanged(bIsDraggingOver) end
---@param Operation UDragDropOperation
function UW_StatScalingItem_C:BP_OnEntryDropped(Operation) end
function UW_StatScalingItem_C:BP_OnEntryReleased() end
---@param bIsExpanded boolean
function UW_StatScalingItem_C:BP_OnItemExpansionChanged(bIsExpanded) end
---@param bIsSelected boolean
function UW_StatScalingItem_C:BP_OnItemSelectionChanged(bIsSelected) end
---@param DropZone EUMGItemDropZone
function UW_StatScalingItem_C:BP_OnUpdateEntryDropIndicator(DropZone) end
---@param ListItemObject UObject
function UW_StatScalingItem_C:OnListItemObjectSet(ListItemObject) end
function UW_StatScalingItem_C:OnHovered() end
function UW_StatScalingItem_C:OnUnhovered() end
---@param EntryPoint int32
function UW_StatScalingItem_C:ExecuteUbergraph_W_StatScalingItem(EntryPoint) end


