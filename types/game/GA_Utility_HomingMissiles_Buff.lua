---@meta

---@class UGA_Utility_HomingMissiles_Buff_C : UBP_PassiveGameplayAbility_C
---@field UberGraphFrame FPointerToUberGraphFrame
---@field MontageTask UNG_PlayMontageAndWaitForEvent
---@field BaseDamageMultiplier double
---@field ExplosionRadius double
---@field ProjectileLifetime double
---@field NrOfProjectiles int32
---@field NrOfProjectilesPerLevel int32
---@field HomingRadius double
---@field TargetableEnemies TArray<AActor>
---@field Target AActor
local UGA_Utility_HomingMissiles_Buff_C = {}

---@param Target AActor
function UGA_Utility_HomingMissiles_Buff_C:GetTarget(Target) end
---@param Avatar ANG_Character
function UGA_Utility_HomingMissiles_Buff_C:SetTargets(Avatar) end
---@param EventData FGameplayEventData
function UGA_Utility_HomingMissiles_Buff_C:K2_ActivateAbilityFromEvent(EventData) end
---@param AbilityHit FNG_AbilityHit
function UGA_Utility_HomingMissiles_Buff_C:OnAbilityHit(AbilityHit) end
---@param EntryPoint int32
function UGA_Utility_HomingMissiles_Buff_C:ExecuteUbergraph_GA_Utility_HomingMissiles_Buff(EntryPoint) end


