---@meta

---@class ABP_TwinSwords_Secondary_1_Projectile_C : ANG_Projectile
---@field UberGraphFrame FPointerToUberGraphFrame
---@field HitBox UCapsuleComponent
---@field PointLight UPointLightComponent
---@field Root USceneComponent
---@field ProjectileMovement UProjectileMovementComponent
---@field Ability UGA_Twinswords_Secondary_C
---@field SpawnedVFXSystem UNiagaraComponent
---@field Duration float
---@field HitEnemies TArray<AActor>
---@field ChargeTime float
---@field IsExtraProjectile boolean
---@field IsLeftHandedProjectile boolean
local ABP_TwinSwords_Secondary_1_Projectile_C = {}

function ABP_TwinSwords_Secondary_1_Projectile_C:ReceiveBeginPlay() end
function ABP_TwinSwords_Secondary_1_Projectile_C:DestroySelf() end
---@param OverlappedComponent UPrimitiveComponent
---@param OtherActor AActor
---@param OtherComp UPrimitiveComponent
---@param OtherBodyIndex int32
---@param bFromSweep boolean
---@param SweepResult FHitResult
function ABP_TwinSwords_Secondary_1_Projectile_C:BndEvt__BP_Daodao_Special_Projectile_Capsule_K2Node_ComponentBoundEvent_0_ComponentBeginOverlapSignature__DelegateSignature(OverlappedComponent, OtherActor, OtherComp, OtherBodyIndex, bFromSweep, SweepResult) end
---@param EntryPoint int32
function ABP_TwinSwords_Secondary_1_Projectile_C:ExecuteUbergraph_BP_TwinSwords_Secondary_1_Projectile(EntryPoint) end


