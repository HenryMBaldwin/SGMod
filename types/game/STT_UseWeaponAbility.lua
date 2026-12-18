---@meta

---@class USTT_UseWeaponAbility_C : UStateTreeTaskBlueprintBase
---@field UberGraphFrame FPointerToUberGraphFrame
---@field Actor ANG_NonPlayable_Character
---@field AbilityTags FGameplayTagContainer
---@field ['Montage to Play'] UAnimMontage
---@field ['Base Damage Multiplier'] float
---@field ['Base Fatigue Damage Multiplier'] double
---@field ['Ability Type'] Enum_AbilityType::Type
---@field ['Damage Tags'] FGameplayTagContainer
---@field ['Target Burst Gameplay Cue Tags'] FGameplayTagContainer
---@field ['Register as Hit'] boolean
---@field ['Apply Focus Break'] boolean
---@field ['Ability Energy Cost'] double
---@field ['Projectile Class'] TSubclassOf<AGenericProjectile_Base_C>
---@field LocalProjectileSpawnOffset FVector
---@field ShouldClearFocus boolean
---@field MotionWarpingTarget AActor
---@field ['Generic Owned Tags'] FGameplayTagContainer
---@field ['Fatigue Damage Taken Scalar'] float
---@field ['Gameplay Effect on Weapon Hit'] TSubclassOf<UGameplayEffect>
---@field AbilityRef UGA_ST_Test_GenericAttack_C
---@field IsCompleted2 boolean
---@field AbilitySpecHandle FGameplayAbilitySpecHandle
---@field LineOfSightRequired boolean
---@field InitWaitTask UGameplayTask_WaitDelay
local USTT_UseWeaponAbility_C = {}

function USTT_UseWeaponAbility_C:OnFinish_14899AC347BF06D49E6076B909FD97EE() end
---@param Transition FStateTreeTransitionResult
function USTT_UseWeaponAbility_C:ReceiveExitState(Transition) end
---@param Transition FStateTreeTransitionResult
function USTT_UseWeaponAbility_C:ReceiveLatentEnterState(Transition) end
---@param DeltaTime float
function USTT_UseWeaponAbility_C:ReceiveLatentTick(DeltaTime) end
---@param EntryPoint int32
function USTT_UseWeaponAbility_C:ExecuteUbergraph_STT_UseWeaponAbility(EntryPoint) end


