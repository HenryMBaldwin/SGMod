---@meta

---@class UGA_Seed_HealDamageBuff_C : UBP_PassiveGameplayAbility_C
---@field UberGraphFrame FPointerToUberGraphFrame
---@field Stacks int32
---@field HealPool double
---@field CurrentBuff FActiveGameplayEffectHandle
---@field CurrentBuffValue float
local UGA_Seed_HealDamageBuff_C = {}

---@param EventData FGameplayEventData
function UGA_Seed_HealDamageBuff_C:K2_ActivateAbilityFromEvent(EventData) end
---@param EntryPoint int32
function UGA_Seed_HealDamageBuff_C:ExecuteUbergraph_GA_Seed_HealDamageBuff(EntryPoint) end


