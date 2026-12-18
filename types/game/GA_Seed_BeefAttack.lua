---@meta

---@class UGA_Seed_BeefAttack_C : UBP_PassiveGameplayAbility_C
---@field UberGraphFrame FPointerToUberGraphFrame
---@field EnableBeefAttack boolean
---@field GotKillHandle FActiveGameplayEffectHandle
---@field ActiveEffectHandle FActiveGameplayEffectHandle
---@field GotKill boolean
---@field Swinging boolean
---@field CurrentBuff FActiveGameplayEffectHandle
local UGA_Seed_BeefAttack_C = {}

---@param EventData FGameplayEventData
function UGA_Seed_BeefAttack_C:K2_ActivateAbilityFromEvent(EventData) end
---@param EntryPoint int32
function UGA_Seed_BeefAttack_C:ExecuteUbergraph_GA_Seed_BeefAttack(EntryPoint) end


