---@meta

---@class UGA_Utility_Sparkball_C : UBP_ActiveGameplayAbility_C
---@field UberGraphFrame FPointerToUberGraphFrame
---@field ControlRotation FRotator
---@field HasActivated boolean
local UGA_Utility_Sparkball_C = {}

---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_Utility_Sparkball_C:EventReceived_DB93F5FD4B19521F831CFF9F4837D61E(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_Utility_Sparkball_C:OnCancelled_DB93F5FD4B19521F831CFF9F4837D61E(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_Utility_Sparkball_C:OnInterrupted_DB93F5FD4B19521F831CFF9F4837D61E(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_Utility_Sparkball_C:OnBlendOut_DB93F5FD4B19521F831CFF9F4837D61E(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_Utility_Sparkball_C:OnCompleted_DB93F5FD4B19521F831CFF9F4837D61E(EventTag, EventData) end
function UGA_Utility_Sparkball_C:K2_ActivateAbility() end
---@param bWasCancelled boolean
function UGA_Utility_Sparkball_C:K2_OnEndAbility(bWasCancelled) end
---@param EntryPoint int32
function UGA_Utility_Sparkball_C:ExecuteUbergraph_GA_Utility_Sparkball(EntryPoint) end


