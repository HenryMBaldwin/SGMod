---@meta

---@class UGA_Mace_Secondary_4_C : UBP_ActiveGameplayAbility_C
---@field UberGraphFrame FPointerToUberGraphFrame
---@field ChargeGameplayCueTag FGameplayTag
---@field BaseDamageMultiplier double
---@field BaseFatigueDamageMultiplier double
---@field MaxChargeDuration double
---@field ChargeTime double
---@field WasReleased boolean
---@field WaitInputTask UAbilityTask_WaitInputRelease
---@field ChargeMontageTask UNG_PlayMontageAndWaitForEvent
---@field ReleaseMontageTask UNG_PlayMontageAndWaitForEvent
---@field EnergyCostTimerHandle FTimerHandle
---@field StartedChargingAt double
---@field ContinuousEnergyCost float
---@field AttackMontage UAnimMontage
---@field ChargeDamageMultiplier double
---@field ChargeFatigueMultipluier double
---@field ForwardLocation float
---@field BaseTraceLength int32
---@field TraceLength int32
---@field TraceRadius int32
---@field LastTraceLocation FVector
---@field HitEnemies TArray<AActor>
---@field TraceRows int32
---@field BaseTraceRows int32
---@field AoeRadiusMin float
---@field AoeRadiusMax float
---@field OptionalGameplayCueTag FGameplayTag
---@field ['Out Hits'] TArray<FHitResult>
local UGA_Mace_Secondary_4_C = {}

---@param Character ANG_Character
function UGA_Mace_Secondary_4_C:TraceForTargets(Character) end
---@param AoeRadius double
UGA_Mace_Secondary_4_C['Get Aoe Radius'] = function(self, AoeRadius) end
---@param Avatar ANG_Character
---@param Index int32
---@param Location FVector
UGA_Mace_Secondary_4_C['Get Trace Start Pos'] = function(self, Avatar, Index, Location) end
function UGA_Mace_Secondary_4_C:ApplyChargeSettings() end
function UGA_Mace_Secondary_4_C:StopLooping() end
---@param BaseDamageMultiplier float
---@param BaseFatigueDamageMultiplier double
---@param TargetData FGameplayAbilityTargetDataHandle
---@param DamageTags FGameplayTagContainer
---@param TargetBurstGameplayCueTags FGameplayTagContainer
function UGA_Mace_Secondary_4_C:DealDamage(BaseDamageMultiplier, BaseFatigueDamageMultiplier, TargetData, DamageTags, TargetBurstGameplayCueTags) end
function UGA_Mace_Secondary_4_C:GetDamage() end
function UGA_Mace_Secondary_4_C:GetFatigue() end
---@param BaseDamageMultiplier float
---@param BaseFatigueDamageMultiplier double
---@param TargetData FGameplayAbilityTargetDataHandle
---@param DamageTags FGameplayTagContainer
function UGA_Mace_Secondary_4_C:ApplyOnHitEffects(BaseDamageMultiplier, BaseFatigueDamageMultiplier, TargetData, DamageTags) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_Mace_Secondary_4_C:EventReceived_ED02275846575AB051B31D988B995756(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_Mace_Secondary_4_C:OnCancelled_ED02275846575AB051B31D988B995756(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_Mace_Secondary_4_C:OnInterrupted_ED02275846575AB051B31D988B995756(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_Mace_Secondary_4_C:OnBlendOut_ED02275846575AB051B31D988B995756(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_Mace_Secondary_4_C:OnCompleted_ED02275846575AB051B31D988B995756(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_Mace_Secondary_4_C:EventReceived_92DE7AAE4E6BC9B4D73F95B33FF25530(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_Mace_Secondary_4_C:OnCancelled_92DE7AAE4E6BC9B4D73F95B33FF25530(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_Mace_Secondary_4_C:OnInterrupted_92DE7AAE4E6BC9B4D73F95B33FF25530(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_Mace_Secondary_4_C:OnBlendOut_92DE7AAE4E6BC9B4D73F95B33FF25530(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_Mace_Secondary_4_C:OnCompleted_92DE7AAE4E6BC9B4D73F95B33FF25530(EventTag, EventData) end
---@param TimeHeld float
function UGA_Mace_Secondary_4_C:OnRelease_51A5BF874AB0B191153D728C502BE12C(TimeHeld) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_Mace_Secondary_4_C:EventReceived_4ACCDBCD4F52EFF7D0F13FB3D533B2DB(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_Mace_Secondary_4_C:OnCancelled_4ACCDBCD4F52EFF7D0F13FB3D533B2DB(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_Mace_Secondary_4_C:OnInterrupted_4ACCDBCD4F52EFF7D0F13FB3D533B2DB(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_Mace_Secondary_4_C:OnBlendOut_4ACCDBCD4F52EFF7D0F13FB3D533B2DB(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_Mace_Secondary_4_C:OnCompleted_4ACCDBCD4F52EFF7D0F13FB3D533B2DB(EventTag, EventData) end
function UGA_Mace_Secondary_4_C:K2_ActivateAbility() end
function UGA_Mace_Secondary_4_C:RemoveChargeEffect() end
---@param bWasCancelled boolean
function UGA_Mace_Secondary_4_C:K2_OnEndAbility(bWasCancelled) end
function UGA_Mace_Secondary_4_C:ChargeEnergyCost() end
---@param EntryPoint int32
function UGA_Mace_Secondary_4_C:ExecuteUbergraph_GA_Mace_Secondary_4(EntryPoint) end


