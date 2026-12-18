---@meta

---@class AProjectile_Utility_Sparkball_C : AGenericProjectile_Base_C
---@field UberGraphFrame FPointerToUberGraphFrame
---@field Fireball UNiagaraComponent
---@field StaticMesh UStaticMeshComponent
---@field PointLight UPointLightComponent
---@field ProjectileMovement UProjectileMovementComponent
---@field TargetComponent UNG_TargetComponent
---@field LightningDamage float
local AProjectile_Utility_Sparkball_C = {}

function AProjectile_Utility_Sparkball_C:ReceiveDestroyed() end
---@param Attitude ETeamAttitude::Type
---@param Hit FHitResult
---@param WasHit boolean
function AProjectile_Utility_Sparkball_C:OnProjectileHit(Attitude, Hit, WasHit) end
function AProjectile_Utility_Sparkball_C:ReceiveBeginPlay() end
---@param EntryPoint int32
function AProjectile_Utility_Sparkball_C:ExecuteUbergraph_Projectile_Utility_Sparkball(EntryPoint) end


