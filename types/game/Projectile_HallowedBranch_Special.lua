---@meta

---@class AProjectile_HallowedBranch_Special_C : ANG_Projectile
---@field UberGraphFrame FPointerToUberGraphFrame
---@field HitBox UCapsuleComponent
---@field NS_HallowedBranch_Special_Projectile UNiagaraComponent
---@field ProjectileMovement UProjectileMovementComponent
---@field DamageMultiplier double
---@field FatigueMultiplier double
---@field HitEffect UNiagaraSystem
---@field ActivationDelay float
---@field Ability UGA_HallowedBranch_Special_C
---@field SpawnedVFXSystem UNiagaraComponent
---@field ['Damage Tags'] FGameplayTagContainer
---@field HitEnemies TArray<AActor>
---@field HasDurationUpgrade boolean
---@field TravelSpeed double
local AProjectile_HallowedBranch_Special_C = {}

---@param OverlappingNGCharacters TArray<AActor>
function AProjectile_HallowedBranch_Special_C:DeliverOverlappingNGCharacters(OverlappingNGCharacters) end
---@param HitEnemy AActor
---@param WasAdded boolean
function AProjectile_HallowedBranch_Special_C:AddHitEnemy(HitEnemy, WasAdded) end
function AProjectile_HallowedBranch_Special_C:ReceiveBeginPlay() end
function AProjectile_HallowedBranch_Special_C:DestroySelf() end
---@param DeltaSeconds float
function AProjectile_HallowedBranch_Special_C:ReceiveTick(DeltaSeconds) end
---@param EntryPoint int32
function AProjectile_HallowedBranch_Special_C:ExecuteUbergraph_Projectile_HallowedBranch_Special(EntryPoint) end


