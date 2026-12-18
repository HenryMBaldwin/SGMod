---@meta

---@class UGA_HallowedBranch_Special_C : UBP_ActiveGameplayAbility_C
---@field UberGraphFrame FPointerToUberGraphFrame
---@field ChargeGameplayCueTag FGameplayTag
---@field BaseDamageMultiplier double
---@field ChargeDamageMultiplier double
---@field BaseFatigueDamageMultiplier double
---@field FatigueDamageMultiplier double
---@field MaxChargeDuration double
---@field ChargeTime double
---@field WasReleased boolean
---@field WaitInputTask UAbilityTask_WaitInputRelease
---@field ChargeMontageTask UNG_PlayMontageAndWaitForEvent
---@field ReleaseMontageTask UNG_PlayMontageAndWaitForEvent
---@field EnergyCostTimerHandle FTimerHandle
---@field StartedChargingAt double
---@field ContinuousEnergyCost float
---@field CritBuffHandle FActiveGameplayEffectHandle
---@field ProjectileTimerHandle FTimerHandle
---@field ProjectileCounter int32
---@field ProjectileList TArray<AProjectile_HallowedBranch_Special_C>
---@field DamageTickHandle FTimerHandle
---@field OverlappingNGCharacters TArray<AActor>
---@field ProjectileManager ABP_HallowedBranch_Special_ProjectileManager_C
---@field ProjSpeed TArray<double>
---@field Montage_Attack UAnimMontage
local UGA_HallowedBranch_Special_C = {}

---@param Avatar ANG_Character
---@param ProjectileRotation FRotator
function UGA_HallowedBranch_Special_C:GetProjectileRotation(Avatar, ProjectileRotation) end
function UGA_HallowedBranch_Special_C:ApplyChargeSettings() end
---@param BaseDamageMultiplier float
---@param BaseFatigueDamageMultiplier double
---@param TargetData FGameplayAbilityTargetDataHandle
---@param DamageTags FGameplayTagContainer
---@param TargetBurstGameplayCueTags FGameplayTagContainer
function UGA_HallowedBranch_Special_C:DealDamage(BaseDamageMultiplier, BaseFatigueDamageMultiplier, TargetData, DamageTags, TargetBurstGameplayCueTags) end
function UGA_HallowedBranch_Special_C:GetDamage() end
function UGA_HallowedBranch_Special_C:GetFatigue() end
---@param GameplayEventData FGameplayEventData
function UGA_HallowedBranch_Special_C:ApplyOnHitEffects(GameplayEventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_HallowedBranch_Special_C:EventReceived_9AECDE5144AF7B2C9CDF0B8299BD2E95(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_HallowedBranch_Special_C:OnCancelled_9AECDE5144AF7B2C9CDF0B8299BD2E95(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_HallowedBranch_Special_C:OnInterrupted_9AECDE5144AF7B2C9CDF0B8299BD2E95(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_HallowedBranch_Special_C:OnBlendOut_9AECDE5144AF7B2C9CDF0B8299BD2E95(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_HallowedBranch_Special_C:OnCompleted_9AECDE5144AF7B2C9CDF0B8299BD2E95(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_HallowedBranch_Special_C:EventReceived_025C8F1D4574F1ECC64222A0D15AB9B2(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_HallowedBranch_Special_C:OnCancelled_025C8F1D4574F1ECC64222A0D15AB9B2(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_HallowedBranch_Special_C:OnInterrupted_025C8F1D4574F1ECC64222A0D15AB9B2(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_HallowedBranch_Special_C:OnBlendOut_025C8F1D4574F1ECC64222A0D15AB9B2(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_HallowedBranch_Special_C:OnCompleted_025C8F1D4574F1ECC64222A0D15AB9B2(EventTag, EventData) end
---@param TimeHeld float
function UGA_HallowedBranch_Special_C:OnRelease_40E3046341A3ECE563733ABC72AC0DB6(TimeHeld) end
function UGA_HallowedBranch_Special_C:OnCancelled_5B4E28374743F34DFD905FB22735001D() end
function UGA_HallowedBranch_Special_C:OnInterrupted_5B4E28374743F34DFD905FB22735001D() end
function UGA_HallowedBranch_Special_C:OnBlendOut_5B4E28374743F34DFD905FB22735001D() end
function UGA_HallowedBranch_Special_C:OnBlendedIn_5B4E28374743F34DFD905FB22735001D() end
function UGA_HallowedBranch_Special_C:OnCompleted_5B4E28374743F34DFD905FB22735001D() end
function UGA_HallowedBranch_Special_C:K2_ActivateAbility() end
function UGA_HallowedBranch_Special_C:RemoveChargeEffect() end
---@param bWasCancelled boolean
function UGA_HallowedBranch_Special_C:K2_OnEndAbility(bWasCancelled) end
function UGA_HallowedBranch_Special_C:ChargeEnergyCost() end
function UGA_HallowedBranch_Special_C:SpawnProjectiles() end
---@param AbilityHit FNG_AbilityHit
function UGA_HallowedBranch_Special_C:OnAbilityHit(AbilityHit) end
---@param EntryPoint int32
function UGA_HallowedBranch_Special_C:ExecuteUbergraph_GA_HallowedBranch_Special(EntryPoint) end


