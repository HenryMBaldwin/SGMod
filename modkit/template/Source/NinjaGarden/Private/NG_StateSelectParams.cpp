#include "NG_StateSelectParams.h"

FNG_StateSelectParams::FNG_StateSelectParams() {
    this->Weight = 0.00f;
    this->MinPhase = 0;
    this->MaxPhase = 0;
    this->MinRange = 0.00f;
    this->MaxRange = 0.00f;
    this->LineOfSightCheck = ENG_StateSelectVisibility::Ignore;
    this->DirectionForward = 0.00f;
    this->DirectionRange = 0.00f;
}

