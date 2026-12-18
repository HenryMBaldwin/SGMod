---@meta

---@class UGA_LongDao_Special_C : UBP_ActiveGameplayAbility_C
---@field UberGraphFrame FPointerToUberGraphFrame
---@field BaseDamageMultiplier double
---@field BaseFatigueDamageMultiplier double
---@field InputReleaseTask UAbilityTask_WaitInputRelease
---@field PlayMontageTask UNG_PlayMontageAndWaitForEvent
---@field SwingCount int32
---@field ChannelMontage UAnimMontage
---@field ContinuousBaseEnergyCost float
---@field NetSyncTask UAbilityTask_NetworkSyncPoint
---@field FatigueImmunityHandle FActiveGameplayEffectHandle
---@field ChannelBonusHandle FActiveGameplayEffectHandle
---@field HasTriggered boolean
---@field AspdUpgradeEnemyList TArray<AActor>
---@field AoeDamageMultiplier double
local UGA_LongDao_Special_C = {}

function UGA_LongDao_Special_C:ApplyAndClearAspdUpgrade() end
function UGA_LongDao_Special_C:ApplyFatigueImmunityUpgrade() end
function UGA_LongDao_Special_C:StopMontageLooping() end
function UGA_LongDao_Special_C:OnSync_1B1402D146592D1B29D20D913182D15D() end
---@param TimeHeld float
function UGA_LongDao_Special_C:OnRelease_FA9E4B9F4C75E304BD56DAA261C4C588(TimeHeld) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_LongDao_Special_C:EventReceived_DF22F08E43A1EE7507BF3DA6FC01B208(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_LongDao_Special_C:OnCancelled_DF22F08E43A1EE7507BF3DA6FC01B208(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_LongDao_Special_C:OnInterrupted_DF22F08E43A1EE7507BF3DA6FC01B208(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_LongDao_Special_C:OnBlendOut_DF22F08E43A1EE7507BF3DA6FC01B208(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_LongDao_Special_C:OnCompleted_DF22F08E43A1EE7507BF3DA6FC01B208(EventTag, EventData) end
---@param bWasCancelled boolean
function UGA_LongDao_Special_C:K2_OnEndAbility(bWasCancelled) end
function UGA_LongDao_Special_C:K2_ActivateAbility() end
---@param EntryPoint int32
function UGA_LongDao_Special_C:ExecuteUbergraph_GA_LongDao_Special(EntryPoint) end


