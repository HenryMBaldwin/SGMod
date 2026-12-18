---@meta

---@class AGC_Player_Death_C : AGameplayCueNotify_BurstLatent
---@field UberGraphFrame FPointerToUberGraphFrame
---@field PlayerMesh USkeletalMeshComponent
---@field DissolveTimer FTimerHandle
---@field DissolveAlpha double
local AGC_Player_Death_C = {}

---@param Target AActor
---@param Parameters FGameplayCueParameters
---@param SpawnResults FGameplayCueNotify_SpawnResult
function AGC_Player_Death_C:OnBurst(Target, Parameters, SpawnResults) end
function AGC_Player_Death_C:AnimateDissolve() end
---@param EntryPoint int32
function AGC_Player_Death_C:ExecuteUbergraph_GC_Player_Death(EntryPoint) end


