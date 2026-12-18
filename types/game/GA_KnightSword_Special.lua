---@meta

---@class UGA_KnightSword_Special_C : UBP_ActiveGameplayAbility_C
---@field UberGraphFrame FPointerToUberGraphFrame
---@field DamageMultiplier double
---@field ['Base Fatigue Damage Multiplier'] double
---@field AttackMontage UAnimMontage
---@field Radius double
---@field InputTask UAbilityTask_WaitInputPress
local UGA_KnightSword_Special_C = {}

---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_KnightSword_Special_C:EventReceived_A9A235D5434715D0C7193A880EC1EAB4(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_KnightSword_Special_C:OnCancelled_A9A235D5434715D0C7193A880EC1EAB4(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_KnightSword_Special_C:OnInterrupted_A9A235D5434715D0C7193A880EC1EAB4(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_KnightSword_Special_C:OnBlendOut_A9A235D5434715D0C7193A880EC1EAB4(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_KnightSword_Special_C:OnCompleted_A9A235D5434715D0C7193A880EC1EAB4(EventTag, EventData) end
---@param bWasCancelled boolean
function UGA_KnightSword_Special_C:K2_OnEndAbility(bWasCancelled) end
function UGA_KnightSword_Special_C:K2_ActivateAbility() end
---@param EntryPoint int32
function UGA_KnightSword_Special_C:ExecuteUbergraph_GA_KnightSword_Special(EntryPoint) end


