---@meta

---@class UGA_Seed_ComboBarrier_C : UBP_PassiveGameplayAbility_C
---@field UberGraphFrame FPointerToUberGraphFrame
---@field ComboIndex float
---@field BarrierMagnitude double
---@field Rollan int32
local UGA_Seed_ComboBarrier_C = {}

---@param EventData FGameplayEventData
function UGA_Seed_ComboBarrier_C:K2_ActivateAbilityFromEvent(EventData) end
---@param bWasCancelled boolean
function UGA_Seed_ComboBarrier_C:K2_OnEndAbility(bWasCancelled) end
---@param EntryPoint int32
function UGA_Seed_ComboBarrier_C:ExecuteUbergraph_GA_Seed_ComboBarrier(EntryPoint) end


