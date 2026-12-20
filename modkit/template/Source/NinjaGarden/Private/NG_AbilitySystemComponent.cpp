#include "NG_AbilitySystemComponent.h"
#include "Net/UnrealNetwork.h"
#include "Templates/SubclassOf.h"
#include "AbilitySystemComponent.h"
#include "Abilities/GameplayAbility.h"
#include "GameplayEffect.h"
#include "NG_GameplayAbility.h"

UNG_AbilitySystemComponent::UNG_AbilitySystemComponent(const FObjectInitializer& ObjectInitializer) : Super(ObjectInitializer) {
    this->AbilityQueueLength = 0.50f;
    this->SkeletalMeshComponent = NULL;
}

void UNG_AbilitySystemComponent::TryManuallyTriggerAbilityWithEvent(const FGameplayAbilitySpecHandle& AbilityHandle, FGameplayEventData Event) {
}

void UNG_AbilitySystemComponent::SetActiveGameplayEffectAndGrantedAbilityLevel_Implementation(FActiveGameplayEffectHandle ActiveHandle, int32 NewLevel) {
}

void UNG_AbilitySystemComponent::ServerApplyClientAuthorativeDamage_Implementation(FNG_AbilityDamageEvent DamageEvent) {
}

int32 UNG_AbilitySystemComponent::RemoveNumOfCooldowns(FGameplayTag CooldownTag, int32 NumToRemove) {
    return 0;
}

void UNG_AbilitySystemComponent::RemoveGameplayCueLocal(const FGameplayTag GameplayCueTag, const FGameplayCueParameters& GameplayCueParameters) {
}

int32 UNG_AbilitySystemComponent::RemoveActiveEffectsFromInstigatorByTag(FGameplayTag Tag, UAbilitySystemComponent* InstigatorASC, int32 StacksToRemove) {
    return 0;
}

void UNG_AbilitySystemComponent::ReduceAllActiveAbilityCooldownsBy_Implementation(float Seconds) {
}

void UNG_AbilitySystemComponent::OnRep_DeathState(const FNG_DeathStateStruct& OldState) {
}

void UNG_AbilitySystemComponent::LevelUpAbility_Implementation(FGameplayAbilitySpecHandle Handle) {
}

bool UNG_AbilitySystemComponent::IsGameplayAbilityActive(FGameplayAbilitySpecHandle AbilitySpecHandle) {
    return false;
}

bool UNG_AbilitySystemComponent::IsDeadOrDying() {
    return false;
}

bool UNG_AbilitySystemComponent::IsBackedByAttributeInEffect(TSubclassOf<UGameplayEffect> EffectClass, FGameplayAttribute Attribute, FGameplayAttribute BackingAttribute, FGameplayTagContainer SourceTags) {
    return false;
}

bool UNG_AbilitySystemComponent::HasActiveGameplayEffectOfClass(const TSubclassOf<UGameplayEffect> EffectClass) {
    return false;
}

FNG_WeaponDamageStruct UNG_AbilitySystemComponent::GetWeaponDamageScaling() {
    return FNG_WeaponDamageStruct{};
}

int32 UNG_AbilitySystemComponent::GetTotalStacksOfActiveGameplayEffect(const TSubclassOf<UGameplayEffect> EffectClass) {
    return 0;
}

UAbilitySystemComponent* UNG_AbilitySystemComponent::GetSourceAbilitySystemComponentOfGrantedAbility(const FGameplayAbilitySpecHandle& AbilityHandle) {
    return NULL;
}

int32 UNG_AbilitySystemComponent::GetProcChanceSuccesses(float ProcChance, const FGameplayTagContainer& SourceTags, const FGameplayTagContainer& TargetTags, bool CountForProcGameplayEvent) {
    return 0;
}

void UNG_AbilitySystemComponent::GetCurrentGameplayTags(FGameplayTagContainer& TagContainer) {
}

void UNG_AbilitySystemComponent::GetAllAbilitiesOfClass(const TSubclassOf<UGameplayAbility> Class, TArray<FGameplayAbilitySpecHandle>& Abilities) {
}

void UNG_AbilitySystemComponent::GetActiveGameplayEffectsOfClass(const TSubclassOf<UGameplayEffect> EffectClass, TArray<FActiveGameplayEffectHandle>& ActiveEffects) const {
}

void UNG_AbilitySystemComponent::GetActiveAbilitiesWithTags(const FGameplayTagContainer& GameplayTagContainer, TArray<UNG_GameplayAbility*>& ActiveAbilities) {
}

FGameplayAbilitySpecHandle UNG_AbilitySystemComponent::GetAbilitySpecHandleFromAbilityObject(const UGameplayAbility* Ability) const {
    return FGameplayAbilitySpecHandle{};
}

FGameplayAbilitySpecHandle UNG_AbilitySystemComponent::GetAbilitySpecHandleFromAbilityClass(const TSubclassOf<UNG_GameplayAbility> Ability) const {
    return FGameplayAbilitySpecHandle{};
}

void UNG_AbilitySystemComponent::ExecuteGameplayCueLocal(const FGameplayTag GameplayCueTag, const FGameplayCueParameters& GameplayCueParameters) {
}

float UNG_AbilitySystemComponent::EvaluateAttributeWithAttributeDelta(FGameplayAttribute AttributeToEvaluate, FGameplayAttribute AttributeThatHasChanged, float Delta, FGameplayTagContainer RequiredModifierSourceTags, bool EvaluateWithBase, float CustomBase) {
    return 0.0f;
}

void UNG_AbilitySystemComponent::ClientHandleReplicatedGameplayEvent_Implementation(FNG_ReplicatedGameplayEventData Payload) {
}

void UNG_AbilitySystemComponent::CancelAbilitiesWithTags(const FGameplayTagContainer& WithTags, const FGameplayTagContainer& WithoutTags) {
}

TArray<FActiveGameplayEffectHandle> UNG_AbilitySystemComponent::BP_ApplyGameplayEffectSpecToTargetData(const FGameplayEffectSpecHandle& SpecHandle, FGameplayAbilityTargetDataHandle TargetData) {
    return TArray<FActiveGameplayEffectHandle>();
}

void UNG_AbilitySystemComponent::ApplyClientAuthorativeDamage(const FNG_AbilityDamageEvent& DamageEvent) {
}

void UNG_AbilitySystemComponent::AddGameplayCueLocal(const FGameplayTag GameplayCueTag, const FGameplayCueParameters& GameplayCueParameters) {
}

bool UNG_AbilitySystemComponent::ActivateAbilityByClass(TSubclassOf<UGameplayAbility> InAbilityToActivate, FGameplayAbilitySpecHandle& SpecHandle, bool bAllowRemoteActivation) {
    return false;
}

void UNG_AbilitySystemComponent::ActivateAbilitiesByTag(const FGameplayTagContainer& GameplayTagContainer, bool bAllowRemoteActivation, TArray<FGameplayAbilitySpecHandle>& ActivatedSpecHandles) {
}

void UNG_AbilitySystemComponent::GetLifetimeReplicatedProps(TArray<FLifetimeProperty>& OutLifetimeProps) const {
    Super::GetLifetimeReplicatedProps(OutLifetimeProps);
    
    DOREPLIFETIME(UNG_AbilitySystemComponent, ReplicatedEffectTagMap);
    DOREPLIFETIME(UNG_AbilitySystemComponent, DeathData);
}


