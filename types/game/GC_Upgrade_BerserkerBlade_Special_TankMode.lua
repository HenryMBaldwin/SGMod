---@meta

---@class AGC_Upgrade_BerserkerBlade_Special_TankMode_C : AGameplayCueNotify_Looping
---@field UberGraphFrame FPointerToUberGraphFrame
---@field Particles TArray<UNiagaraComponent>
local AGC_Upgrade_BerserkerBlade_Special_TankMode_C = {}

---@param Target AActor
---@param Parameters FGameplayCueParameters
---@param SpawnResults FGameplayCueNotify_SpawnResult
function AGC_Upgrade_BerserkerBlade_Special_TankMode_C:OnApplication(Target, Parameters, SpawnResults) end
---@param Target AActor
---@param Parameters FGameplayCueParameters
---@param SpawnResults FGameplayCueNotify_SpawnResult
function AGC_Upgrade_BerserkerBlade_Special_TankMode_C:OnRemoval(Target, Parameters, SpawnResults) end
---@param EntryPoint int32
function AGC_Upgrade_BerserkerBlade_Special_TankMode_C:ExecuteUbergraph_GC_Upgrade_BerserkerBlade_Special_TankMode(EntryPoint) end


