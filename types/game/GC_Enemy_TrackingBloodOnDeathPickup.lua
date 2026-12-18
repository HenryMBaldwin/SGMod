---@meta

---@class AGC_Enemy_TrackingBloodOnDeathPickup_C : AGameplayCueNotify_BurstLatent
---@field UberGraphFrame FPointerToUberGraphFrame
---@field Target ANG_Player_Character
---@field Particle UNiagaraComponent
local AGC_Enemy_TrackingBloodOnDeathPickup_C = {}

---@param MyTarget AActor
---@param Parameters FGameplayCueParameters
function AGC_Enemy_TrackingBloodOnDeathPickup_C:OnRemove(MyTarget, Parameters) end
---@param Target AActor
---@param Parameters FGameplayCueParameters
---@param SpawnResults FGameplayCueNotify_SpawnResult
function AGC_Enemy_TrackingBloodOnDeathPickup_C:OnBurst(Target, Parameters, SpawnResults) end
---@param DeltaSeconds float
function AGC_Enemy_TrackingBloodOnDeathPickup_C:ReceiveTick(DeltaSeconds) end
---@param PSystem UNiagaraComponent
function AGC_Enemy_TrackingBloodOnDeathPickup_C:OnSystemFinished_Event(PSystem) end
---@param Data TArray<FBasicParticleData>
---@param NiagaraSystem UNiagaraSystem
---@param SimulationPositionOffset FVector
function AGC_Enemy_TrackingBloodOnDeathPickup_C:ReceiveParticleData(Data, NiagaraSystem, SimulationPositionOffset) end
function AGC_Enemy_TrackingBloodOnDeathPickup_C:Cleanup() end
---@param EntryPoint int32
function AGC_Enemy_TrackingBloodOnDeathPickup_C:ExecuteUbergraph_GC_Enemy_TrackingBloodOnDeathPickup(EntryPoint) end


