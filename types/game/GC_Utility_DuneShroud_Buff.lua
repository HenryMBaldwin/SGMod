---@meta

---@class AGC_Utility_DuneShroud_Buff_C : AGameplayCueNotify_Looping
---@field UberGraphFrame FPointerToUberGraphFrame
---@field UtilityAudio UAudioComponent
local AGC_Utility_DuneShroud_Buff_C = {}

---@param Target AActor
---@param Parameters FGameplayCueParameters
---@param SpawnResults FGameplayCueNotify_SpawnResult
function AGC_Utility_DuneShroud_Buff_C:OnApplication(Target, Parameters, SpawnResults) end
---@param Target AActor
---@param Parameters FGameplayCueParameters
---@param SpawnResults FGameplayCueNotify_SpawnResult
function AGC_Utility_DuneShroud_Buff_C:OnLoopingStart(Target, Parameters, SpawnResults) end
---@param EntryPoint int32
function AGC_Utility_DuneShroud_Buff_C:ExecuteUbergraph_GC_Utility_DuneShroud_Buff(EntryPoint) end


