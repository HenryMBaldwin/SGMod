#include "NG_InitRunInfo.h"

FNG_InitRunInfo::FNG_InitRunInfo() {
    this->LevelIndex = 0;
    this->Domain = ENG_Domain::Majin;
    this->Awareness = 0;
    this->LoadLastRun = false;
    this->IsStarting = false;
    this->FromTutorial = false;
}

