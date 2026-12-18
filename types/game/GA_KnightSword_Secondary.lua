---@meta

---@class UGA_KnightSword_Secondary_C : UBP_ActiveGameplayAbility_C
---@field UberGraphFrame FPointerToUberGraphFrame
---@field DamageMultiplier double
---@field AttackMontage UAnimMontage
---@field ['Base Fatigue Damage Multiplier'] double
local UGA_KnightSword_Secondary_C = {}

---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_KnightSword_Secondary_C:EventReceived_0D73EEEA48944B21EBBFAC88EBF7BFC0(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_KnightSword_Secondary_C:OnCancelled_0D73EEEA48944B21EBBFAC88EBF7BFC0(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_KnightSword_Secondary_C:OnInterrupted_0D73EEEA48944B21EBBFAC88EBF7BFC0(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_KnightSword_Secondary_C:OnBlendOut_0D73EEEA48944B21EBBFAC88EBF7BFC0(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_KnightSword_Secondary_C:OnCompleted_0D73EEEA48944B21EBBFAC88EBF7BFC0(EventTag, EventData) end
function UGA_KnightSword_Secondary_C:K2_ActivateAbility() end
---@param EntryPoint int32
function UGA_KnightSword_Secondary_C:ExecuteUbergraph_GA_KnightSword_Secondary(EntryPoint) end


