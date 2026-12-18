---@meta

---@class AProjectile_Blessing_RelicUseBlightBlob_C : AGenericProjectile_Base_C
---@field UberGraphFrame FPointerToUberGraphFrame
---@field NS_Blessing_RelicUseBlightBlob_Impact UNiagaraComponent
---@field NS_DecayAoe UNiagaraComponent
---@field NS_OrbProc_Blight UNiagaraComponent
---@field NG_ProjectileMovement UNG_ProjectileMovementComponent
---@field Velocity double
---@field DmgTickHandle FTimerHandle
---@field DamageTicks_Max int32
---@field DamageTicks_Current int32
---@field Radius float
local AProjectile_Blessing_RelicUseBlightBlob_C = {}

---@param InHits TArray<FHitResult>
---@param OutHits TArray<FHitResult>
function AProjectile_Blessing_RelicUseBlightBlob_C:FilterOutDead(InHits, OutHits) end
function AProjectile_Blessing_RelicUseBlightBlob_C:ReceiveBeginPlay() end
---@param HitComponent UPrimitiveComponent
---@param OtherActor AActor
---@param OtherComp UPrimitiveComponent
---@param NormalImpulse FVector
---@param Hit FHitResult
function AProjectile_Blessing_RelicUseBlightBlob_C:BndEvt__Projectile_Blessing_RelicUseBlightBlob_SphereCollision_K2Node_ComponentBoundEvent_0_ComponentHitSignature__DelegateSignature(HitComponent, OtherActor, OtherComp, NormalImpulse, Hit) end
function AProjectile_Blessing_RelicUseBlightBlob_C:DMGTick() end
function AProjectile_Blessing_RelicUseBlightBlob_C:ActivateGroundVFX() end
function AProjectile_Blessing_RelicUseBlightBlob_C:ImpactVFX() end
---@param EntryPoint int32
function AProjectile_Blessing_RelicUseBlightBlob_C:ExecuteUbergraph_Projectile_Blessing_RelicUseBlightBlob(EntryPoint) end


