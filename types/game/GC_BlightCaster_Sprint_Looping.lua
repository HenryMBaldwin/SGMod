---@meta

---@class AGC_BlightCaster_Sprint_Looping_C : AGameplayCueNotify_Looping
---@field UberGraphFrame FPointerToUberGraphFrame
local AGC_BlightCaster_Sprint_Looping_C = {}

---@param Target AActor
---@param Parameters FGameplayCueParameters
---@param SpawnResults FGameplayCueNotify_SpawnResult
function AGC_BlightCaster_Sprint_Looping_C:OnApplication(Target, Parameters, SpawnResults) end
---@param Target AActor
---@param Parameters FGameplayCueParameters
---@param SpawnResults FGameplayCueNotify_SpawnResult
function AGC_BlightCaster_Sprint_Looping_C:OnRemoval(Target, Parameters, SpawnResults) end
---@param EntryPoint int32
function AGC_BlightCaster_Sprint_Looping_C:ExecuteUbergraph_GC_BlightCaster_Sprint_Looping(EntryPoint) end


