---@meta

---@class UW_InfoScreen_Item_C : UCommonUserWidget
---@field UberGraphFrame FPointerToUberGraphFrame
---@field TooltipAttachment UCommonVisualAttachment
---@field SizeBox_13 USizeBox
---@field SelectedBorder_1 UImage
---@field SelectedBorder UImage
---@field Selected UOverlay
---@field RarityBorder UImage
---@field NrOfItems UTextBlock
---@field IconLazyImage UCommonLazyImage
---@field GlowEffect UImage
---@field SelectionColor FLinearColor
---@field Level int32
---@field Item UU_InventoryObject_C
---@field ToolTip UW_InfoScreen_Tooltip_C
---@field NoRarityTags FGameplayTagContainer
---@field MessageTask UNG_AsyncAction_ListenForMessage
local UW_InfoScreen_Item_C = {}

function UW_InfoScreen_Item_C:Get_SelectionBorder_ToolTipWidget() end
---@param Loaded UObject
function UW_InfoScreen_Item_C:OnLoaded_DF8A774E4F98CC8779A5A1804099A4D8(Loaded) end
---@param Channel FGameplayTag
---@param Attribute FGameplayAttribute
function UW_InfoScreen_Item_C:OnMessageReceived_8DF1900E435C534E4999D9A925C055DB(Channel, Attribute) end
---@param bSuccess boolean
function UW_InfoScreen_Item_C:BP_OnEndEntryDropOperation(bSuccess) end
---@param Operation UDragDropOperation
function UW_InfoScreen_Item_C:BP_OnEntryDragged(Operation) end
---@param bIsDraggingOver boolean
function UW_InfoScreen_Item_C:BP_OnEntryDragOverChanged(bIsDraggingOver) end
---@param Operation UDragDropOperation
function UW_InfoScreen_Item_C:BP_OnEntryDropped(Operation) end
function UW_InfoScreen_Item_C:BP_OnEntryReleased() end
---@param bIsExpanded boolean
function UW_InfoScreen_Item_C:BP_OnItemExpansionChanged(bIsExpanded) end
---@param DropZone EUMGItemDropZone
function UW_InfoScreen_Item_C:BP_OnUpdateEntryDropIndicator(DropZone) end
---@param ListItemObject UObject
function UW_InfoScreen_Item_C:OnListItemObjectSet(ListItemObject) end
---@param bIsSelected boolean
function UW_InfoScreen_Item_C:BP_OnItemSelectionChanged(bIsSelected) end
---@param InFocusEvent FFocusEvent
function UW_InfoScreen_Item_C:OnRemovedFromFocusPath(InFocusEvent) end
---@param MyGeometry FGeometry
---@param MouseEvent FPointerEvent
function UW_InfoScreen_Item_C:OnMouseEnter(MyGeometry, MouseEvent) end
---@param MouseEvent FPointerEvent
function UW_InfoScreen_Item_C:OnMouseLeave(MouseEvent) end
function UW_InfoScreen_Item_C:Construct() end
function UW_InfoScreen_Item_C:Destruct() end
---@param EntryPoint int32
function UW_InfoScreen_Item_C:ExecuteUbergraph_W_InfoScreen_Item(EntryPoint) end


