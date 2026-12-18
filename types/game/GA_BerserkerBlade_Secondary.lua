---@meta

---@class UGA_BerserkerBlade_Secondary_C : UBP_ActiveGameplayAbility_C
---@field UberGraphFrame FPointerToUberGraphFrame
---@field ChargeGameplayCueTag FGameplayTag
---@field BaseDamageMultiplier double
---@field ChargeDamageMultiplier double
---@field BaseFatigueDamageMultiplier double
---@field FatigueDamageMultiplier double
---@field MaxChargeDuration double
---@field ChargeTime double
---@field WasReleased boolean
---@field HitEnemies TArray<AActor>
---@field WaitInputTask UAbilityTask_WaitInputRelease
---@field ChargeMontageTask UNG_PlayMontageAndWaitForEvent
---@field ReleaseMontageTask UNG_PlayMontageAndWaitForEvent
---@field EnergyCostTimerHandle FTimerHandle
---@field StartedChargingAt double
---@field ContinuousEnergyCost float
---@field Montage_Attack UAnimMontage
local UGA_BerserkerBlade_Secondary_C = {}

---@param Index int32
---@param Avatar ANG_Character
---@param Return_Value_Location FVector
---@param Return_Value_Rotation FRotator
---@param Return_Value_Scale FVector
function UGA_BerserkerBlade_Secondary_C:GetProjectileTransform(Index, Avatar, Return_Value_Location, Return_Value_Rotation, Return_Value_Scale) end
function UGA_BerserkerBlade_Secondary_C:ApplyChargeSettings() end
---@param BaseDamageMultiplier float
---@param BaseFatigueDamageMultiplier double
---@param TargetData FGameplayAbilityTargetDataHandle
---@param DamageTags FGameplayTagContainer
---@param TargetBurstGameplayCueTags FGameplayTagContainer
function UGA_BerserkerBlade_Secondary_C:DealDamage(BaseDamageMultiplier, BaseFatigueDamageMultiplier, TargetData, DamageTags, TargetBurstGameplayCueTags) end
---@param HitEnemies TArray<AActor>
function UGA_BerserkerBlade_Secondary_C:GetHitEnemies(HitEnemies) end
---@param Enemy AActor
function UGA_BerserkerBlade_Secondary_C:AddEnemyToHitList(Enemy) end
function UGA_BerserkerBlade_Secondary_C:GetDamage() end
function UGA_BerserkerBlade_Secondary_C:GetFatigue() end
---@param GameplayEventData FGameplayEventData
function UGA_BerserkerBlade_Secondary_C:ApplyOnHitEffects(GameplayEventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_BerserkerBlade_Secondary_C:EventReceived_81E3838D4D9A78F72DF65DBDF927BF6E(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_BerserkerBlade_Secondary_C:OnCancelled_81E3838D4D9A78F72DF65DBDF927BF6E(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_BerserkerBlade_Secondary_C:OnInterrupted_81E3838D4D9A78F72DF65DBDF927BF6E(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_BerserkerBlade_Secondary_C:OnBlendOut_81E3838D4D9A78F72DF65DBDF927BF6E(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_BerserkerBlade_Secondary_C:OnCompleted_81E3838D4D9A78F72DF65DBDF927BF6E(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_BerserkerBlade_Secondary_C:EventReceived_2D52E35F4F2C6EEF1A0331AF32C204EF(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_BerserkerBlade_Secondary_C:OnCancelled_2D52E35F4F2C6EEF1A0331AF32C204EF(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_BerserkerBlade_Secondary_C:OnInterrupted_2D52E35F4F2C6EEF1A0331AF32C204EF(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_BerserkerBlade_Secondary_C:OnBlendOut_2D52E35F4F2C6EEF1A0331AF32C204EF(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_BerserkerBlade_Secondary_C:OnCompleted_2D52E35F4F2C6EEF1A0331AF32C204EF(EventTag, EventData) end
---@param TimeHeld float
function UGA_BerserkerBlade_Secondary_C:OnRelease_4A0706444EB7E8429FC01393C13E338B(TimeHeld) end
function UGA_BerserkerBlade_Secondary_C:OnCancelled_60833B984BD598512363BE98F3A557B7() end
function UGA_BerserkerBlade_Secondary_C:OnInterrupted_60833B984BD598512363BE98F3A557B7() end
function UGA_BerserkerBlade_Secondary_C:OnBlendOut_60833B984BD598512363BE98F3A557B7() end
function UGA_BerserkerBlade_Secondary_C:OnBlendedIn_60833B984BD598512363BE98F3A557B7() end
function UGA_BerserkerBlade_Secondary_C:OnCompleted_60833B984BD598512363BE98F3A557B7() end
function UGA_BerserkerBlade_Secondary_C:K2_ActivateAbility() end
function UGA_BerserkerBlade_Secondary_C:RemoveChargeEffect() end
---@param bWasCancelled boolean
function UGA_BerserkerBlade_Secondary_C:K2_OnEndAbility(bWasCancelled) end
function UGA_BerserkerBlade_Secondary_C:ChargeEnergyCost() end
---@param AbilityHit FNG_AbilityHit
function UGA_BerserkerBlade_Secondary_C:OnAbilityHit(AbilityHit) end
---@param EntryPoint int32
function UGA_BerserkerBlade_Secondary_C:ExecuteUbergraph_GA_BerserkerBlade_Secondary(EntryPoint) end


