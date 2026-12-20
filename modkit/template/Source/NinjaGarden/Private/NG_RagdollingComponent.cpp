#include "NG_RagdollingComponent.h"

UNG_RagdollingComponent::UNG_RagdollingComponent(const FObjectInitializer& ObjectInitializer) : Super(ObjectInitializer) {
    this->bIsEnabled = true;
    this->RagdollDuration = 12.00f;
    this->DeathImpulseForce = 30000.00f;
}

void UNG_RagdollingComponent::Suspend() {
}

void UNG_RagdollingComponent::ForceBoneTransformsTick() {
}


