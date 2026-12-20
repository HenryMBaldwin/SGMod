#include "NG_GlobalWindComponent.h"

UNG_GlobalWindComponent::UNG_GlobalWindComponent(const FObjectInitializer& ObjectInitializer) : Super(ObjectInitializer) {
    this->WindMaterialCollection = NULL;
}

void UNG_GlobalWindComponent::SetWindData(FNG_WindData NewWindData, bool DisableOverride) {
}

void UNG_GlobalWindComponent::SetOverrideWindData(FNG_WindData NewOverrideWindData) {
}

void UNG_GlobalWindComponent::ResetWindData() {
}

void UNG_GlobalWindComponent::OnLevelLoaded(FNG_LevelLoadingData CurrentLevel) {
}

FVector UNG_GlobalWindComponent::GetWindForce() const {
    return FVector{};
}

FNG_WindData UNG_GlobalWindComponent::GetWindData() {
    return FNG_WindData{};
}


