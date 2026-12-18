---@meta

---@class AGC_SummonPygmyMarker_C : AGameplayCueNotify_Looping
---@field UberGraphFrame FPointerToUberGraphFrame
local AGC_SummonPygmyMarker_C = {}

---@param Target AActor
---@param Parameters FGameplayCueParameters
---@param SpawnResults FGameplayCueNotify_SpawnResult
function AGC_SummonPygmyMarker_C:OnApplication(Target, Parameters, SpawnResults) end
---@param EntryPoint int32
function AGC_SummonPygmyMarker_C:ExecuteUbergraph_GC_SummonPygmyMarker(EntryPoint) end


