---@meta

---@class ABP_Seed_ProcSummon_Projectile_C : AGenericProjectile_Base_C
---@field UberGraphFrame FPointerToUberGraphFrame
---@field NS_ProcSummon_Projectile UNiagaraComponent
---@field StaticMesh UStaticMeshComponent
---@field ProjectileMovement UProjectileMovementComponent
local ABP_Seed_ProcSummon_Projectile_C = {}

function ABP_Seed_ProcSummon_Projectile_C:ReceiveBeginPlay() end
---@param Attitude ETeamAttitude::Type
---@param Hit FHitResult
---@param WasHit boolean
function ABP_Seed_ProcSummon_Projectile_C:OnProjectileHit(Attitude, Hit, WasHit) end
---@param EntryPoint int32
function ABP_Seed_ProcSummon_Projectile_C:ExecuteUbergraph_BP_Seed_ProcSummon_Projectile(EntryPoint) end


