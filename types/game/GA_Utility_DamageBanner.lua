---@meta

---@class UGA_Utility_DamageBanner_C : UBP_ActiveGameplayAbility_C
---@field UberGraphFrame FPointerToUberGraphFrame
---@field SpawnLocation FVector
---@field DamageBanner AUtility_DamageBanner_Actor_C
---@field HasActivated boolean
local UGA_Utility_DamageBanner_C = {}

---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_Utility_DamageBanner_C:EventReceived_B5C7B2E34243CB708C9C399597187239(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_Utility_DamageBanner_C:OnCancelled_B5C7B2E34243CB708C9C399597187239(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_Utility_DamageBanner_C:OnInterrupted_B5C7B2E34243CB708C9C399597187239(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_Utility_DamageBanner_C:OnBlendOut_B5C7B2E34243CB708C9C399597187239(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_Utility_DamageBanner_C:OnCompleted_B5C7B2E34243CB708C9C399597187239(EventTag, EventData) end
function UGA_Utility_DamageBanner_C:K2_ActivateAbility() end
---@param bWasCancelled boolean
function UGA_Utility_DamageBanner_C:K2_OnEndAbility(bWasCancelled) end
---@param EntryPoint int32
function UGA_Utility_DamageBanner_C:ExecuteUbergraph_GA_Utility_DamageBanner(EntryPoint) end


