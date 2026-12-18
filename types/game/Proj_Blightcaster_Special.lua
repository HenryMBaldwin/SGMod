---@meta

---@class AProj_Blightcaster_Special_C : AGenericProjectile_Base_C
---@field UberGraphFrame FPointerToUberGraphFrame
---@field NS_BlightCaster_Special_Projectile UNiagaraComponent
---@field ProjectileMovement UProjectileMovementComponent
---@field ['Instigator Ability System'] UAbilitySystemComponent
---@field HomingTarget AActor
---@field ExplosionCue FGameplayTag
---@field ReverseExplosion boolean
---@field HitCue FGameplayTag
---@field HasHit boolean
---@field TimerHandle FTimerHandle
---@field ConeDmgMultiplier double
---@field ConeFatigueDmgMultiplier double
local AProj_Blightcaster_Special_C = {}

---@param Attitude ETeamAttitude::Type
---@param Hit FHitResult
---@param WasHit boolean
function AProj_Blightcaster_Special_C:OnProjectileHit(Attitude, Hit, WasHit) end
function AProj_Blightcaster_Special_C:ReceiveDestroyed() end
function AProj_Blightcaster_Special_C:ReceiveBeginPlay() end
function AProj_Blightcaster_Special_C:Explode() end
---@param EntryPoint int32
function AProj_Blightcaster_Special_C:ExecuteUbergraph_Proj_Blightcaster_Special(EntryPoint) end


