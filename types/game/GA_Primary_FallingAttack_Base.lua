---@meta

---@class UGA_Primary_FallingAttack_Base_C : UBP_ActiveGameplayAbility_C
---@field UberGraphFrame FPointerToUberGraphFrame
---@field AnimInstance UNG_AnimInstance
---@field WaitTask UAbilityTask_WaitDelay
---@field MontageTask UNG_PlayMontageAndWaitForEvent
---@field Montage UAnimMontage
---@field TimeTilAttack double
---@field ['Base Damage Multiplier'] float
---@field ['Base Fatigue Damage Multiplier'] double
---@field ['IsProjectileAttack?'] boolean
---@field ['SpawnProjectileOnBone?'] boolean
---@field ProjectileClass TSubclassOf<AGenericProjectile_Base_C>
---@field LocalProjectileSpawnOffset FVector
---@field ProjectileSpawnRotation FRotator
---@field ProjectileSpawnRotationOffset FRotator
---@field SpawnBoneName FName
---@field DamageTags FGameplayTagContainer
---@field RegisterAsHit boolean
---@field MontageLoop UAnimMontage
---@field MontageEnd UAnimMontage
---@field PlayingEnd boolean
local UGA_Primary_FallingAttack_Base_C = {}

function UGA_Primary_FallingAttack_Base_C:SpawnProjectileFunction() end
function UGA_Primary_FallingAttack_Base_C:IsAboutToLand() end
function UGA_Primary_FallingAttack_Base_C:OnFinish_442EDB59423183905192B2B2D3D063D9() end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_Primary_FallingAttack_Base_C:EventReceived_4F564C45489140EF3BB55DB57D16972B(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_Primary_FallingAttack_Base_C:OnCancelled_4F564C45489140EF3BB55DB57D16972B(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_Primary_FallingAttack_Base_C:OnInterrupted_4F564C45489140EF3BB55DB57D16972B(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_Primary_FallingAttack_Base_C:OnBlendOut_4F564C45489140EF3BB55DB57D16972B(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_Primary_FallingAttack_Base_C:OnCompleted_4F564C45489140EF3BB55DB57D16972B(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_Primary_FallingAttack_Base_C:EventReceived_A198F2B140485892A4C5C48977F0E148(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_Primary_FallingAttack_Base_C:OnCancelled_A198F2B140485892A4C5C48977F0E148(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_Primary_FallingAttack_Base_C:OnInterrupted_A198F2B140485892A4C5C48977F0E148(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_Primary_FallingAttack_Base_C:OnBlendOut_A198F2B140485892A4C5C48977F0E148(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_Primary_FallingAttack_Base_C:OnCompleted_A198F2B140485892A4C5C48977F0E148(EventTag, EventData) end
function UGA_Primary_FallingAttack_Base_C:K2_ActivateAbility() end
---@param bWasCancelled boolean
function UGA_Primary_FallingAttack_Base_C:K2_OnEndAbility(bWasCancelled) end
function UGA_Primary_FallingAttack_Base_C:RegisterCommitEvent() end
---@param AbilityHit FNG_AbilityHit
function UGA_Primary_FallingAttack_Base_C:OnAbilityHit(AbilityHit) end
---@param EntryPoint int32
function UGA_Primary_FallingAttack_Base_C:ExecuteUbergraph_GA_Primary_FallingAttack_Base(EntryPoint) end


