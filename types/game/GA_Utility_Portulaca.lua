---@meta

---@class UGA_Utility_Portulaca_C : UBP_ActiveGameplayAbility_C
---@field UberGraphFrame FPointerToUberGraphFrame
---@field MontageTask UAbilityTask_PlayMontageAndWait
---@field Radius double
---@field Duration double
local UGA_Utility_Portulaca_C = {}

---@param Radius double
function UGA_Utility_Portulaca_C:GetRadius(Radius) end
function UGA_Utility_Portulaca_C:OnCancelled_9F3E63B64017B1F4D8DA809624456EA1() end
function UGA_Utility_Portulaca_C:OnInterrupted_9F3E63B64017B1F4D8DA809624456EA1() end
function UGA_Utility_Portulaca_C:OnBlendOut_9F3E63B64017B1F4D8DA809624456EA1() end
function UGA_Utility_Portulaca_C:OnBlendedIn_9F3E63B64017B1F4D8DA809624456EA1() end
function UGA_Utility_Portulaca_C:OnCompleted_9F3E63B64017B1F4D8DA809624456EA1() end
function UGA_Utility_Portulaca_C:K2_ActivateAbility() end
---@param bWasCancelled boolean
function UGA_Utility_Portulaca_C:K2_OnEndAbility(bWasCancelled) end
---@param EntryPoint int32
function UGA_Utility_Portulaca_C:ExecuteUbergraph_GA_Utility_Portulaca(EntryPoint) end


