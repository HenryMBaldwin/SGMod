---@meta

---@class UGA_Player_Mace_Secondary_2_C : UBP_ActiveGameplayAbility_C
---@field UberGraphFrame FPointerToUberGraphFrame
---@field ChargeGameplayCueTag FGameplayTag
---@field BaseDamageMultiplier double
---@field ChargeDamageMultiplier double
---@field BaseFatigueDamageMultiplier double
---@field FatigueDamageMultiplier double
---@field MaxChargeDuration double
---@field ChargeTime double
---@field WasReleased boolean
---@field WaitInputTask UAbilityTask_WaitInputRelease
---@field ChargeMontageTask UNG_PlayMontageAndWaitForEvent
---@field ReleaseMontageTask UNG_PlayMontageAndWaitForEvent
---@field ChargeCostHandle FActiveGameplayEffectHandle
---@field AoeRadius float
---@field AoeRadiusChargeExtra float
---@field BaseChargeDuration double
---@field UpgradeChargeDuration double
---@field GEHandle FActiveGameplayEffectHandle
---@field MontagePlayRate float
---@field ChargeEnergyCostHandle FTimerHandle
---@field Montage_Attack UAnimMontage
local UGA_Player_Mace_Secondary_2_C = {}

function UGA_Player_Mace_Secondary_2_C:SpawnImpactEffect() end
function UGA_Player_Mace_Secondary_2_C:SetMaxChargeTime() end
function UGA_Player_Mace_Secondary_2_C:GetAoeRadius() end
function UGA_Player_Mace_Secondary_2_C:GetDamage() end
function UGA_Player_Mace_Secondary_2_C:GetFatigue() end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_Player_Mace_Secondary_2_C:EventReceived_4576599443F81C3FAE4590ACA34AE45D(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_Player_Mace_Secondary_2_C:OnCancelled_4576599443F81C3FAE4590ACA34AE45D(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_Player_Mace_Secondary_2_C:OnInterrupted_4576599443F81C3FAE4590ACA34AE45D(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_Player_Mace_Secondary_2_C:OnBlendOut_4576599443F81C3FAE4590ACA34AE45D(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_Player_Mace_Secondary_2_C:OnCompleted_4576599443F81C3FAE4590ACA34AE45D(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_Player_Mace_Secondary_2_C:EventReceived_A6FAD8104F5A5B3ED230E2BEB4D21D3E(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_Player_Mace_Secondary_2_C:OnCancelled_A6FAD8104F5A5B3ED230E2BEB4D21D3E(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_Player_Mace_Secondary_2_C:OnInterrupted_A6FAD8104F5A5B3ED230E2BEB4D21D3E(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_Player_Mace_Secondary_2_C:OnBlendOut_A6FAD8104F5A5B3ED230E2BEB4D21D3E(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_Player_Mace_Secondary_2_C:OnCompleted_A6FAD8104F5A5B3ED230E2BEB4D21D3E(EventTag, EventData) end
---@param TimeHeld float
function UGA_Player_Mace_Secondary_2_C:OnRelease_B42E04EB47FA15817617AABC779A5DB7(TimeHeld) end
function UGA_Player_Mace_Secondary_2_C:OnCancelled_3CD75F3144D6DD369D1A46AA0940E7B3() end
function UGA_Player_Mace_Secondary_2_C:OnInterrupted_3CD75F3144D6DD369D1A46AA0940E7B3() end
function UGA_Player_Mace_Secondary_2_C:OnBlendOut_3CD75F3144D6DD369D1A46AA0940E7B3() end
function UGA_Player_Mace_Secondary_2_C:OnBlendedIn_3CD75F3144D6DD369D1A46AA0940E7B3() end
function UGA_Player_Mace_Secondary_2_C:OnCompleted_3CD75F3144D6DD369D1A46AA0940E7B3() end
function UGA_Player_Mace_Secondary_2_C:K2_ActivateAbility() end
function UGA_Player_Mace_Secondary_2_C:RemoveChargeEffect() end
---@param bWasCancelled boolean
function UGA_Player_Mace_Secondary_2_C:K2_OnEndAbility(bWasCancelled) end
function UGA_Player_Mace_Secondary_2_C:ChargeEnergyCost() end
---@param EntryPoint int32
function UGA_Player_Mace_Secondary_2_C:ExecuteUbergraph_GA_Player_Mace_Secondary_2(EntryPoint) end


