---@meta

---@class UGA_Seed_BurningUp_C : UBP_PassiveGameplayAbility_C
---@field UberGraphFrame FPointerToUberGraphFrame
---@field DamageMultiplier_Base double
---@field DamageMultiplier_PerLevel double
---@field Rollan int32
local UGA_Seed_BurningUp_C = {}

---@param EventData FGameplayEventData
function UGA_Seed_BurningUp_C:K2_ActivateAbilityFromEvent(EventData) end
---@param EntryPoint int32
function UGA_Seed_BurningUp_C:ExecuteUbergraph_GA_Seed_BurningUp(EntryPoint) end


