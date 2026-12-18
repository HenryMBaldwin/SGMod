---@meta

---@class AGC_FireSlammer_FireCircle_C : AGameplayCueNotify_Looping
---@field UberGraphFrame FPointerToUberGraphFrame
local AGC_FireSlammer_FireCircle_C = {}

---@param Target AActor
---@param Parameters FGameplayCueParameters
---@param SpawnResults FGameplayCueNotify_SpawnResult
function AGC_FireSlammer_FireCircle_C:OnLoopingStart(Target, Parameters, SpawnResults) end
---@param EntryPoint int32
function AGC_FireSlammer_FireCircle_C:ExecuteUbergraph_GC_FireSlammer_FireCircle(EntryPoint) end


