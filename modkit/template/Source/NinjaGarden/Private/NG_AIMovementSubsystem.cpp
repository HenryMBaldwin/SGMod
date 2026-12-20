#include "NG_AIMovementSubsystem.h"
#include "Engine/NetDriver.h"
#include "NG_AI_MovingTarget.h"
#include "Engine/Blueprint.h"

UNG_AIMovementSubsystem::UNG_AIMovementSubsystem() {
}

void UNG_AIMovementSubsystem::ReturnMovingTarget(ANG_AI_MovingTarget* Target) {
}

void UNG_AIMovementSubsystem::OnWorldChanged(UWorld* OldWorld, UWorld* NewWorld) {
}

void UNG_AIMovementSubsystem::OnTargetOwnerDestroyed(AActor* Owner, TEnumAsByte<EEndPlayReason::Type> EndPlayReason) {
}

ANG_AI_MovingTarget* UNG_AIMovementSubsystem::GetMovingTarget(AActor* Owner) {
    return NULL;
}


