---@meta

---@class AProj_BlightCaster_Primary_Projectile_C : AGenericProjectile_Base_C
---@field UberGraphFrame FPointerToUberGraphFrame
---@field NS_BlightCaster_PrimaryGas UNiagaraComponent
---@field NG_ProjectileMovement UNG_ProjectileMovementComponent
---@field ['Hit Actor'] TArray<AActor>
local AProj_BlightCaster_Primary_Projectile_C = {}

function AProj_BlightCaster_Primary_Projectile_C:AddHitActor() end
function AProj_BlightCaster_Primary_Projectile_C:ReceiveBeginPlay() end
---@param Attitude ETeamAttitude::Type
---@param Hit FHitResult
---@param WasHit boolean
function AProj_BlightCaster_Primary_Projectile_C:OnProjectileHit(Attitude, Hit, WasHit) end
---@param EntryPoint int32
function AProj_BlightCaster_Primary_Projectile_C:ExecuteUbergraph_Proj_BlightCaster_Primary_Projectile(EntryPoint) end


