---@meta

---@class AProjectile_Utility_PlagueSpreader_2_C : AGenericProjectile_Base_C
---@field UberGraphFrame FPointerToUberGraphFrame
---@field StaticMesh UStaticMeshComponent
---@field ProjectileMovement UProjectileMovementComponent
---@field TargetComponent UNG_TargetComponent
---@field BlightDamage float
---@field Target AActor
---@field ProjectileSound UAudioComponent
---@field FindTargetHandle FTimerHandle
---@field HomingRadius float
local AProjectile_Utility_PlagueSpreader_2_C = {}

---@param Success boolean
---@param RandomTarget AActor
function AProjectile_Utility_PlagueSpreader_2_C:FindTarget(Success, RandomTarget) end
function AProjectile_Utility_PlagueSpreader_2_C:ReceiveDestroyed() end
function AProjectile_Utility_PlagueSpreader_2_C:ReceiveBeginPlay() end
---@param Attitude ETeamAttitude::Type
---@param Hit FHitResult
---@param WasHit boolean
function AProjectile_Utility_PlagueSpreader_2_C:OnProjectileHit(Attitude, Hit, WasHit) end
AProjectile_Utility_PlagueSpreader_2_C['Find Target'] = function(self) end
---@param EntryPoint int32
function AProjectile_Utility_PlagueSpreader_2_C:ExecuteUbergraph_Projectile_Utility_PlagueSpreader_2(EntryPoint) end


