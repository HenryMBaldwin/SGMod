---@meta

---@class AGC_Seed_UtilityUseBuff_Effect_C : AGameplayCueNotify_Looping
---@field UberGraphFrame FPointerToUberGraphFrame
local AGC_Seed_UtilityUseBuff_Effect_C = {}

---@param Target AActor
---@param Parameters FGameplayCueParameters
---@param SpawnResults FGameplayCueNotify_SpawnResult
function AGC_Seed_UtilityUseBuff_Effect_C:OnApplication(Target, Parameters, SpawnResults) end
---@param Target AActor
---@param Parameters FGameplayCueParameters
---@param SpawnResults FGameplayCueNotify_SpawnResult
function AGC_Seed_UtilityUseBuff_Effect_C:OnLoopingStart(Target, Parameters, SpawnResults) end
---@param EntryPoint int32
function AGC_Seed_UtilityUseBuff_Effect_C:ExecuteUbergraph_GC_Seed_UtilityUseBuff_Effect(EntryPoint) end


