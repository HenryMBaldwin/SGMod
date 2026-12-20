#include "NG_AI_MovingTarget.h"

ANG_AI_MovingTarget::ANG_AI_MovingTarget(const FObjectInitializer& ObjectInitializer) : Super(ObjectInitializer) {
    this->MovementInterpSpeed = 10.00f;
    this->InstantTeleportDistance = 500.00f;
}

void ANG_AI_MovingTarget::SetTargetLocation(const FVector& Location) {
}


