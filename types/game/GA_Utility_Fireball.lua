---@meta

---@class UGA_Utility_Fireball_C : UBP_ActiveGameplayAbility_C
---@field UberGraphFrame FPointerToUberGraphFrame
---@field SpawnDelay float
---@field ControlRotation FRotator
---@field BaseDamage double
---@field ExplosionRadius double
---@field ProjectileScale double
---@field FireballLifetime double
---@field MontageAsyncTask UNG_PlayMontageAndWaitForEvent
---@field HasActivated boolean
local UGA_Utility_Fireball_C = {}

---@param InputPin APawn
---@param ProjectileRotation FRotator
function UGA_Utility_Fireball_C:GetRotation(InputPin, ProjectileRotation) end
---@param FireDamage double
function UGA_Utility_Fireball_C:GetDamage(FireDamage) end
---@param TargetData FGameplayAbilityTargetDataHandle
function UGA_Utility_Fireball_C:DealDamage(TargetData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_Utility_Fireball_C:EventReceived_E442A488447943A4C53BDEA2C4FF4CA5(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_Utility_Fireball_C:OnCancelled_E442A488447943A4C53BDEA2C4FF4CA5(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_Utility_Fireball_C:OnInterrupted_E442A488447943A4C53BDEA2C4FF4CA5(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_Utility_Fireball_C:OnBlendOut_E442A488447943A4C53BDEA2C4FF4CA5(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_Utility_Fireball_C:OnCompleted_E442A488447943A4C53BDEA2C4FF4CA5(EventTag, EventData) end
---@param AbilityHit FNG_AbilityHit
function UGA_Utility_Fireball_C:OnAbilityHit(AbilityHit) end
function UGA_Utility_Fireball_C:K2_ActivateAbility() end
---@param bWasCancelled boolean
function UGA_Utility_Fireball_C:K2_OnEndAbility(bWasCancelled) end
---@param EntryPoint int32
function UGA_Utility_Fireball_C:ExecuteUbergraph_GA_Utility_Fireball(EntryPoint) end


