---@meta

---@class AProj_Weaponmancer_Secondary_Scepter_C : AGenericProjectile_Base_C
---@field UberGraphFrame FPointerToUberGraphFrame
---@field NS_Mandoresh_Projectile UNiagaraComponent
---@field ProjectileMovement UProjectileMovementComponent
---@field ['Instigator Ability System'] UAbilitySystemComponent
---@field HomingTarget AActor
---@field ExplosionCue FGameplayTag
---@field AoeUpgrade boolean
---@field HitCue FGameplayTag
---@field HasHit boolean
local AProj_Weaponmancer_Secondary_Scepter_C = {}

function AProj_Weaponmancer_Secondary_Scepter_C:ReceiveBeginPlay() end
---@param Attitude ETeamAttitude::Type
---@param Hit FHitResult
---@param WasHit boolean
function AProj_Weaponmancer_Secondary_Scepter_C:OnProjectileHit(Attitude, Hit, WasHit) end
function AProj_Weaponmancer_Secondary_Scepter_C:ReceiveDestroyed() end
---@param EntryPoint int32
function AProj_Weaponmancer_Secondary_Scepter_C:ExecuteUbergraph_Proj_Weaponmancer_Secondary_Scepter(EntryPoint) end


