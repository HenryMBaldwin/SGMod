---@meta

---@class AGC_Priest_02_Primary_Explosions_C : AGameplayCueNotify_BurstLatent
---@field UberGraphFrame FPointerToUberGraphFrame
---@field WorldContextActor AActor
local AGC_Priest_02_Primary_Explosions_C = {}

---@param Target AActor
---@param Parameters FGameplayCueParameters
---@param SpawnResults FGameplayCueNotify_SpawnResult
function AGC_Priest_02_Primary_Explosions_C:OnBurst(Target, Parameters, SpawnResults) end
---@param EntryPoint int32
function AGC_Priest_02_Primary_Explosions_C:ExecuteUbergraph_GC_Priest_02_Primary_Explosions(EntryPoint) end


