#include "NG_LevelDataStruct.h"

FNG_LevelDataStruct::FNG_LevelDataStruct() {
    this->Type = ENG_LevelType::Default;
    this->Domain = ENG_Domain::Majin;
    this->DomainIndex = 0;
    this->bIsFinalLevel = false;
    this->Weight = 0.00f;
    this->FluidSimPreset = NULL;
}

