---@meta

---@class AProj_BlightCaster_Primary_Projectile_Finisher_C : AGenericProjectile_Base_C
---@field UberGraphFrame FPointerToUberGraphFrame
---@field NS_BlightCaster_PrimaryGas UNiagaraComponent
---@field NG_ProjectileMovement UNG_ProjectileMovementComponent
---@field ['Hit Actor'] TArray<AActor>
---@field VelocityScalar float
local AProj_BlightCaster_Primary_Projectile_Finisher_C = {}

function AProj_BlightCaster_Primary_Projectile_Finisher_C:AddHitActor() end
---@param DeltaSeconds float
function AProj_BlightCaster_Primary_Projectile_Finisher_C:ReceiveTick(DeltaSeconds) end
function AProj_BlightCaster_Primary_Projectile_Finisher_C:ReceiveBeginPlay() end
---@param Attitude ETeamAttitude::Type
---@param Hit FHitResult
---@param WasHit boolean
function AProj_BlightCaster_Primary_Projectile_Finisher_C:OnProjectileHit(Attitude, Hit, WasHit) end
---@param EntryPoint int32
function AProj_BlightCaster_Primary_Projectile_Finisher_C:ExecuteUbergraph_Proj_BlightCaster_Primary_Projectile_Finisher(EntryPoint) end


