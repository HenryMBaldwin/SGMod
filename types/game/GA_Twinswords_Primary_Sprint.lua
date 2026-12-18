---@meta

---@class UGA_Twinswords_Primary_Sprint_C : UBP_ActiveGameplayAbility_C
---@field UberGraphFrame FPointerToUberGraphFrame
---@field ['Base Damage Multiplier'] float
---@field ['Base Fatigue Damage Multiplier'] double
local UGA_Twinswords_Primary_Sprint_C = {}

---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_Twinswords_Primary_Sprint_C:EventReceived_82495D774FC3B81A8B3A28A71B3BFCBC(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_Twinswords_Primary_Sprint_C:OnCancelled_82495D774FC3B81A8B3A28A71B3BFCBC(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_Twinswords_Primary_Sprint_C:OnInterrupted_82495D774FC3B81A8B3A28A71B3BFCBC(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_Twinswords_Primary_Sprint_C:OnBlendOut_82495D774FC3B81A8B3A28A71B3BFCBC(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_Twinswords_Primary_Sprint_C:OnCompleted_82495D774FC3B81A8B3A28A71B3BFCBC(EventTag, EventData) end
function UGA_Twinswords_Primary_Sprint_C:K2_ActivateAbility() end
---@param EntryPoint int32
function UGA_Twinswords_Primary_Sprint_C:ExecuteUbergraph_GA_Twinswords_Primary_Sprint(EntryPoint) end


