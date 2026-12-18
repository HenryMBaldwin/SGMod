---@meta

---@class UGA_Seed_BleedLifeSteal_C : UBP_PassiveGameplayAbility_C
---@field UberGraphFrame FPointerToUberGraphFrame
---@field SanguineDamage float
---@field Successes int32
local UGA_Seed_BleedLifeSteal_C = {}

---@param EventData FGameplayEventData
function UGA_Seed_BleedLifeSteal_C:K2_ActivateAbilityFromEvent(EventData) end
---@param EntryPoint int32
function UGA_Seed_BleedLifeSteal_C:ExecuteUbergraph_GA_Seed_BleedLifeSteal(EntryPoint) end


