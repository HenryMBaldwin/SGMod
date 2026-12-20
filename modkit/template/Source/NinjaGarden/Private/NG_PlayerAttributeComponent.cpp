#include "NG_PlayerAttributeComponent.h"
#include "Engine/NetDriver.h"

UNG_PlayerAttributeComponent::UNG_PlayerAttributeComponent(const FObjectInitializer& ObjectInitializer) : Super(ObjectInitializer) {
    this->PlayerAttributeSet = NULL;
}

float UNG_PlayerAttributeComponent::GetUtilityExtraCharges() const {
    return 0.0f;
}

int32 UNG_PlayerAttributeComponent::GetUtilityBaseLevel() const {
    return 0;
}

float UNG_PlayerAttributeComponent::GetSwiftness() const {
    return 0.0f;
}

float UNG_PlayerAttributeComponent::GetStrength() const {
    return 0.0f;
}

float UNG_PlayerAttributeComponent::GetStamina() const {
    return 0.0f;
}

float UNG_PlayerAttributeComponent::GetSpecialExtraCharges() const {
    return 0.0f;
}

float UNG_PlayerAttributeComponent::GetSecondaryExtraCharges() const {
    return 0.0f;
}

float UNG_PlayerAttributeComponent::GetRotationRate() const {
    return 0.0f;
}

float UNG_PlayerAttributeComponent::GetResilience() const {
    return 0.0f;
}

int32 UNG_PlayerAttributeComponent::GetPrimaryAttackComboOffset() const {
    return 0;
}

FNG_PlayerStats UNG_PlayerAttributeComponent::GetPlayerStats() {
    return FNG_PlayerStats{};
}

float UNG_PlayerAttributeComponent::GetMovementExtraCharges() const {
    return 0.0f;
}

float UNG_PlayerAttributeComponent::GetLuck() const {
    return 0.0f;
}

float UNG_PlayerAttributeComponent::GetIntelligence() const {
    return 0.0f;
}

float UNG_PlayerAttributeComponent::GetHealingExtraCharges() const {
    return 0.0f;
}

float UNG_PlayerAttributeComponent::GetFinesse() const {
    return 0.0f;
}

float UNG_PlayerAttributeComponent::GetFaith() const {
    return 0.0f;
}

float UNG_PlayerAttributeComponent::GetBloodReceivedScalar() const {
    return 0.0f;
}

UNG_PlayerAttributeComponent* UNG_PlayerAttributeComponent::FindPlayerAttributeComponent(const AActor* Actor) {
    return NULL;
}


