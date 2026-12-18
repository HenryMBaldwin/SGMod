---@meta

---@class AProjectile_Utility_GreaterLightningBolt_C : AGenericProjectile_Base_C
---@field UberGraphFrame FPointerToUberGraphFrame
---@field Niagara UNiagaraComponent
---@field ProjectileMovement UProjectileMovementComponent
---@field TargetComponent UNG_TargetComponent
---@field LightningDamage float
---@field Radius float
---@field LightningAudioLoop UAudioComponent
---@field FatigueDamage float
local AProjectile_Utility_GreaterLightningBolt_C = {}

---@param Attitude ETeamAttitude::Type
---@param Hit FHitResult
---@param WasHit boolean
function AProjectile_Utility_GreaterLightningBolt_C:OnProjectileHit(Attitude, Hit, WasHit) end
function AProjectile_Utility_GreaterLightningBolt_C:ReceiveBeginPlay() end
function AProjectile_Utility_GreaterLightningBolt_C:ReceiveDestroyed() end
---@param EntryPoint int32
function AProjectile_Utility_GreaterLightningBolt_C:ExecuteUbergraph_Projectile_Utility_GreaterLightningBolt(EntryPoint) end


