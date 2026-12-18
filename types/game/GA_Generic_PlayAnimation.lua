---@meta

---@class UGA_Generic_PlayAnimation_C : UBP_ActiveGameplayAbility_C
---@field UberGraphFrame FPointerToUberGraphFrame
---@field MontageToPlay UAnimMontage
---@field StartTimeSeconds float
local UGA_Generic_PlayAnimation_C = {}

function UGA_Generic_PlayAnimation_C:OnCancelled_8454E23E4792000553444FBF73849CE9() end
function UGA_Generic_PlayAnimation_C:OnInterrupted_8454E23E4792000553444FBF73849CE9() end
function UGA_Generic_PlayAnimation_C:OnBlendOut_8454E23E4792000553444FBF73849CE9() end
function UGA_Generic_PlayAnimation_C:OnBlendedIn_8454E23E4792000553444FBF73849CE9() end
function UGA_Generic_PlayAnimation_C:OnCompleted_8454E23E4792000553444FBF73849CE9() end
function UGA_Generic_PlayAnimation_C:K2_ActivateAbility() end
---@param EntryPoint int32
function UGA_Generic_PlayAnimation_C:ExecuteUbergraph_GA_Generic_PlayAnimation(EntryPoint) end


