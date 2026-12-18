---@meta

---@class UGA_TwoHandedAxe_Special_RageSlams_C : UBP_ActiveGameplayAbility_C
---@field UberGraphFrame FPointerToUberGraphFrame
---@field BaseDamageMultiplier double
---@field BaseFatigueDamageMultiplier double
---@field InputReleaseTask UAbilityTask_WaitInputRelease
---@field ContinuousBaseEnergyCost float
---@field ShouldEnd boolean
---@field StartMontage UAnimMontage
---@field LoopMontage UAnimMontage
---@field EndMontage UAnimMontage
local UGA_TwoHandedAxe_Special_RageSlams_C = {}

---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_TwoHandedAxe_Special_RageSlams_C:EventReceived_F9EF046D4E0F8E46AD1734ABB0FA18AA(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_TwoHandedAxe_Special_RageSlams_C:OnCancelled_F9EF046D4E0F8E46AD1734ABB0FA18AA(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_TwoHandedAxe_Special_RageSlams_C:OnInterrupted_F9EF046D4E0F8E46AD1734ABB0FA18AA(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_TwoHandedAxe_Special_RageSlams_C:OnBlendOut_F9EF046D4E0F8E46AD1734ABB0FA18AA(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_TwoHandedAxe_Special_RageSlams_C:OnCompleted_F9EF046D4E0F8E46AD1734ABB0FA18AA(EventTag, EventData) end
---@param TimeHeld float
function UGA_TwoHandedAxe_Special_RageSlams_C:OnRelease_3892B7644EBC4EF36B19FBAC5837EE55(TimeHeld) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_TwoHandedAxe_Special_RageSlams_C:EventReceived_2FB9F13D47E29C1BDC50CC825314F734(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_TwoHandedAxe_Special_RageSlams_C:OnCancelled_2FB9F13D47E29C1BDC50CC825314F734(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_TwoHandedAxe_Special_RageSlams_C:OnInterrupted_2FB9F13D47E29C1BDC50CC825314F734(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_TwoHandedAxe_Special_RageSlams_C:OnBlendOut_2FB9F13D47E29C1BDC50CC825314F734(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_TwoHandedAxe_Special_RageSlams_C:OnCompleted_2FB9F13D47E29C1BDC50CC825314F734(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_TwoHandedAxe_Special_RageSlams_C:EventReceived_60E68A804C7CC37BD451519D3A05EA5E(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_TwoHandedAxe_Special_RageSlams_C:OnCancelled_60E68A804C7CC37BD451519D3A05EA5E(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_TwoHandedAxe_Special_RageSlams_C:OnInterrupted_60E68A804C7CC37BD451519D3A05EA5E(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_TwoHandedAxe_Special_RageSlams_C:OnBlendOut_60E68A804C7CC37BD451519D3A05EA5E(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_TwoHandedAxe_Special_RageSlams_C:OnCompleted_60E68A804C7CC37BD451519D3A05EA5E(EventTag, EventData) end
function UGA_TwoHandedAxe_Special_RageSlams_C:K2_ActivateAbility() end
---@param bWasCancelled boolean
function UGA_TwoHandedAxe_Special_RageSlams_C:K2_OnEndAbility(bWasCancelled) end
---@param EntryPoint int32
function UGA_TwoHandedAxe_Special_RageSlams_C:ExecuteUbergraph_GA_TwoHandedAxe_Special_RageSlams(EntryPoint) end


