---@meta

---@class ABP_CurvedSword_Secondary_1_ExpandingCircle_C : ANG_Projectile
---@field UberGraphFrame FPointerToUberGraphFrame
---@field NS_ExpandingCircle UNiagaraComponent
---@field Sphere USphereComponent
---@field DefaultSceneRoot USceneComponent
---@field Ability UGA_CurvedSword_Secondary_1_C
---@field NormalizedChargeDuration float
---@field Size double
---@field Duration float
---@field RingCollisionHeight double
---@field TimeElapsed float
---@field HitEnemies TArray<AActor>
---@field BaseDamageMultiplier float
---@field BaseFatigueDamageMultiplier double
---@field TargetData FGameplayAbilityTargetDataHandle
---@field ExtraChargeMultiplier float
---@field Target AActor
local ABP_CurvedSword_Secondary_1_ExpandingCircle_C = {}

---@param Target AActor
function ABP_CurvedSword_Secondary_1_ExpandingCircle_C:CheckIfHit(Target) end
function ABP_CurvedSword_Secondary_1_ExpandingCircle_C:ReceiveBeginPlay() end
---@param OtherActor AActor
function ABP_CurvedSword_Secondary_1_ExpandingCircle_C:ReceiveActorBeginOverlap(OtherActor) end
---@param DeltaSeconds float
function ABP_CurvedSword_Secondary_1_ExpandingCircle_C:ReceiveTick(DeltaSeconds) end
---@param EntryPoint int32
function ABP_CurvedSword_Secondary_1_ExpandingCircle_C:ExecuteUbergraph_BP_CurvedSword_Secondary_1_ExpandingCircle(EntryPoint) end


