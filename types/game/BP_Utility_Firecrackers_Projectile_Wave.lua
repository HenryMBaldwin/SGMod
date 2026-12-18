---@meta

---@class ABP_Utility_Firecrackers_Projectile_Wave_C : AActor
---@field UberGraphFrame FPointerToUberGraphFrame
---@field DefaultSceneRoot USceneComponent
---@field ProjectileMovement UProjectileMovementComponent
---@field InstigatorAbility UGA_Utility_Firecrackers_C
---@field ExplosionRadius double
---@field Explosion UNiagaraSystem
---@field ASC UNG_AbilitySystemComponent
---@field Cracklin FTimerHandle
---@field CrackleLocation FVector
---@field CrackleRate float
---@field CrackleRange double
---@field CrackleCounter int32
---@field CrackleMax int32
---@field CrackleArray TArray<int32>
---@field CrackleArrayIndex int32
---@field InitialDelay float
---@field FilteredHits TArray<FHitResult>
---@field Damage double
local ABP_Utility_Firecrackers_Projectile_Wave_C = {}

function ABP_Utility_Firecrackers_Projectile_Wave_C:ReceiveBeginPlay() end
function ABP_Utility_Firecrackers_Projectile_Wave_C:ReceiveDestroyed() end
function ABP_Utility_Firecrackers_Projectile_Wave_C:Crackle() end
function ABP_Utility_Firecrackers_Projectile_Wave_C:DealDamageToTargets() end
---@param EntryPoint int32
function ABP_Utility_Firecrackers_Projectile_Wave_C:ExecuteUbergraph_BP_Utility_Firecrackers_Projectile_Wave(EntryPoint) end


