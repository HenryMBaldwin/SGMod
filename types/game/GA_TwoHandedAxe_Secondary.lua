---@meta

---@class UGA_TwoHandedAxe_Secondary_C : UBP_ActiveGameplayAbility_C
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
---@field Montage_Start UAnimMontage
---@field Montage_Attack UAnimMontage
local UGA_TwoHandedAxe_Secondary_C = {}

function UGA_TwoHandedAxe_Secondary_C:ApplyChargeSettings() end
---@param BaseDamageMultiplier float
---@param BaseFatigueDamageMultiplier double
---@param TargetData FGameplayAbilityTargetDataHandle
---@param DamageTags FGameplayTagContainer
---@param TargetBurstGameplayCueTags FGameplayTagContainer
function UGA_TwoHandedAxe_Secondary_C:DealDamage(BaseDamageMultiplier, BaseFatigueDamageMultiplier, TargetData, DamageTags, TargetBurstGameplayCueTags) end
function UGA_TwoHandedAxe_Secondary_C:GetDamage() end
function UGA_TwoHandedAxe_Secondary_C:GetFatigue() end
---@param GameplayEventData FGameplayEventData
function UGA_TwoHandedAxe_Secondary_C:ApplyOnHitEffects(GameplayEventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_TwoHandedAxe_Secondary_C:EventReceived_E3BE0F764AEADBAAE0553980A1FF3FE2(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_TwoHandedAxe_Secondary_C:OnCancelled_E3BE0F764AEADBAAE0553980A1FF3FE2(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_TwoHandedAxe_Secondary_C:OnInterrupted_E3BE0F764AEADBAAE0553980A1FF3FE2(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_TwoHandedAxe_Secondary_C:OnBlendOut_E3BE0F764AEADBAAE0553980A1FF3FE2(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_TwoHandedAxe_Secondary_C:OnCompleted_E3BE0F764AEADBAAE0553980A1FF3FE2(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_TwoHandedAxe_Secondary_C:EventReceived_02096E64413278C5199A8ABAAB4966A5(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_TwoHandedAxe_Secondary_C:OnCancelled_02096E64413278C5199A8ABAAB4966A5(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_TwoHandedAxe_Secondary_C:OnInterrupted_02096E64413278C5199A8ABAAB4966A5(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_TwoHandedAxe_Secondary_C:OnBlendOut_02096E64413278C5199A8ABAAB4966A5(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_TwoHandedAxe_Secondary_C:OnCompleted_02096E64413278C5199A8ABAAB4966A5(EventTag, EventData) end
---@param TimeHeld float
function UGA_TwoHandedAxe_Secondary_C:OnRelease_B8C999DF412E2D6E38ED4399FF3D9704(TimeHeld) end
function UGA_TwoHandedAxe_Secondary_C:OnCancelled_9703F7624CAC1522F110139E7A2E27A9() end
function UGA_TwoHandedAxe_Secondary_C:OnInterrupted_9703F7624CAC1522F110139E7A2E27A9() end
function UGA_TwoHandedAxe_Secondary_C:OnBlendOut_9703F7624CAC1522F110139E7A2E27A9() end
function UGA_TwoHandedAxe_Secondary_C:OnBlendedIn_9703F7624CAC1522F110139E7A2E27A9() end
function UGA_TwoHandedAxe_Secondary_C:OnCompleted_9703F7624CAC1522F110139E7A2E27A9() end
function UGA_TwoHandedAxe_Secondary_C:RemoveChargeEffect() end
---@param bWasCancelled boolean
function UGA_TwoHandedAxe_Secondary_C:K2_OnEndAbility(bWasCancelled) end
function UGA_TwoHandedAxe_Secondary_C:ChargeEnergyCost() end
function UGA_TwoHandedAxe_Secondary_C:K2_ActivateAbility() end
---@param EntryPoint int32
function UGA_TwoHandedAxe_Secondary_C:ExecuteUbergraph_GA_TwoHandedAxe_Secondary(EntryPoint) end


