---@meta

---@class AGC_Weed_SecondaryBleed_BuffLeft_C : AGameplayCueNotify_Looping
---@field UberGraphFrame FPointerToUberGraphFrame
---@field BurstSound UAudioComponent
local AGC_Weed_SecondaryBleed_BuffLeft_C = {}

---@param Target AActor
---@param Parameters FGameplayCueParameters
---@param SpawnResults FGameplayCueNotify_SpawnResult
function AGC_Weed_SecondaryBleed_BuffLeft_C:OnApplication(Target, Parameters, SpawnResults) end
---@param Target AActor
---@param Parameters FGameplayCueParameters
---@param SpawnResults FGameplayCueNotify_SpawnResult
function AGC_Weed_SecondaryBleed_BuffLeft_C:OnRemoval(Target, Parameters, SpawnResults) end
---@param EntryPoint int32
function AGC_Weed_SecondaryBleed_BuffLeft_C:ExecuteUbergraph_GC_Weed_SecondaryBleed_BuffLeft(EntryPoint) end


