---@meta

---@class UW_WeaponDamageStatScaling_C : UCommonUserWidget
---@field Scalar UCommonTextBlock
---@field LazyIcon UCommonLazyImage
---@field StatToDescription TMap<FGameplayTag, FGameplayAttribute>
---@field BackingAttribute FGameplayAttribute
---@field CurrentDamage double
---@field PlusOneAttributeDamage double
local UW_WeaponDamageStatScaling_C = {}

---@param BaseDmg double
---@param Scalar double
---@param BackingAttribute FGameplayAttribute
---@param ClassOverride UNG_ClassAsset
function UW_WeaponDamageStatScaling_C:Init(BaseDmg, Scalar, BackingAttribute, ClassOverride) end


