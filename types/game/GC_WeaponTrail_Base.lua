---@meta

---@class AGC_WeaponTrail_Base_C : AGameplayCueNotify_Looping
---@field UberGraphFrame FPointerToUberGraphFrame
local AGC_WeaponTrail_Base_C = {}

---@param Target AActor
---@param Parameters FGameplayCueParameters
---@param SpawnResults FGameplayCueNotify_SpawnResult
function AGC_WeaponTrail_Base_C:OnLoopingStart(Target, Parameters, SpawnResults) end
---@param EntryPoint int32
function AGC_WeaponTrail_Base_C:ExecuteUbergraph_GC_WeaponTrail_Base(EntryPoint) end


