---@meta

---@class AGC_Player_Death_Looping_C : AGameplayCueNotify_Looping
---@field UberGraphFrame FPointerToUberGraphFrame
---@field Material UMaterialInstanceDynamic
---@field IsActive boolean
---@field Intensity double
local AGC_Player_Death_Looping_C = {}

---@param DeltaSeconds float
function AGC_Player_Death_Looping_C:ReceiveTick(DeltaSeconds) end
---@param Target AActor
---@param Parameters FGameplayCueParameters
---@param SpawnResults FGameplayCueNotify_SpawnResult
function AGC_Player_Death_Looping_C:OnRemoval(Target, Parameters, SpawnResults) end
---@param Target AActor
---@param Parameters FGameplayCueParameters
---@param SpawnResults FGameplayCueNotify_SpawnResult
function AGC_Player_Death_Looping_C:OnApplication(Target, Parameters, SpawnResults) end
---@param EntryPoint int32
function AGC_Player_Death_Looping_C:ExecuteUbergraph_GC_Player_Death_Looping(EntryPoint) end


