#include "NG_GetSummonInfoInstanceData.h"

FNG_GetSummonInfoInstanceData::FNG_GetSummonInfoInstanceData() {
    this->Actor = NULL;
    this->Instigator = NULL;
    this->DistanceToInstigator = 0.00f;
    this->InstigatorIsAlive = false;
    this->TickTime = 0.00f;
}

