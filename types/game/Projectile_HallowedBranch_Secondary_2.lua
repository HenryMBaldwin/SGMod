---@meta

---@class AProjectile_HallowedBranch_Secondary_2_C : AGenericProjectile_Base_C
---@field UberGraphFrame FPointerToUberGraphFrame
---@field NS_Butterflies UNiagaraComponent
---@field ProjectileMovement UProjectileMovementComponent
---@field SpawnedVFXSystem UNiagaraComponent
---@field TravelSpeed double
---@field ShouldSlowDown boolean
local AProjectile_HallowedBranch_Secondary_2_C = {}

function AProjectile_HallowedBranch_Secondary_2_C:ReceiveBeginPlay() end
function AProjectile_HallowedBranch_Secondary_2_C:DestroySelf() end
---@param DeltaSeconds float
function AProjectile_HallowedBranch_Secondary_2_C:ReceiveTick(DeltaSeconds) end
---@param Attitude ETeamAttitude::Type
---@param Hit FHitResult
---@param WasHit boolean
function AProjectile_HallowedBranch_Secondary_2_C:OnProjectileHit(Attitude, Hit, WasHit) end
---@param EntryPoint int32
function AProjectile_HallowedBranch_Secondary_2_C:ExecuteUbergraph_Projectile_HallowedBranch_Secondary_2(EntryPoint) end


