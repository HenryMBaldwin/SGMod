#include "NG_GameplayAbility.h"
#include "Templates/SubclassOf.h"
#include "Engine/NetDriver.h"
#include "NG_Character.h"
#include "GameplayEffect.h"
#include "NG_AbilitySystemComponent.h"

UNG_GameplayAbility::UNG_GameplayAbility() {
    this->InstancingPolicy = EGameplayAbilityInstancingPolicy::InstancedPerActor;
    this->ShowNumeric = false;
    this->Numeric = 0;
    this->ActivationPolicy = ENG_AbilityActivationPolicy::WhileInputActive;
    this->EnergyCost = -1.00f;
    this->Charges = 1;
    this->Cooldown = 0.00f;
    this->AbilityFatigueReceivedMultiplier = 1.00f;
    this->ClientActivatedAbilityAt = 0.00f;
    this->ActivatedAbilityAt = 0.00f;
}

void UNG_GameplayAbility::RegisterAbilityHit(FNG_AbilityHit& AbilityHit) {
}





void UNG_GameplayAbility::K2_CommitOrEndAbility(ENG_CommitOrEnd& Branches) {
}

TArray<FActiveGameplayEffectHandle> UNG_GameplayAbility::K2_ApplyGameplayEffectToFilteredTarget(const FGameplayAbilityTargetDataHandle& TargetData, const TSubclassOf<UGameplayEffect> GameplayEffectClass, const bool HostileTargets, const bool FriendlyTargets, const bool NeutralTargets, const TEnumAsByte<ETargetDataFilterSelf::Type> SelfFilter, const int32 GameplayEffectLevel, const int32 Stacks) {
    return TArray<FActiveGameplayEffectHandle>();
}

TArray<FActiveGameplayEffectHandle> UNG_GameplayAbility::K2_ApplyGameplayEffectSpecToFilteredTarget(const FGameplayEffectSpecHandle& EffectSpecHandle, const FGameplayAbilityTargetDataHandle& TargetData, const bool HostileTargets, const bool FriendlyTargets, const bool NeutralTargets, TEnumAsByte<ETargetDataFilterSelf::Type> SelfFilter) {
    return TArray<FActiveGameplayEffectHandle>();
}

int32 UNG_GameplayAbility::GetRemainingChargesForActor(AActor* Actor, FGameplayTag InCooldownTag, TSubclassOf<UNG_GameplayAbility> AbilityClass) {
    return 0;
}

ANG_Character* UNG_GameplayAbility::GetNGCharacter() const {
    return NULL;
}

int32 UNG_GameplayAbility::GetMaxChargesForActor(AActor* Actor, TSubclassOf<UNG_GameplayAbility> AbilityClass) {
    return 0;
}

FActiveGameplayEffectHandle UNG_GameplayAbility::GetGrantedByActiveGameplayEffectHandle() const {
    return FActiveGameplayEffectHandle{};
}

float UNG_GameplayAbility::GetCooldown_Implementation() const {
    return 0.0f;
}

float UNG_GameplayAbility::GetBaseEnergyCost_Implementation(AActor* AvatarActor) const {
    return 0.0f;
}

ANG_Character* UNG_GameplayAbility::GetAvatarAsCharacter(ENG_IsValid& Branches) {
    return NULL;
}

FGameplayTagContainer UNG_GameplayAbility::GetActivationOwnedTags() {
    return FGameplayTagContainer{};
}

FGameplayTagContainer UNG_GameplayAbility::GetAbilityTags() {
    return FGameplayTagContainer{};
}

UNG_AbilitySystemComponent* UNG_GameplayAbility::GetAbilitySystemComponent() const {
    return NULL;
}

FGameplayAbilitySpecHandle UNG_GameplayAbility::GetAbilityHandle() const {
    return FGameplayAbilitySpecHandle{};
}

UNG_GameplayAbility* UNG_GameplayAbility::GetAbilityCDO() const {
    return NULL;
}

bool UNG_GameplayAbility::EffectCausedByThisAbilityClass(const FGameplayEffectContextHandle& EffectContext) const {
    return false;
}

void UNG_GameplayAbility::ClearDynamicTags() {
}

bool UNG_GameplayAbility::ApplyAbilityEnergyCost(float BaseEnergyCost) {
    return false;
}

void UNG_GameplayAbility::AddSingleActivationOwnedTags(FGameplayTagContainer TagContainer) {
}

FGameplayAbilityTargetDataHandle UNG_GameplayAbility::AbilityTargetDataFromOwner() {
    return FGameplayAbilityTargetDataHandle{};
}


