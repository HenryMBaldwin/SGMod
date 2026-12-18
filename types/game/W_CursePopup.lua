---@meta

---@class UW_CursePopup_C : UCommonUserWidget
---@field UberGraphFrame FPointerToUberGraphFrame
---@field Wrapper UCanvasPanel
---@field Title UCommonRichTextBlock
---@field Icon UImage
---@field Description UCommonRichTextBlock
---@field Background UImage
---@field Fade UWidgetAnimation
---@field Curse UNG_CurseAsset
local UW_CursePopup_C = {}

---@param Loaded UObject
function UW_CursePopup_C:OnLoaded_38D4B2034BFE826B0EAE9A8671145A26(Loaded) end
---@param Loaded UObject
function UW_CursePopup_C:OnLoaded_6B19A46540D947ADB0EB97B8F7091A53(Loaded) end
---@param bSuccess boolean
function UW_CursePopup_C:BP_OnEndEntryDropOperation(bSuccess) end
---@param Operation UDragDropOperation
function UW_CursePopup_C:BP_OnEntryDragged(Operation) end
---@param bIsDraggingOver boolean
function UW_CursePopup_C:BP_OnEntryDragOverChanged(bIsDraggingOver) end
---@param Operation UDragDropOperation
function UW_CursePopup_C:BP_OnEntryDropped(Operation) end
function UW_CursePopup_C:BP_OnEntryReleased() end
---@param bIsExpanded boolean
function UW_CursePopup_C:BP_OnItemExpansionChanged(bIsExpanded) end
---@param bIsSelected boolean
function UW_CursePopup_C:BP_OnItemSelectionChanged(bIsSelected) end
---@param DropZone EUMGItemDropZone
function UW_CursePopup_C:BP_OnUpdateEntryDropIndicator(DropZone) end
---@param ListItemObject UObject
function UW_CursePopup_C:OnListItemObjectSet(ListItemObject) end
---@param Object UObject
function UW_CursePopup_C:SetItem(Object) end
---@param EntryPoint int32
function UW_CursePopup_C:ExecuteUbergraph_W_CursePopup(EntryPoint) end


