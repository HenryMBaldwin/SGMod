#include "NG_SharedAttributeComponent.h"
#include "Engine/NetDriver.h"

UNG_SharedAttributeComponent::UNG_SharedAttributeComponent(const FObjectInitializer& ObjectInitializer) : Super(ObjectInitializer) {
    this->AbilitySystemComponent = NULL;
    this->SharedAttributeSet = NULL;
}

bool UNG_SharedAttributeComponent::IsDeadOrDying() const {
    return false;
}

void UNG_SharedAttributeComponent::HandleDeathStateChanged(FNG_DeathStateStruct OldState, FNG_DeathStateStruct NewState) {
}

float UNG_SharedAttributeComponent::GetTimeDilation() const {
    return 0.0f;
}

float UNG_SharedAttributeComponent::GetSummonLifetimeMultiplier() const {
    return 0.0f;
}

float UNG_SharedAttributeComponent::GetSizeScale() const {
    return 0.0f;
}

float UNG_SharedAttributeComponent::GetMovementSpeed() const {
    return 0.0f;
}

float UNG_SharedAttributeComponent::GetMaxHealth() const {
    return 0.0f;
}

float UNG_SharedAttributeComponent::GetMaxFatigue() const {
    return 0.0f;
}

float UNG_SharedAttributeComponent::GetMaxEnergy() const {
    return 0.0f;
}

float UNG_SharedAttributeComponent::GetHealthRecoup() const {
    return 0.0f;
}

float UNG_SharedAttributeComponent::GetHealthNormalized() const {
    return 0.0f;
}

float UNG_SharedAttributeComponent::GetHealth() const {
    return 0.0f;
}

float UNG_SharedAttributeComponent::GetFatigueNormalized() const {
    return 0.0f;
}

float UNG_SharedAttributeComponent::GetFatigueArmor() const {
    return 0.0f;
}

float UNG_SharedAttributeComponent::GetFatigue() const {
    return 0.0f;
}

float UNG_SharedAttributeComponent::GetEnergyNormalized() const {
    return 0.0f;
}

float UNG_SharedAttributeComponent::GetEnergy() const {
    return 0.0f;
}

float UNG_SharedAttributeComponent::GetCooldownRate() const {
    return 0.0f;
}

float UNG_SharedAttributeComponent::GetBlood() const {
    return 0.0f;
}

UNG_SharedAttributeComponent* UNG_SharedAttributeComponent::FindSharedAttributeComponent(const AActor* Actor) {
    return NULL;
}

void UNG_SharedAttributeComponent::DamageSelfDestruct() {
}

void UNG_SharedAttributeComponent::ApplyDamage(float Damage) {
}


