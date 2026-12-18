---@meta

---@class UGA_Player_Mace_Special_3_C : UBP_ActiveGameplayAbility_C
---@field UberGraphFrame FPointerToUberGraphFrame
---@field ChargeGameplayCueTag FGameplayTag
---@field BaseDamageMultiplier double
---@field ChargeDamageMultiplier double
---@field BaseFatigueDamageMultiplier double
---@field FatigueDamageMultiplier double
---@field MaxChargeDuration_Damage double
---@field ChargeTime double
---@field WasReleased boolean
---@field WaitInputTask UAbilityTask_WaitInputRelease
---@field ChargeMontageTask UNG_PlayMontageAndWaitForEvent
---@field ReleaseMontageTask UNG_PlayMontageAndWaitForEvent
---@field AoeRadius float
---@field AoeRadiusChargeExtra float
---@field TimerHandle FTimerHandle
---@field MaxChargeDuration_Fatigue double
---@field AttackMontage UAnimMontage
---@field StartedChargingAt double
---@field HitTargets TArray<AActor>
---@field AoeHits TArray<FHitResult>
local UGA_Player_Mace_Special_3_C = {}

function UGA_Player_Mace_Special_3_C:SetChargeLimit() end
function UGA_Player_Mace_Special_3_C:GetAoeRadius() end
function UGA_Player_Mace_Special_3_C:GetDamage() end
function UGA_Player_Mace_Special_3_C:GetFatigue() end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_Player_Mace_Special_3_C:EventReceived_AACBD78445057102C4BEBEA54D23374A(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_Player_Mace_Special_3_C:OnCancelled_AACBD78445057102C4BEBEA54D23374A(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_Player_Mace_Special_3_C:OnInterrupted_AACBD78445057102C4BEBEA54D23374A(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_Player_Mace_Special_3_C:OnBlendOut_AACBD78445057102C4BEBEA54D23374A(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_Player_Mace_Special_3_C:OnCompleted_AACBD78445057102C4BEBEA54D23374A(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_Player_Mace_Special_3_C:EventReceived_10EC1C9A46E5BE629A4AEFA04BCCFAF2(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_Player_Mace_Special_3_C:OnCancelled_10EC1C9A46E5BE629A4AEFA04BCCFAF2(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_Player_Mace_Special_3_C:OnInterrupted_10EC1C9A46E5BE629A4AEFA04BCCFAF2(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_Player_Mace_Special_3_C:OnBlendOut_10EC1C9A46E5BE629A4AEFA04BCCFAF2(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_Player_Mace_Special_3_C:OnCompleted_10EC1C9A46E5BE629A4AEFA04BCCFAF2(EventTag, EventData) end
---@param TimeHeld float
function UGA_Player_Mace_Special_3_C:OnRelease_0D86D37348D087F07FFCF8B94FE9B2C7(TimeHeld) end
function UGA_Player_Mace_Special_3_C:K2_ActivateAbility() end
function UGA_Player_Mace_Special_3_C:RemoveChargeEffect() end
---@param bWasCancelled boolean
function UGA_Player_Mace_Special_3_C:K2_OnEndAbility(bWasCancelled) end
---@param SharedAttributeComponent UNG_SharedAttributeComponent
---@param OldValue float
---@param NewValue float
---@param Instigator AActor
function UGA_Player_Mace_Special_3_C:OnEnergyChanged_Event(SharedAttributeComponent, OldValue, NewValue, Instigator) end
function UGA_Player_Mace_Special_3_C:ChargeEnergyCost() end
---@param EntryPoint int32
function UGA_Player_Mace_Special_3_C:ExecuteUbergraph_GA_Player_Mace_Special_3(EntryPoint) end


