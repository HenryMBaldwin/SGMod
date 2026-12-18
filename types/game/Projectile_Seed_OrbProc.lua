---@meta

---@class AProjectile_Seed_OrbProc_C : AGenericProjectile_Base_C
---@field UberGraphFrame FPointerToUberGraphFrame
---@field NS_OrbProc_Blight UNiagaraComponent
---@field NS_OrbProc_Sanguine UNiagaraComponent
---@field NS_OrbProc_Soul UNiagaraComponent
---@field NS_OrbProc_Fire UNiagaraComponent
---@field ProjectileMovement UProjectileMovementComponent
---@field NS_OrbProc_Lightning UNiagaraComponent
---@field HomingTarget AActor
---@field HomingSpeed double
---@field ['Blight Damage'] double
---@field ['Bleed Damage'] double
---@field ['Fire Damage'] double
---@field ['Lightning Damage'] double
---@field ['Flat Fatigue Damage'] double
---@field ['Soul Damage'] double
local AProjectile_Seed_OrbProc_C = {}

function AProjectile_Seed_OrbProc_C:ReceiveBeginPlay() end
---@param DeltaSeconds float
function AProjectile_Seed_OrbProc_C:ReceiveTick(DeltaSeconds) end
---@param Attitude ETeamAttitude::Type
---@param Hit FHitResult
---@param WasHit boolean
function AProjectile_Seed_OrbProc_C:OnProjectileHit(Attitude, Hit, WasHit) end
function AProjectile_Seed_OrbProc_C:HitVFX() end
function AProjectile_Seed_OrbProc_C:ReceiveDestroyed() end
function AProjectile_Seed_OrbProc_C:FindHomingTarget() end
---@param Selection FGameplayTagContainer
function AProjectile_Seed_OrbProc_C:MultiCastParticleActivate(Selection) end
---@param EntryPoint int32
function AProjectile_Seed_OrbProc_C:ExecuteUbergraph_Projectile_Seed_OrbProc(EntryPoint) end


