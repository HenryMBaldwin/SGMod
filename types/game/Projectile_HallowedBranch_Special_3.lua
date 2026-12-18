---@meta

---@class AProjectile_HallowedBranch_Special_3_C : ANG_Projectile
---@field UberGraphFrame FPointerToUberGraphFrame
---@field HitBox UCapsuleComponent
---@field NS_HallowedBranch_Special_Projectile UNiagaraComponent
---@field DamageMultiplier double
---@field FatigueMultiplier double
---@field HitEffect UNiagaraSystem
---@field ActivationDelay float
---@field AbilityRef UGA_HallowedBranch_Special_3_C
---@field SpawnedVFXSystem UNiagaraComponent
---@field ['Damage Tags'] FGameplayTagContainer
---@field HitEnemies TArray<AActor>
---@field Aoe double
---@field StormHandle FTimerHandle
---@field Duration float
---@field AudioLoop UAudioComponent
local AProjectile_HallowedBranch_Special_3_C = {}

---@param OverlappingNGCharacters TArray<AActor>
function AProjectile_HallowedBranch_Special_3_C:DeliverOverlappingNGCharacters(OverlappingNGCharacters) end
---@param HitEnemy AActor
---@param WasAdded boolean
function AProjectile_HallowedBranch_Special_3_C:AddHitEnemy(HitEnemy, WasAdded) end
function AProjectile_HallowedBranch_Special_3_C:DestroySelf() end
function AProjectile_HallowedBranch_Special_3_C:DealDamage() end
function AProjectile_HallowedBranch_Special_3_C:ReceiveBeginPlay() end
---@param EntryPoint int32
function AProjectile_HallowedBranch_Special_3_C:ExecuteUbergraph_Projectile_HallowedBranch_Special_3(EntryPoint) end


