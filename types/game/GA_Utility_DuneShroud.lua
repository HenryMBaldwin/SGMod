---@meta

---@class UGA_Utility_DuneShroud_C : UBP_ActiveGameplayAbility_C
---@field UberGraphFrame FPointerToUberGraphFrame
local UGA_Utility_DuneShroud_C = {}

---@param Success boolean
---@param ValidStats TArray<UNG_ItemAsset>
function UGA_Utility_DuneShroud_C:RinseInvalidStats(Success, ValidStats) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_Utility_DuneShroud_C:EventReceived_203F5CE542FDDE3284AE358158021D42(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_Utility_DuneShroud_C:OnCancelled_203F5CE542FDDE3284AE358158021D42(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_Utility_DuneShroud_C:OnInterrupted_203F5CE542FDDE3284AE358158021D42(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_Utility_DuneShroud_C:OnBlendOut_203F5CE542FDDE3284AE358158021D42(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_Utility_DuneShroud_C:OnCompleted_203F5CE542FDDE3284AE358158021D42(EventTag, EventData) end
function UGA_Utility_DuneShroud_C:K2_ActivateAbility() end
---@param bWasCancelled boolean
function UGA_Utility_DuneShroud_C:K2_OnEndAbility(bWasCancelled) end
---@param EntryPoint int32
function UGA_Utility_DuneShroud_C:ExecuteUbergraph_GA_Utility_DuneShroud(EntryPoint) end


