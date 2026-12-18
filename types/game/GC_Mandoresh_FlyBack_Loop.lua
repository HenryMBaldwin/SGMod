---@meta

---@class AGC_Mandoresh_FlyBack_Loop_C : AGameplayCueNotify_Looping
---@field UberGraphFrame FPointerToUberGraphFrame
---@field AudioLoop UAudioComponent
local AGC_Mandoresh_FlyBack_Loop_C = {}

---@param Target AActor
---@param Parameters FGameplayCueParameters
---@param SpawnResults FGameplayCueNotify_SpawnResult
function AGC_Mandoresh_FlyBack_Loop_C:OnApplication(Target, Parameters, SpawnResults) end
---@param Target AActor
---@param Parameters FGameplayCueParameters
---@param SpawnResults FGameplayCueNotify_SpawnResult
function AGC_Mandoresh_FlyBack_Loop_C:OnRemoval(Target, Parameters, SpawnResults) end
---@param EntryPoint int32
function AGC_Mandoresh_FlyBack_Loop_C:ExecuteUbergraph_GC_Mandoresh_FlyBack_Loop(EntryPoint) end


