---@meta

---@class UGA_WindGreatsword_Secondary_C : UBP_ActiveGameplayAbility_C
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
---@field SpawnedProjectile AProjectile_WindGreatsword_Secondary_C
---@field Montage_Attack UAnimMontage
local UGA_WindGreatsword_Secondary_C = {}

---@param Avatar ANG_Character
---@param ProjectileRotation FRotator
function UGA_WindGreatsword_Secondary_C:GetProjectileRotation(Avatar, ProjectileRotation) end
---@param Index int32
---@param Avatar ANG_Character
---@param Return_Value_Location FVector
---@param Return_Value_Rotation FRotator
---@param Return_Value_Scale FVector
function UGA_WindGreatsword_Secondary_C:GetProjectileTransform(Index, Avatar, Return_Value_Location, Return_Value_Rotation, Return_Value_Scale) end
function UGA_WindGreatsword_Secondary_C:ApplyChargeSettings() end
---@param BaseDamageMultiplier float
---@param BaseFatigueDamageMultiplier double
---@param TargetData FGameplayAbilityTargetDataHandle
---@param DamageTags FGameplayTagContainer
---@param TargetBurstGameplayCueTags FGameplayTagContainer
function UGA_WindGreatsword_Secondary_C:DealDamage(BaseDamageMultiplier, BaseFatigueDamageMultiplier, TargetData, DamageTags, TargetBurstGameplayCueTags) end
---@param HitEnemies TArray<AActor>
function UGA_WindGreatsword_Secondary_C:GetHitEnemies(HitEnemies) end
---@param Enemy AActor
---@param WasAdded boolean
function UGA_WindGreatsword_Secondary_C:AddEnemyToHitList(Enemy, WasAdded) end
function UGA_WindGreatsword_Secondary_C:GetDamage() end
function UGA_WindGreatsword_Secondary_C:GetFatigue() end
---@param GameplayEventData FGameplayEventData
function UGA_WindGreatsword_Secondary_C:ApplyOnHitEffects(GameplayEventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_WindGreatsword_Secondary_C:EventReceived_09AE45904C7D6886146901B0AEAE2D23(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_WindGreatsword_Secondary_C:OnCancelled_09AE45904C7D6886146901B0AEAE2D23(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_WindGreatsword_Secondary_C:OnInterrupted_09AE45904C7D6886146901B0AEAE2D23(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_WindGreatsword_Secondary_C:OnBlendOut_09AE45904C7D6886146901B0AEAE2D23(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_WindGreatsword_Secondary_C:OnCompleted_09AE45904C7D6886146901B0AEAE2D23(EventTag, EventData) end
---@param TimeHeld float
function UGA_WindGreatsword_Secondary_C:OnRelease_47CC90D3459424FC6D0EC3B00C2BD9AA(TimeHeld) end
function UGA_WindGreatsword_Secondary_C:OnCancelled_C6CB33654522D4D9749F1A8C56B4C45D() end
function UGA_WindGreatsword_Secondary_C:OnInterrupted_C6CB33654522D4D9749F1A8C56B4C45D() end
function UGA_WindGreatsword_Secondary_C:OnBlendOut_C6CB33654522D4D9749F1A8C56B4C45D() end
function UGA_WindGreatsword_Secondary_C:OnBlendedIn_C6CB33654522D4D9749F1A8C56B4C45D() end
function UGA_WindGreatsword_Secondary_C:OnCompleted_C6CB33654522D4D9749F1A8C56B4C45D() end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_WindGreatsword_Secondary_C:EventReceived_F8EC158F4ADAB20633D695BFCCD09D5C(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_WindGreatsword_Secondary_C:OnCancelled_F8EC158F4ADAB20633D695BFCCD09D5C(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_WindGreatsword_Secondary_C:OnInterrupted_F8EC158F4ADAB20633D695BFCCD09D5C(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_WindGreatsword_Secondary_C:OnBlendOut_F8EC158F4ADAB20633D695BFCCD09D5C(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_WindGreatsword_Secondary_C:OnCompleted_F8EC158F4ADAB20633D695BFCCD09D5C(EventTag, EventData) end
function UGA_WindGreatsword_Secondary_C:ChargeEnergyCost() end
---@param AbilityHit FNG_AbilityHit
function UGA_WindGreatsword_Secondary_C:OnAbilityHit(AbilityHit) end
---@param bWasCancelled boolean
function UGA_WindGreatsword_Secondary_C:K2_OnEndAbility(bWasCancelled) end
function UGA_WindGreatsword_Secondary_C:RemoveChargeEffect() end
function UGA_WindGreatsword_Secondary_C:K2_ActivateAbility() end
---@param EntryPoint int32
function UGA_WindGreatsword_Secondary_C:ExecuteUbergraph_GA_WindGreatsword_Secondary(EntryPoint) end


