---@meta

---@class AUtility_BlackHole__Actor_C : AActor
---@field UberGraphFrame FPointerToUberGraphFrame
---@field TriggerSphere USphereComponent
---@field Niagara UNiagaraComponent
---@field ProjectileMovement UProjectileMovementComponent
---@field BlackHoleMesh UStaticMeshComponent
---@field DefaultSceneRoot USceneComponent
---@field EffectDuration double
---@field TickTimer FTimerHandle
---@field TickPeriod float
---@field AbilityRef UGA_Utility_BlackHole_C
---@field Radius float
---@field PullRadius float
---@field PullStrength float
---@field PhysicalDamage double
---@field SoulDamage double
---@field DamageEffectSpecHandle FGameplayEffectSpecHandle
---@field ASC UNG_AbilitySystemComponent
---@field Audio UAudioComponent
local AUtility_BlackHole__Actor_C = {}

function AUtility_BlackHole__Actor_C:ReceiveBeginPlay() end
function AUtility_BlackHole__Actor_C:DamageTick() end
function AUtility_BlackHole__Actor_C:DurationExpired() end
function AUtility_BlackHole__Actor_C:ReceiveDestroyed() end
---@param EntryPoint int32
function AUtility_BlackHole__Actor_C:ExecuteUbergraph_Utility_BlackHole__Actor(EntryPoint) end


