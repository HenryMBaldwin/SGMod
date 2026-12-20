#include "NG_CharacterMovementComponent.h"

UNG_CharacterMovementComponent::UNG_CharacterMovementComponent(const FObjectInitializer& ObjectInitializer) : Super(ObjectInitializer) {
    this->bEnablePhysicsInteraction = false;
    this->FallingAttackAirControl = 0.05f;
    this->TurnValue = 0.00f;
    this->TurnValueInterpSpeed = 1.00f;
    this->GroundTraceDistance = 100000.00f;
    this->MaxTotalVelocityFromImparted = 800.00f;
}

void UNG_CharacterMovementComponent::HandleGainedOrLostFallingAbility(FGameplayTag Tag, int32 StackCount) {
}

void UNG_CharacterMovementComponent::HandleGainedOrLostAbilityTypeActive(FGameplayTag Tag, int32 StackCount) {
}

FNG_CharacterGroundInfo UNG_CharacterMovementComponent::GetGroundInfo() {
    return FNG_CharacterGroundInfo{};
}


