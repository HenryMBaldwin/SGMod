---@meta

---@class AGC_Enemy_Boss_Death_Looping_C : AGameplayCueNotify_Looping
---@field UberGraphFrame FPointerToUberGraphFrame
local AGC_Enemy_Boss_Death_Looping_C = {}

---@param Target AActor
---@param Parameters FGameplayCueParameters
---@param SpawnResults FGameplayCueNotify_SpawnResult
function AGC_Enemy_Boss_Death_Looping_C:OnLoopingStart(Target, Parameters, SpawnResults) end
---@param EntryPoint int32
function AGC_Enemy_Boss_Death_Looping_C:ExecuteUbergraph_GC_Enemy_Boss_Death_Looping(EntryPoint) end


