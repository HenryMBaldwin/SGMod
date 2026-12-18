---@meta

---@class AGC_Fumble_Loop_C : AGameplayCueNotify_Looping
---@field UberGraphFrame FPointerToUberGraphFrame
---@field ParticleSystem UNiagaraComponent
local AGC_Fumble_Loop_C = {}

---@param Target AActor
---@param Parameters FGameplayCueParameters
---@param SpawnResults FGameplayCueNotify_SpawnResult
function AGC_Fumble_Loop_C:OnLoopingStart(Target, Parameters, SpawnResults) end
---@param Target AActor
---@param Parameters FGameplayCueParameters
---@param SpawnResults FGameplayCueNotify_SpawnResult
function AGC_Fumble_Loop_C:OnRemoval(Target, Parameters, SpawnResults) end
---@param EntryPoint int32
function AGC_Fumble_Loop_C:ExecuteUbergraph_GC_Fumble_Loop(EntryPoint) end


