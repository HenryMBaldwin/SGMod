---@meta

---@class ABP_TreeWeaponActorBase_C : ANG_TreeWeaponActor
---@field UberGraphFrame FPointerToUberGraphFrame
---@field WeaponSkinnedDecalSampler USkinnedDecalSampler
---@field WeaponVFX_Trail UNiagaraComponent
---@field ChaosColliderChildActor UChildActorComponent
---@field CapsuleCollider UCapsuleComponent
---@field IsAttacking boolean
---@field PreviousLocation FVector
---@field TargetMesh USkeletalMeshComponent
---@field ['Swing Normal'] FVector
---@field ['Swing Direction'] FVector
---@field Scale double
---@field SpawnChance double
---@field StartDelay double
---@field FadeDuration double
---@field DecalMaterial UMaterialInterface
---@field FadeInDuration double
---@field EnemiesHit TMap<AActor, double>
---@field HitEnemy AActor
---@field MaxSize double
---@field BloodDecalLifeSpan float
---@field MinSize double
---@field EnemyCutDecal UMaterialInterface
---@field HitResult FHitResult
---@field FirstEnemyHitDuringAttack boolean
---@field SpawnedVFXTrail UNiagaraComponent
---@field GlowingMaterial UMaterialInstanceDynamic
---@field IsCharged boolean
---@field TimeSinceLastEnvironmentHitCheck double
---@field MinTimeBetweenHits double
---@field HitComponent UPrimitiveComponent
---@field AttackDuration double
---@field AttackDurationLeft double
---@field HitDecalSubUV int32
---@field PlayerSkinnedDecalSampler USkinnedDecalSampler
local ABP_TreeWeaponActorBase_C = {}

---@param HitLocation FVector
function ABP_TreeWeaponActorBase_C:GetHitDecalRotation(HitLocation) end
---@param ClosestPhysPosition FVector
---@param InNormal FVector
---@param OutNormal FVector
function ABP_TreeWeaponActorBase_C:GetWeaponBloodEffectNormal(ClosestPhysPosition, InNormal, OutNormal) end
---@param DeltaTime double
function ABP_TreeWeaponActorBase_C:SpawnEnemyHitEffect(DeltaTime) end
---@param DeltaTime double
function ABP_TreeWeaponActorBase_C:SpawnEnvironmentHitEffects(DeltaTime) end
function ABP_TreeWeaponActorBase_C:InitWeaponVFX() end
function ABP_TreeWeaponActorBase_C:SetHitResult() end
function ABP_TreeWeaponActorBase_C:UserConstructionScript() end
function ABP_TreeWeaponActorBase_C:ReceiveBeginPlay() end
---@param IsCrit boolean
---@param Duration double
function ABP_TreeWeaponActorBase_C:BeginAttack(IsCrit, Duration) end
function ABP_TreeWeaponActorBase_C:EndAttack() end
---@param Data TArray<FBasicParticleData>
---@param NiagaraSystem UNiagaraSystem
---@param SimulationPositionOffset FVector
function ABP_TreeWeaponActorBase_C:ReceiveParticleData(Data, NiagaraSystem, SimulationPositionOffset) end
---@param DeltaSeconds float
function ABP_TreeWeaponActorBase_C:ReceiveTick(DeltaSeconds) end
---@param OverlappedComponent UPrimitiveComponent
---@param OtherActor AActor
---@param OtherComp UPrimitiveComponent
---@param OtherBodyIndex int32
---@param bFromSweep boolean
---@param SweepResult FHitResult
function ABP_TreeWeaponActorBase_C:BndEvt__BP_TreeWeaponActorBase_CapsuleCollider_K2Node_ComponentBoundEvent_0_ComponentBeginOverlapSignature__DelegateSignature(OverlappedComponent, OtherActor, OtherComp, OtherBodyIndex, bFromSweep, SweepResult) end
---@param EntryPoint int32
function ABP_TreeWeaponActorBase_C:ExecuteUbergraph_BP_TreeWeaponActorBase(EntryPoint) end


