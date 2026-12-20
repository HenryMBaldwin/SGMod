#include "NG_AnimInstance_EnvironmentalChar.h"

UNG_AnimInstance_EnvironmentalChar::UNG_AnimInstance_EnvironmentalChar() {
    this->RootMotionMode = ERootMotionMode::NoRootMotionExtraction;
    this->PlayCower = false;
    this->PlayInitToIdle = false;
    this->ReturnToInit = false;
    this->PlayIdleToInit = false;
    this->InitSequence = NULL;
    this->InitToIdleSequence = NULL;
    this->IdleSequence = NULL;
    this->IdleToInitSequence = NULL;
    this->CowerSequence = NULL;
}


