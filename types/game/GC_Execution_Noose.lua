---@meta

---@class AGC_Execution_Noose_C : AGameplayCueNotify_Looping
---@field UberGraphFrame FPointerToUberGraphFrame
---@field SkeletalMesh USkeletalMeshComponent
---@field SpawnedSkeletalMeshes TArray<USkeletalMeshComponent>
local AGC_Execution_Noose_C = {}

---@param Target AActor
---@param Parameters FGameplayCueParameters
---@param SpawnResults FGameplayCueNotify_SpawnResult
function AGC_Execution_Noose_C:OnApplication(Target, Parameters, SpawnResults) end
---@param Target AActor
---@param Parameters FGameplayCueParameters
---@param SpawnResults FGameplayCueNotify_SpawnResult
function AGC_Execution_Noose_C:OnRemoval(Target, Parameters, SpawnResults) end
---@param EntryPoint int32
function AGC_Execution_Noose_C:ExecuteUbergraph_GC_Execution_Noose(EntryPoint) end


