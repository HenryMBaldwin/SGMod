---@meta

---@class UGA_ST_Test_GenericAttack_C : UBP_ActiveGameplayAbility_C
---@field UberGraphFrame FPointerToUberGraphFrame
---@field ['Async Task'] UNG_PlayMontageAndWaitForEvent
---@field MontageToPlay UAnimMontage
---@field ['Base Damage Multiplier'] float
---@field ['Base Fatigue Damage Multiplier'] double
---@field ['Ability Type'] Enum_AbilityType::Type
---@field ['Damage Tags'] FGameplayTagContainer
---@field ['Target Burst Gameplay Cue Tags'] FGameplayTagContainer
---@field ['Register as Hit'] boolean
---@field AbilityEnergyCost double
---@field ProjectileClass TSubclassOf<AGenericProjectile_Base_C>
---@field GenericOwnedTags FGameplayTagContainer
---@field GenericOwnedTagsEffect FActiveGameplayEffectHandle
---@field IncomingFatigueScalingAdditive float
---@field GameplayEffectOnWeaponHit TSubclassOf<UGameplayEffect>
---@field ForwardProjectileOffset double
---@field RightProjectileOffset double
---@field UpProjectileOffset double
local UGA_ST_Test_GenericAttack_C = {}

function UGA_ST_Test_GenericAttack_C:ApplyEnergyCostOrEnd() end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_ST_Test_GenericAttack_C:EventReceived_530FC56640A9DC3C8D492BB34032942E(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_ST_Test_GenericAttack_C:OnCancelled_530FC56640A9DC3C8D492BB34032942E(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_ST_Test_GenericAttack_C:OnInterrupted_530FC56640A9DC3C8D492BB34032942E(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_ST_Test_GenericAttack_C:OnBlendOut_530FC56640A9DC3C8D492BB34032942E(EventTag, EventData) end
---@param EventTag FGameplayTag
---@param EventData FGameplayEventData
function UGA_ST_Test_GenericAttack_C:OnCompleted_530FC56640A9DC3C8D492BB34032942E(EventTag, EventData) end
---@param bWasCancelled boolean
function UGA_ST_Test_GenericAttack_C:K2_OnEndAbility(bWasCancelled) end
function UGA_ST_Test_GenericAttack_C:K2_ActivateAbility() end
---@param EntryPoint int32
function UGA_ST_Test_GenericAttack_C:ExecuteUbergraph_GA_ST_Test_GenericAttack(EntryPoint) end


