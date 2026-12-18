---@meta

---@class AGC_Player_Downed_Idle_C : AGameplayCueNotify_Looping
---@field UberGraphFrame FPointerToUberGraphFrame
---@field DownedLoop UAudioComponent
local AGC_Player_Downed_Idle_C = {}

---@param Target AActor
---@param Parameters FGameplayCueParameters
---@param SpawnResults FGameplayCueNotify_SpawnResult
function AGC_Player_Downed_Idle_C:OnApplication(Target, Parameters, SpawnResults) end
---@param Target AActor
---@param Parameters FGameplayCueParameters
---@param SpawnResults FGameplayCueNotify_SpawnResult
function AGC_Player_Downed_Idle_C:OnRemoval(Target, Parameters, SpawnResults) end
---@param EntryPoint int32
function AGC_Player_Downed_Idle_C:ExecuteUbergraph_GC_Player_Downed_Idle(EntryPoint) end


