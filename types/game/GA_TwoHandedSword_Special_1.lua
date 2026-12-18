---@meta

---@class UGA_TwoHandedSword_Special_1_C : UBP_ActiveGameplayAbility_C
---@field UberGraphFrame FPointerToUberGraphFrame
---@field DamageMultiplier double
---@field ['Base Fatigue Damage Multiplier'] double
---@field AttackMontage UAnimMontage
---@field Radius double
local UGA_TwoHandedSword_Special_1_C = {}

---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_TwoHandedSword_Special_1_C:EventReceived_DEFFC72B4CE5B40883EBDDAC90E0AE8F(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_TwoHandedSword_Special_1_C:OnCancelled_DEFFC72B4CE5B40883EBDDAC90E0AE8F(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_TwoHandedSword_Special_1_C:OnInterrupted_DEFFC72B4CE5B40883EBDDAC90E0AE8F(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_TwoHandedSword_Special_1_C:OnBlendOut_DEFFC72B4CE5B40883EBDDAC90E0AE8F(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_TwoHandedSword_Special_1_C:OnCompleted_DEFFC72B4CE5B40883EBDDAC90E0AE8F(EventTag, EventData) end
function UGA_TwoHandedSword_Special_1_C:K2_ActivateAbility() end
---@param bWasCancelled boolean
function UGA_TwoHandedSword_Special_1_C:K2_OnEndAbility(bWasCancelled) end
---@param EntryPoint int32
function UGA_TwoHandedSword_Special_1_C:ExecuteUbergraph_GA_TwoHandedSword_Special_1(EntryPoint) end


