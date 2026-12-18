---@meta

---@class AGC_DeepWater_Ripples_C : AGameplayCueNotify_Looping
---@field UberGraphFrame FPointerToUberGraphFrame
---@field WaterAudioLoop UAudioComponent
---@field Timer FTimerHandle
---@field TargetActor AActor
---@field Niagara UNiagaraComponent
local AGC_DeepWater_Ripples_C = {}

---@param Parameters FGameplayCueParameters
function AGC_DeepWater_Ripples_C:SpawnParticles(Parameters) end
---@param Target AActor
---@param Parameters FGameplayCueParameters
---@param SpawnResults FGameplayCueNotify_SpawnResult
function AGC_DeepWater_Ripples_C:OnApplication(Target, Parameters, SpawnResults) end
---@param Target AActor
---@param Parameters FGameplayCueParameters
---@param SpawnResults FGameplayCueNotify_SpawnResult
function AGC_DeepWater_Ripples_C:OnRemoval(Target, Parameters, SpawnResults) end
function AGC_DeepWater_Ripples_C:UpdateAudio() end
---@param DeltaSeconds float
function AGC_DeepWater_Ripples_C:ReceiveTick(DeltaSeconds) end
function AGC_DeepWater_Ripples_C:UpdateVFXPosition() end
---@param EntryPoint int32
function AGC_DeepWater_Ripples_C:ExecuteUbergraph_GC_DeepWater_Ripples(EntryPoint) end


