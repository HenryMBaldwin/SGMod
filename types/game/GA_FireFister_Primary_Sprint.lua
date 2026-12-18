---@meta

---@class UGA_FireFister_Primary_Sprint_C : UBP_ActiveGameplayAbility_C
---@field UberGraphFrame FPointerToUberGraphFrame
---@field ['Base Damage Multiplier'] float
---@field ['Base Fatigue Damage Multiplier'] double
---@field ['Damage Tags'] FGameplayTagContainer
local UGA_FireFister_Primary_Sprint_C = {}

---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_FireFister_Primary_Sprint_C:EventReceived_653510494722D33A867A9DBCF4B918A5(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_FireFister_Primary_Sprint_C:OnCancelled_653510494722D33A867A9DBCF4B918A5(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_FireFister_Primary_Sprint_C:OnInterrupted_653510494722D33A867A9DBCF4B918A5(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_FireFister_Primary_Sprint_C:OnBlendOut_653510494722D33A867A9DBCF4B918A5(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_FireFister_Primary_Sprint_C:OnCompleted_653510494722D33A867A9DBCF4B918A5(EventTag, EventData) end
function UGA_FireFister_Primary_Sprint_C:K2_ActivateAbility() end
---@param AbilityHit FNG_AbilityHit
function UGA_FireFister_Primary_Sprint_C:OnAbilityHit(AbilityHit) end
---@param EntryPoint int32
function UGA_FireFister_Primary_Sprint_C:ExecuteUbergraph_GA_FireFister_Primary_Sprint(EntryPoint) end


