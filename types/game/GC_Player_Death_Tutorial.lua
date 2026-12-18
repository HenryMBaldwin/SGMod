---@meta

---@class AGC_Player_Death_Tutorial_C : AGameplayCueNotify_Looping
---@field UberGraphFrame FPointerToUberGraphFrame
---@field Material UMaterialInstanceDynamic
---@field Material_2 UMaterialInstanceDynamic
---@field IsActive boolean
---@field Intensity double
---@field TimeElapsed double
---@field Duration double
local AGC_Player_Death_Tutorial_C = {}

---@param Target AActor
---@param Parameters FGameplayCueParameters
---@param SpawnResults FGameplayCueNotify_SpawnResult
function AGC_Player_Death_Tutorial_C:OnApplication(Target, Parameters, SpawnResults) end
---@param Target AActor
---@param Parameters FGameplayCueParameters
---@param SpawnResults FGameplayCueNotify_SpawnResult
function AGC_Player_Death_Tutorial_C:OnRemoval(Target, Parameters, SpawnResults) end
---@param DeltaSeconds float
function AGC_Player_Death_Tutorial_C:ReceiveTick(DeltaSeconds) end
---@param EntryPoint int32
function AGC_Player_Death_Tutorial_C:ExecuteUbergraph_GC_Player_Death_Tutorial(EntryPoint) end


