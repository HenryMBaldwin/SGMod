---@meta

---@class UGA_Seed_FullHealthCritMult_CritMultTrigger_C : UBP_PassiveGameplayAbility_C
---@field UberGraphFrame FPointerToUberGraphFrame
---@field WaitLevelUp UNG_WaitAbilityLevelUp
---@field EffectHandle FActiveGameplayEffectHandle
local UGA_Seed_FullHealthCritMult_CritMultTrigger_C = {}

---@param NewLevel int32
function UGA_Seed_FullHealthCritMult_CritMultTrigger_C:OnLevelUp_FC4DC1954A426E38454118857EA07FA3(NewLevel) end
function UGA_Seed_FullHealthCritMult_CritMultTrigger_C:K2_OnAbilityAdded() end
function UGA_Seed_FullHealthCritMult_CritMultTrigger_C:K2_OnAbilityRemoved() end
---@param EntryPoint int32
function UGA_Seed_FullHealthCritMult_CritMultTrigger_C:ExecuteUbergraph_GA_Seed_FullHealthCritMult_CritMultTrigger(EntryPoint) end


