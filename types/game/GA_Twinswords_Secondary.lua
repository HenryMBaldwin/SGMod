---@meta

---@class UGA_Twinswords_Secondary_C : UBP_ActiveGameplayAbility_C
---@field UberGraphFrame FPointerToUberGraphFrame
---@field LastEndedAt double
---@field FollowUpTimingWindow double
---@field AttackIndex int32
---@field MontageTask UNG_PlayMontageAndWaitForEvent
---@field ['Base Damage Multiplier'] float
---@field ['Base Fatigue Damage Multiplier'] double
---@field StatusEffect FActiveGameplayEffectHandle
---@field FirstHitRadius float
---@field FirstHitBaseFatigueDamage double
---@field Left boolean
---@field LastLeft boolean
---@field WaitInputTask UAbilityTask_WaitInputRelease
---@field TimerHandle FTimerHandle
---@field HasReleased boolean
---@field MaxChargeDuration float
---@field TimeCharged float
---@field ProjectileDuration float
---@field ExtraProjectileDelay UAbilityTask_WaitDelay
---@field HitEnemiesRight TArray<AActor>
---@field HitEnemiesLeft TArray<AActor>
local UGA_Twinswords_Secondary_C = {}

---@param TargetArray TArray<AActor>
---@param TargetData FGameplayAbilityTargetDataHandle
function UGA_Twinswords_Secondary_C:IsValidTarget(TargetArray, TargetData) end
---@param Enemy AActor
function UGA_Twinswords_Secondary_C:AddEnemyToHitList(Enemy) end
---@param Avatar ANG_Character
---@param ProjectileRotation FRotator
function UGA_Twinswords_Secondary_C:GetProjectileRotation(Avatar, ProjectileRotation) end
---@param AttackIndex int32
function UGA_Twinswords_Secondary_C:GetAttackIndex(AttackIndex) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_Twinswords_Secondary_C:EventReceived_883982C14DE63B466BCB759BC9B45E52(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_Twinswords_Secondary_C:OnCancelled_883982C14DE63B466BCB759BC9B45E52(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_Twinswords_Secondary_C:OnInterrupted_883982C14DE63B466BCB759BC9B45E52(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_Twinswords_Secondary_C:OnBlendOut_883982C14DE63B466BCB759BC9B45E52(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_Twinswords_Secondary_C:OnCompleted_883982C14DE63B466BCB759BC9B45E52(EventTag, EventData) end
---@param TimeHeld float
function UGA_Twinswords_Secondary_C:OnRelease_1BFF2D9543981991B38D4A8589C90FD5(TimeHeld) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_Twinswords_Secondary_C:EventReceived_E64367AF4483E85FCC5E2BBD11DE7CD5(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_Twinswords_Secondary_C:OnCancelled_E64367AF4483E85FCC5E2BBD11DE7CD5(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_Twinswords_Secondary_C:OnInterrupted_E64367AF4483E85FCC5E2BBD11DE7CD5(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_Twinswords_Secondary_C:OnBlendOut_E64367AF4483E85FCC5E2BBD11DE7CD5(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_Twinswords_Secondary_C:OnCompleted_E64367AF4483E85FCC5E2BBD11DE7CD5(EventTag, EventData) end
function UGA_Twinswords_Secondary_C:OnFinish_AB9B9F76481BE0326C2E1E9342F9F8B0() end
function UGA_Twinswords_Secondary_C:K2_ActivateAbility() end
---@param bWasCancelled boolean
function UGA_Twinswords_Secondary_C:K2_OnEndAbility(bWasCancelled) end
---@param ChargeTime float
---@param IsExtraProjectile boolean
function UGA_Twinswords_Secondary_C:SpawnProjectile(ChargeTime, IsExtraProjectile) end
function UGA_Twinswords_Secondary_C:CustomEvent() end
---@param AbilityHit FNG_AbilityHit
function UGA_Twinswords_Secondary_C:OnAbilityHit(AbilityHit) end
---@param EntryPoint int32
function UGA_Twinswords_Secondary_C:ExecuteUbergraph_GA_Twinswords_Secondary(EntryPoint) end


