---@meta

---@class UGA_Seed_GetDebuffHeal_C : UBP_PassiveGameplayAbility_C
---@field UberGraphFrame FPointerToUberGraphFrame
---@field AsyncTask UAbilityTask_WaitGameplayEffectApplied_Self
local UGA_Seed_GetDebuffHeal_C = {}

---@param heal double
function UGA_Seed_GetDebuffHeal_C:GetHeal(heal) end
---@param Source AActor
---@param SpecHandle FGameplayEffectSpecHandle
---@param ActiveHandle FActiveGameplayEffectHandle
function UGA_Seed_GetDebuffHeal_C:OnApplied_CEA3BE9A4C3BE48A3CAB3FA3E840B49C(Source, SpecHandle, ActiveHandle) end
function UGA_Seed_GetDebuffHeal_C:K2_ActivateAbility() end
---@param bWasCancelled boolean
function UGA_Seed_GetDebuffHeal_C:K2_OnEndAbility(bWasCancelled) end
---@param EntryPoint int32
function UGA_Seed_GetDebuffHeal_C:ExecuteUbergraph_GA_Seed_GetDebuffHeal(EntryPoint) end


