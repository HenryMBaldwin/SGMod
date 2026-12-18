---@meta

---@class UGA_Seed_OrbProc_C : UBP_PassiveGameplayAbility_C
---@field UberGraphFrame FPointerToUberGraphFrame
---@field Orbs int32
---@field OrbThreshold int32
---@field Roll int32
---@field BonusDamageFromProc double
---@field FilteredHits TArray<FHitResult>
---@field HitsToRemove TArray<FHitResult>
---@field GE_Orbs TArray<TSubclassOf<UGameplayEffect>>
---@field PlayerController ANG_PlayerController
---@field ['Homing Target'] AActor
---@field DamageType FGameplayTagContainer
---@field OrbIndex int32
local UGA_Seed_OrbProc_C = {}

---@param Avatar ANG_Character
function UGA_Seed_OrbProc_C:GetProjectileSpawnLocation(Avatar) end
---@param HomingTarget AActor
function UGA_Seed_OrbProc_C:GetTargetFromAoe(HomingTarget) end
---@param BlightDamage double
---@param SanguineDamage double
---@param FireDamage double
---@param SoulDamage double
function UGA_Seed_OrbProc_C:GetDamageScaling(BlightDamage, SanguineDamage, FireDamage, SoulDamage) end
---@param EventData FGameplayEventData
function UGA_Seed_OrbProc_C:K2_ActivateAbilityFromEvent(EventData) end
---@param bWasCancelled boolean
function UGA_Seed_OrbProc_C:K2_OnEndAbility(bWasCancelled) end
function UGA_Seed_OrbProc_C:K2_OnAbilityRemoved() end
---@param EntryPoint int32
function UGA_Seed_OrbProc_C:ExecuteUbergraph_GA_Seed_OrbProc(EntryPoint) end


