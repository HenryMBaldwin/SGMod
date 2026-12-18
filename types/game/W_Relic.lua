---@meta

---@class UW_Relic_C : UNG_CommonButtonBase
---@field UberGraphFrame FPointerToUberGraphFrame
---@field W_StatScalingList UW_StatScalingList_C
---@field W_ExpressionsView UW_ExpressionsView_C
---@field W_ConceptList UW_ConceptList_C
---@field W_BloodBox UW_BloodBox_C
---@field Name UCommonRichTextBlock
---@field Image_160 UImage
---@field Image_90 UImage
---@field Image UImage
---@field Icon UImage
---@field GlowEffect UImage
---@field EnergyText UTextBlock
---@field EnergyImage UImage
---@field EnergyAndCostBox UHorizontalBox
---@field Description UCommonRichTextBlock
---@field CooldownText UTextBlock
---@field CooldownImage UImage
---@field Selected UWidgetAnimation
---@field Utility UNG_ItemAsset
---@field Height float
---@field ShowRelicText boolean
---@field IsTargeted boolean
---@field ForceShowConcepts boolean
---@field ShowAdvanced boolean
---@field AlwaysAllowAdvanced boolean
---@field WaitAttribute UAbilityAsync_WaitAttributeChanged
---@field CurrentBlood float
---@field WaitPlayerState UNG_AsyncAction_WaitUntilPlayerStateIsReady
---@field InventoryObject UU_InventoryObject_C
---@field DisableConceptsInDesignTime boolean
---@field RelicLevel int32
---@field UtilityTags FGameplayTagContainer
---@field CooldownRate double
local UW_Relic_C = {}

function UW_Relic_C:GetCooldownRate() end
function UW_Relic_C:UpdateRelicLevel() end
function UW_Relic_C:UpdateStatScalingHighlight() end
function UW_Relic_C:UpdateExpressionsVisibility() end
function UW_Relic_C:UpdateConceptsVisibility() end
---@param Loaded UObject
function UW_Relic_C:OnLoaded_B4041EF34CE4DF023F961C8ED82DDA23(Loaded) end
---@param PlayerState ANG_PlayerState
function UW_Relic_C:OnPlayerStateReady_1A368AF04E817DB8E7A2318601184D94(PlayerState) end
---@param Attribute FGameplayAttribute
---@param NewValue float
---@param OldValue float
function UW_Relic_C:Changed_5C91497E489314B87644BDA0F70215D8(Attribute, NewValue, OldValue) end
---@param bSuccess boolean
function UW_Relic_C:BP_OnEndEntryDropOperation(bSuccess) end
---@param Operation UDragDropOperation
function UW_Relic_C:BP_OnEntryDragged(Operation) end
---@param bIsDraggingOver boolean
function UW_Relic_C:BP_OnEntryDragOverChanged(bIsDraggingOver) end
---@param Operation UDragDropOperation
function UW_Relic_C:BP_OnEntryDropped(Operation) end
function UW_Relic_C:BP_OnEntryReleased() end
---@param bIsExpanded boolean
function UW_Relic_C:BP_OnItemExpansionChanged(bIsExpanded) end
---@param DropZone EUMGItemDropZone
function UW_Relic_C:BP_OnUpdateEntryDropIndicator(DropZone) end
---@param OwningActor ANG_PlayerState
---@param ItemAsset UNG_ItemAsset
---@param NewLevel int32
function UW_Relic_C:OnItemEquipped(OwningActor, ItemAsset, NewLevel) end
---@param Utility UNG_ItemAsset
function UW_Relic_C:UpdateUtility(Utility) end
---@param Cost int32
function UW_Relic_C:SetCost(Cost) end
---@param InventoryObject UU_InventoryObject_C
function UW_Relic_C:UpdateShopUtility(InventoryObject) end
function UW_Relic_C:Construct() end
---@param bIsSelected boolean
function UW_Relic_C:BP_OnItemSelectionChanged(bIsSelected) end
---@param ListItemObject UObject
function UW_Relic_C:OnListItemObjectSet(ListItemObject) end
function UW_Relic_C:Destruct() end
---@param ShowAdvancedNumbers boolean
function UW_Relic_C:CustomEvent(ShowAdvancedNumbers) end
function UW_Relic_C:UpdateCostColor() end
---@param IsDesignTime boolean
function UW_Relic_C:PreConstruct(IsDesignTime) end
---@param MyGeometry FGeometry
---@param MouseEvent FPointerEvent
function UW_Relic_C:OnMouseEnter(MyGeometry, MouseEvent) end
---@param MouseEvent FPointerEvent
function UW_Relic_C:OnMouseLeave(MouseEvent) end
---@param EntryPoint int32
function UW_Relic_C:ExecuteUbergraph_W_Relic(EntryPoint) end


