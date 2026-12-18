---@meta

---@class UW_WeaponDamageScalingItem_C : UCommonUserWidget
---@field UberGraphFrame FPointerToUberGraphFrame
---@field W_WeaponDamageStatScaling UW_WeaponDamageStatScaling_C
---@field TypeText UCommonRichTextBlock
---@field StatScaling UVerticalBox
---@field ScalingDamageText UCommonTextBlock
---@field DeltaValueText UCommonTextBlock
---@field BaseValueText UCommonTextBlock
---@field Name FText
---@field HoveredAttribute FGameplayAttribute
---@field ScalingDmg double
---@field DeltaDamage double
---@field ShowDeltaText boolean
local UW_WeaponDamageScalingItem_C = {}

---@param ScalingInfo FNG_WeaponDamageScaling
---@param TotalBaseDmg double
---@param ClassAssetOverride UNG_ClassAsset
function UW_WeaponDamageScalingItem_C:UpdateItem(ScalingInfo, TotalBaseDmg, ClassAssetOverride) end
---@param IsDesignTime boolean
function UW_WeaponDamageScalingItem_C:PreConstruct(IsDesignTime) end
---@param Attribute FGameplayAttribute
function UW_WeaponDamageScalingItem_C:SetHoveredAttribute(Attribute) end
---@param EntryPoint int32
function UW_WeaponDamageScalingItem_C:ExecuteUbergraph_W_WeaponDamageScalingItem(EntryPoint) end


