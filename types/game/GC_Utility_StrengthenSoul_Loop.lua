---@meta

---@class AGC_Utility_StrengthenSoul_Loop_C : AGameplayCueNotify_Looping
---@field UberGraphFrame FPointerToUberGraphFrame
---@field AudioLoop UAudioComponent
local AGC_Utility_StrengthenSoul_Loop_C = {}

---@param Target AActor
---@param Parameters FGameplayCueParameters
---@param SpawnResults FGameplayCueNotify_SpawnResult
function AGC_Utility_StrengthenSoul_Loop_C:OnApplication(Target, Parameters, SpawnResults) end
---@param Target AActor
---@param Parameters FGameplayCueParameters
---@param SpawnResults FGameplayCueNotify_SpawnResult
function AGC_Utility_StrengthenSoul_Loop_C:OnRemoval(Target, Parameters, SpawnResults) end
---@param EntryPoint int32
function AGC_Utility_StrengthenSoul_Loop_C:ExecuteUbergraph_GC_Utility_StrengthenSoul_Loop(EntryPoint) end


