---@meta

---@class UGA_Utility_Grow_C : UBP_ActiveGameplayAbility_C
---@field UberGraphFrame FPointerToUberGraphFrame
---@field Montage UAnimMontage
---@field WaitInputTask UAbilityTask_WaitInputRelease
---@field Counter int32
---@field CurrentCost int32
---@field CancelAbillity boolean
---@field CurrentBlood float
---@field LevelUpThreshold int32
---@field StartConsuming boolean
---@field TimerHandle FTimerHandle
---@field CurrentConsumption int32
local UGA_Utility_Grow_C = {}

---@param LevelUpThreshold int32
function UGA_Utility_Grow_C:GetLevelUpThreshold(LevelUpThreshold) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_Utility_Grow_C:EventReceived_731E757D4CBA07136AFE33AAA19E5EA7(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_Utility_Grow_C:OnCancelled_731E757D4CBA07136AFE33AAA19E5EA7(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_Utility_Grow_C:OnInterrupted_731E757D4CBA07136AFE33AAA19E5EA7(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_Utility_Grow_C:OnBlendOut_731E757D4CBA07136AFE33AAA19E5EA7(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_Utility_Grow_C:OnCompleted_731E757D4CBA07136AFE33AAA19E5EA7(EventTag, EventData) end
---@param TimeHeld float
function UGA_Utility_Grow_C:OnRelease_11A155284616BD1F3D8C5694B41636A1(TimeHeld) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_Utility_Grow_C:EventReceived_E55EC75D4732BFE6324119AA4B8756A4(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_Utility_Grow_C:OnCancelled_E55EC75D4732BFE6324119AA4B8756A4(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_Utility_Grow_C:OnInterrupted_E55EC75D4732BFE6324119AA4B8756A4(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_Utility_Grow_C:OnBlendOut_E55EC75D4732BFE6324119AA4B8756A4(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_Utility_Grow_C:OnCompleted_E55EC75D4732BFE6324119AA4B8756A4(EventTag, EventData) end
function UGA_Utility_Grow_C:K2_ActivateAbility() end
---@param bWasCancelled boolean
function UGA_Utility_Grow_C:K2_OnEndAbility(bWasCancelled) end
function UGA_Utility_Grow_C:ConsumeBlood() end
---@param Numeric int32
function UGA_Utility_Grow_C:ReplicateNumeric(Numeric) end
---@param EntryPoint int32
function UGA_Utility_Grow_C:ExecuteUbergraph_GA_Utility_Grow(EntryPoint) end


