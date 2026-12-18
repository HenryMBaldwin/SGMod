---@meta

---@class UGA_Weaponmancer_Secondary_C : UBP_ActiveGameplayAbility_C
---@field UberGraphFrame FPointerToUberGraphFrame
---@field ChargeGameplayCueTag FGameplayTag
---@field BaseDamageMultiplier double
---@field ChargeDamageMultiplier double
---@field BaseFatigueDamageMultiplier double
---@field ChargeFatigueDamageMultiplier double
---@field MaxChargeDuration double
---@field ChargeTime double
---@field WasReleased boolean
---@field WaitInputTask UAbilityTask_WaitInputRelease
---@field ChargeMontageTask UNG_PlayMontageAndWaitForEvent
---@field ReleaseMontageTask UNG_PlayMontageAndWaitForEvent
---@field EnergyCostTimerHandle FTimerHandle
---@field StartedChargingAt double
---@field ContinuousEnergyCost float
---@field CritBuffHandle FActiveGameplayEffectHandle
---@field BaseChargeFatigueDamageMultiplier double
---@field BaseChargeDamageMultiplier double
---@field BaseChargeDuration double
---@field Montage_Attack UAnimMontage
---@field HomingTarget AActor
---@field ModifiedMaxChargeDuration double
local UGA_Weaponmancer_Secondary_C = {}

---@param ClampedChargeTime double
---@param ModifiedMaxChargeDuration double
function UGA_Weaponmancer_Secondary_C:GetCurrentChargeTime(ClampedChargeTime, ModifiedMaxChargeDuration) end
function UGA_Weaponmancer_Secondary_C:SetChargeVariables() end
---@param SpawnTransform_Rotation FRotator
---@param SummonIndex int32
function UGA_Weaponmancer_Secondary_C:SpawnProjectile(SpawnTransform_Rotation, SummonIndex) end
---@param Avatar ANG_Character
---@param AimRotation FRotator
function UGA_Weaponmancer_Secondary_C:GetAimRotation(Avatar, AimRotation) end
function UGA_Weaponmancer_Secondary_C:GetDamage() end
function UGA_Weaponmancer_Secondary_C:GetFatigue() end
---@param GameplayEventData FGameplayEventData
function UGA_Weaponmancer_Secondary_C:ApplyOnHitEffects(GameplayEventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_Weaponmancer_Secondary_C:EventReceived_AAFBA4774957421B9C3E15876030D43A(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_Weaponmancer_Secondary_C:OnCancelled_AAFBA4774957421B9C3E15876030D43A(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_Weaponmancer_Secondary_C:OnInterrupted_AAFBA4774957421B9C3E15876030D43A(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_Weaponmancer_Secondary_C:OnBlendOut_AAFBA4774957421B9C3E15876030D43A(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_Weaponmancer_Secondary_C:OnCompleted_AAFBA4774957421B9C3E15876030D43A(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_Weaponmancer_Secondary_C:EventReceived_7C0537A44982C1E06D06109B46F82D19(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_Weaponmancer_Secondary_C:OnCancelled_7C0537A44982C1E06D06109B46F82D19(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_Weaponmancer_Secondary_C:OnInterrupted_7C0537A44982C1E06D06109B46F82D19(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_Weaponmancer_Secondary_C:OnBlendOut_7C0537A44982C1E06D06109B46F82D19(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_Weaponmancer_Secondary_C:OnCompleted_7C0537A44982C1E06D06109B46F82D19(EventTag, EventData) end
---@param TimeHeld float
function UGA_Weaponmancer_Secondary_C:OnRelease_802DF0B344F2C76D04749AB1D44C9889(TimeHeld) end
function UGA_Weaponmancer_Secondary_C:OnCancelled_C00E9B984CCDD479D681A79819774DAB() end
function UGA_Weaponmancer_Secondary_C:OnInterrupted_C00E9B984CCDD479D681A79819774DAB() end
function UGA_Weaponmancer_Secondary_C:OnBlendOut_C00E9B984CCDD479D681A79819774DAB() end
function UGA_Weaponmancer_Secondary_C:OnBlendedIn_C00E9B984CCDD479D681A79819774DAB() end
function UGA_Weaponmancer_Secondary_C:OnCompleted_C00E9B984CCDD479D681A79819774DAB() end
function UGA_Weaponmancer_Secondary_C:K2_ActivateAbility() end
function UGA_Weaponmancer_Secondary_C:RemoveChargeEffect() end
---@param bWasCancelled boolean
function UGA_Weaponmancer_Secondary_C:K2_OnEndAbility(bWasCancelled) end
function UGA_Weaponmancer_Secondary_C:ChargeEnergyCost() end
---@param AbilityHit FNG_AbilityHit
function UGA_Weaponmancer_Secondary_C:OnAbilityHit(AbilityHit) end
---@param EntryPoint int32
function UGA_Weaponmancer_Secondary_C:ExecuteUbergraph_GA_Weaponmancer_Secondary(EntryPoint) end


