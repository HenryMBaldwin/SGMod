---@meta

---@class UGA_Seed_BlightedVulnerable_C : UBP_PassiveGameplayAbility_C
---@field UberGraphFrame FPointerToUberGraphFrame
local UGA_Seed_BlightedVulnerable_C = {}

---@param Target AActor
---@param CurrentEffect double
function UGA_Seed_BlightedVulnerable_C:GetCurrentEffect(Target, CurrentEffect) end
---@param EventData FGameplayEventData
function UGA_Seed_BlightedVulnerable_C:K2_ActivateAbilityFromEvent(EventData) end
---@param EntryPoint int32
function UGA_Seed_BlightedVulnerable_C:ExecuteUbergraph_GA_Seed_BlightedVulnerable(EntryPoint) end


