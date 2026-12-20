#include "GetTargetInfoInstanceData.h"

FGetTargetInfoInstanceData::FGetTargetInfoInstanceData() {
    this->Actor = NULL;
    this->Target = NULL;
    this->bTargetIsInLineOfSight = false;
    this->DistanceToTarget = 0.00f;
    this->LocalDirectionAngleToTarget = 0.00f;
    this->LocalTargetHeadingDirection = 0.00f;
    this->TargetAcquisitionInterval = 0.00f;
    this->InfoUpdateInterval = 0.00f;
}

