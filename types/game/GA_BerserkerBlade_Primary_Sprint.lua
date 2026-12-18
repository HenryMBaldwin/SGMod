---@meta

---@class UGA_BerserkerBlade_Primary_Sprint_C : UBP_ActiveGameplayAbility_C
---@field UberGraphFrame FPointerToUberGraphFrame
---@field ['Base Damage Multiplier'] float
---@field ['Base Fatigue Damage Multiplier'] double
local UGA_BerserkerBlade_Primary_Sprint_C = {}

---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_BerserkerBlade_Primary_Sprint_C:EventReceived_AD62973F406EAFC3512CC493F0A722CB(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_BerserkerBlade_Primary_Sprint_C:OnCancelled_AD62973F406EAFC3512CC493F0A722CB(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_BerserkerBlade_Primary_Sprint_C:OnInterrupted_AD62973F406EAFC3512CC493F0A722CB(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_BerserkerBlade_Primary_Sprint_C:OnBlendOut_AD62973F406EAFC3512CC493F0A722CB(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_BerserkerBlade_Primary_Sprint_C:OnCompleted_AD62973F406EAFC3512CC493F0A722CB(EventTag, EventData) end
function UGA_BerserkerBlade_Primary_Sprint_C:K2_ActivateAbility() end
---@param EntryPoint int32
function UGA_BerserkerBlade_Primary_Sprint_C:ExecuteUbergraph_GA_BerserkerBlade_Primary_Sprint(EntryPoint) end


