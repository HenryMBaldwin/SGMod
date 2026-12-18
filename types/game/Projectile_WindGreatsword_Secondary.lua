---@meta

---@class AProjectile_WindGreatsword_Secondary_C : ANG_Projectile
---@field UberGraphFrame FPointerToUberGraphFrame
---@field NS_WindGreatsword_Secondary_Projectile UNiagaraComponent
---@field HitBox UCapsuleComponent
---@field PointLight UPointLightComponent
---@field Root USceneComponent
---@field ProjectileMovement UProjectileMovementComponent
---@field DamageMultiplier double
---@field FatigueMultiplier double
---@field HitEffect UNiagaraSystem
---@field ActivationDelay float
---@field Ability UGA_WindGreatsword_Secondary_C
---@field ['Damage Tags'] FGameplayTagContainer
---@field NiagaraSystem UNiagaraSystem
---@field AoeUpgrade boolean
---@field ShouldDestroySelf boolean
---@field WhirlwindUpgrade boolean
local AProjectile_WindGreatsword_Secondary_C = {}

function AProjectile_WindGreatsword_Secondary_C:ReceiveBeginPlay() end
function AProjectile_WindGreatsword_Secondary_C:FireSelf() end
function AProjectile_WindGreatsword_Secondary_C:DestroySelf() end
---@param OverlappedComponent UPrimitiveComponent
---@param OtherActor AActor
---@param OtherComp UPrimitiveComponent
---@param OtherBodyIndex int32
---@param bFromSweep boolean
---@param SweepResult FHitResult
function AProjectile_WindGreatsword_Secondary_C:BndEvt__BP_Daodao_Special_Projectile_Capsule_K2Node_ComponentBoundEvent_0_ComponentBeginOverlapSignature__DelegateSignature(OverlappedComponent, OtherActor, OtherComp, OtherBodyIndex, bFromSweep, SweepResult) end
function AProjectile_WindGreatsword_Secondary_C:ReceiveDestroyed() end
---@param EntryPoint int32
function AProjectile_WindGreatsword_Secondary_C:ExecuteUbergraph_Projectile_WindGreatsword_Secondary(EntryPoint) end


