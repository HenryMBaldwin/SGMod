#include "NG_LoadingScreenSettings.h"

UNG_LoadingScreenSettings::UNG_LoadingScreenSettings() {
    this->LoadingScreenZOrder = 1000;
    this->HoldLoadingScreenAdditionalSecs = 2.00f;
    this->LoadingScreenHeartbeatHangDuration = 0.00f;
    this->bShowLoadingScreenInEditor = false;
    this->Tips.AddDefaulted(5);
}

float UNG_LoadingScreenSettings::GetHoldLoadingScreenAdditionalSecs() {
    return 0.0f;
}

TArray<FNG_LoadingScreenTipItem> UNG_LoadingScreenSettings::GetFilteredLoadingScreenTips() {
    return TArray<FNG_LoadingScreenTipItem>();
}


