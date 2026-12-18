---@meta

---@class UGA_Seed_Plaguepox_C : UBP_PassiveGameplayAbility_C
---@field UberGraphFrame FPointerToUberGraphFrame
---@field AsyncTask UAbilityTask_WaitGameplayEffectApplied_Self
---@field Radius float
local UGA_Seed_Plaguepox_C = {}

---@param Source AActor
---@param SpecHandle FGameplayEffectSpecHandle
---@param ActiveHandle FActiveGameplayEffectHandle
function UGA_Seed_Plaguepox_C:OnApplied_19562B4C456C9F657372FFBAAED04445(Source, SpecHandle, ActiveHandle) end
---@param bWasCancelled boolean
function UGA_Seed_Plaguepox_C:K2_OnEndAbility(bWasCancelled) end
function UGA_Seed_Plaguepox_C:K2_ActivateAbility() end
---@param EntryPoint int32
function UGA_Seed_Plaguepox_C:ExecuteUbergraph_GA_Seed_Plaguepox(EntryPoint) end


