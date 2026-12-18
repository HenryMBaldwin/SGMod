---@meta

---@class AGC_HallowedBranch_Charge_C : AGameplayCueNotify_Looping
---@field UberGraphFrame FPointerToUberGraphFrame
---@field AudioComponent UAudioComponent
local AGC_HallowedBranch_Charge_C = {}

---@param Target AActor
---@param Parameters FGameplayCueParameters
---@param SpawnResults FGameplayCueNotify_SpawnResult
function AGC_HallowedBranch_Charge_C:OnApplication(Target, Parameters, SpawnResults) end
---@param Target AActor
---@param Parameters FGameplayCueParameters
---@param SpawnResults FGameplayCueNotify_SpawnResult
function AGC_HallowedBranch_Charge_C:OnRemoval(Target, Parameters, SpawnResults) end
---@param EntryPoint int32
function AGC_HallowedBranch_Charge_C:ExecuteUbergraph_GC_HallowedBranch_Charge(EntryPoint) end


