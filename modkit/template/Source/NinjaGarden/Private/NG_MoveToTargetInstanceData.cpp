#include "NG_MoveToTargetInstanceData.h"

FNG_MoveToTargetInstanceData::FNG_MoveToTargetInstanceData() {
    this->Actor = NULL;
    this->TargetOverride = NULL;
    this->AcceptanceRadius = 0.00f;
    this->MovementSpeedOverride = 0.00f;
    this->MaxDuration = 0.00f;
    this->MaxDurationRandomDeviation = 0.00f;
    this->FocusDistance = 0.00f;
    this->UseLineOfSight = false;
    this->ExitOnReachingTarget = false;
    this->FailureReason = ENG_MoveToFailure::NoValidPath;
    this->MovingTarget = NULL;
    this->MoveToTask = NULL;
}

