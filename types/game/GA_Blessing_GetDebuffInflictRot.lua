---@meta

---@class UGA_Blessing_GetDebuffInflictRot_C : UBP_PassiveGameplayAbility_C
---@field UberGraphFrame FPointerToUberGraphFrame
---@field AsyncTask UAbilityTask_WaitGameplayEffectApplied_Self
local UGA_Blessing_GetDebuffInflictRot_C = {}

---@param Scaling int32
function UGA_Blessing_GetDebuffInflictRot_C:GetDamage(Scaling) end
---@param Source AActor
---@param SpecHandle FGameplayEffectSpecHandle
---@param ActiveHandle FActiveGameplayEffectHandle
function UGA_Blessing_GetDebuffInflictRot_C:OnApplied_A2648FAB416D700FB9598E8993FE469B(Source, SpecHandle, ActiveHandle) end
function UGA_Blessing_GetDebuffInflictRot_C:K2_ActivateAbility() end
---@param bWasCancelled boolean
function UGA_Blessing_GetDebuffInflictRot_C:K2_OnEndAbility(bWasCancelled) end
---@param EntryPoint int32
function UGA_Blessing_GetDebuffInflictRot_C:ExecuteUbergraph_GA_Blessing_GetDebuffInflictRot(EntryPoint) end


