---@meta

---@class UGA_Ability_Base_C : UNG_GameplayAbility
local UGA_Ability_Base_C = {}

---@param Healing double
---@param OverSeconds double
---@param AddedDynamicTags FGameplayTagContainer
---@param TransientExecutionModifiers TArray<FGameplayEffectExecutionScopedModifierInfo>
---@param Handle FGameplayEffectSpecHandle
function UGA_Ability_Base_C:MakeOverTimeHealEffect(Healing, OverSeconds, AddedDynamicTags, TransientExecutionModifiers, Handle) end
---@param Healing double
---@param AddedDynamicTags FGameplayTagContainer
---@param TransientExecutionModifiers TArray<FGameplayEffectExecutionScopedModifierInfo>
---@param UseOverTimeTag boolean
---@param Handle FGameplayEffectSpecHandle
function UGA_Ability_Base_C:MakeInstantHealEffect(Healing, AddedDynamicTags, TransientExecutionModifiers, UseOverTimeTag, Handle) end
---@param Healing float
---@param OverSeconds double
---@param TargetData FGameplayAbilityTargetDataHandle
---@param AddedDynamicTags FGameplayTagContainer
---@param FriendlyTargets boolean
---@param NeutralTargets boolean
---@param HostileTargets boolean
---@param SelfFilter ETargetDataFilterSelf::Type
---@param TransientExecutionModifiers TArray<FGameplayEffectExecutionScopedModifierInfo>
function UGA_Ability_Base_C:ApplyHealToTargetData(Healing, OverSeconds, TargetData, AddedDynamicTags, FriendlyTargets, NeutralTargets, HostileTargets, SelfFilter, TransientExecutionModifiers) end
---@param Target AActor
---@param HostileTargets boolean
---@param FriendlyTargets boolean
---@param NeutralTargets boolean
---@param Stacks int32
function UGA_Ability_Base_C:ApplyEndurance(Target, HostileTargets, FriendlyTargets, NeutralTargets, Stacks) end
---@param TargetData FGameplayAbilityTargetDataHandle
---@param Duration float
---@param TriggerFreezeImmunity_ boolean
function UGA_Ability_Base_C:ApplyPetrify(TargetData, Duration, TriggerFreezeImmunity_) end
---@param TargetActor AActor
---@param HostileTargets boolean
---@param FriendlyTargets boolean
---@param NeutralTargets boolean
---@param Stacks int32
function UGA_Ability_Base_C:ApplyExposed(TargetActor, HostileTargets, FriendlyTargets, NeutralTargets, Stacks) end
---@param Actor AActor
---@param HostileTargets boolean
---@param FriendlyTargets boolean
---@param NeutralTargets boolean
---@param Stacks int32
function UGA_Ability_Base_C:ApplyFumble(Actor, HostileTargets, FriendlyTargets, NeutralTargets, Stacks) end
---@param Target AActor
---@param HostileTargets boolean
---@param FriendlyTargets boolean
---@param NeutralTargets boolean
---@param Magnitude double
function UGA_Ability_Base_C:ApplyBarrier(Target, HostileTargets, FriendlyTargets, NeutralTargets, Magnitude) end
---@param Instigator APawn
function UGA_Ability_Base_C:GetAbilityInstigator(Instigator) end
---@param Target AActor
---@param Level int32
---@param HostileTargets boolean
---@param FriendlyTargets boolean
---@param NeutralTargets boolean
function UGA_Ability_Base_C:ApplyBlight(Target, Level, HostileTargets, FriendlyTargets, NeutralTargets) end
---@param Target AActor
---@param HostileTargets boolean
---@param FriendlyTargets boolean
---@param NeutralTargets boolean
---@param SelfFilter ETargetDataFilterSelf::Type
---@param Stacks int32
function UGA_Ability_Base_C:ApplyBleed(Target, HostileTargets, FriendlyTargets, NeutralTargets, SelfFilter, Stacks) end
---@param Target AActor
---@param Damage double
---@param BurnDamageMultiplier double
---@param HostileTargets boolean
---@param FriendlyTargets boolean
---@param NeutralTargets boolean
---@param SelfFilter ETargetDataFilterSelf::Type
---@param ReapplyOnNearlyEqual_ boolean
function UGA_Ability_Base_C:ApplyBurning(Target, Damage, BurnDamageMultiplier, HostileTargets, FriendlyTargets, NeutralTargets, SelfFilter, ReapplyOnNearlyEqual_) end
---@param Level int32
---@param Target AActor
---@param HostileTargets boolean
---@param FriendlyTargets boolean
---@param NeutralTargets boolean
---@param SelfFilter ETargetDataFilterSelf::Type
function UGA_Ability_Base_C:ApplyDoom(Level, Target, HostileTargets, FriendlyTargets, NeutralTargets, SelfFilter) end
---@param ProcChance double
---@param SourceTags FGameplayTagContainer
---@param TargetTags FGameplayTagContainer
---@param CountForProcGameplayEvent boolean
---@param NumberSuccesses int32
function UGA_Ability_Base_C:GetProcChance(ProcChance, SourceTags, TargetTags, CountForProcGameplayEvent, NumberSuccesses) end
---@param TargetDataHandle FGameplayAbilityTargetDataHandle
---@param HostileTargets boolean
---@param FriendlyTargets boolean
---@param NeutralTargets boolean
---@param Self_Filter ETargetDataFilterSelf::Type
---@param Instigator AActor
---@param FilteredHandle FGameplayAbilityTargetDataHandle
---@param HasAtleastOneTarget boolean
function UGA_Ability_Base_C:FilterTargetDataBasedOnTeams(TargetDataHandle, HostileTargets, FriendlyTargets, NeutralTargets, Self_Filter, Instigator, FilteredHandle, HasAtleastOneTarget) end
---@param AbilityUseTag FGameplayTag
---@param EventMagnitude float
function UGA_Ability_Base_C:SendAbilityUseEvent(AbilityUseTag, EventMagnitude) end
---@param BaseDamageMultiplier float
---@param BaseFatigueDamageMultiplier double
---@param FlatFatigueDamage double
---@param PhysicalDamage double
---@param BlightDamage double
---@param SoulDamage double
---@param SanguineDamage double
---@param FireDamage double
---@param LightningDamage double
---@param AbilityType Enum_AbilityType::Type
---@param TargetData FGameplayAbilityTargetDataHandle
---@param DamageTags FGameplayTagContainer
---@param TargetBurstGameplayCueTags FGameplayTagContainer
---@param OwnerBurstGameplayCueTags FGameplayTagContainer
---@param RegisterAsHit boolean
---@param HostileTargets boolean
---@param FriendlyTargets boolean
---@param NeutralTargets boolean
---@param Self_Filter ETargetDataFilterSelf::Type
---@param Instigator AActor
---@param TransientExecutionModifiers TArray<FGameplayEffectExecutionScopedModifierInfo>
function UGA_Ability_Base_C:ApplyDamageToTargetData(BaseDamageMultiplier, BaseFatigueDamageMultiplier, FlatFatigueDamage, PhysicalDamage, BlightDamage, SoulDamage, SanguineDamage, FireDamage, LightningDamage, AbilityType, TargetData, DamageTags, TargetBurstGameplayCueTags, OwnerBurstGameplayCueTags, RegisterAsHit, HostileTargets, FriendlyTargets, NeutralTargets, Self_Filter, Instigator, TransientExecutionModifiers) end


