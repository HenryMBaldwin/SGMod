---@meta

---@class AGC_Yogaman_Chanting_Loop_C : AGameplayCueNotify_Looping
---@field UberGraphFrame FPointerToUberGraphFrame
local AGC_Yogaman_Chanting_Loop_C = {}

---@param Target AActor
---@param Parameters FGameplayCueParameters
---@param SpawnResults FGameplayCueNotify_SpawnResult
function AGC_Yogaman_Chanting_Loop_C:OnApplication(Target, Parameters, SpawnResults) end
---@param Target AActor
---@param Parameters FGameplayCueParameters
---@param SpawnResults FGameplayCueNotify_SpawnResult
function AGC_Yogaman_Chanting_Loop_C:OnLoopingStart(Target, Parameters, SpawnResults) end
---@param EntryPoint int32
function AGC_Yogaman_Chanting_Loop_C:ExecuteUbergraph_GC_Yogaman_Chanting_Loop(EntryPoint) end


