---@meta

---@class AGC_Blessing_SoulConversionOrb_C : AGameplayCueNotify_Looping
---@field UberGraphFrame FPointerToUberGraphFrame
local AGC_Blessing_SoulConversionOrb_C = {}

---@param Target AActor
---@param Parameters FGameplayCueParameters
---@param SpawnResults FGameplayCueNotify_SpawnResult
function AGC_Blessing_SoulConversionOrb_C:OnLoopingStart(Target, Parameters, SpawnResults) end
---@param EntryPoint int32
function AGC_Blessing_SoulConversionOrb_C:ExecuteUbergraph_GC_Blessing_SoulConversionOrb(EntryPoint) end


