---@meta

---@class UGA_HallowedBranch_Special_3_C : UBP_ActiveGameplayAbility_C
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
---@field EnergyCostTimerHandle FTimerHandle
---@field StartedChargingAt double
---@field ContinuousEnergyCost float
---@field ProjectileTimerHandle FTimerHandle
---@field ProjectileList TArray<AProjectile_HallowedBranch_Special_C>
---@field DamageTickHandle FTimerHandle
---@field Montage_Attack UAnimMontage
local UGA_HallowedBranch_Special_3_C = {}

---@param Location FVector
function UGA_HallowedBranch_Special_3_C:Storm(Location) end
---@param Avatar ANG_Character
---@param ProjectileRotation FRotator
function UGA_HallowedBranch_Special_3_C:GetProjectileRotation(Avatar, ProjectileRotation) end
function UGA_HallowedBranch_Special_3_C:ApplyChargeSettings() end
---@param BaseDamageMultiplier float
---@param BaseFatigueDamageMultiplier double
---@param TargetData FGameplayAbilityTargetDataHandle
---@param DamageTags FGameplayTagContainer
---@param TargetBurstGameplayCueTags FGameplayTagContainer
function UGA_HallowedBranch_Special_3_C:DealDamage(BaseDamageMultiplier, BaseFatigueDamageMultiplier, TargetData, DamageTags, TargetBurstGameplayCueTags) end
function UGA_HallowedBranch_Special_3_C:GetDamage() end
function UGA_HallowedBranch_Special_3_C:GetFatigue() end
---@param GameplayEventData FGameplayEventData
function UGA_HallowedBranch_Special_3_C:ApplyOnHitEffects(GameplayEventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_HallowedBranch_Special_3_C:EventReceived_A12BE72649B0B13AAD3A88BA8613CF72(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_HallowedBranch_Special_3_C:OnCancelled_A12BE72649B0B13AAD3A88BA8613CF72(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_HallowedBranch_Special_3_C:OnInterrupted_A12BE72649B0B13AAD3A88BA8613CF72(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_HallowedBranch_Special_3_C:OnBlendOut_A12BE72649B0B13AAD3A88BA8613CF72(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_HallowedBranch_Special_3_C:OnCompleted_A12BE72649B0B13AAD3A88BA8613CF72(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_HallowedBranch_Special_3_C:EventReceived_8945C1714D0F85541A7C2E8793F0A2A7(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_HallowedBranch_Special_3_C:OnCancelled_8945C1714D0F85541A7C2E8793F0A2A7(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_HallowedBranch_Special_3_C:OnInterrupted_8945C1714D0F85541A7C2E8793F0A2A7(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_HallowedBranch_Special_3_C:OnBlendOut_8945C1714D0F85541A7C2E8793F0A2A7(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_HallowedBranch_Special_3_C:OnCompleted_8945C1714D0F85541A7C2E8793F0A2A7(EventTag, EventData) end
---@param TimeHeld float
function UGA_HallowedBranch_Special_3_C:OnRelease_794B697E4E805356EBBA219CC22FC2E1(TimeHeld) end
function UGA_HallowedBranch_Special_3_C:OnCancelled_C5B414AB4FE5A8B0B06BB98A3C97F7D7() end
function UGA_HallowedBranch_Special_3_C:OnInterrupted_C5B414AB4FE5A8B0B06BB98A3C97F7D7() end
function UGA_HallowedBranch_Special_3_C:OnBlendOut_C5B414AB4FE5A8B0B06BB98A3C97F7D7() end
function UGA_HallowedBranch_Special_3_C:OnBlendedIn_C5B414AB4FE5A8B0B06BB98A3C97F7D7() end
function UGA_HallowedBranch_Special_3_C:OnCompleted_C5B414AB4FE5A8B0B06BB98A3C97F7D7() end
function UGA_HallowedBranch_Special_3_C:K2_ActivateAbility() end
function UGA_HallowedBranch_Special_3_C:RemoveChargeEffect() end
---@param bWasCancelled boolean
function UGA_HallowedBranch_Special_3_C:K2_OnEndAbility(bWasCancelled) end
function UGA_HallowedBranch_Special_3_C:ChargeEnergyCost() end
---@param AbilityHit FNG_AbilityHit
function UGA_HallowedBranch_Special_3_C:OnAbilityHit(AbilityHit) end
---@param EntryPoint int32
function UGA_HallowedBranch_Special_3_C:ExecuteUbergraph_GA_HallowedBranch_Special_3(EntryPoint) end


