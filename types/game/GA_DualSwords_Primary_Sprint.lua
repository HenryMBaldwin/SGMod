---@meta

---@class UGA_DualSwords_Primary_Sprint_C : UBP_ActiveGameplayAbility_C
---@field UberGraphFrame FPointerToUberGraphFrame
---@field ['Base Damage Multiplier'] float
---@field ['Base Fatigue Damage Multiplier'] double
local UGA_DualSwords_Primary_Sprint_C = {}

---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_DualSwords_Primary_Sprint_C:EventReceived_87441D744F83656DDAAF32B1049692B8(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_DualSwords_Primary_Sprint_C:OnCancelled_87441D744F83656DDAAF32B1049692B8(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_DualSwords_Primary_Sprint_C:OnInterrupted_87441D744F83656DDAAF32B1049692B8(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_DualSwords_Primary_Sprint_C:OnBlendOut_87441D744F83656DDAAF32B1049692B8(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_DualSwords_Primary_Sprint_C:OnCompleted_87441D744F83656DDAAF32B1049692B8(EventTag, EventData) end
function UGA_DualSwords_Primary_Sprint_C:K2_ActivateAbility() end
---@param EntryPoint int32
function UGA_DualSwords_Primary_Sprint_C:ExecuteUbergraph_GA_DualSwords_Primary_Sprint(EntryPoint) end


