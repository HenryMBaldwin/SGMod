---@meta

---@class ABP_CurvedSword_Secondary_1_Projectile_C : ANG_Projectile
---@field UberGraphFrame FPointerToUberGraphFrame
---@field NS_WeaponTrail_08 UNiagaraComponent
---@field NS_WeaponTrail_06 UNiagaraComponent
---@field HitBox UCapsuleComponent
---@field PointLight UPointLightComponent
---@field SkeletalMesh USkeletalMeshComponent
---@field Root USceneComponent
---@field NS_WeaponTrail_09 UNiagaraComponent
---@field NS_WeaponTrail_07 UNiagaraComponent
---@field NS_WeaponTrail_05 UNiagaraComponent
---@field ProjectileMovement UProjectileMovementComponent
---@field DamageMultiplier double
---@field FatigueMultiplier double
---@field HitEffect UNiagaraSystem
---@field ActivationDelay float
---@field Ability UGA_CurvedSword_Secondary_1_C
---@field SpawnedVFXSystem UNiagaraComponent
---@field ShouldExplode boolean
---@field HasExploded boolean
---@field NiagaraSystem UNiagaraSystem
---@field IsSingleTarget boolean
---@field DamageLifetimeCurve UCurveFloat
---@field Timestamp double
local ABP_CurvedSword_Secondary_1_Projectile_C = {}

function ABP_CurvedSword_Secondary_1_Projectile_C:ReceiveBeginPlay() end
function ABP_CurvedSword_Secondary_1_Projectile_C:FireSelf() end
function ABP_CurvedSword_Secondary_1_Projectile_C:DestroySelf() end
---@param OverlappedComponent UPrimitiveComponent
---@param OtherActor AActor
---@param OtherComp UPrimitiveComponent
---@param OtherBodyIndex int32
---@param bFromSweep boolean
---@param SweepResult FHitResult
function ABP_CurvedSword_Secondary_1_Projectile_C:BndEvt__BP_Daodao_Special_Projectile_Capsule_K2Node_ComponentBoundEvent_0_ComponentBeginOverlapSignature__DelegateSignature(OverlappedComponent, OtherActor, OtherComp, OtherBodyIndex, bFromSweep, SweepResult) end
---@param EntryPoint int32
function ABP_CurvedSword_Secondary_1_Projectile_C:ExecuteUbergraph_BP_CurvedSword_Secondary_1_Projectile(EntryPoint) end


