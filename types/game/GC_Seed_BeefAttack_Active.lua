---@meta

---@class AGC_Seed_BeefAttack_Active_C : AGameplayCueNotify_Looping
---@field UberGraphFrame FPointerToUberGraphFrame
---@field ParticleSystem UNiagaraComponent
local AGC_Seed_BeefAttack_Active_C = {}

---@param Target AActor
---@param Parameters FGameplayCueParameters
---@param SpawnResults FGameplayCueNotify_SpawnResult
function AGC_Seed_BeefAttack_Active_C:OnLoopingStart(Target, Parameters, SpawnResults) end
---@param Target AActor
---@param Parameters FGameplayCueParameters
---@param SpawnResults FGameplayCueNotify_SpawnResult
function AGC_Seed_BeefAttack_Active_C:OnRemoval(Target, Parameters, SpawnResults) end
---@param EntryPoint int32
function AGC_Seed_BeefAttack_Active_C:ExecuteUbergraph_GC_Seed_BeefAttack_Active(EntryPoint) end


