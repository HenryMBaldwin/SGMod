---@meta

---@class UGA_Utility_StaggeringTenacity_C : UBP_ActiveGameplayAbility_C
---@field UberGraphFrame FPointerToUberGraphFrame
---@field HalfHealth double
---@field HasActivated boolean
local UGA_Utility_StaggeringTenacity_C = {}

---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_Utility_StaggeringTenacity_C:EventReceived_61314D62450E2B7C98B6C5BF96752C19(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_Utility_StaggeringTenacity_C:OnCancelled_61314D62450E2B7C98B6C5BF96752C19(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_Utility_StaggeringTenacity_C:OnInterrupted_61314D62450E2B7C98B6C5BF96752C19(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_Utility_StaggeringTenacity_C:OnBlendOut_61314D62450E2B7C98B6C5BF96752C19(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_Utility_StaggeringTenacity_C:OnCompleted_61314D62450E2B7C98B6C5BF96752C19(EventTag, EventData) end
function UGA_Utility_StaggeringTenacity_C:K2_ActivateAbility() end
---@param bWasCancelled boolean
function UGA_Utility_StaggeringTenacity_C:K2_OnEndAbility(bWasCancelled) end
---@param EntryPoint int32
function UGA_Utility_StaggeringTenacity_C:ExecuteUbergraph_GA_Utility_StaggeringTenacity(EntryPoint) end


