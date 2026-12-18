---@meta

---@class UGA_Utility_StrengthenSoul_C : UBP_ActiveGameplayAbility_C
---@field UberGraphFrame FPointerToUberGraphFrame
---@field Montage UAnimMontage
---@field WaitInputTask UAbilityTask_WaitInputRelease
---@field Cost int32
---@field CancelAbillity boolean
---@field CurrentBlood float
---@field LevelUpThreshold int32
---@field StartConsuming boolean
---@field TimerHandle FTimerHandle
---@field EffectHandle FActiveGameplayEffectHandle
local UGA_Utility_StrengthenSoul_C = {}

---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_Utility_StrengthenSoul_C:EventReceived_525CA8F24C5392623E8A2F8761DAF320(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_Utility_StrengthenSoul_C:OnCancelled_525CA8F24C5392623E8A2F8761DAF320(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_Utility_StrengthenSoul_C:OnInterrupted_525CA8F24C5392623E8A2F8761DAF320(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_Utility_StrengthenSoul_C:OnBlendOut_525CA8F24C5392623E8A2F8761DAF320(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_Utility_StrengthenSoul_C:OnCompleted_525CA8F24C5392623E8A2F8761DAF320(EventTag, EventData) end
---@param TimeHeld float
function UGA_Utility_StrengthenSoul_C:OnRelease_76CB0A99453E1CD770429097C4100BF0(TimeHeld) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_Utility_StrengthenSoul_C:EventReceived_4624810D46A550086BF789876423ECEC(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_Utility_StrengthenSoul_C:OnCancelled_4624810D46A550086BF789876423ECEC(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_Utility_StrengthenSoul_C:OnInterrupted_4624810D46A550086BF789876423ECEC(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_Utility_StrengthenSoul_C:OnBlendOut_4624810D46A550086BF789876423ECEC(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_Utility_StrengthenSoul_C:OnCompleted_4624810D46A550086BF789876423ECEC(EventTag, EventData) end
function UGA_Utility_StrengthenSoul_C:K2_ActivateAbility() end
---@param bWasCancelled boolean
function UGA_Utility_StrengthenSoul_C:K2_OnEndAbility(bWasCancelled) end
function UGA_Utility_StrengthenSoul_C:ConsumeBlood() end
---@param Numeric int32
function UGA_Utility_StrengthenSoul_C:ReplicateNumeric(Numeric) end
---@param EntryPoint int32
function UGA_Utility_StrengthenSoul_C:ExecuteUbergraph_GA_Utility_StrengthenSoul(EntryPoint) end


