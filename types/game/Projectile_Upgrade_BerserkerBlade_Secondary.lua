---@meta

---@class AProjectile_Upgrade_BerserkerBlade_Secondary_C : ANG_Projectile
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
---@field Ability UGA_BerserkerBlade_Secondary_C
---@field SpawnedVFXSystem UNiagaraComponent
---@field NiagaraSystem UNiagaraSystem
---@field HitEnemies TArray<AActor>
---@field CanDealDamage boolean
local AProjectile_Upgrade_BerserkerBlade_Secondary_C = {}

function AProjectile_Upgrade_BerserkerBlade_Secondary_C:ReceiveBeginPlay() end
function AProjectile_Upgrade_BerserkerBlade_Secondary_C:FireSelf() end
function AProjectile_Upgrade_BerserkerBlade_Secondary_C:DestroySelf() end
---@param OverlappedComponent UPrimitiveComponent
---@param OtherActor AActor
---@param OtherComp UPrimitiveComponent
---@param OtherBodyIndex int32
---@param bFromSweep boolean
---@param SweepResult FHitResult
function AProjectile_Upgrade_BerserkerBlade_Secondary_C:BndEvt__BP_Daodao_Special_Projectile_Capsule_K2Node_ComponentBoundEvent_0_ComponentBeginOverlapSignature__DelegateSignature(OverlappedComponent, OtherActor, OtherComp, OtherBodyIndex, bFromSweep, SweepResult) end
---@param EntryPoint int32
function AProjectile_Upgrade_BerserkerBlade_Secondary_C:ExecuteUbergraph_Projectile_Upgrade_BerserkerBlade_Secondary(EntryPoint) end


