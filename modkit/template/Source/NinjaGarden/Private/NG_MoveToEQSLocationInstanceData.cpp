#include "NG_MoveToEQSLocationInstanceData.h"

FNG_MoveToEQSLocationInstanceData::FNG_MoveToEQSLocationInstanceData() {
    this->Actor = NULL;
    this->QueryTemplate = NULL;
    this->QueryInterval = 0.00f;
    this->StopMovementOnFinish = false;
    this->MovementSpeedOverride = 0.00f;
    this->MaxDuration = 0.00f;
    this->MaxDurationRandomDeviation = 0.00f;
    this->AcceptableRadius = 0.00f;
    this->FilterClass = NULL;
    this->bAllowStrafe = false;
    this->bRequireNavigableEndLocation = false;
    this->bProjectGoalLocation = false;
    this->bReachTestIncludesAgentRadius = false;
    this->bRunForever = false;
    this->MoveToTask = NULL;
    this->FailureReason = ENG_MoveToFailure::NoValidPath;
}

