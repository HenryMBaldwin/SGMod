---@meta

---@class AGC_Yogaman_Teleport_C : AGameplayCueNotify_Looping
---@field UberGraphFrame FPointerToUberGraphFrame
---@field TeleportStartDissolveTimer FTimerHandle
---@field Mesh USkeletalMeshComponent
---@field TeleportEndDissolveTimer FTimerHandle
---@field DissolveAlpha double
---@field NotifyWrapperer UObject
---@field Duration float
---@field TimeElapsed float
---@field Goal double
---@field MontageRate float
local AGC_Yogaman_Teleport_C = {}

---@param Target AActor
---@param Parameters FGameplayCueParameters
---@param SpawnResults FGameplayCueNotify_SpawnResult
function AGC_Yogaman_Teleport_C:OnLoopingStart(Target, Parameters, SpawnResults) end
---@param Target AActor
---@param Parameters FGameplayCueParameters
---@param SpawnResults FGameplayCueNotify_SpawnResult
function AGC_Yogaman_Teleport_C:OnRemoval(Target, Parameters, SpawnResults) end
---@param DeltaSeconds float
function AGC_Yogaman_Teleport_C:ReceiveTick(DeltaSeconds) end
---@param EntryPoint int32
function AGC_Yogaman_Teleport_C:ExecuteUbergraph_GC_Yogaman_Teleport(EntryPoint) end


