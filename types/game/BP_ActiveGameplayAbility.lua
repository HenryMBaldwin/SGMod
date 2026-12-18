---@meta

---@class UBP_ActiveGameplayAbility_C : UGA_Ability_Base_C
---@field WeaponScaleMap TMap<ANG_TreeWeaponActor, FVector>
local UBP_ActiveGameplayAbility_C = {}

---@param Montage UAnimMontage
---@param LessBlendOutTime double
function UBP_ActiveGameplayAbility_C:ApplyEnergyRegenBlock(Montage, LessBlendOutTime) end
---@param HideWeapon boolean
---@param WeaponHidden boolean
function UBP_ActiveGameplayAbility_C:TogglePlayerWeaponVisible(HideWeapon, WeaponHidden) end


