---@meta

---@class UGA_OneHandedSword_Secondary_2_C : UBP_ActiveGameplayAbility_C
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
---@field HitTargets TArray<AActor>
local UGA_OneHandedSword_Secondary_2_C = {}

---@param TraceStartLocation FVector
---@param TraceEndLocation FVector
---@param AvatarChar ANG_Character
---@param Direction FVector
function UGA_OneHandedSword_Secondary_2_C:GetSecondarySpearVectors(TraceStartLocation, TraceEndLocation, AvatarChar, Direction) end
---@param InputPin APawn
---@param Direction FVector
function UGA_OneHandedSword_Secondary_2_C:GetAoeUpgradeRotation(InputPin, Direction) end
UGA_OneHandedSword_Secondary_2_C['ShouldFollowup?'] = function(self) end
function UGA_OneHandedSword_Secondary_2_C:ClearCritBuffByHandle() end
---@param HasUpgrade boolean
function UGA_OneHandedSword_Secondary_2_C:CheckAndApplyCritBuff(HasUpgrade) end
---@param BaseDamageMultiplier float
---@param BaseFatigueDamageMultiplier double
---@param TargetData FGameplayAbilityTargetDataHandle
---@param DamageTags FGameplayTagContainer
---@param TargetBurstGameplayCueTags FGameplayTagContainer
function UGA_OneHandedSword_Secondary_2_C:DealDamage(BaseDamageMultiplier, BaseFatigueDamageMultiplier, TargetData, DamageTags, TargetBurstGameplayCueTags) end
function UGA_OneHandedSword_Secondary_2_C:GetDamage() end
function UGA_OneHandedSword_Secondary_2_C:GetFatigue() end
---@param GameplayEventData FGameplayEventData
function UGA_OneHandedSword_Secondary_2_C:ApplyOnHitEffects(GameplayEventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_OneHandedSword_Secondary_2_C:EventReceived_1856A20B47F9F39D49F90FBF5A86C76E(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_OneHandedSword_Secondary_2_C:OnCancelled_1856A20B47F9F39D49F90FBF5A86C76E(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_OneHandedSword_Secondary_2_C:OnInterrupted_1856A20B47F9F39D49F90FBF5A86C76E(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_OneHandedSword_Secondary_2_C:OnBlendOut_1856A20B47F9F39D49F90FBF5A86C76E(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_OneHandedSword_Secondary_2_C:OnCompleted_1856A20B47F9F39D49F90FBF5A86C76E(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_OneHandedSword_Secondary_2_C:EventReceived_E3B307A9489A0C7B062FFF9A249E9193(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_OneHandedSword_Secondary_2_C:OnCancelled_E3B307A9489A0C7B062FFF9A249E9193(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_OneHandedSword_Secondary_2_C:OnInterrupted_E3B307A9489A0C7B062FFF9A249E9193(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_OneHandedSword_Secondary_2_C:OnBlendOut_E3B307A9489A0C7B062FFF9A249E9193(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_OneHandedSword_Secondary_2_C:OnCompleted_E3B307A9489A0C7B062FFF9A249E9193(EventTag, EventData) end
---@param TimeHeld float
function UGA_OneHandedSword_Secondary_2_C:OnRelease_883E844B46E0D1A121363F820F8EDEFC(TimeHeld) end
function UGA_OneHandedSword_Secondary_2_C:OnCancelled_FE2839A640715164C80E268901449F1D() end
function UGA_OneHandedSword_Secondary_2_C:OnInterrupted_FE2839A640715164C80E268901449F1D() end
function UGA_OneHandedSword_Secondary_2_C:OnBlendOut_FE2839A640715164C80E268901449F1D() end
function UGA_OneHandedSword_Secondary_2_C:OnBlendedIn_FE2839A640715164C80E268901449F1D() end
function UGA_OneHandedSword_Secondary_2_C:OnCompleted_FE2839A640715164C80E268901449F1D() end
function UGA_OneHandedSword_Secondary_2_C:RemoveChargeEffect() end
---@param bWasCancelled boolean
function UGA_OneHandedSword_Secondary_2_C:K2_OnEndAbility(bWasCancelled) end
function UGA_OneHandedSword_Secondary_2_C:ChargeEnergyCost() end
function UGA_OneHandedSword_Secondary_2_C:K2_ActivateAbility() end
---@param EntryPoint int32
function UGA_OneHandedSword_Secondary_2_C:ExecuteUbergraph_GA_OneHandedSword_Secondary_2(EntryPoint) end


