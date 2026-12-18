---@meta

---@class UGA_BerserkersBlade_Special_Channel_C : UBP_ActiveGameplayAbility_C
---@field UberGraphFrame FPointerToUberGraphFrame
---@field BaseDamageMultiplier double
---@field BaseFatigueDamageMultiplier double
---@field PlayerCharacter ANG_Player_Character
---@field InputReleaseTask UAbilityTask_WaitInputRelease
---@field PlayMontageTask UNG_PlayMontageAndWaitForEvent
---@field SwingCount int32
---@field ChannelMontage UAnimMontage
---@field ContinuousBaseEnergyCost float
---@field NetSyncTask UAbilityTask_NetworkSyncPoint
---@field FatigueImmunityHandle FActiveGameplayEffectHandle
---@field ChannelBonusHandle FActiveGameplayEffectHandle
---@field HasTriggered boolean
local UGA_BerserkersBlade_Special_Channel_C = {}

function UGA_BerserkersBlade_Special_Channel_C:ApplyFatigueImmunityUpgrade() end
function UGA_BerserkersBlade_Special_Channel_C:StopMontageLooping() end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_BerserkersBlade_Special_Channel_C:EventReceived_A40279C643A3BD92E8208A8769BAB36E(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_BerserkersBlade_Special_Channel_C:OnCancelled_A40279C643A3BD92E8208A8769BAB36E(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_BerserkersBlade_Special_Channel_C:OnInterrupted_A40279C643A3BD92E8208A8769BAB36E(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_BerserkersBlade_Special_Channel_C:OnBlendOut_A40279C643A3BD92E8208A8769BAB36E(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_BerserkersBlade_Special_Channel_C:OnCompleted_A40279C643A3BD92E8208A8769BAB36E(EventTag, EventData) end
---@param TimeHeld float
function UGA_BerserkersBlade_Special_Channel_C:OnRelease_FCB25650439097BBDE0BF98B7C9AEEC0(TimeHeld) end
function UGA_BerserkersBlade_Special_Channel_C:OnSync_B27E86B047F0375990A3FA83DCC83804() end
function UGA_BerserkersBlade_Special_Channel_C:K2_ActivateAbility() end
---@param bWasCancelled boolean
function UGA_BerserkersBlade_Special_Channel_C:K2_OnEndAbility(bWasCancelled) end
---@param EntryPoint int32
function UGA_BerserkersBlade_Special_Channel_C:ExecuteUbergraph_GA_BerserkersBlade_Special_Channel(EntryPoint) end


