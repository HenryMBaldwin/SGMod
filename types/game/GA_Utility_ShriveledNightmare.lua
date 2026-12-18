---@meta

---@class UGA_Utility_ShriveledNightmare_C : UBP_ActiveGameplayAbility_C
---@field UberGraphFrame FPointerToUberGraphFrame
---@field WaitInput UAbilityTask_WaitInputRelease
---@field WasActivated boolean
---@field LoopMontage UAnimMontage
---@field WasReleased boolean
---@field EnergyDrainHandle FTimerHandle
---@field AttackMontage UAnimMontage
---@field HasTriggeredExplosion boolean
---@field Radius float
local UGA_Utility_ShriveledNightmare_C = {}

---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_Utility_ShriveledNightmare_C:EventReceived_95A866AC4DA216A993325192D24BB8BD(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_Utility_ShriveledNightmare_C:OnCancelled_95A866AC4DA216A993325192D24BB8BD(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_Utility_ShriveledNightmare_C:OnInterrupted_95A866AC4DA216A993325192D24BB8BD(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_Utility_ShriveledNightmare_C:OnBlendOut_95A866AC4DA216A993325192D24BB8BD(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_Utility_ShriveledNightmare_C:OnCompleted_95A866AC4DA216A993325192D24BB8BD(EventTag, EventData) end
---@param TimeHeld float
function UGA_Utility_ShriveledNightmare_C:OnRelease_613DEDB34EA744A3A1C6D4ACFD70FBF5(TimeHeld) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_Utility_ShriveledNightmare_C:EventReceived_5D9AB84C4550C4A76635C79880D48DCF(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_Utility_ShriveledNightmare_C:OnCancelled_5D9AB84C4550C4A76635C79880D48DCF(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_Utility_ShriveledNightmare_C:OnInterrupted_5D9AB84C4550C4A76635C79880D48DCF(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_Utility_ShriveledNightmare_C:OnBlendOut_5D9AB84C4550C4A76635C79880D48DCF(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_Utility_ShriveledNightmare_C:OnCompleted_5D9AB84C4550C4A76635C79880D48DCF(EventTag, EventData) end
function UGA_Utility_ShriveledNightmare_C:K2_ActivateAbility() end
function UGA_Utility_ShriveledNightmare_C:EnergyDrain() end
---@param bWasCancelled boolean
function UGA_Utility_ShriveledNightmare_C:K2_OnEndAbility(bWasCancelled) end
---@param EntryPoint int32
function UGA_Utility_ShriveledNightmare_C:ExecuteUbergraph_GA_Utility_ShriveledNightmare(EntryPoint) end


