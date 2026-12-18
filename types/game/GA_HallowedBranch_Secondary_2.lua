---@meta

---@class UGA_HallowedBranch_Secondary_2_C : UBP_ActiveGameplayAbility_C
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
---@field CritBuffHandle FActiveGameplayEffectHandle
---@field ProjectileTimerHandle FTimerHandle
---@field ProjectileCounter int32
---@field ProjectileList TArray<AProjectile_HallowedBranch_Special_C>
---@field DamageTickHandle FTimerHandle
---@field OverlappingNGCharacters TArray<AActor>
---@field ProjectileManager ABP_HallowedBranch_Special_ProjectileManager_C
---@field ProjSpeed TArray<double>
---@field Montage_Attack UAnimMontage
---@field ProjectilesMax int32
---@field HitEnemies TArray<AActor>
local UGA_HallowedBranch_Secondary_2_C = {}

---@param HitActor AActor
---@param WasAdded boolean
function UGA_HallowedBranch_Secondary_2_C:AddHitActor(HitActor, WasAdded) end
---@param Avatar ANG_Character
---@param ProjectileRotation FRotator
function UGA_HallowedBranch_Secondary_2_C:GetProjectileRotation(Avatar, ProjectileRotation) end
function UGA_HallowedBranch_Secondary_2_C:ApplyChargeSettings() end
---@param BaseDamageMultiplier float
---@param BaseFatigueDamageMultiplier double
---@param TargetData FGameplayAbilityTargetDataHandle
---@param DamageTags FGameplayTagContainer
---@param TargetBurstGameplayCueTags FGameplayTagContainer
function UGA_HallowedBranch_Secondary_2_C:DealDamage(BaseDamageMultiplier, BaseFatigueDamageMultiplier, TargetData, DamageTags, TargetBurstGameplayCueTags) end
function UGA_HallowedBranch_Secondary_2_C:GetDamage() end
function UGA_HallowedBranch_Secondary_2_C:GetFatigue() end
---@param GameplayEventData FGameplayEventData
function UGA_HallowedBranch_Secondary_2_C:ApplyOnHitEffects(GameplayEventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_HallowedBranch_Secondary_2_C:EventReceived_136BDC1D4AC7D62CAF145E8C2828E4E1(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_HallowedBranch_Secondary_2_C:OnCancelled_136BDC1D4AC7D62CAF145E8C2828E4E1(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_HallowedBranch_Secondary_2_C:OnInterrupted_136BDC1D4AC7D62CAF145E8C2828E4E1(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_HallowedBranch_Secondary_2_C:OnBlendOut_136BDC1D4AC7D62CAF145E8C2828E4E1(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_HallowedBranch_Secondary_2_C:OnCompleted_136BDC1D4AC7D62CAF145E8C2828E4E1(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_HallowedBranch_Secondary_2_C:EventReceived_94BB38B64C6B434C3AA21D8171496D1A(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_HallowedBranch_Secondary_2_C:OnCancelled_94BB38B64C6B434C3AA21D8171496D1A(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_HallowedBranch_Secondary_2_C:OnInterrupted_94BB38B64C6B434C3AA21D8171496D1A(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_HallowedBranch_Secondary_2_C:OnBlendOut_94BB38B64C6B434C3AA21D8171496D1A(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_HallowedBranch_Secondary_2_C:OnCompleted_94BB38B64C6B434C3AA21D8171496D1A(EventTag, EventData) end
---@param TimeHeld float
function UGA_HallowedBranch_Secondary_2_C:OnRelease_984F66AD40E6440AE8B7DE97BD47A44C(TimeHeld) end
function UGA_HallowedBranch_Secondary_2_C:OnCancelled_6C84F0CE4E0B0A792E97D6B0BF5BD2F9() end
function UGA_HallowedBranch_Secondary_2_C:OnInterrupted_6C84F0CE4E0B0A792E97D6B0BF5BD2F9() end
function UGA_HallowedBranch_Secondary_2_C:OnBlendOut_6C84F0CE4E0B0A792E97D6B0BF5BD2F9() end
function UGA_HallowedBranch_Secondary_2_C:OnBlendedIn_6C84F0CE4E0B0A792E97D6B0BF5BD2F9() end
function UGA_HallowedBranch_Secondary_2_C:OnCompleted_6C84F0CE4E0B0A792E97D6B0BF5BD2F9() end
function UGA_HallowedBranch_Secondary_2_C:K2_ActivateAbility() end
function UGA_HallowedBranch_Secondary_2_C:RemoveChargeEffect() end
---@param bWasCancelled boolean
function UGA_HallowedBranch_Secondary_2_C:K2_OnEndAbility(bWasCancelled) end
function UGA_HallowedBranch_Secondary_2_C:ChargeEnergyCost() end
function UGA_HallowedBranch_Secondary_2_C:SpawnProjectiles() end
---@param AbilityHit FNG_AbilityHit
function UGA_HallowedBranch_Secondary_2_C:OnAbilityHit(AbilityHit) end
---@param EntryPoint int32
function UGA_HallowedBranch_Secondary_2_C:ExecuteUbergraph_GA_HallowedBranch_Secondary_2(EntryPoint) end


