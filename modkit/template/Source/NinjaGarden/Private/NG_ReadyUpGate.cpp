#include "NG_ReadyUpGate.h"

FNG_ReadyUpGate::FNG_ReadyUpGate() {
    this->MaxWaitDuration = 0.00f;
    this->MaxWaitDurationAfterFirstReady = 0.00f;
    this->IsActive = false;
    this->EndsAt = 0.00f;
}

