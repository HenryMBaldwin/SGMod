---@meta

---@class AGC_Barrier_C : AGameplayCueNotify_Looping
---@field UberGraphFrame FPointerToUberGraphFrame
---@field Barrier ABP_Barrier_C
local AGC_Barrier_C = {}

---@param Character AActor
---@param HasBarrier boolean
function AGC_Barrier_C:HasBarrierActor(Character, HasBarrier) end
---@param Target AActor
---@param Parameters FGameplayCueParameters
---@param SpawnResults FGameplayCueNotify_SpawnResult
function AGC_Barrier_C:OnApplication(Target, Parameters, SpawnResults) end
---@param Target AActor
---@param Parameters FGameplayCueParameters
---@param SpawnResults FGameplayCueNotify_SpawnResult
function AGC_Barrier_C:OnRemoval(Target, Parameters, SpawnResults) end
---@param EntryPoint int32
function AGC_Barrier_C:ExecuteUbergraph_GC_Barrier(EntryPoint) end


