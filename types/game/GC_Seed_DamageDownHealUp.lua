---@meta

---@class AGC_Seed_DamageDownHealUp_C : AGameplayCueNotify_Looping
---@field UberGraphFrame FPointerToUberGraphFrame
---@field SpawnedMesh UStaticMeshComponent
local AGC_Seed_DamageDownHealUp_C = {}

---@param Target AActor
---@param Parameters FGameplayCueParameters
---@param SpawnResults FGameplayCueNotify_SpawnResult
function AGC_Seed_DamageDownHealUp_C:OnApplication(Target, Parameters, SpawnResults) end
---@param Target AActor
---@param Parameters FGameplayCueParameters
---@param SpawnResults FGameplayCueNotify_SpawnResult
function AGC_Seed_DamageDownHealUp_C:OnLoopingStart(Target, Parameters, SpawnResults) end
---@param Target AActor
---@param Parameters FGameplayCueParameters
---@param SpawnResults FGameplayCueNotify_SpawnResult
function AGC_Seed_DamageDownHealUp_C:OnRemoval(Target, Parameters, SpawnResults) end
---@param EntryPoint int32
function AGC_Seed_DamageDownHealUp_C:ExecuteUbergraph_GC_Seed_DamageDownHealUp(EntryPoint) end


