---@meta

---@class UW_InteractPopup_C : UCommonUserWidget
---@field UberGraphFrame FPointerToUberGraphFrame
---@field WidgetSwitcher UCommonActivatableWidgetSwitcher
---@field WeedPanelImage UImage
---@field WeedName UCommonTextBlock
---@field WeedLevel UTextBlock
---@field WeedIcon UImage
---@field WeedDescription UCommonRichTextBlock
---@field Weed_ProgressBar UProgressBar
---@field W_InputActionWidget UW_InputActionWidget_C
---@field ReviveInteractionText UCommonRichTextBlock
---@field ReviveInteractionProgressBar UProgressBar
---@field RelicEquippedOverlay UOverlay
---@field RelicBackground UImage
---@field Relic_Next UW_Relic_C
---@field Relic_Current UW_Relic_C
---@field InteractionProgressBar UProgressBar
---@field InteractionBarPanel_1 UCanvasPanel
---@field InteractionBarPanel UCanvasPanel
---@field InputHint_3 URichTextBlock
---@field InputHint_2 URichTextBlock
---@field InputHint_1 URichTextBlock
---@field InputHint URichTextBlock
---@field Image_131 UImage
---@field Image_3 UImage
---@field Image_2 UImage
---@field Image_1 UImage
---@field Image UImage
---@field Divider_1 UImage
---@field Divider UImage
---@field CommonInteractionText UCommonRichTextBlock
---@field Bar3 UImage
---@field Bar2 UImage
---@field PickupRelic UWidgetAnimation
---@field InteractionDuration double
---@field CurrentInteractionTime double
---@field InteractionTickTime float
---@field InteractionTimer FTimerHandle
local UW_InteractPopup_C = {}

---@param Target UNG_AbilitySystemComponent
---@param StackCount int32
function UW_InteractPopup_C:GetPlayerDownedTagCount(Target, StackCount) end
---@param Ability_System UNG_AbilitySystemComponent
function UW_InteractPopup_C:UpdateReviveBar(Ability_System) end
---@param Text FText
---@param Interactable UObject
function UW_InteractPopup_C:SetReviveInteraction(Text, Interactable) end
---@param Duration double
---@param ItemAsset UNG_ItemAsset
---@param Level int32
function UW_InteractPopup_C:SetUtilityInteraction(Duration, ItemAsset, Level) end
---@param Duration double
---@param ItemAsset UNG_ItemAsset
---@param Level int32
function UW_InteractPopup_C:SetWeedInteraction(Duration, ItemAsset, Level) end
---@param Duration double
---@param Text FText
---@param Description FText
---@param Rarity EItemRarity
---@param Level int32
function UW_InteractPopup_C:SetNormalInteraction(Duration, Text, Description, Rarity, Level) end
---@param Duration double
---@param Text FText
---@param Description FText
---@param Rarity EItemRarity
---@param Level int32
---@param Object UObject
function UW_InteractPopup_C:ShowInteraction(Duration, Text, Description, Rarity, Level, Object) end
---@param Duration double
---@param ItemAsset UNG_ItemAsset
---@param Level int32
---@param DescriptionOverride FText
function UW_InteractPopup_C:ShowItemInteraction(Duration, ItemAsset, Level, DescriptionOverride) end
function UW_InteractPopup_C:InteractionTick() end
---@param Duration double
function UW_InteractPopup_C:StartInteractionTimer(Duration) end
function UW_InteractPopup_C:StopInteractionTimer() end
function UW_InteractPopup_C:Show() end
function UW_InteractPopup_C:Hide() end
---@param EntryPoint int32
function UW_InteractPopup_C:ExecuteUbergraph_W_InteractPopup(EntryPoint) end


