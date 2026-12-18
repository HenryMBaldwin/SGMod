---@meta

---@class UGA_Player_Mace_Secondary_1_C : UBP_ActiveGameplayAbility_C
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
local UGA_Player_Mace_Secondary_1_C = {}

function UGA_Player_Mace_Secondary_1_C:SetChargeLimit() end
function UGA_Player_Mace_Secondary_1_C:GetAoeRadius() end
function UGA_Player_Mace_Secondary_1_C:GetDamage() end
function UGA_Player_Mace_Secondary_1_C:GetFatigue() end
---@param TimeHeld float
function UGA_Player_Mace_Secondary_1_C:OnRelease_254EE1FF4DCC6865F20360814B5B1697(TimeHeld) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_Player_Mace_Secondary_1_C:EventReceived_A9E7871B47D95C0EFB08D1B2AE624586(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_Player_Mace_Secondary_1_C:OnCancelled_A9E7871B47D95C0EFB08D1B2AE624586(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_Player_Mace_Secondary_1_C:OnInterrupted_A9E7871B47D95C0EFB08D1B2AE624586(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_Player_Mace_Secondary_1_C:OnBlendOut_A9E7871B47D95C0EFB08D1B2AE624586(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_Player_Mace_Secondary_1_C:OnCompleted_A9E7871B47D95C0EFB08D1B2AE624586(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_Player_Mace_Secondary_1_C:EventReceived_9995210D4BD1E930C77C79BA3A840251(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_Player_Mace_Secondary_1_C:OnCancelled_9995210D4BD1E930C77C79BA3A840251(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_Player_Mace_Secondary_1_C:OnInterrupted_9995210D4BD1E930C77C79BA3A840251(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_Player_Mace_Secondary_1_C:OnBlendOut_9995210D4BD1E930C77C79BA3A840251(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_Player_Mace_Secondary_1_C:OnCompleted_9995210D4BD1E930C77C79BA3A840251(EventTag, EventData) end
---@param SharedAttributeComponent UNG_SharedAttributeComponent
---@param OldValue float
---@param NewValue float
---@param Instigator AActor
function UGA_Player_Mace_Secondary_1_C:OnEnergyChanged_Event(SharedAttributeComponent, OldValue, NewValue, Instigator) end
---@param bWasCancelled boolean
function UGA_Player_Mace_Secondary_1_C:K2_OnEndAbility(bWasCancelled) end
function UGA_Player_Mace_Secondary_1_C:RemoveChargeEffect() end
function UGA_Player_Mace_Secondary_1_C:K2_ActivateAbility() end
function UGA_Player_Mace_Secondary_1_C:ChargeEnergyCost() end
---@param EntryPoint int32
function UGA_Player_Mace_Secondary_1_C:ExecuteUbergraph_GA_Player_Mace_Secondary_1(EntryPoint) end


