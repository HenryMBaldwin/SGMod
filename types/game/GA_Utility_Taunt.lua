---@meta

---@class UGA_Utility_Taunt_C : UBP_ActiveGameplayAbility_C
---@field UberGraphFrame FPointerToUberGraphFrame
local UGA_Utility_Taunt_C = {}

---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_Utility_Taunt_C:EventReceived_E940516845C13BB2221AF9B32BF534F9(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_Utility_Taunt_C:OnCancelled_E940516845C13BB2221AF9B32BF534F9(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_Utility_Taunt_C:OnInterrupted_E940516845C13BB2221AF9B32BF534F9(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_Utility_Taunt_C:OnBlendOut_E940516845C13BB2221AF9B32BF534F9(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_Utility_Taunt_C:OnCompleted_E940516845C13BB2221AF9B32BF534F9(EventTag, EventData) end
function UGA_Utility_Taunt_C:K2_ActivateAbility() end
---@param bWasCancelled boolean
function UGA_Utility_Taunt_C:K2_OnEndAbility(bWasCancelled) end
---@param EntryPoint int32
function UGA_Utility_Taunt_C:ExecuteUbergraph_GA_Utility_Taunt(EntryPoint) end


