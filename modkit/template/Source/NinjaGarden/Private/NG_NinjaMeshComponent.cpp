#include "NG_NinjaMeshComponent.h"

UNG_NinjaMeshComponent::UNG_NinjaMeshComponent(const FObjectInitializer& ObjectInitializer) : Super(ObjectInitializer) {
    this->DynamicMaterial = NULL;
    this->TraceDistance = 2000.00f;
}


