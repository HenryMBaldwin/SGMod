---@meta

---@class AGC_Twinswords_Secondary_Buff_C : AGameplayCueNotify_Looping
---@field UberGraphFrame FPointerToUberGraphFrame
---@field SpawnedSystems TArray<UNiagaraComponent>
local AGC_Twinswords_Secondary_Buff_C = {}

---@param Target AActor
---@param Parameters FGameplayCueParameters
---@param SpawnResults FGameplayCueNotify_SpawnResult
function AGC_Twinswords_Secondary_Buff_C:OnLoopingStart(Target, Parameters, SpawnResults) end
---@param Target AActor
---@param Parameters FGameplayCueParameters
---@param SpawnResults FGameplayCueNotify_SpawnResult
function AGC_Twinswords_Secondary_Buff_C:OnRemoval(Target, Parameters, SpawnResults) end
---@param EntryPoint int32
function AGC_Twinswords_Secondary_Buff_C:ExecuteUbergraph_GC_Twinswords_Secondary_Buff(EntryPoint) end


