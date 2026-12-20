#include "GetActorInfoInstanceData.h"

FGetActorInfoInstanceData::FGetActorInfoInstanceData() {
    this->Actor = NULL;
    this->Health = 0.00f;
    this->HealthNormalized = 0.00f;
    this->Fatigue = 0.00f;
    this->FatigueNormalized = 0.00f;
    this->Energy = 0.00f;
    this->EnergyNormalized = 0.00f;
    this->TickTime = 0.00f;
    this->Owner = NULL;
    this->Instigator = NULL;
}

