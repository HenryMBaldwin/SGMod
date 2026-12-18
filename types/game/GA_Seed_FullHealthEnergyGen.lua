---@meta

---@class UGA_Seed_FullHealthEnergyGen_C : UBP_PassiveGameplayAbility_C
---@field UberGraphFrame FPointerToUberGraphFrame
---@field LastEnergyAt double
---@field CurrentTime double
---@field EnergyGainCooldown double
local UGA_Seed_FullHealthEnergyGen_C = {}

---@param EventData FGameplayEventData
function UGA_Seed_FullHealthEnergyGen_C:K2_ActivateAbilityFromEvent(EventData) end
---@param EntryPoint int32
function UGA_Seed_FullHealthEnergyGen_C:ExecuteUbergraph_GA_Seed_FullHealthEnergyGen(EntryPoint) end


