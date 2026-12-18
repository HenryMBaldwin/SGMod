---@meta

---@class AProjectile_Summon_EyeOrb_C : AGenericProjectile_Base_C
---@field UberGraphFrame FPointerToUberGraphFrame
---@field ProjectileParticle UNiagaraComponent
---@field ProjectileMovement UProjectileMovementComponent
---@field ['Instigator Ability System'] UAbilitySystemComponent
---@field HitCue FGameplayTag
---@field HomingTarget AActor
local AProjectile_Summon_EyeOrb_C = {}

---@param Target AActor
function AProjectile_Summon_EyeOrb_C:ApplyOnHitEffects(Target) end
function AProjectile_Summon_EyeOrb_C:ReceiveBeginPlay() end
---@param Attitude ETeamAttitude::Type
---@param Hit FHitResult
---@param WasHit boolean
function AProjectile_Summon_EyeOrb_C:OnProjectileHit(Attitude, Hit, WasHit) end
function AProjectile_Summon_EyeOrb_C:ExplodeVFX() end
function AProjectile_Summon_EyeOrb_C:ReceiveDestroyed() end
---@param EntryPoint int32
function AProjectile_Summon_EyeOrb_C:ExecuteUbergraph_Projectile_Summon_EyeOrb(EntryPoint) end


