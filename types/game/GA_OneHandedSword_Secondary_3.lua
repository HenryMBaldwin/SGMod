---@meta

---@class UGA_OneHandedSword_Secondary_3_C : UBP_ActiveGameplayAbility_C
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
---@field AddedSanguineDamage double
local UGA_OneHandedSword_Secondary_3_C = {}

---@param Stacks int32
function UGA_OneHandedSword_Secondary_3_C:GetDebuffStacks(Stacks) end
---@param BaseDamageMultiplier float
---@param BaseFatigueDamageMultiplier double
---@param TargetData FGameplayAbilityTargetDataHandle
---@param DamageTags FGameplayTagContainer
---@param TargetBurstGameplayCueTags FGameplayTagContainer
function UGA_OneHandedSword_Secondary_3_C:DealDamage(BaseDamageMultiplier, BaseFatigueDamageMultiplier, TargetData, DamageTags, TargetBurstGameplayCueTags) end
function UGA_OneHandedSword_Secondary_3_C:GetDamage() end
function UGA_OneHandedSword_Secondary_3_C:GetFatigue() end
---@param GameplayEventData FGameplayEventData
function UGA_OneHandedSword_Secondary_3_C:ApplyOnHitEffects(GameplayEventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_OneHandedSword_Secondary_3_C:EventReceived_2F78140B4CC534CB66D379A3D38BD681(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_OneHandedSword_Secondary_3_C:OnCancelled_2F78140B4CC534CB66D379A3D38BD681(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_OneHandedSword_Secondary_3_C:OnInterrupted_2F78140B4CC534CB66D379A3D38BD681(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_OneHandedSword_Secondary_3_C:OnBlendOut_2F78140B4CC534CB66D379A3D38BD681(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_OneHandedSword_Secondary_3_C:OnCompleted_2F78140B4CC534CB66D379A3D38BD681(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_OneHandedSword_Secondary_3_C:EventReceived_F5171CB8404052786ABCC79820FCC417(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_OneHandedSword_Secondary_3_C:OnCancelled_F5171CB8404052786ABCC79820FCC417(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_OneHandedSword_Secondary_3_C:OnInterrupted_F5171CB8404052786ABCC79820FCC417(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_OneHandedSword_Secondary_3_C:OnBlendOut_F5171CB8404052786ABCC79820FCC417(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_OneHandedSword_Secondary_3_C:OnCompleted_F5171CB8404052786ABCC79820FCC417(EventTag, EventData) end
---@param TimeHeld float
function UGA_OneHandedSword_Secondary_3_C:OnRelease_461D77CB4645A69CA3336AA5FEB7D60B(TimeHeld) end
function UGA_OneHandedSword_Secondary_3_C:OnCancelled_1468E2EA44A316DA5CEDB096DE133C5E() end
function UGA_OneHandedSword_Secondary_3_C:OnInterrupted_1468E2EA44A316DA5CEDB096DE133C5E() end
function UGA_OneHandedSword_Secondary_3_C:OnBlendOut_1468E2EA44A316DA5CEDB096DE133C5E() end
function UGA_OneHandedSword_Secondary_3_C:OnBlendedIn_1468E2EA44A316DA5CEDB096DE133C5E() end
function UGA_OneHandedSword_Secondary_3_C:OnCompleted_1468E2EA44A316DA5CEDB096DE133C5E() end
function UGA_OneHandedSword_Secondary_3_C:K2_ActivateAbility() end
function UGA_OneHandedSword_Secondary_3_C:RemoveChargeEffect() end
---@param bWasCancelled boolean
function UGA_OneHandedSword_Secondary_3_C:K2_OnEndAbility(bWasCancelled) end
function UGA_OneHandedSword_Secondary_3_C:ChargeEnergyCost() end
---@param EntryPoint int32
function UGA_OneHandedSword_Secondary_3_C:ExecuteUbergraph_GA_OneHandedSword_Secondary_3(EntryPoint) end


