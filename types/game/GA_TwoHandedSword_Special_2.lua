---@meta

---@class UGA_TwoHandedSword_Special_2_C : UBP_ActiveGameplayAbility_C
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
local UGA_TwoHandedSword_Special_2_C = {}

function UGA_TwoHandedSword_Special_2_C:ApplyChargeSettings() end
---@param BaseDamageMultiplier float
---@param BaseFatigueDamageMultiplier double
---@param TargetData FGameplayAbilityTargetDataHandle
---@param DamageTags FGameplayTagContainer
---@param TargetBurstGameplayCueTags FGameplayTagContainer
function UGA_TwoHandedSword_Special_2_C:DealDamage(BaseDamageMultiplier, BaseFatigueDamageMultiplier, TargetData, DamageTags, TargetBurstGameplayCueTags) end
function UGA_TwoHandedSword_Special_2_C:GetDamage() end
function UGA_TwoHandedSword_Special_2_C:GetFatigue() end
---@param GameplayEventData FGameplayEventData
function UGA_TwoHandedSword_Special_2_C:ApplyOnHitEffects(GameplayEventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_TwoHandedSword_Special_2_C:EventReceived_BFA9B7534B4C539D46F5ABBE301A3C11(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_TwoHandedSword_Special_2_C:OnCancelled_BFA9B7534B4C539D46F5ABBE301A3C11(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_TwoHandedSword_Special_2_C:OnInterrupted_BFA9B7534B4C539D46F5ABBE301A3C11(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_TwoHandedSword_Special_2_C:OnBlendOut_BFA9B7534B4C539D46F5ABBE301A3C11(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_TwoHandedSword_Special_2_C:OnCompleted_BFA9B7534B4C539D46F5ABBE301A3C11(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_TwoHandedSword_Special_2_C:EventReceived_D2DBCBCD4B7D3E80280F889A1070CCFF(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_TwoHandedSword_Special_2_C:OnCancelled_D2DBCBCD4B7D3E80280F889A1070CCFF(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_TwoHandedSword_Special_2_C:OnInterrupted_D2DBCBCD4B7D3E80280F889A1070CCFF(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_TwoHandedSword_Special_2_C:OnBlendOut_D2DBCBCD4B7D3E80280F889A1070CCFF(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_TwoHandedSword_Special_2_C:OnCompleted_D2DBCBCD4B7D3E80280F889A1070CCFF(EventTag, EventData) end
---@param TimeHeld float
function UGA_TwoHandedSword_Special_2_C:OnRelease_8ACD2E2B4E80D409C9FD878D56A0531F(TimeHeld) end
function UGA_TwoHandedSword_Special_2_C:OnCancelled_06AACF994D77D2EE2AD1CC851EB93727() end
function UGA_TwoHandedSword_Special_2_C:OnInterrupted_06AACF994D77D2EE2AD1CC851EB93727() end
function UGA_TwoHandedSword_Special_2_C:OnBlendOut_06AACF994D77D2EE2AD1CC851EB93727() end
function UGA_TwoHandedSword_Special_2_C:OnBlendedIn_06AACF994D77D2EE2AD1CC851EB93727() end
function UGA_TwoHandedSword_Special_2_C:OnCompleted_06AACF994D77D2EE2AD1CC851EB93727() end
function UGA_TwoHandedSword_Special_2_C:K2_ActivateAbility() end
function UGA_TwoHandedSword_Special_2_C:RemoveChargeEffect() end
---@param bWasCancelled boolean
function UGA_TwoHandedSword_Special_2_C:K2_OnEndAbility(bWasCancelled) end
function UGA_TwoHandedSword_Special_2_C:ChargeEnergyCost() end
---@param EntryPoint int32
function UGA_TwoHandedSword_Special_2_C:ExecuteUbergraph_GA_TwoHandedSword_Special_2(EntryPoint) end


