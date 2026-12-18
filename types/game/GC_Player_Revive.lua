---@meta

---@class AGC_Player_Revive_C : AGameplayCueNotify_BurstLatent
---@field UberGraphFrame FPointerToUberGraphFrame
---@field PlayerMesh USkeletalMeshComponent
---@field DissolveTimer FTimerHandle
---@field DissolveAlpha double
local AGC_Player_Revive_C = {}

function AGC_Player_Revive_C:AnimateDissolve() end
---@param Target AActor
---@param Parameters FGameplayCueParameters
---@param SpawnResults FGameplayCueNotify_SpawnResult
function AGC_Player_Revive_C:OnBurst(Target, Parameters, SpawnResults) end
---@param EntryPoint int32
function AGC_Player_Revive_C:ExecuteUbergraph_GC_Player_Revive(EntryPoint) end


