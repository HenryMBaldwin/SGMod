---@meta

---@class UGA_FireFister_Secondary_C : UBP_ActiveGameplayAbility_C
---@field UberGraphFrame FPointerToUberGraphFrame
---@field ChargeGameplayCueTag FGameplayTag
---@field BaseRadius double
---@field ChargeRadius double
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
---@field AttackMontage UAnimMontage
---@field BaseDamageMultiplier double
---@field ChargeDamageMultiplier double
---@field FireAoeRef AUpgrade_FireFister_Secondary_FireAoe_Actor_C
---@field AoeDamageMultiplier double
---@field AoeChargeDamageMultiplier double
---@field HasTriggered boolean
---@field RentedCollider ANG_PooledFieldSystemActor
---@field ChargeRadiusBurst double
local UGA_FireFister_Secondary_C = {}

---@param CharRef ANG_Character
---@param Location FVector
---@param Radius double
---@param RadiusBurst double
---@param IsFollowUp boolean
---@param BaseDamageMultiplier double
---@param BaseFatigueDamageMultiplier double
---@param AoeBurstUpgrade boolean
function UGA_FireFister_Secondary_C:AoeDamageBurst(CharRef, Location, Radius, RadiusBurst, IsFollowUp, BaseDamageMultiplier, BaseFatigueDamageMultiplier, AoeBurstUpgrade) end
---@param Start FVector
---@param OutLoc FVector
function UGA_FireFister_Secondary_C:GetSpawnedAoeLocation(Start, OutLoc) end
function UGA_FireFister_Secondary_C:GetAoeDamageOverTime() end
---@param TargetArray TArray<AActor>
---@param BaseDamageMultiplier double
function UGA_FireFister_Secondary_C:DealAoeDamageOverTime(TargetArray, BaseDamageMultiplier) end
---@param NGChar ANG_Character
---@param SpawnLocation FVector
function UGA_FireFister_Secondary_C:GetAoeLocation(NGChar, SpawnLocation) end
---@param Radius double
---@param RadiusBurst double
function UGA_FireFister_Secondary_C:GetAoeSize(Radius, RadiusBurst) end
function UGA_FireFister_Secondary_C:GetDamage() end
function UGA_FireFister_Secondary_C:GetFatigue() end
---@param HitResults TArray<FHitResult>
---@param BaseDamageMultiplier double
---@param BaseFatigueDamageMultiplier double
function UGA_FireFister_Secondary_C:ApplyOnHitEffects(HitResults, BaseDamageMultiplier, BaseFatigueDamageMultiplier) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_FireFister_Secondary_C:EventReceived_E77A6CC9440BDDE7F32D73BF4961E8C5(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_FireFister_Secondary_C:OnCancelled_E77A6CC9440BDDE7F32D73BF4961E8C5(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_FireFister_Secondary_C:OnInterrupted_E77A6CC9440BDDE7F32D73BF4961E8C5(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_FireFister_Secondary_C:OnBlendOut_E77A6CC9440BDDE7F32D73BF4961E8C5(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_FireFister_Secondary_C:OnCompleted_E77A6CC9440BDDE7F32D73BF4961E8C5(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_FireFister_Secondary_C:EventReceived_7F1F7F3343DC6F40F3C54098D23FF0C6(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_FireFister_Secondary_C:OnCancelled_7F1F7F3343DC6F40F3C54098D23FF0C6(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_FireFister_Secondary_C:OnInterrupted_7F1F7F3343DC6F40F3C54098D23FF0C6(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_FireFister_Secondary_C:OnBlendOut_7F1F7F3343DC6F40F3C54098D23FF0C6(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_FireFister_Secondary_C:OnCompleted_7F1F7F3343DC6F40F3C54098D23FF0C6(EventTag, EventData) end
---@param TimeHeld float
function UGA_FireFister_Secondary_C:OnRelease_153AA06B474804EAFB4F5982AE3AB6DB(TimeHeld) end
function UGA_FireFister_Secondary_C:OnCancelled_8A55D5BB492B330FC2DE958B9299342E() end
function UGA_FireFister_Secondary_C:OnInterrupted_8A55D5BB492B330FC2DE958B9299342E() end
function UGA_FireFister_Secondary_C:OnBlendOut_8A55D5BB492B330FC2DE958B9299342E() end
function UGA_FireFister_Secondary_C:OnBlendedIn_8A55D5BB492B330FC2DE958B9299342E() end
function UGA_FireFister_Secondary_C:OnCompleted_8A55D5BB492B330FC2DE958B9299342E() end
function UGA_FireFister_Secondary_C:K2_ActivateAbility() end
function UGA_FireFister_Secondary_C:RemoveChargeEffect() end
---@param bWasCancelled boolean
function UGA_FireFister_Secondary_C:K2_OnEndAbility(bWasCancelled) end
function UGA_FireFister_Secondary_C:ChargeEnergyCost() end
---@param ColliderRadius double
---@param CharacterRef AActor
function UGA_FireFister_Secondary_C:GetBreakableCollider(ColliderRadius, CharacterRef) end
---@param EntryPoint int32
function UGA_FireFister_Secondary_C:ExecuteUbergraph_GA_FireFister_Secondary(EntryPoint) end


