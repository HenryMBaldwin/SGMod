---@meta

---@class AGC_Upgrade_Mace_Special_DebuffEffect_C : AGameplayCueNotify_Looping
---@field UberGraphFrame FPointerToUberGraphFrame
local AGC_Upgrade_Mace_Special_DebuffEffect_C = {}

---@param Target AActor
---@param Parameters FGameplayCueParameters
---@param SpawnResults FGameplayCueNotify_SpawnResult
function AGC_Upgrade_Mace_Special_DebuffEffect_C:OnApplication(Target, Parameters, SpawnResults) end
---@param Target AActor
---@param Parameters FGameplayCueParameters
---@param SpawnResults FGameplayCueNotify_SpawnResult
function AGC_Upgrade_Mace_Special_DebuffEffect_C:OnLoopingStart(Target, Parameters, SpawnResults) end
---@param EntryPoint int32
function AGC_Upgrade_Mace_Special_DebuffEffect_C:ExecuteUbergraph_GC_Upgrade_Mace_Special_DebuffEffect(EntryPoint) end


