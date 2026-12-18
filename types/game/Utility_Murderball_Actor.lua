---@meta

---@class AUtility_Murderball_Actor_C : AActor
---@field UberGraphFrame FPointerToUberGraphFrame
---@field DamageRadius USphereComponent
---@field Attaresh_HandMonster_03 USkeletalMeshComponent
---@field NS_Murderball UNiagaraComponent
---@field DefaultSceneRoot USceneComponent
---@field VFX UNiagaraComponent
---@field IgnoreActors TArray<AActor>
---@field TargetActor AActor
---@field CanGetNewTarget boolean
---@field DamageSpec FGameplayEffectSpecHandle
---@field TargetAcquisitionTimer FTimerHandle
---@field AudioLoop UAudioComponent
local AUtility_Murderball_Actor_C = {}

---@param OverlappedComponent UPrimitiveComponent
---@param OtherActor AActor
---@param OtherComp UPrimitiveComponent
---@param OtherBodyIndex int32
---@param bFromSweep boolean
---@param SweepResult FHitResult
function AUtility_Murderball_Actor_C:BndEvt__Utility_Murderball_Actor_DamageRadius_K2Node_ComponentBoundEvent_1_ComponentBeginOverlapSignature__DelegateSignature(OverlappedComponent, OtherActor, OtherComp, OtherBodyIndex, bFromSweep, SweepResult) end
---@param DeltaSeconds float
function AUtility_Murderball_Actor_C:ReceiveTick(DeltaSeconds) end
function AUtility_Murderball_Actor_C:TryGetNewTarget() end
function AUtility_Murderball_Actor_C:ReceiveBeginPlay() end
function AUtility_Murderball_Actor_C:ReceiveDestroyed() end
function AUtility_Murderball_Actor_C:Grab() end
---@param EntryPoint int32
function AUtility_Murderball_Actor_C:ExecuteUbergraph_Utility_Murderball_Actor(EntryPoint) end


