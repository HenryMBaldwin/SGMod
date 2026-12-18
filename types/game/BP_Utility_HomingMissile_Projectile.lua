---@meta

---@class ABP_Utility_HomingMissile_Projectile_C : ANG_Projectile
---@field UberGraphFrame FPointerToUberGraphFrame
---@field Fireball UNiagaraComponent
---@field StaticMesh UStaticMeshComponent
---@field PointLight UPointLightComponent
---@field ProjectileMovement UProjectileMovementComponent
---@field Target AActor
---@field InstigatorAbility UBP_PassiveGameplayAbility_C
---@field Level int32
---@field Lifetime double
---@field ExplosionRadius double
---@field LifetimeHandle FTimerHandle
---@field Explosion UNiagaraSystem
---@field ASC UNG_AbilitySystemComponent
---@field NewVar_0 UAudioComponent
---@field BallSound UAudioComponent
---@field HitActors TArray<AActor>
---@field ExplodeLocation FVector
local ABP_Utility_HomingMissile_Projectile_C = {}

function ABP_Utility_HomingMissile_Projectile_C:ReceiveBeginPlay() end
function ABP_Utility_HomingMissile_Projectile_C:OnLifetimeEnd() end
---@param MyComp UPrimitiveComponent
---@param Other AActor
---@param OtherComp UPrimitiveComponent
---@param bSelfMoved boolean
---@param HitLocation FVector
---@param HitNormal FVector
---@param NormalImpulse FVector
---@param Hit FHitResult
function ABP_Utility_HomingMissile_Projectile_C:ReceiveHit(MyComp, Other, OtherComp, bSelfMoved, HitLocation, HitNormal, NormalImpulse, Hit) end
function ABP_Utility_HomingMissile_Projectile_C:ReceiveDestroyed() end
---@param EntryPoint int32
function ABP_Utility_HomingMissile_Projectile_C:ExecuteUbergraph_BP_Utility_HomingMissile_Projectile(EntryPoint) end


