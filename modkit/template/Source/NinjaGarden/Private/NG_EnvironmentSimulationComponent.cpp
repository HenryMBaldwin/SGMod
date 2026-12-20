#include "NG_EnvironmentSimulationComponent.h"

UNG_EnvironmentSimulationComponent::UNG_EnvironmentSimulationComponent(const FObjectInitializer& ObjectInitializer) : Super(ObjectInitializer) {
    this->DefaultBrushSize = 0.06f;
    this->bIsEnabled = false;
    this->TrackingDistance = 2500.00f;
}


