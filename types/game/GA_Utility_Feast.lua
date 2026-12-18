---@meta

---@class UGA_Utility_Feast_C : UBP_ActiveGameplayAbility_C
---@field UberGraphFrame FPointerToUberGraphFrame
---@field Montage UAnimMontage
---@field WaitInputTask UAbilityTask_WaitInputRelease
---@field Counter int32
---@field CurrentCost int32
---@field CancelAbillity boolean
---@field MovementSlow FActiveGameplayEffectHandle
local UGA_Utility_Feast_C = {}

---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_Utility_Feast_C:EventReceived_1F357A77481D9C79DD4F5BB1A1AE9FAA(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_Utility_Feast_C:OnCancelled_1F357A77481D9C79DD4F5BB1A1AE9FAA(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_Utility_Feast_C:OnInterrupted_1F357A77481D9C79DD4F5BB1A1AE9FAA(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_Utility_Feast_C:OnBlendOut_1F357A77481D9C79DD4F5BB1A1AE9FAA(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_Utility_Feast_C:OnCompleted_1F357A77481D9C79DD4F5BB1A1AE9FAA(EventTag, EventData) end
---@param TimeHeld float
function UGA_Utility_Feast_C:OnRelease_CEA23FB446C1E16F4B06DFBC055090E7(TimeHeld) end
function UGA_Utility_Feast_C:K2_ActivateAbility() end
---@param bWasCancelled boolean
function UGA_Utility_Feast_C:K2_OnEndAbility(bWasCancelled) end
---@param EntryPoint int32
function UGA_Utility_Feast_C:ExecuteUbergraph_GA_Utility_Feast(EntryPoint) end


