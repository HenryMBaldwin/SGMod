---@meta

---@class AGenericProjectile_Base_C : ANG_Projectile
---@field UberGraphFrame FPointerToUberGraphFrame
---@field SphereCollision USphereComponent
---@field AbilityRef UGA_Ability_Base_C
---@field ['Base Damage Multiplier'] float
---@field ['Base Fatigue Damage Multiplier'] double
---@field ['Ability Type'] Enum_AbilityType::Type
---@field ['Damage Tags'] FGameplayTagContainer
---@field ['Target Burst Gameplay Cue Tags'] FGameplayTagContainer
---@field ['Register as Hit'] boolean
---@field BreakBreakables boolean
---@field HitAttitudes TArray<ETeamAttitude::Type>
---@field HitHostile boolean
---@field HitFriendly boolean
---@field HitNeutral boolean
---@field HitActors TArray<AActor>
---@field StopAndAttachOnOverlaps boolean
---@field AttachOnHit boolean
---@field HitResult FHitResult
---@field AbilityLevel int32
---@field ASC UNG_AbilitySystemComponent
---@field DamageEffectSpecHandle FGameplayEffectSpecHandle
---@field StopCollisionOnHitEvent boolean
---@field TraceStart FVector
local AGenericProjectile_Base_C = {}

---@param WasHit boolean
function AGenericProjectile_Base_C:AttachIfApplicable(WasHit) end
---@param HitResult FHitResult
function AGenericProjectile_Base_C:StopSimulationAndCollision(HitResult) end
---@param Actor AActor
---@param OutputPin AActor
---@param ValidHit boolean
function AGenericProjectile_Base_C:CheckIfHit(Actor, OutputPin, ValidHit) end
function AGenericProjectile_Base_C:InitHitConditions() end
---@param Actor AActor
---@param Location FVector
---@param Normal FVector
---@param PhysMaterial UPhysicalMaterial
---@param Component UPrimitiveComponent
---@param bone FName
---@param FoundHit boolean
function AGenericProjectile_Base_C:GetOverlapBoneAndComponent(Actor, Location, Normal, PhysMaterial, Component, bone, FoundHit) end
function AGenericProjectile_Base_C:UserConstructionScript() end
function AGenericProjectile_Base_C:ReceiveBeginPlay() end
---@param Attitude ETeamAttitude::Type
---@param Hit FHitResult
---@param WasHit boolean
function AGenericProjectile_Base_C:OnProjectileHit(Attitude, Hit, WasHit) end
---@param OtherActor AActor
function AGenericProjectile_Base_C:ReceiveActorBeginOverlap(OtherActor) end
---@param MyComp UPrimitiveComponent
---@param Other AActor
---@param OtherComp UPrimitiveComponent
---@param bSelfMoved boolean
---@param HitLocation FVector
---@param HitNormal FVector
---@param NormalImpulse FVector
---@param Hit FHitResult
function AGenericProjectile_Base_C:ReceiveHit(MyComp, Other, OtherComp, bSelfMoved, HitLocation, HitNormal, NormalImpulse, Hit) end
---@param EntryPoint int32
function AGenericProjectile_Base_C:ExecuteUbergraph_GenericProjectile_Base(EntryPoint) end


