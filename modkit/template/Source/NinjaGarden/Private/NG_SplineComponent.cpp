#include "NG_SplineComponent.h"

UNG_SplineComponent::UNG_SplineComponent(const FObjectInitializer& ObjectInitializer) : Super(ObjectInitializer) {
}

void UNG_SplineComponent::FindLocationAndKeyClosestToWorldLocation(const FVector& WorldLocation, FVector& Location, float& InputKey, TEnumAsByte<ESplineCoordinateSpace::Type> CoordinateSpace, float DeltaInputKey) const {
}

void UNG_SplineComponent::FindLocationAndDistanceClosestToWorldLocation(const FVector& WorldLocation, FVector& Location, float& Distance, TEnumAsByte<ESplineCoordinateSpace::Type> CoordinateSpace) const {
}


