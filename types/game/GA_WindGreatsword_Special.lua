---@meta

---@class UGA_WindGreatsword_Special_C : UBP_ActiveGameplayAbility_C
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
local UGA_WindGreatsword_Special_C = {}

function UGA_WindGreatsword_Special_C:ApplyAndClearAspdUpgrade() end
function UGA_WindGreatsword_Special_C:ApplyFatigueImmunityUpgrade() end
function UGA_WindGreatsword_Special_C:StopMontageLooping() end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_WindGreatsword_Special_C:EventReceived_267F560741940D7AEF42A18F8C0C0735(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_WindGreatsword_Special_C:OnCancelled_267F560741940D7AEF42A18F8C0C0735(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_WindGreatsword_Special_C:OnInterrupted_267F560741940D7AEF42A18F8C0C0735(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_WindGreatsword_Special_C:OnBlendOut_267F560741940D7AEF42A18F8C0C0735(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_WindGreatsword_Special_C:OnCompleted_267F560741940D7AEF42A18F8C0C0735(EventTag, EventData) end
---@param TimeHeld float
function UGA_WindGreatsword_Special_C:OnRelease_28A336C8462FF7E6D6468399A5272825(TimeHeld) end
function UGA_WindGreatsword_Special_C:OnSync_A4B7B9CA4A3303C79DCD988176D2CBDE() end
function UGA_WindGreatsword_Special_C:OnFinish_41DA03514B46892B9DABF592F63ECBE4() end
function UGA_WindGreatsword_Special_C:K2_ActivateAbility() end
---@param bWasCancelled boolean
function UGA_WindGreatsword_Special_C:K2_OnEndAbility(bWasCancelled) end
---@param EntryPoint int32
function UGA_WindGreatsword_Special_C:ExecuteUbergraph_GA_WindGreatsword_Special(EntryPoint) end


