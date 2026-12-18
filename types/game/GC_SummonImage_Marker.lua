---@meta

---@class AGC_SummonImage_Marker_C : AGameplayCueNotify_Looping
---@field UberGraphFrame FPointerToUberGraphFrame
---@field Niagara UFXSystemComponent
local AGC_SummonImage_Marker_C = {}

---@param Target AActor
---@param Parameters FGameplayCueParameters
---@param SpawnResults FGameplayCueNotify_SpawnResult
function AGC_SummonImage_Marker_C:OnLoopingStart(Target, Parameters, SpawnResults) end
---@param Target AActor
---@param Parameters FGameplayCueParameters
---@param SpawnResults FGameplayCueNotify_SpawnResult
function AGC_SummonImage_Marker_C:OnRecurring(Target, Parameters, SpawnResults) end
---@param Target AActor
---@param Parameters FGameplayCueParameters
---@param SpawnResults FGameplayCueNotify_SpawnResult
function AGC_SummonImage_Marker_C:OnRemoval(Target, Parameters, SpawnResults) end
---@param EntryPoint int32
function AGC_SummonImage_Marker_C:ExecuteUbergraph_GC_SummonImage_Marker(EntryPoint) end


