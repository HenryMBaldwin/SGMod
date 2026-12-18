---@meta

---@class UGA_DualSwords_Special_Knives_C : UBP_ActiveGameplayAbility_C
---@field UberGraphFrame FPointerToUberGraphFrame
---@field BaseDamageMultiplier double
---@field BaseFatigueDamageMultiplier double
---@field HomeTarget UNG_TargetComponent
---@field StartedChargingAt double
---@field MaxChargeDuration double
---@field ChargeTime double
---@field WasReleased boolean
---@field WaitInputTask UAbilityTask_WaitInputRelease
---@field EnergyCostTimerHandle FTimerHandle
---@field ContinuousEnergyCost float
---@field ChargeGameplayCueTag FGameplayTag
---@field ChargeMontageTask UNG_PlayMontageAndWaitForEvent
---@field ReleaseMontageTask UNG_PlayMontageAndWaitForEvent
---@field Montage_Default UAnimMontage
---@field Montage_ChargeAttack UAnimMontage
local UGA_DualSwords_Special_Knives_C = {}

---@param Avatar ANG_Character
function UGA_DualSwords_Special_Knives_C:SpawnProjectiles(Avatar) end
---@param TargetData FGameplayAbilityTargetDataHandle
---@param Ranged_ boolean
function UGA_DualSwords_Special_Knives_C:ApplyOnHitEffects(TargetData, Ranged_) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_DualSwords_Special_Knives_C:EventReceived_FE243F50481227629EF05585E2B30730(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_DualSwords_Special_Knives_C:OnCancelled_FE243F50481227629EF05585E2B30730(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_DualSwords_Special_Knives_C:OnInterrupted_FE243F50481227629EF05585E2B30730(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_DualSwords_Special_Knives_C:OnBlendOut_FE243F50481227629EF05585E2B30730(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_DualSwords_Special_Knives_C:OnCompleted_FE243F50481227629EF05585E2B30730(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_DualSwords_Special_Knives_C:EventReceived_A7FB43F14C302F9CD4EF9DA1FD8098D8(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_DualSwords_Special_Knives_C:OnCancelled_A7FB43F14C302F9CD4EF9DA1FD8098D8(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_DualSwords_Special_Knives_C:OnInterrupted_A7FB43F14C302F9CD4EF9DA1FD8098D8(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_DualSwords_Special_Knives_C:OnBlendOut_A7FB43F14C302F9CD4EF9DA1FD8098D8(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_DualSwords_Special_Knives_C:OnCompleted_A7FB43F14C302F9CD4EF9DA1FD8098D8(EventTag, EventData) end
---@param TimeHeld float
function UGA_DualSwords_Special_Knives_C:OnRelease_99DAC281495A2F7B9C3570912ED292EA(TimeHeld) end
function UGA_DualSwords_Special_Knives_C:OnCancelled_0521C6B44FEDD99C8D7FF0B7FADA248D() end
function UGA_DualSwords_Special_Knives_C:OnInterrupted_0521C6B44FEDD99C8D7FF0B7FADA248D() end
function UGA_DualSwords_Special_Knives_C:OnBlendOut_0521C6B44FEDD99C8D7FF0B7FADA248D() end
function UGA_DualSwords_Special_Knives_C:OnBlendedIn_0521C6B44FEDD99C8D7FF0B7FADA248D() end
function UGA_DualSwords_Special_Knives_C:OnCompleted_0521C6B44FEDD99C8D7FF0B7FADA248D() end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_DualSwords_Special_Knives_C:EventReceived_EDB2F2DB4432267122FD6784707BEAD4(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_DualSwords_Special_Knives_C:OnCancelled_EDB2F2DB4432267122FD6784707BEAD4(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_DualSwords_Special_Knives_C:OnInterrupted_EDB2F2DB4432267122FD6784707BEAD4(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_DualSwords_Special_Knives_C:OnBlendOut_EDB2F2DB4432267122FD6784707BEAD4(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_DualSwords_Special_Knives_C:OnCompleted_EDB2F2DB4432267122FD6784707BEAD4(EventTag, EventData) end
function UGA_DualSwords_Special_Knives_C:K2_ActivateAbility() end
---@param bWasCancelled boolean
function UGA_DualSwords_Special_Knives_C:K2_OnEndAbility(bWasCancelled) end
---@param AbilityHit FNG_AbilityHit
function UGA_DualSwords_Special_Knives_C:OnAbilityHit(AbilityHit) end
function UGA_DualSwords_Special_Knives_C:ChargeEnergyCost() end
function UGA_DualSwords_Special_Knives_C:RemoveChargeEffect() end
---@param EntryPoint int32
function UGA_DualSwords_Special_Knives_C:ExecuteUbergraph_GA_DualSwords_Special_Knives(EntryPoint) end


