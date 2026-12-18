---@meta

---@class UGA_Blessing_Burning_C : UBP_PassiveGameplayAbility_C
---@field UberGraphFrame FPointerToUberGraphFrame
---@field CurrentBurningDamage float
---@field NewBurningDamage double
---@field Duration float
---@field DamageMultiplier_Base double
---@field DamageMultiplier_PerLevel double
---@field Rollan int32
local UGA_Blessing_Burning_C = {}

---@param EventData FGameplayEventData
function UGA_Blessing_Burning_C:K2_ActivateAbilityFromEvent(EventData) end
---@param EntryPoint int32
function UGA_Blessing_Burning_C:ExecuteUbergraph_GA_Blessing_Burning(EntryPoint) end


