---@meta

---@class UGA_Utility_AoeFreeze_C : UBP_ActiveGameplayAbility_C
---@field UberGraphFrame FPointerToUberGraphFrame
---@field FreezeRadius float
---@field HasActivated boolean
local UGA_Utility_AoeFreeze_C = {}

---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_Utility_AoeFreeze_C:EventReceived_04AC49C049C825B2C36D6F9EE221AB16(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_Utility_AoeFreeze_C:OnCancelled_04AC49C049C825B2C36D6F9EE221AB16(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_Utility_AoeFreeze_C:OnInterrupted_04AC49C049C825B2C36D6F9EE221AB16(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_Utility_AoeFreeze_C:OnBlendOut_04AC49C049C825B2C36D6F9EE221AB16(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_Utility_AoeFreeze_C:OnCompleted_04AC49C049C825B2C36D6F9EE221AB16(EventTag, EventData) end
function UGA_Utility_AoeFreeze_C:K2_ActivateAbility() end
---@param bWasCancelled boolean
function UGA_Utility_AoeFreeze_C:K2_OnEndAbility(bWasCancelled) end
---@param EntryPoint int32
function UGA_Utility_AoeFreeze_C:ExecuteUbergraph_GA_Utility_AoeFreeze(EntryPoint) end


