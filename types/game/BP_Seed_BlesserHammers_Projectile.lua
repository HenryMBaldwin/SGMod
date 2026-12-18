---@meta

---@class ABP_Seed_BlesserHammers_Projectile_C : AGenericProjectile_Base_C
---@field UberGraphFrame FPointerToUberGraphFrame
---@field RotatingMovement URotatingMovementComponent
---@field StaticMesh UStaticMeshComponent
---@field ProjectileMovement UProjectileMovementComponent
---@field ExplosionRadius double
---@field Explosion UNiagaraSystem
---@field ASC_0 UNG_AbilitySystemComponent
---@field FireDamage float
---@field Collider ANG_PooledFieldSystemActor
local ABP_Seed_BlesserHammers_Projectile_C = {}

function ABP_Seed_BlesserHammers_Projectile_C:ReceiveBeginPlay() end
function ABP_Seed_BlesserHammers_Projectile_C:ReceiveDestroyed() end
---@param Attitude ETeamAttitude::Type
---@param Hit FHitResult
---@param WasHit boolean
function ABP_Seed_BlesserHammers_Projectile_C:OnProjectileHit(Attitude, Hit, WasHit) end
---@param DeltaSeconds float
function ABP_Seed_BlesserHammers_Projectile_C:ReceiveTick(DeltaSeconds) end
---@param EndPlayReason EEndPlayReason::Type
function ABP_Seed_BlesserHammers_Projectile_C:ReceiveEndPlay(EndPlayReason) end
---@param EntryPoint int32
function ABP_Seed_BlesserHammers_Projectile_C:ExecuteUbergraph_BP_Seed_BlesserHammers_Projectile(EntryPoint) end


