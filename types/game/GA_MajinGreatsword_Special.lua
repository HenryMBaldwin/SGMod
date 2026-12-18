---@meta

---@class UGA_MajinGreatsword_Special_C : UBP_ActiveGameplayAbility_C
---@field UberGraphFrame FPointerToUberGraphFrame
---@field ChannelDamageMultiplier double
---@field ChannelFatigueDamageMultiplier double
---@field InputReleaseTask UAbilityTask_WaitInputRelease
---@field PlayMontageTask UNG_PlayMontageAndWaitForEvent
---@field SwingCount int32
---@field ChannelMontage UAnimMontage
---@field ContinuousBaseEnergyCost float
---@field NetSyncTask UAbilityTask_NetworkSyncPoint
---@field FatigueImmunityHandle FActiveGameplayEffectHandle
---@field ChannelBonusHandle FActiveGameplayEffectHandle
---@field HasTriggered boolean
---@field ContinousEnergyCostHandle FTimerHandle
---@field FinishDamageMultiplier double
---@field FinishFatigueDamageMultiplier double
---@field EndTriggered boolean
---@field MineLayingHandle FTimerHandle
local UGA_MajinGreatsword_Special_C = {}

---@param HitResults TArray<FHitResult>
function UGA_MajinGreatsword_Special_C:DetonateMine(HitResults) end
function UGA_MajinGreatsword_Special_C:LayMine() end
function UGA_MajinGreatsword_Special_C:ApplyFatigueImmunityUpgrade() end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_MajinGreatsword_Special_C:EventReceived_0C71936B47872D90C8C6669343E0F178(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_MajinGreatsword_Special_C:OnCancelled_0C71936B47872D90C8C6669343E0F178(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_MajinGreatsword_Special_C:OnInterrupted_0C71936B47872D90C8C6669343E0F178(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_MajinGreatsword_Special_C:OnBlendOut_0C71936B47872D90C8C6669343E0F178(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_MajinGreatsword_Special_C:OnCompleted_0C71936B47872D90C8C6669343E0F178(EventTag, EventData) end
---@param TimeHeld float
function UGA_MajinGreatsword_Special_C:OnRelease_3FB935E944661017D2F789B4C2E5E9EF(TimeHeld) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_MajinGreatsword_Special_C:EventReceived_577A07E54226A3C671AD038D0AA45C4B(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_MajinGreatsword_Special_C:OnCancelled_577A07E54226A3C671AD038D0AA45C4B(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_MajinGreatsword_Special_C:OnInterrupted_577A07E54226A3C671AD038D0AA45C4B(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_MajinGreatsword_Special_C:OnBlendOut_577A07E54226A3C671AD038D0AA45C4B(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_MajinGreatsword_Special_C:OnCompleted_577A07E54226A3C671AD038D0AA45C4B(EventTag, EventData) end
function UGA_MajinGreatsword_Special_C:K2_ActivateAbility() end
---@param bWasCancelled boolean
function UGA_MajinGreatsword_Special_C:K2_OnEndAbility(bWasCancelled) end
function UGA_MajinGreatsword_Special_C:ContinousEnergyCost() end
function UGA_MajinGreatsword_Special_C:EndMontage() end
function UGA_MajinGreatsword_Special_C:CustomEvent() end
---@param EntryPoint int32
function UGA_MajinGreatsword_Special_C:ExecuteUbergraph_GA_MajinGreatsword_Special(EntryPoint) end


