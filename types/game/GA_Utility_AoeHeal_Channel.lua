---@meta

---@class UGA_Utility_AoeHeal_Channel_C : UBP_ActiveGameplayAbility_C
---@field UberGraphFrame FPointerToUberGraphFrame
---@field Montage UAnimMontage
---@field MontageTask UNG_PlayMontageAndWaitForEvent
---@field Radius double
---@field HasActivated boolean
---@field TickRate double
---@field WaitDamage UAbilityAsync_WaitGameplayEvent
---@field DamageAccumulated double
---@field InputeReleaseTask UAbilityTask_WaitInputRelease
---@field MaxHealPerTick double
---@field DamageToHealRatio double
local UGA_Utility_AoeHeal_Channel_C = {}

function UGA_Utility_AoeHeal_Channel_C:FlashNumericRingIfNoAccumulatedDamage() end
function UGA_Utility_AoeHeal_Channel_C:GetHealing() end
function UGA_Utility_AoeHeal_Channel_C:UpdateHealingProvided() end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_Utility_AoeHeal_Channel_C:EventReceived_9492E884431659E80ADE9EB32016CA39(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_Utility_AoeHeal_Channel_C:OnCancelled_9492E884431659E80ADE9EB32016CA39(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_Utility_AoeHeal_Channel_C:OnInterrupted_9492E884431659E80ADE9EB32016CA39(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_Utility_AoeHeal_Channel_C:OnBlendOut_9492E884431659E80ADE9EB32016CA39(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_Utility_AoeHeal_Channel_C:OnCompleted_9492E884431659E80ADE9EB32016CA39(EventTag, EventData) end
---@param Payload FGameplayEventData
function UGA_Utility_AoeHeal_Channel_C:EventReceived_46A01F24486E3225B55C9FBE7183BB13(Payload) end
---@param TimeHeld float
function UGA_Utility_AoeHeal_Channel_C:OnRelease_2688970B47CC96FBFF494B9D62975463(TimeHeld) end
function UGA_Utility_AoeHeal_Channel_C:K2_ActivateAbility() end
---@param bWasCancelled boolean
function UGA_Utility_AoeHeal_Channel_C:K2_OnEndAbility(bWasCancelled) end
function UGA_Utility_AoeHeal_Channel_C:K2_OnAbilityAdded() end
function UGA_Utility_AoeHeal_Channel_C:K2_OnAbilityRemoved() end
---@param Numeric int32
---@param DamageAccumulated double
function UGA_Utility_AoeHeal_Channel_C:ReplicateNumeric(Numeric, DamageAccumulated) end
---@param EntryPoint int32
function UGA_Utility_AoeHeal_Channel_C:ExecuteUbergraph_GA_Utility_AoeHeal_Channel(EntryPoint) end


