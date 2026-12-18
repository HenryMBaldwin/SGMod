---@meta

---@class ABP_Seed_DroneCompanion_C : AActor
---@field UberGraphFrame FPointerToUberGraphFrame
---@field NS_InsectSwarm_01 UNiagaraComponent
---@field Capsule UCapsuleComponent
---@field DefaultSceneRoot USceneComponent
---@field Interval double
---@field AbilityRef UGA_Seed_DroneCompanion_C
---@field AoeRadius double
---@field PlayerRef ACharacter
---@field TargetLocation FVector
---@field PlayerOffset FVector
---@field InterpSpeedCurrent double
---@field InterpSpeedTarget double
local ABP_Seed_DroneCompanion_C = {}

---@param DeltaSeconds float
---@param Target AActor
---@param LocationTarget FVector
---@param RotationTarget FRotator
function ABP_Seed_DroneCompanion_C:GetInterpLocation(DeltaSeconds, Target, LocationTarget, RotationTarget) end
function ABP_Seed_DroneCompanion_C:SetPlayerOffset() end
function ABP_Seed_DroneCompanion_C:ReceiveBeginPlay() end
---@param DeltaSeconds float
function ABP_Seed_DroneCompanion_C:ReceiveTick(DeltaSeconds) end
function ABP_Seed_DroneCompanion_C:FindTargets() end
function ABP_Seed_DroneCompanion_C:SetOffset() end
---@param OverlappedComponent UPrimitiveComponent
---@param OtherActor AActor
---@param OtherComp UPrimitiveComponent
---@param OtherBodyIndex int32
---@param bFromSweep boolean
---@param SweepResult FHitResult
function ABP_Seed_DroneCompanion_C:BndEvt__BP_Seed_DroneCompanion_Capsule_K2Node_ComponentBoundEvent_0_ComponentBeginOverlapSignature__DelegateSignature(OverlappedComponent, OtherActor, OtherComp, OtherBodyIndex, bFromSweep, SweepResult) end
---@param EntryPoint int32
function ABP_Seed_DroneCompanion_C:ExecuteUbergraph_BP_Seed_DroneCompanion(EntryPoint) end


