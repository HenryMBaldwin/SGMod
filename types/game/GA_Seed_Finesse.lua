---@meta

---@class UGA_Seed_Finesse_C : UBP_PassiveGameplayAbility_C
---@field UberGraphFrame FPointerToUberGraphFrame
---@field StackedLevel int32
---@field CurrentActiveEffects TArray<FActiveGameplayEffectHandle>
local UGA_Seed_Finesse_C = {}

---@param bWasCancelled boolean
function UGA_Seed_Finesse_C:K2_OnEndAbility(bWasCancelled) end
---@param EventData FGameplayEventData
function UGA_Seed_Finesse_C:K2_ActivateAbilityFromEvent(EventData) end
function UGA_Seed_Finesse_C:K2_OnAbilityRemoved() end
---@param EntryPoint int32
function UGA_Seed_Finesse_C:ExecuteUbergraph_GA_Seed_Finesse(EntryPoint) end


