---@meta

---@class ABP_Seed_Slasher_Projectile_C : AGenericProjectile_Base_C
---@field UberGraphFrame FPointerToUberGraphFrame
---@field Sphere USphereComponent
---@field Arrow UArrowComponent
---@field PointLight UPointLightComponent
---@field Particle UNiagaraComponent
---@field ProjectileMovement UProjectileMovementComponent
---@field Timeline_SpawnScale_11D133E443CFB507452B49875541C294 float
---@field Timeline__Direction_11D133E443CFB507452B49875541C294 ETimelineDirection::Type
---@field Timeline UTimelineComponent
---@field HitEnemies TArray<AActor>
---@field ActivationDelay float
---@field ProjectileSound UAudioComponent
---@field Lifetime float
---@field DamageType FGameplayTag
---@field WeaponHue_Sanguine float
---@field WeaponHue_Fire float
---@field WeaponHue_Blight float
---@field RentedCollider ANG_PooledFieldSystemActor
---@field WeaponHue_Soul float
local ABP_Seed_Slasher_Projectile_C = {}

function ABP_Seed_Slasher_Projectile_C:Timeline__FinishedFunc() end
function ABP_Seed_Slasher_Projectile_C:Timeline__UpdateFunc() end
function ABP_Seed_Slasher_Projectile_C:ReceiveBeginPlay() end
function ABP_Seed_Slasher_Projectile_C:FireSelf() end
function ABP_Seed_Slasher_Projectile_C:DestroySelf() end
function ABP_Seed_Slasher_Projectile_C:ReceiveDestroyed() end
---@param DmgType FGameplayTag
function ABP_Seed_Slasher_Projectile_C:SetProjectileHue(DmgType) end
---@param Attitude ETeamAttitude::Type
---@param Hit FHitResult
---@param WasHit boolean
function ABP_Seed_Slasher_Projectile_C:OnProjectileHit(Attitude, Hit, WasHit) end
---@param OverlappedComponent UPrimitiveComponent
---@param OtherActor AActor
---@param OtherComp UPrimitiveComponent
---@param OtherBodyIndex int32
---@param bFromSweep boolean
---@param SweepResult FHitResult
function ABP_Seed_Slasher_Projectile_C:BndEvt__BP_Seed_Slasher_Projectile_Sphere_K2Node_ComponentBoundEvent_0_ComponentBeginOverlapSignature__DelegateSignature(OverlappedComponent, OtherActor, OtherComp, OtherBodyIndex, bFromSweep, SweepResult) end
---@param EntryPoint int32
function ABP_Seed_Slasher_Projectile_C:ExecuteUbergraph_BP_Seed_Slasher_Projectile(EntryPoint) end


