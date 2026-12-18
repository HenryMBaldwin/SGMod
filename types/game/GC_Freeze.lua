---@meta

---@class AGC_Freeze_C : AGameplayCueNotify_Looping
---@field UberGraphFrame FPointerToUberGraphFrame
---@field DynamicMaterialInstance UMaterialInterface
---@field MaterialStorage TArray<UMaterialInterface>
local AGC_Freeze_C = {}

---@param Target AActor
---@param Parameters FGameplayCueParameters
---@param SpawnResults FGameplayCueNotify_SpawnResult
function AGC_Freeze_C:OnLoopingStart(Target, Parameters, SpawnResults) end
---@param Target AActor
---@param Parameters FGameplayCueParameters
---@param SpawnResults FGameplayCueNotify_SpawnResult
function AGC_Freeze_C:OnRemoval(Target, Parameters, SpawnResults) end
---@param EntryPoint int32
function AGC_Freeze_C:ExecuteUbergraph_GC_Freeze(EntryPoint) end


