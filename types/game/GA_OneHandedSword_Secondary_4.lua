---@meta

---@class UGA_OneHandedSword_Secondary_4_C : UBP_ActiveGameplayAbility_C
---@field UberGraphFrame FPointerToUberGraphFrame
---@field ChargeGameplayCueTag FGameplayTag
---@field BaseDamageMultiplier double
---@field ChargeDamageMultiplier_Min double
---@field ChargeDamageMultiplier_Max double
---@field BaseFatigueDamageMultiplier double
---@field FatigueDamageMultiplier double
---@field MaxChargeDuration double
---@field ChargeTime double
---@field WasReleased boolean
---@field WaitInputTask UAbilityTask_WaitInputRelease
---@field ChargeMontageTask UNG_PlayMontageAndWaitForEvent
---@field ReleaseMontageTask UNG_PlayMontageAndWaitForEvent
---@field EnergyCostTimerHandle FTimerHandle
---@field StartedChargingAt double
---@field ContinuousEnergyCost float
---@field HitTargets TArray<AActor>
---@field ExtraHitsCounter int32
---@field ChargeDamageMultiplier_Upgrade double
---@field Montage_Attack UAnimMontage
local UGA_OneHandedSword_Secondary_4_C = {}

---@param DamageMult double
---@param FatigueMult double
function UGA_OneHandedSword_Secondary_4_C:GetAoeDamageAndFatigue(DamageMult, FatigueMult) end
---@param BaseDamageMultiplier float
---@param BaseFatigueDamageMultiplier double
---@param TargetData FGameplayAbilityTargetDataHandle
---@param DamageTags FGameplayTagContainer
---@param TargetBurstGameplayCueTags FGameplayTagContainer
function UGA_OneHandedSword_Secondary_4_C:DealDamage(BaseDamageMultiplier, BaseFatigueDamageMultiplier, TargetData, DamageTags, TargetBurstGameplayCueTags) end
function UGA_OneHandedSword_Secondary_4_C:GetDamage() end
function UGA_OneHandedSword_Secondary_4_C:GetFatigue() end
---@param GameplayEventData FGameplayEventData
function UGA_OneHandedSword_Secondary_4_C:ApplyOnHitEffects(GameplayEventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_OneHandedSword_Secondary_4_C:EventReceived_B2E046534DC33E07A6E19F939A2B7510(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_OneHandedSword_Secondary_4_C:OnCancelled_B2E046534DC33E07A6E19F939A2B7510(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_OneHandedSword_Secondary_4_C:OnInterrupted_B2E046534DC33E07A6E19F939A2B7510(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_OneHandedSword_Secondary_4_C:OnBlendOut_B2E046534DC33E07A6E19F939A2B7510(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_OneHandedSword_Secondary_4_C:OnCompleted_B2E046534DC33E07A6E19F939A2B7510(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_OneHandedSword_Secondary_4_C:EventReceived_93552B2E4D3AB2BE1E4234924AE894A6(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_OneHandedSword_Secondary_4_C:OnCancelled_93552B2E4D3AB2BE1E4234924AE894A6(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_OneHandedSword_Secondary_4_C:OnInterrupted_93552B2E4D3AB2BE1E4234924AE894A6(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_OneHandedSword_Secondary_4_C:OnBlendOut_93552B2E4D3AB2BE1E4234924AE894A6(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_OneHandedSword_Secondary_4_C:OnCompleted_93552B2E4D3AB2BE1E4234924AE894A6(EventTag, EventData) end
---@param TimeHeld float
function UGA_OneHandedSword_Secondary_4_C:OnRelease_E5D6943049DF5A6E6EEBA5AB13348787(TimeHeld) end
function UGA_OneHandedSword_Secondary_4_C:OnCancelled_957FB0A44EF7ABE8F6233B875C8B2760() end
function UGA_OneHandedSword_Secondary_4_C:OnInterrupted_957FB0A44EF7ABE8F6233B875C8B2760() end
function UGA_OneHandedSword_Secondary_4_C:OnBlendOut_957FB0A44EF7ABE8F6233B875C8B2760() end
function UGA_OneHandedSword_Secondary_4_C:OnBlendedIn_957FB0A44EF7ABE8F6233B875C8B2760() end
function UGA_OneHandedSword_Secondary_4_C:OnCompleted_957FB0A44EF7ABE8F6233B875C8B2760() end
function UGA_OneHandedSword_Secondary_4_C:K2_ActivateAbility() end
function UGA_OneHandedSword_Secondary_4_C:RemoveChargeEffect() end
---@param bWasCancelled boolean
function UGA_OneHandedSword_Secondary_4_C:K2_OnEndAbility(bWasCancelled) end
function UGA_OneHandedSword_Secondary_4_C:ChargeEnergyCost() end
---@param EntryPoint int32
function UGA_OneHandedSword_Secondary_4_C:ExecuteUbergraph_GA_OneHandedSword_Secondary_4(EntryPoint) end


