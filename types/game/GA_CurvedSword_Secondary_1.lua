---@meta

---@class UGA_CurvedSword_Secondary_1_C : UBP_ActiveGameplayAbility_C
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
---@field SpawnedProjectile ABP_CurvedSword_Secondary_1_Projectile_C
---@field EnergyCostTimerHandle FTimerHandle
---@field StartedChargingAt double
---@field ContinuousEnergyCost float
---@field MontagePlayRate float
---@field Montage_Attack UAnimMontage
local UGA_CurvedSword_Secondary_1_C = {}

---@param NewItem AActor
---@param WasAdded boolean
function UGA_CurvedSword_Secondary_1_C:AddHitEnemy(NewItem, WasAdded) end
---@param Avatar ANG_Character
---@param ProjectileRotation FRotator
function UGA_CurvedSword_Secondary_1_C:GetProjectileRotation(Avatar, ProjectileRotation) end
---@param BaseDamageMultiplier float
---@param BaseFatigueDamageMultiplier double
---@param TargetData FGameplayAbilityTargetDataHandle
---@param DamageTags FGameplayTagContainer
---@param TargetBurstGameplayCueTags FGameplayTagContainer
function UGA_CurvedSword_Secondary_1_C:DealDamage(BaseDamageMultiplier, BaseFatigueDamageMultiplier, TargetData, DamageTags, TargetBurstGameplayCueTags) end
---@param HitEnemies TArray<AActor>
function UGA_CurvedSword_Secondary_1_C:GetHitEnemies(HitEnemies) end
---@param Enemy AActor
function UGA_CurvedSword_Secondary_1_C:AddEnemyToHitList(Enemy) end
function UGA_CurvedSword_Secondary_1_C:SpawnCircleProjectile() end
function UGA_CurvedSword_Secondary_1_C:GetDamage() end
function UGA_CurvedSword_Secondary_1_C:GetFatigue() end
function UGA_CurvedSword_Secondary_1_C:SpawnProjectile() end
---@param GameplayEventData FGameplayEventData
function UGA_CurvedSword_Secondary_1_C:ApplyOnHitEffects(GameplayEventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_CurvedSword_Secondary_1_C:EventReceived_FAC1A7BE4DF5F6CECAC6449BB1F1CBDF(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_CurvedSword_Secondary_1_C:OnCancelled_FAC1A7BE4DF5F6CECAC6449BB1F1CBDF(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_CurvedSword_Secondary_1_C:OnInterrupted_FAC1A7BE4DF5F6CECAC6449BB1F1CBDF(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_CurvedSword_Secondary_1_C:OnBlendOut_FAC1A7BE4DF5F6CECAC6449BB1F1CBDF(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_CurvedSword_Secondary_1_C:OnCompleted_FAC1A7BE4DF5F6CECAC6449BB1F1CBDF(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_CurvedSword_Secondary_1_C:EventReceived_88C5D59B4FE50C2B292997879699D975(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_CurvedSword_Secondary_1_C:OnCancelled_88C5D59B4FE50C2B292997879699D975(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_CurvedSword_Secondary_1_C:OnInterrupted_88C5D59B4FE50C2B292997879699D975(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_CurvedSword_Secondary_1_C:OnBlendOut_88C5D59B4FE50C2B292997879699D975(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_CurvedSword_Secondary_1_C:OnCompleted_88C5D59B4FE50C2B292997879699D975(EventTag, EventData) end
---@param TimeHeld float
function UGA_CurvedSword_Secondary_1_C:OnRelease_350D26AD462AF46AE608C8AA2E5ED619(TimeHeld) end
function UGA_CurvedSword_Secondary_1_C:RemoveChargeEffect() end
---@param bWasCancelled boolean
function UGA_CurvedSword_Secondary_1_C:K2_OnEndAbility(bWasCancelled) end
function UGA_CurvedSword_Secondary_1_C:K2_ActivateAbility() end
function UGA_CurvedSword_Secondary_1_C:ChargeEnergyCost() end
---@param AbilityHit FNG_AbilityHit
function UGA_CurvedSword_Secondary_1_C:OnAbilityHit(AbilityHit) end
---@param EntryPoint int32
function UGA_CurvedSword_Secondary_1_C:ExecuteUbergraph_GA_CurvedSword_Secondary_1(EntryPoint) end


