---@meta

---@class UGA_CurvedSword_Special_1_C : UBP_ActiveGameplayAbility_C
---@field UberGraphFrame FPointerToUberGraphFrame
---@field BaseDamageMultiplier double
---@field BaseFatigueDamageMultiplier double
---@field LoopMontage UAnimMontage
---@field InputReleaseTask UAbilityTask_WaitInputRelease
---@field PlayMontageTask UNG_PlayMontageAndWaitForEvent
---@field SpinCount int32
---@field SpinMontage UAnimMontage
---@field ContinuousBaseEnergyCost float
---@field NetSyncTask UAbilityTask_NetworkSyncPoint
---@field DelayTask UGameplayTask_WaitDelay
---@field HasSturdySpin boolean
local UGA_CurvedSword_Special_1_C = {}

function UGA_CurvedSword_Special_1_C:SendAbilityAndWeaponEvents() end
function UGA_CurvedSword_Special_1_C:StopMontageLooping() end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_CurvedSword_Special_1_C:EventReceived_0447227A45F02113B621968D74E7180B(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_CurvedSword_Special_1_C:OnCancelled_0447227A45F02113B621968D74E7180B(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_CurvedSword_Special_1_C:OnInterrupted_0447227A45F02113B621968D74E7180B(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_CurvedSword_Special_1_C:OnBlendOut_0447227A45F02113B621968D74E7180B(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_CurvedSword_Special_1_C:OnCompleted_0447227A45F02113B621968D74E7180B(EventTag, EventData) end
---@param TimeHeld float
function UGA_CurvedSword_Special_1_C:OnRelease_0A0D50E9418548C093F6C2A841AD1DFA(TimeHeld) end
function UGA_CurvedSword_Special_1_C:OnSync_BFB3287C41805BA099208386C9BD09F8() end
---@param bWasCancelled boolean
function UGA_CurvedSword_Special_1_C:K2_OnEndAbility(bWasCancelled) end
function UGA_CurvedSword_Special_1_C:K2_ActivateAbility() end
---@param EntryPoint int32
function UGA_CurvedSword_Special_1_C:ExecuteUbergraph_GA_CurvedSword_Special_1(EntryPoint) end


