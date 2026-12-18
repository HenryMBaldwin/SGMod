---@meta

---@class UGA_Seed_UnstableBuildup_C : UBP_PassiveGameplayAbility_C
---@field UberGraphFrame FPointerToUberGraphFrame
---@field CurrentActiveEffects TArray<FActiveGameplayEffectHandle>
local UGA_Seed_UnstableBuildup_C = {}

---@param EventData FGameplayEventData
function UGA_Seed_UnstableBuildup_C:K2_ActivateAbilityFromEvent(EventData) end
---@param EntryPoint int32
function UGA_Seed_UnstableBuildup_C:ExecuteUbergraph_GA_Seed_UnstableBuildup(EntryPoint) end


