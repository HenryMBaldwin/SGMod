---@meta

---@class UW_Anvil_Upgrade_Item_C : UNG_CommonButtonBase
---@field UberGraphFrame FPointerToUberGraphFrame
---@field W_ConceptList UW_ConceptList_C
---@field Type_Image UImage
---@field Title UCommonRichTextBlock
---@field Highlight UImage
---@field GlowEffect UImage
---@field Divider_1 UImage
---@field DescriptionText UCommonRichTextBlock
---@field Card UImage
---@field Selected UWidgetAnimation
---@field Item UNG_BaseItemAsset
---@field MaterialInstance UMaterialInstanceDynamic
---@field IsTargeted boolean
---@field InventoryObject UU_InventoryObject_C
local UW_Anvil_Upgrade_Item_C = {}

---@param Loaded UObject
function UW_Anvil_Upgrade_Item_C:OnLoaded_A1332F87422C4C7EADF2959B44E752DB(Loaded) end
---@param bSuccess boolean
function UW_Anvil_Upgrade_Item_C:BP_OnEndEntryDropOperation(bSuccess) end
---@param Operation UDragDropOperation
function UW_Anvil_Upgrade_Item_C:BP_OnEntryDragged(Operation) end
---@param bIsDraggingOver boolean
function UW_Anvil_Upgrade_Item_C:BP_OnEntryDragOverChanged(bIsDraggingOver) end
---@param Operation UDragDropOperation
function UW_Anvil_Upgrade_Item_C:BP_OnEntryDropped(Operation) end
function UW_Anvil_Upgrade_Item_C:BP_OnEntryReleased() end
---@param bIsExpanded boolean
function UW_Anvil_Upgrade_Item_C:BP_OnItemExpansionChanged(bIsExpanded) end
---@param DropZone EUMGItemDropZone
function UW_Anvil_Upgrade_Item_C:BP_OnUpdateEntryDropIndicator(DropZone) end
---@param ListItemObject UObject
function UW_Anvil_Upgrade_Item_C:OnListItemObjectSet(ListItemObject) end
---@param bIsSelected boolean
function UW_Anvil_Upgrade_Item_C:BP_OnItemSelectionChanged(bIsSelected) end
---@param Object UObject
function UW_Anvil_Upgrade_Item_C:SetItem(Object) end
---@param IsDesignTime boolean
function UW_Anvil_Upgrade_Item_C:PreConstruct(IsDesignTime) end
function UW_Anvil_Upgrade_Item_C:ResetAnimationState() end
---@param MyGeometry FGeometry
---@param MouseEvent FPointerEvent
function UW_Anvil_Upgrade_Item_C:OnMouseEnter(MyGeometry, MouseEvent) end
---@param MouseEvent FPointerEvent
function UW_Anvil_Upgrade_Item_C:OnMouseLeave(MouseEvent) end
---@param EntryPoint int32
function UW_Anvil_Upgrade_Item_C:ExecuteUbergraph_W_Anvil_Upgrade_Item(EntryPoint) end


