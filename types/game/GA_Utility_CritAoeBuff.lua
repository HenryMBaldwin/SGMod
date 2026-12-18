---@meta

---@class UGA_Utility_CritAoeBuff_C : UBP_ActiveGameplayAbility_C
---@field UberGraphFrame FPointerToUberGraphFrame
---@field Montage UAnimMontage
---@field BuffRadius float
---@field MontageTask UNG_PlayMontageAndWaitForEvent
---@field HasActivated boolean
local UGA_Utility_CritAoeBuff_C = {}

---@param bWasCancelled boolean
function UGA_Utility_CritAoeBuff_C:K2_OnEndAbility(bWasCancelled) end
function UGA_Utility_CritAoeBuff_C:K2_ActivateAbility() end
---@param EntryPoint int32
function UGA_Utility_CritAoeBuff_C:ExecuteUbergraph_GA_Utility_CritAoeBuff(EntryPoint) end


