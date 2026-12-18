---@meta

---@class UGA_MajinGreatsword_Secondary_C : UBP_ActiveGameplayAbility_C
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
---@field HomeTarget UNG_TargetComponent
local UGA_MajinGreatsword_Secondary_C = {}

---@param TargetActor AActor
---@param HitResult FHitResult
---@param BaseDamageMultiplier double
---@param BaseFatigueDamageMultiplier double
function UGA_MajinGreatsword_Secondary_C:ApplyProjectileHit(TargetActor, HitResult, BaseDamageMultiplier, BaseFatigueDamageMultiplier) end
---@param InputPin ANG_Character
function UGA_MajinGreatsword_Secondary_C:SpawnProjectile(InputPin) end
---@param Index int32
---@param Avatar ANG_Character
---@param Return_Value_Location FVector
---@param Return_Value_Rotation FRotator
---@param Return_Value_Scale FVector
function UGA_MajinGreatsword_Secondary_C:GetProjectileTransform(Index, Avatar, Return_Value_Location, Return_Value_Rotation, Return_Value_Scale) end
function UGA_MajinGreatsword_Secondary_C:ApplyChargeSettings() end
---@param BaseDamageMultiplier float
---@param BaseFatigueDamageMultiplier double
---@param TargetData FGameplayAbilityTargetDataHandle
---@param DamageTags FGameplayTagContainer
---@param TargetBurstGameplayCueTags FGameplayTagContainer
function UGA_MajinGreatsword_Secondary_C:DealDamage(BaseDamageMultiplier, BaseFatigueDamageMultiplier, TargetData, DamageTags, TargetBurstGameplayCueTags) end
---@param HitEnemies TArray<AActor>
function UGA_MajinGreatsword_Secondary_C:GetHitEnemies(HitEnemies) end
---@param Enemy AActor
function UGA_MajinGreatsword_Secondary_C:AddEnemyToHitList(Enemy) end
function UGA_MajinGreatsword_Secondary_C:GetDamage() end
function UGA_MajinGreatsword_Secondary_C:GetFatigue() end
---@param GameplayEventData FGameplayEventData
function UGA_MajinGreatsword_Secondary_C:ApplyOnHitEffects(GameplayEventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_MajinGreatsword_Secondary_C:EventReceived_57333BA040CC92CFADA1C7A7AD70815D(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_MajinGreatsword_Secondary_C:OnCancelled_57333BA040CC92CFADA1C7A7AD70815D(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_MajinGreatsword_Secondary_C:OnInterrupted_57333BA040CC92CFADA1C7A7AD70815D(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_MajinGreatsword_Secondary_C:OnBlendOut_57333BA040CC92CFADA1C7A7AD70815D(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_MajinGreatsword_Secondary_C:OnCompleted_57333BA040CC92CFADA1C7A7AD70815D(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_MajinGreatsword_Secondary_C:EventReceived_52ED53CF4B07BBF759EF1A9AC4B7E030(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_MajinGreatsword_Secondary_C:OnCancelled_52ED53CF4B07BBF759EF1A9AC4B7E030(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_MajinGreatsword_Secondary_C:OnInterrupted_52ED53CF4B07BBF759EF1A9AC4B7E030(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_MajinGreatsword_Secondary_C:OnBlendOut_52ED53CF4B07BBF759EF1A9AC4B7E030(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_MajinGreatsword_Secondary_C:OnCompleted_52ED53CF4B07BBF759EF1A9AC4B7E030(EventTag, EventData) end
---@param TimeHeld float
function UGA_MajinGreatsword_Secondary_C:OnRelease_DAE2E89C48F1C9EDD99F88AB09E56BE1(TimeHeld) end
function UGA_MajinGreatsword_Secondary_C:OnCancelled_8D73E27A48387D12674B1E9C6E3F54AF() end
function UGA_MajinGreatsword_Secondary_C:OnInterrupted_8D73E27A48387D12674B1E9C6E3F54AF() end
function UGA_MajinGreatsword_Secondary_C:OnBlendOut_8D73E27A48387D12674B1E9C6E3F54AF() end
function UGA_MajinGreatsword_Secondary_C:OnBlendedIn_8D73E27A48387D12674B1E9C6E3F54AF() end
function UGA_MajinGreatsword_Secondary_C:OnCompleted_8D73E27A48387D12674B1E9C6E3F54AF() end
function UGA_MajinGreatsword_Secondary_C:K2_ActivateAbility() end
function UGA_MajinGreatsword_Secondary_C:RemoveChargeEffect() end
---@param bWasCancelled boolean
function UGA_MajinGreatsword_Secondary_C:K2_OnEndAbility(bWasCancelled) end
function UGA_MajinGreatsword_Secondary_C:ChargeEnergyCost() end
---@param AbilityHit FNG_AbilityHit
function UGA_MajinGreatsword_Secondary_C:OnAbilityHit(AbilityHit) end
---@param EntryPoint int32
function UGA_MajinGreatsword_Secondary_C:ExecuteUbergraph_GA_MajinGreatsword_Secondary(EntryPoint) end


