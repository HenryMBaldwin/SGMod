#include "NG_RunInfo.h"

FNG_RunInfo::FNG_RunInfo() {
    this->RunState = ENG_RunState::WaitingToStart;
    this->VictoryState = ENG_VictoryState::Undecided;
    this->Domain = ENG_Domain::Majin;
    this->StartedAt = 0.00f;
    this->EndedAt = 0.00f;
    this->SavedAt = 0.00f;
}

