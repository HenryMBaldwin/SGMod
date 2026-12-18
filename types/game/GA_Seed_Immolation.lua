---@meta

---@class UGA_Seed_Immolation_C : UBP_PassiveGameplayAbility_C
---@field UberGraphFrame FPointerToUberGraphFrame
---@field Duration double
---@field NumberSuccesses int32
---@field DurationPerSuccess double
local UGA_Seed_Immolation_C = {}

---@param EventData FGameplayEventData
function UGA_Seed_Immolation_C:K2_ActivateAbilityFromEvent(EventData) end
---@param EntryPoint int32
function UGA_Seed_Immolation_C:ExecuteUbergraph_GA_Seed_Immolation(EntryPoint) end


