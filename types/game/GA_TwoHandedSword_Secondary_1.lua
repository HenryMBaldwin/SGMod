---@meta

---@class UGA_TwoHandedSword_Secondary_1_C : UBP_ActiveGameplayAbility_C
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
local UGA_TwoHandedSword_Secondary_1_C = {}

function UGA_TwoHandedSword_Secondary_1_C:ApplyChargeSettings() end
---@param BaseDamageMultiplier float
---@param BaseFatigueDamageMultiplier double
---@param TargetData FGameplayAbilityTargetDataHandle
---@param DamageTags FGameplayTagContainer
---@param TargetBurstGameplayCueTags FGameplayTagContainer
function UGA_TwoHandedSword_Secondary_1_C:DealDamage(BaseDamageMultiplier, BaseFatigueDamageMultiplier, TargetData, DamageTags, TargetBurstGameplayCueTags) end
function UGA_TwoHandedSword_Secondary_1_C:GetDamage() end
function UGA_TwoHandedSword_Secondary_1_C:GetFatigue() end
---@param GameplayEventData FGameplayEventData
function UGA_TwoHandedSword_Secondary_1_C:ApplyOnHitEffects(GameplayEventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_TwoHandedSword_Secondary_1_C:EventReceived_7664A04948BB21C9BD87418FB5E915FB(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_TwoHandedSword_Secondary_1_C:OnCancelled_7664A04948BB21C9BD87418FB5E915FB(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_TwoHandedSword_Secondary_1_C:OnInterrupted_7664A04948BB21C9BD87418FB5E915FB(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_TwoHandedSword_Secondary_1_C:OnBlendOut_7664A04948BB21C9BD87418FB5E915FB(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_TwoHandedSword_Secondary_1_C:OnCompleted_7664A04948BB21C9BD87418FB5E915FB(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_TwoHandedSword_Secondary_1_C:EventReceived_CDAEEF3949DD209F96BDA6BBA53E5CD4(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_TwoHandedSword_Secondary_1_C:OnCancelled_CDAEEF3949DD209F96BDA6BBA53E5CD4(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_TwoHandedSword_Secondary_1_C:OnInterrupted_CDAEEF3949DD209F96BDA6BBA53E5CD4(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_TwoHandedSword_Secondary_1_C:OnBlendOut_CDAEEF3949DD209F96BDA6BBA53E5CD4(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_TwoHandedSword_Secondary_1_C:OnCompleted_CDAEEF3949DD209F96BDA6BBA53E5CD4(EventTag, EventData) end
---@param TimeHeld float
function UGA_TwoHandedSword_Secondary_1_C:OnRelease_546D9D63400779500C9CC0BEA47B42D8(TimeHeld) end
function UGA_TwoHandedSword_Secondary_1_C:OnCancelled_A53E0186494EB61DBB5C18A194B2D7D2() end
function UGA_TwoHandedSword_Secondary_1_C:OnInterrupted_A53E0186494EB61DBB5C18A194B2D7D2() end
function UGA_TwoHandedSword_Secondary_1_C:OnBlendOut_A53E0186494EB61DBB5C18A194B2D7D2() end
function UGA_TwoHandedSword_Secondary_1_C:OnBlendedIn_A53E0186494EB61DBB5C18A194B2D7D2() end
function UGA_TwoHandedSword_Secondary_1_C:OnCompleted_A53E0186494EB61DBB5C18A194B2D7D2() end
function UGA_TwoHandedSword_Secondary_1_C:K2_ActivateAbility() end
function UGA_TwoHandedSword_Secondary_1_C:RemoveChargeEffect() end
---@param bWasCancelled boolean
function UGA_TwoHandedSword_Secondary_1_C:K2_OnEndAbility(bWasCancelled) end
function UGA_TwoHandedSword_Secondary_1_C:ChargeEnergyCost() end
---@param EntryPoint int32
function UGA_TwoHandedSword_Secondary_1_C:ExecuteUbergraph_GA_TwoHandedSword_Secondary_1(EntryPoint) end


