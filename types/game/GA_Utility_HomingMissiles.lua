---@meta

---@class UGA_Utility_HomingMissiles_C : UBP_ActiveGameplayAbility_C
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
local UGA_Utility_HomingMissiles_C = {}

---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_Utility_HomingMissiles_C:EventReceived_D431CA5E4983391666A25BB273725B2C(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_Utility_HomingMissiles_C:OnCancelled_D431CA5E4983391666A25BB273725B2C(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_Utility_HomingMissiles_C:OnInterrupted_D431CA5E4983391666A25BB273725B2C(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_Utility_HomingMissiles_C:OnBlendOut_D431CA5E4983391666A25BB273725B2C(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_Utility_HomingMissiles_C:OnCompleted_D431CA5E4983391666A25BB273725B2C(EventTag, EventData) end
function UGA_Utility_HomingMissiles_C:K2_ActivateAbility() end
---@param bWasCancelled boolean
function UGA_Utility_HomingMissiles_C:K2_OnEndAbility(bWasCancelled) end
---@param EntryPoint int32
function UGA_Utility_HomingMissiles_C:ExecuteUbergraph_GA_Utility_HomingMissiles(EntryPoint) end


