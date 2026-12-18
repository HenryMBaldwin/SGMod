---@meta

---@class UGA_Utility_Unrestrained_C : UBP_ActiveGameplayAbility_C
---@field UberGraphFrame FPointerToUberGraphFrame
---@field CurrentSwiftness float
local UGA_Utility_Unrestrained_C = {}

---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_Utility_Unrestrained_C:EventReceived_AF22B5E547E67FD2FC4CE797E8538106(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_Utility_Unrestrained_C:OnCancelled_AF22B5E547E67FD2FC4CE797E8538106(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_Utility_Unrestrained_C:OnInterrupted_AF22B5E547E67FD2FC4CE797E8538106(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_Utility_Unrestrained_C:OnBlendOut_AF22B5E547E67FD2FC4CE797E8538106(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_Utility_Unrestrained_C:OnCompleted_AF22B5E547E67FD2FC4CE797E8538106(EventTag, EventData) end
---@param bWasCancelled boolean
function UGA_Utility_Unrestrained_C:K2_OnEndAbility(bWasCancelled) end
function UGA_Utility_Unrestrained_C:K2_ActivateAbility() end
---@param EntryPoint int32
function UGA_Utility_Unrestrained_C:ExecuteUbergraph_GA_Utility_Unrestrained(EntryPoint) end


