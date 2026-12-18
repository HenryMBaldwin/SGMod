---@meta

---@class AProj_TwoHandedSword_Special_2_C : AActor
---@field UberGraphFrame FPointerToUberGraphFrame
---@field NS_Dadao_Secondary_Launch UNiagaraComponent
---@field NS_WeaponTrail_09 UNiagaraComponent
---@field NS_WeaponTrail_08 UNiagaraComponent
---@field NS_WeaponTrail_07 UNiagaraComponent
---@field NS_WeaponTrail_06 UNiagaraComponent
---@field Box UBoxComponent
---@field Sphere USphereComponent
---@field NS_WeaponTrail_05 UNiagaraComponent
---@field PointLight UPointLightComponent
---@field SkeletalMesh USkeletalMeshComponent
---@field ProjectileMovement UProjectileMovementComponent
---@field BaseDamageMultiplier double
---@field ['Base Fatigue Damage Multiplier'] double
---@field HitEffect UNiagaraSystem
---@field ASC UNG_AbilitySystemComponent
---@field HitEnemies TArray<AActor>
---@field ActivationDelay float
---@field ProjectileSound UAudioComponent
---@field GlowAmount float
---@field WeaponHue float
---@field AbilityRef UGA_TwoHandedSword_Special_2_C
---@field Lifetime float
local AProj_TwoHandedSword_Special_2_C = {}

function AProj_TwoHandedSword_Special_2_C:ReceiveBeginPlay() end
function AProj_TwoHandedSword_Special_2_C:DestroySelf() end
function AProj_TwoHandedSword_Special_2_C:ReceiveDestroyed() end
---@param OverlappedComponent UPrimitiveComponent
---@param OtherActor AActor
---@param OtherComp UPrimitiveComponent
---@param OtherBodyIndex int32
---@param bFromSweep boolean
---@param SweepResult FHitResult
function AProj_TwoHandedSword_Special_2_C:BndEvt__BP_KnightSword_Special_Slash_Projectile_Box_K2Node_ComponentBoundEvent_3_ComponentBeginOverlapSignature__DelegateSignature(OverlappedComponent, OtherActor, OtherComp, OtherBodyIndex, bFromSweep, SweepResult) end
---@param EntryPoint int32
function AProj_TwoHandedSword_Special_2_C:ExecuteUbergraph_Proj_TwoHandedSword_Special_2(EntryPoint) end


