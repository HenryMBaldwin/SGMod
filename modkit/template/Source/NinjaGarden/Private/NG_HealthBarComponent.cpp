#include "NG_HealthBarComponent.h"
#include "Engine/NetDriver.h"

UNG_HealthBarComponent::UNG_HealthBarComponent(const FObjectInitializer& ObjectInitializer) : Super(ObjectInitializer) {
    this->HealthBarWidget = NULL;
}

void UNG_HealthBarComponent::TryInitHealthBar() {
}

void UNG_HealthBarComponent::SetForceShow(bool InForceShow) {
}

void UNG_HealthBarComponent::OnOwnerTargetedByChanged(AActor* Owner, AActor* TargetedBy) {
}

void UNG_HealthBarComponent::HandlePlayerDamageReceived(FNG_DamageEvent& Damage) {
}


