---@meta

---@class AGC_Summons_Death_Mirror_C : AGameplayCueNotify_BurstLatent
---@field UberGraphFrame FPointerToUberGraphFrame
---@field Mesh USkeletalMeshComponent
---@field DissolveTimer FTimerHandle
---@field DissolveAlpha double
local AGC_Summons_Death_Mirror_C = {}

---@param Target AActor
---@param Parameters FGameplayCueParameters
---@param SpawnResults FGameplayCueNotify_SpawnResult
function AGC_Summons_Death_Mirror_C:OnBurst(Target, Parameters, SpawnResults) end
function AGC_Summons_Death_Mirror_C:AnimateDissolve() end
---@param EntryPoint int32
function AGC_Summons_Death_Mirror_C:ExecuteUbergraph_GC_Summons_Death_Mirror(EntryPoint) end


