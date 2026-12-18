---@meta

---@class UGA_Seed_SpecialFireDmg_C : UBP_PassiveGameplayAbility_C
---@field UberGraphFrame FPointerToUberGraphFrame
local UGA_Seed_SpecialFireDmg_C = {}

function UGA_Seed_SpecialFireDmg_C:GetIntScaling() end
---@param EventData FGameplayEventData
function UGA_Seed_SpecialFireDmg_C:K2_ActivateAbilityFromEvent(EventData) end
---@param EntryPoint int32
function UGA_Seed_SpecialFireDmg_C:ExecuteUbergraph_GA_Seed_SpecialFireDmg(EntryPoint) end


