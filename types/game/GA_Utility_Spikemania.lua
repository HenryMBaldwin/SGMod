---@meta

---@class UGA_Utility_Spikemania_C : UBP_ActiveGameplayAbility_C
---@field UberGraphFrame FPointerToUberGraphFrame
---@field MontageTask UAbilityTask_PlayMontageAndWait
---@field Radius double
---@field Duration double
---@field AMTask UNG_PlayMontageAndWaitForEvent
---@field TriggersBase int32
---@field HasActivated boolean
local UGA_Utility_Spikemania_C = {}

---@param InputPin ANG_Character
function UGA_Utility_Spikemania_C:GetSpawnLocation(InputPin) end
function UGA_Utility_Spikemania_C:GetNumberTriggers() end
---@param PhysicalDamage double
function UGA_Utility_Spikemania_C:GetDamage(PhysicalDamage) end
function UGA_Utility_Spikemania_C:GetDuration() end
---@param Radius double
function UGA_Utility_Spikemania_C:GetRadius(Radius) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_Utility_Spikemania_C:EventReceived_58ECED9F42E4CD771457D4BDC0206921(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_Utility_Spikemania_C:OnCancelled_58ECED9F42E4CD771457D4BDC0206921(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_Utility_Spikemania_C:OnInterrupted_58ECED9F42E4CD771457D4BDC0206921(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_Utility_Spikemania_C:OnBlendOut_58ECED9F42E4CD771457D4BDC0206921(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_Utility_Spikemania_C:OnCompleted_58ECED9F42E4CD771457D4BDC0206921(EventTag, EventData) end
function UGA_Utility_Spikemania_C:K2_ActivateAbility() end
---@param bWasCancelled boolean
function UGA_Utility_Spikemania_C:K2_OnEndAbility(bWasCancelled) end
---@param EntryPoint int32
function UGA_Utility_Spikemania_C:ExecuteUbergraph_GA_Utility_Spikemania(EntryPoint) end


