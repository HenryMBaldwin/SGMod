---@meta

---@class UGA_BlightCaster_Secondary_C : UBP_ActiveGameplayAbility_C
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
local UGA_BlightCaster_Secondary_C = {}

function UGA_BlightCaster_Secondary_C:GetDamageHpUpgrade_Dmg() end
---@param Start FVector
---@param OutLoc FVector
function UGA_BlightCaster_Secondary_C:GetSpawnedAoeLocation(Start, OutLoc) end
function UGA_BlightCaster_Secondary_C:GetAoeDamage() end
---@param TargetArray TArray<AActor>
---@param BaseDamageMultiplier double
function UGA_BlightCaster_Secondary_C:DealAoeDamage(TargetArray, BaseDamageMultiplier) end
---@param NGChar ANG_Character
---@param SpawnLocation FVector
function UGA_BlightCaster_Secondary_C:GetAoeLocation(NGChar, SpawnLocation) end
---@param Radius double
function UGA_BlightCaster_Secondary_C:GetAoeSize(Radius) end
---@param TraceStartLocation FVector
---@param TraceEndLocation FVector
---@param AvatarChar ANG_Character
---@param Direction FVector
function UGA_BlightCaster_Secondary_C:GetSecondarySpearVectors(TraceStartLocation, TraceEndLocation, AvatarChar, Direction) end
---@param InputPin APawn
---@param Direction FVector
function UGA_BlightCaster_Secondary_C:GetAoeUpgradeRotation(InputPin, Direction) end
UGA_BlightCaster_Secondary_C['ShouldFollowup?'] = function(self) end
---@param BaseDamageMultiplier float
---@param BaseFatigueDamageMultiplier double
---@param TargetData FGameplayAbilityTargetDataHandle
---@param DamageTags FGameplayTagContainer
---@param TargetBurstGameplayCueTags FGameplayTagContainer
function UGA_BlightCaster_Secondary_C:DealDamage(BaseDamageMultiplier, BaseFatigueDamageMultiplier, TargetData, DamageTags, TargetBurstGameplayCueTags) end
function UGA_BlightCaster_Secondary_C:GetDamage() end
function UGA_BlightCaster_Secondary_C:GetFatigue() end
---@param HitResults TArray<FHitResult>
function UGA_BlightCaster_Secondary_C:ApplyOnHitEffects(HitResults) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_BlightCaster_Secondary_C:EventReceived_1BCB774E4F41244080DA92BA72865B58(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_BlightCaster_Secondary_C:OnCancelled_1BCB774E4F41244080DA92BA72865B58(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_BlightCaster_Secondary_C:OnInterrupted_1BCB774E4F41244080DA92BA72865B58(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_BlightCaster_Secondary_C:OnBlendOut_1BCB774E4F41244080DA92BA72865B58(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_BlightCaster_Secondary_C:OnCompleted_1BCB774E4F41244080DA92BA72865B58(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_BlightCaster_Secondary_C:EventReceived_C4EE4A7541A4F0C9FD137BAFB44DFB69(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_BlightCaster_Secondary_C:OnCancelled_C4EE4A7541A4F0C9FD137BAFB44DFB69(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_BlightCaster_Secondary_C:OnInterrupted_C4EE4A7541A4F0C9FD137BAFB44DFB69(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_BlightCaster_Secondary_C:OnBlendOut_C4EE4A7541A4F0C9FD137BAFB44DFB69(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_BlightCaster_Secondary_C:OnCompleted_C4EE4A7541A4F0C9FD137BAFB44DFB69(EventTag, EventData) end
---@param TimeHeld float
function UGA_BlightCaster_Secondary_C:OnRelease_1D107B414C070B0F2B41868F50FF43F6(TimeHeld) end
function UGA_BlightCaster_Secondary_C:OnCancelled_B3B7CB5E48AE593326B4F9B81BAA97AD() end
function UGA_BlightCaster_Secondary_C:OnInterrupted_B3B7CB5E48AE593326B4F9B81BAA97AD() end
function UGA_BlightCaster_Secondary_C:OnBlendOut_B3B7CB5E48AE593326B4F9B81BAA97AD() end
function UGA_BlightCaster_Secondary_C:OnBlendedIn_B3B7CB5E48AE593326B4F9B81BAA97AD() end
function UGA_BlightCaster_Secondary_C:OnCompleted_B3B7CB5E48AE593326B4F9B81BAA97AD() end
function UGA_BlightCaster_Secondary_C:K2_ActivateAbility() end
function UGA_BlightCaster_Secondary_C:RemoveChargeEffect() end
---@param bWasCancelled boolean
function UGA_BlightCaster_Secondary_C:K2_OnEndAbility(bWasCancelled) end
function UGA_BlightCaster_Secondary_C:ChargeEnergyCost() end
---@param EntryPoint int32
function UGA_BlightCaster_Secondary_C:ExecuteUbergraph_GA_BlightCaster_Secondary(EntryPoint) end


