---@meta

---@class UGA_Utility_Unstoppable_C : UBP_ActiveGameplayAbility_C
---@field UberGraphFrame FPointerToUberGraphFrame
local UGA_Utility_Unstoppable_C = {}

---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_Utility_Unstoppable_C:EventReceived_9AA5434D41473FCDA55BA582A7F0BDF3(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_Utility_Unstoppable_C:OnCancelled_9AA5434D41473FCDA55BA582A7F0BDF3(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_Utility_Unstoppable_C:OnInterrupted_9AA5434D41473FCDA55BA582A7F0BDF3(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_Utility_Unstoppable_C:OnBlendOut_9AA5434D41473FCDA55BA582A7F0BDF3(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_Utility_Unstoppable_C:OnCompleted_9AA5434D41473FCDA55BA582A7F0BDF3(EventTag, EventData) end
function UGA_Utility_Unstoppable_C:K2_ActivateAbility() end
---@param bWasCancelled boolean
function UGA_Utility_Unstoppable_C:K2_OnEndAbility(bWasCancelled) end
---@param EntryPoint int32
function UGA_Utility_Unstoppable_C:ExecuteUbergraph_GA_Utility_Unstoppable(EntryPoint) end


