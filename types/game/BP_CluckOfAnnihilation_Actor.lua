---@meta

---@class ABP_CluckOfAnnihilation_Actor_C : ABP_Enemy_Character_Base_C
---@field UberGraphFrame FPointerToUberGraphFrame
---@field Sphere USphereComponent
---@field ExplosionRadius float
---@field ExplosionLocation FVector
---@field DamageEffectSpec FGameplayEffectSpecHandle
local ABP_CluckOfAnnihilation_Actor_C = {}

---@param OtherActor AActor
function ABP_CluckOfAnnihilation_Actor_C:ReceiveActorBeginOverlap(OtherActor) end
function ABP_CluckOfAnnihilation_Actor_C:Explode() end
function ABP_CluckOfAnnihilation_Actor_C:ReceiveBeginPlay() end
function ABP_CluckOfAnnihilation_Actor_C:ServerOnInitEnemy() end
---@param OverlappedComponent UPrimitiveComponent
---@param OtherActor AActor
---@param OtherComp UPrimitiveComponent
---@param OtherBodyIndex int32
---@param bFromSweep boolean
---@param SweepResult FHitResult
function ABP_CluckOfAnnihilation_Actor_C:BndEvt__BP_CluckOfAnnihilation_Actor_Sphere_K2Node_ComponentBoundEvent_0_ComponentBeginOverlapSignature__DelegateSignature(OverlappedComponent, OtherActor, OtherComp, OtherBodyIndex, bFromSweep, SweepResult) end
---@param Target AActor
function ABP_CluckOfAnnihilation_Actor_C:TryExplode(Target) end
---@param EntryPoint int32
function ABP_CluckOfAnnihilation_Actor_C:ExecuteUbergraph_BP_CluckOfAnnihilation_Actor(EntryPoint) end


