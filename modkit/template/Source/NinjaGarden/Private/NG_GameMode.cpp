#include "NG_GameMode.h"
#include "NG_DebugHUD.h"
#include "NG_PlayerController.h"

ANG_GameMode::ANG_GameMode(const FObjectInitializer& ObjectInitializer) : Super(ObjectInitializer) {
    this->HUDClass = ANG_DebugHUD::StaticClass();
    this->bUseSeamlessTravel = true;
    this->MaxInactivePlayers = 6;
    this->InactivePlayerStateLifeSpan = 300.00f;
    this->IsOnlineGameMode = false;
}

void ANG_GameMode::UnstuckPlayer(ANG_PlayerController* Controller) {
}

void ANG_GameMode::StartTutorial(bool FirstTime) {
}

void ANG_GameMode::StartRun(FNG_InitRunInfo RunInfo) {
}

void ANG_GameMode::LoadRun() {
}

bool ANG_GameMode::HasAllClientsLoadedCurrentWorld() {
    return false;
}

void ANG_GameMode::HandleLevelPreLoad(FNG_LevelLoadingData InCurrentLevel, FNG_LevelLoadingData InNextLevel) {
}

void ANG_GameMode::HandleLevelPostLoad(FNG_LevelLoadingData LoadedLevel) {
}

bool ANG_GameMode::CanLoadRun() {
    return false;
}


