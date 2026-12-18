---@meta

---@class UGA_Primary_Base_C : UBP_ActiveGameplayAbility_C
---@field UberGraphFrame FPointerToUberGraphFrame
---@field DamageTypes FGameplayTagContainer
---@field CurrentComboCount int32
---@field MaxComboCount int32
---@field BaseDamageMultipliers TArray<double>
---@field BaseFatigueDamageMultipliers TArray<double>
---@field InternalBaseDamageMultipliers TArray<double>
---@field InternalBaseFatigueDamageMultipliers TArray<double>
---@field InternalMontagesToPlay TArray<UAnimMontage>
---@field MontagesToPlay TArray<UAnimMontage>
---@field LastEndedAt double
---@field PlayMontageTask UNG_PlayMontageAndWaitForEvent
---@field LastComboAddedCooldown double
---@field DamageTags FGameplayTagContainer
---@field AbilityUseTags FGameplayTagContainer
---@field ProjectileClass TSubclassOf<AGenericProjectile_Base_C>
---@field LocalProjectileSpawnOffset FVector
---@field ProjectileSpawnRotation FRotator
---@field ['LimitProjectilePitch?'] boolean
---@field ['SpawnProjectileOnBone?'] boolean
---@field SpawnBoneName FName
---@field ProjectileSpawnRotationOffset FRotator
---@field StopTargetTrackingDistance double
---@field MontagePlayRate double
---@field RegisterAsHit boolean
---@field RootMotionScale float
---@field ComboLength int32
---@field CooldownSyncTask UAbilityTask_NetworkSyncPoint
---@field HitTargets TMap<AActor, int32>
---@field AllowedExtraHits TArray<int32>
---@field DefaultExtraHits int32
---@field FinisherExtraHits int32
local UGA_Primary_Base_C = {}

---@param TargetData FGameplayAbilityTargetDataHandle
---@param CurrentCombo int32
---@param ValidHit boolean
---@param FilteredTargetData FGameplayAbilityTargetDataHandle
function UGA_Primary_Base_C:CheckTargetHasBeenHit(TargetData, CurrentCombo, ValidHit, FilteredTargetData) end
---@param NotifyDuration double
function UGA_Primary_Base_C:ApplyCooldown(NotifyDuration) end
function UGA_Primary_Base_C:SpawnProjectile() end
---@param DamageTags FGameplayTagContainer
function UGA_Primary_Base_C:GetDamageTags(DamageTags) end
---@param In_SpawnRotation FRotator
---@param Out_SpawnRotation FRotator
function UGA_Primary_Base_C:LimitProjectilePitch(In_SpawnRotation, Out_SpawnRotation) end
function UGA_Primary_Base_C:SetDynamicTags() end
function UGA_Primary_Base_C:SetAbilityUseTags() end
function UGA_Primary_Base_C:SetDamageTags() end
function UGA_Primary_Base_C:SetComboCount() end
---@param ComboLength int32
function UGA_Primary_Base_C:SetupCombo(ComboLength) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_Primary_Base_C:EventReceived_4881F3BA4B9628AF9C2AE38E4B63D029(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_Primary_Base_C:OnCancelled_4881F3BA4B9628AF9C2AE38E4B63D029(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_Primary_Base_C:OnInterrupted_4881F3BA4B9628AF9C2AE38E4B63D029(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_Primary_Base_C:OnBlendOut_4881F3BA4B9628AF9C2AE38E4B63D029(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_Primary_Base_C:OnCompleted_4881F3BA4B9628AF9C2AE38E4B63D029(EventTag, EventData) end
function UGA_Primary_Base_C:OnSync_CAB7F68A4E690A6FC65D70ABB4E81415() end
---@param bWasCancelled boolean
function UGA_Primary_Base_C:K2_OnEndAbility(bWasCancelled) end
function UGA_Primary_Base_C:K2_ActivateAbility() end
function UGA_Primary_Base_C:RegisterCommitEvent() end
---@param AbilityHit FNG_AbilityHit
function UGA_Primary_Base_C:OnAbilityHit(AbilityHit) end
---@param EntryPoint int32
function UGA_Primary_Base_C:ExecuteUbergraph_GA_Primary_Base(EntryPoint) end


