---@meta

---@class ABP_MajinGreatsword_Secondary_Projectile_C : ANG_Projectile
---@field UberGraphFrame FPointerToUberGraphFrame
---@field HitBox UCapsuleComponent
---@field PointLight UPointLightComponent
---@field Root USceneComponent
---@field ProjectileMovement UProjectileMovementComponent
---@field DamageMultiplier double
---@field FatigueMultiplier double
---@field HitEffect UNiagaraSystem
---@field ActivationDelay float
---@field Ability UGA_MajinGreatsword_Secondary_C
---@field SpawnedVFXSystem UNiagaraComponent
---@field HitActors TArray<AActor>
---@field Lifetime float
---@field CanDealDamage boolean
---@field TimeElapsed double
---@field SpeedAlpha double
local ABP_MajinGreatsword_Secondary_Projectile_C = {}

function ABP_MajinGreatsword_Secondary_Projectile_C:ReceiveBeginPlay() end
function ABP_MajinGreatsword_Secondary_Projectile_C:FireSelf() end
function ABP_MajinGreatsword_Secondary_Projectile_C:DestroySelf() end
---@param OverlappedComponent UPrimitiveComponent
---@param OtherActor AActor
---@param OtherComp UPrimitiveComponent
---@param OtherBodyIndex int32
---@param bFromSweep boolean
---@param SweepResult FHitResult
function ABP_MajinGreatsword_Secondary_Projectile_C:BndEvt__BP_Daodao_Special_Projectile_Capsule_K2Node_ComponentBoundEvent_0_ComponentBeginOverlapSignature__DelegateSignature(OverlappedComponent, OtherActor, OtherComp, OtherBodyIndex, bFromSweep, SweepResult) end
---@param DeltaSeconds float
function ABP_MajinGreatsword_Secondary_Projectile_C:ReceiveTick(DeltaSeconds) end
function ABP_MajinGreatsword_Secondary_Projectile_C:Multicast_SetRotationAndVFX() end
---@param Max_Speed float
function ABP_MajinGreatsword_Secondary_Projectile_C:Multicast_SetMaxSpeed(Max_Speed) end
---@param EntryPoint int32
function ABP_MajinGreatsword_Secondary_Projectile_C:ExecuteUbergraph_BP_MajinGreatsword_Secondary_Projectile(EntryPoint) end


