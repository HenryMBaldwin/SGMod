---@meta

---@class AGC_RollBurningBuff_Active_C : AGameplayCueNotify_Looping
---@field UberGraphFrame FPointerToUberGraphFrame
---@field BurstSound UAudioComponent
local AGC_RollBurningBuff_Active_C = {}

---@param Target AActor
---@param Parameters FGameplayCueParameters
---@param SpawnResults FGameplayCueNotify_SpawnResult
function AGC_RollBurningBuff_Active_C:OnApplication(Target, Parameters, SpawnResults) end
---@param Target AActor
---@param Parameters FGameplayCueParameters
---@param SpawnResults FGameplayCueNotify_SpawnResult
function AGC_RollBurningBuff_Active_C:OnLoopingStart(Target, Parameters, SpawnResults) end
---@param Target AActor
---@param Parameters FGameplayCueParameters
---@param SpawnResults FGameplayCueNotify_SpawnResult
function AGC_RollBurningBuff_Active_C:OnRemoval(Target, Parameters, SpawnResults) end
---@param EntryPoint int32
function AGC_RollBurningBuff_Active_C:ExecuteUbergraph_GC_RollBurningBuff_Active(EntryPoint) end


