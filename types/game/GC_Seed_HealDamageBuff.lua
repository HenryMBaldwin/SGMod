---@meta

---@class AGC_Seed_HealDamageBuff_C : AGameplayCueNotify_Looping
---@field UberGraphFrame FPointerToUberGraphFrame
local AGC_Seed_HealDamageBuff_C = {}

---@param Target AActor
---@param Parameters FGameplayCueParameters
---@param SpawnResults FGameplayCueNotify_SpawnResult
function AGC_Seed_HealDamageBuff_C:OnApplication(Target, Parameters, SpawnResults) end
---@param Target AActor
---@param Parameters FGameplayCueParameters
---@param SpawnResults FGameplayCueNotify_SpawnResult
function AGC_Seed_HealDamageBuff_C:OnLoopingStart(Target, Parameters, SpawnResults) end
---@param EntryPoint int32
function AGC_Seed_HealDamageBuff_C:ExecuteUbergraph_GC_Seed_HealDamageBuff(EntryPoint) end


