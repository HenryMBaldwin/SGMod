---@meta

---@class UGA_Utility_GreaterLightningBolt_C : UBP_ActiveGameplayAbility_C
---@field UberGraphFrame FPointerToUberGraphFrame
---@field WaitInput UAbilityTask_WaitInputRelease
---@field WasActivated boolean
---@field StartedAt double
---@field EnergyTick FTimerHandle
---@field EndTimer FTimerHandle
---@field ControlRotation FRotator
---@field PlayerActor ANG_Character
---@field ChargePerUpdate double
---@field ChargeCurrent double
local UGA_Utility_GreaterLightningBolt_C = {}

function UGA_Utility_GreaterLightningBolt_C:Cleanup() end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_Utility_GreaterLightningBolt_C:EventReceived_1EB1EB6347C9BED74873E18D512009AB(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_Utility_GreaterLightningBolt_C:OnCancelled_1EB1EB6347C9BED74873E18D512009AB(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_Utility_GreaterLightningBolt_C:OnInterrupted_1EB1EB6347C9BED74873E18D512009AB(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_Utility_GreaterLightningBolt_C:OnBlendOut_1EB1EB6347C9BED74873E18D512009AB(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_Utility_GreaterLightningBolt_C:OnCompleted_1EB1EB6347C9BED74873E18D512009AB(EventTag, EventData) end
---@param TimeHeld float
function UGA_Utility_GreaterLightningBolt_C:OnRelease_188FB43E4631CB7A73E63D965AA50899(TimeHeld) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_Utility_GreaterLightningBolt_C:EventReceived_440EE8664AC6D44B0086179CAB07F124(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_Utility_GreaterLightningBolt_C:OnCancelled_440EE8664AC6D44B0086179CAB07F124(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_Utility_GreaterLightningBolt_C:OnInterrupted_440EE8664AC6D44B0086179CAB07F124(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_Utility_GreaterLightningBolt_C:OnBlendOut_440EE8664AC6D44B0086179CAB07F124(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_Utility_GreaterLightningBolt_C:OnCompleted_440EE8664AC6D44B0086179CAB07F124(EventTag, EventData) end
function UGA_Utility_GreaterLightningBolt_C:K2_ActivateAbility() end
---@param bWasCancelled boolean
function UGA_Utility_GreaterLightningBolt_C:K2_OnEndAbility(bWasCancelled) end
function UGA_Utility_GreaterLightningBolt_C:ChargeEnergyCost() end
function UGA_Utility_GreaterLightningBolt_C:ForceEnd() end
---@param Numeric int32
function UGA_Utility_GreaterLightningBolt_C:ReplicateNumeric(Numeric) end
function UGA_Utility_GreaterLightningBolt_C:UpdateChargeDisplay() end
---@param EntryPoint int32
function UGA_Utility_GreaterLightningBolt_C:ExecuteUbergraph_GA_Utility_GreaterLightningBolt(EntryPoint) end


