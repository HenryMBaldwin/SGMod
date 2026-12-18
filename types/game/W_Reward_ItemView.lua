---@meta

---@class UW_Reward_ItemView_C : UCommonUserWidget
---@field UberGraphFrame FPointerToUberGraphFrame
---@field WidgetSwitcher_76 UWidgetSwitcher
---@field Overlay_269 UOverlay
---@field MessageText UCommonRichTextBlock
---@field Image_161 UImage
---@field Image_57 UImage
---@field Image_12 UImage
---@field Image_11 UImage
---@field Image_10 UImage
---@field Image_9 UImage
---@field Image_8 UImage
---@field Image_7 UImage
---@field Image_6 UImage
---@field Image_5 UImage
---@field Image_4 UImage
---@field Image_3 UImage
---@field Image_2 UImage
---@field Image_1 UImage
---@field Image UImage
---@field Icon_3 UImage
---@field HealIcon UImage
---@field Show UWidgetAnimation
---@field DeactivateTimer FTimerHandle
---@field IsClosing boolean
---@field Item UObject
local UW_Reward_ItemView_C = {}

---@param Reward UNG_RewardWrapper
function UW_Reward_ItemView_C:SetBackground(Reward) end
function UW_Reward_ItemView_C:BP_GetDesiredFocusTarget() end
---@param bSuccess boolean
function UW_Reward_ItemView_C:BP_OnEndEntryDropOperation(bSuccess) end
---@param Operation UDragDropOperation
function UW_Reward_ItemView_C:BP_OnEntryDragged(Operation) end
---@param bIsDraggingOver boolean
function UW_Reward_ItemView_C:BP_OnEntryDragOverChanged(bIsDraggingOver) end
---@param Operation UDragDropOperation
function UW_Reward_ItemView_C:BP_OnEntryDropped(Operation) end
function UW_Reward_ItemView_C:BP_OnEntryReleased() end
---@param bIsExpanded boolean
function UW_Reward_ItemView_C:BP_OnItemExpansionChanged(bIsExpanded) end
---@param bIsSelected boolean
function UW_Reward_ItemView_C:BP_OnItemSelectionChanged(bIsSelected) end
---@param DropZone EUMGItemDropZone
function UW_Reward_ItemView_C:BP_OnUpdateEntryDropIndicator(DropZone) end
---@param ListItemObject UObject
function UW_Reward_ItemView_C:OnListItemObjectSet(ListItemObject) end
function UW_Reward_ItemView_C:CustomEvent() end
---@param Animation UWidgetAnimation
function UW_Reward_ItemView_C:OnAnimationFinished(Animation) end
function UW_Reward_ItemView_C:Destruct() end
---@param IsDesignTime boolean
function UW_Reward_ItemView_C:PreConstruct(IsDesignTime) end
---@param EntryPoint int32
function UW_Reward_ItemView_C:ExecuteUbergraph_W_Reward_ItemView(EntryPoint) end


