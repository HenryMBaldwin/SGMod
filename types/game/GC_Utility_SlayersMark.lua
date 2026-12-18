---@meta

---@class AGC_Utility_SlayersMark_C : AGameplayCueNotify_Looping
---@field UberGraphFrame FPointerToUberGraphFrame
---@field MarkEffect UNiagaraComponent
local AGC_Utility_SlayersMark_C = {}

---@param Target AActor
---@param Parameters FGameplayCueParameters
---@param SpawnResults FGameplayCueNotify_SpawnResult
function AGC_Utility_SlayersMark_C:OnLoopingStart(Target, Parameters, SpawnResults) end
---@param Target AActor
---@param Parameters FGameplayCueParameters
---@param SpawnResults FGameplayCueNotify_SpawnResult
function AGC_Utility_SlayersMark_C:OnRemoval(Target, Parameters, SpawnResults) end
---@param Target AActor
---@param Parameters FGameplayCueParameters
---@param SpawnResults FGameplayCueNotify_SpawnResult
function AGC_Utility_SlayersMark_C:OnApplication(Target, Parameters, SpawnResults) end
---@param EntryPoint int32
function AGC_Utility_SlayersMark_C:ExecuteUbergraph_GC_Utility_SlayersMark(EntryPoint) end


