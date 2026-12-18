---@meta

---@class AGC_Secondary_SwingTrail_C : AGameplayCueNotify_Looping
---@field UberGraphFrame FPointerToUberGraphFrame
---@field SpawnedEffect UNiagaraComponent
local AGC_Secondary_SwingTrail_C = {}

---@param Target AActor
---@param Parameters FGameplayCueParameters
---@param SpawnResults FGameplayCueNotify_SpawnResult
function AGC_Secondary_SwingTrail_C:OnLoopingStart(Target, Parameters, SpawnResults) end
---@param EntryPoint int32
function AGC_Secondary_SwingTrail_C:ExecuteUbergraph_GC_Secondary_SwingTrail(EntryPoint) end


