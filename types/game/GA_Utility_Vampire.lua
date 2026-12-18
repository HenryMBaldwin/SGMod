---@meta

---@class UGA_Utility_Vampire_C : UBP_ActiveGameplayAbility_C
---@field UberGraphFrame FPointerToUberGraphFrame
---@field HasActivated boolean
local UGA_Utility_Vampire_C = {}

---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_Utility_Vampire_C:EventReceived_A3F4DD214D22B81BFD782AAD555781FB(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_Utility_Vampire_C:OnCancelled_A3F4DD214D22B81BFD782AAD555781FB(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_Utility_Vampire_C:OnInterrupted_A3F4DD214D22B81BFD782AAD555781FB(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_Utility_Vampire_C:OnBlendOut_A3F4DD214D22B81BFD782AAD555781FB(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_Utility_Vampire_C:OnCompleted_A3F4DD214D22B81BFD782AAD555781FB(EventTag, EventData) end
function UGA_Utility_Vampire_C:K2_ActivateAbility() end
---@param bWasCancelled boolean
function UGA_Utility_Vampire_C:K2_OnEndAbility(bWasCancelled) end
---@param EntryPoint int32
function UGA_Utility_Vampire_C:ExecuteUbergraph_GA_Utility_Vampire(EntryPoint) end


