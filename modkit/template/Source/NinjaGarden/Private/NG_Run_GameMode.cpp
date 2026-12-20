#include "NG_Run_GameMode.h"
#include "NG_NonPlayable_Character.h"

ANG_Run_GameMode::ANG_Run_GameMode(const FObjectInitializer& ObjectInitializer) : Super(ObjectInitializer) {
    this->IsOnlineGameMode = true;
    this->LevelIndex = 0;
    this->HasTriggeredBlacksmithEvent = false;
    this->ExitDuration = 30.00f;
    this->FromTutorial = false;
    this->Run_GameState = NULL;
}

void ANG_Run_GameMode::LevelCompleted() {
}

void ANG_Run_GameMode::HandleNPCDeath(ANG_NonPlayable_Character* NPC) {
}

void ANG_Run_GameMode::HandleLevelHidden() {
}

void ANG_Run_GameMode::EndRun(ENG_VictoryState VictoryState) {
}

void ANG_Run_GameMode::CheckIfReadyToStart() {
}


