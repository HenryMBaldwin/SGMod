#include "NG_CameraArmComponent.h"

UNG_CameraArmComponent::UNG_CameraArmComponent(const FObjectInitializer& ObjectInitializer) : Super(ObjectInitializer) {
    this->bAutoActivate = true;
    this->TargetArmLength = 285.00f;
    this->SprintLocationAddedOffset = 85.00f;
    this->SprintCameraLocationInterpSpeed = 2.00f;
    this->ProbeSize = 25.00f;
    this->ProbeChannel = ECC_Camera;
    this->bDoCollisionTest = true;
    this->bDrawDebugLagMarkers = false;
    this->CameraLagSpeed_Horizontal = 4.00f;
    this->CameraLagSpeed_Vertical = 10.00f;
    this->CameraRotationLagSpeed = 7.50f;
    this->CameraLagMaxTimeStep = 0.02f;
    this->CameraLagMaxDistance = 120.00f;
    this->bClampToMaxPhysicsDeltaTime = false;
}

bool UNG_CameraArmComponent::IsCollisionFixApplied() const {
    return false;
}

FVector UNG_CameraArmComponent::GetUnfixedCameraPosition() const {
    return FVector{};
}

FRotator UNG_CameraArmComponent::GetTargetRotation(float DeltaTime) {
    return FRotator{};
}


