---@meta

---@class ABP_Utility_Fireball_Projectile_C : AGenericProjectile_Base_C
---@field UberGraphFrame FPointerToUberGraphFrame
---@field Fireball UNiagaraComponent
---@field StaticMesh UStaticMeshComponent
---@field PointLight UPointLightComponent
---@field ProjectileMovement UProjectileMovementComponent
---@field Lifetime double
---@field ExplosionRadius double
---@field LifetimeHandle FTimerHandle
---@field Explosion UNiagaraSystem
---@field ASC_0 UNG_AbilitySystemComponent
---@field FireDamage float
local ABP_Utility_Fireball_Projectile_C = {}

function ABP_Utility_Fireball_Projectile_C:ReceiveBeginPlay() end
function ABP_Utility_Fireball_Projectile_C:ReceiveDestroyed() end
---@param Attitude ETeamAttitude::Type
---@param Hit FHitResult
---@param WasHit boolean
function ABP_Utility_Fireball_Projectile_C:OnProjectileHit(Attitude, Hit, WasHit) end
function ABP_Utility_Fireball_Projectile_C:Explode() end
---@param EntryPoint int32
function ABP_Utility_Fireball_Projectile_C:ExecuteUbergraph_BP_Utility_Fireball_Projectile(EntryPoint) end


