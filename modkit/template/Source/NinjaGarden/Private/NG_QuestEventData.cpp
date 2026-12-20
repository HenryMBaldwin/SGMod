#include "NG_QuestEventData.h"

FNG_QuestEventData::FNG_QuestEventData() {
    this->RequiredValue = 0;
    this->MinLevelIndex = 0;
    this->MaxLevelIndex = 0;
    this->bTriggerOnMissingProgressionTag = false;
    this->Weight = 0.00f;
}

