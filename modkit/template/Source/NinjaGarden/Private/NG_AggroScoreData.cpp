#include "NG_AggroScoreData.h"

FNG_AggroScoreData::FNG_AggroScoreData() {
    this->Distance = 0.00f;
    this->Damage = 0.00f;
    this->Swap = 0.00f;
    this->Dynamic = 0.00f;
    this->LastLoSAt = 0.00f;
    this->IsValidTarget = false;
    this->CurrentScore = 0.00f;
}

