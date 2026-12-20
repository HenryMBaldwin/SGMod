#include "NG_GameInstance.h"
#include "NG_PlayerState.h"

UNG_GameInstance::UNG_GameInstance() {
    this->LevelData = NULL;
    this->FromTutorial = false;
    this->RunEndedWidget = NULL;
    this->BuildVersionWidget = NULL;
}

void UNG_GameInstance::ResetRunEndedWidgets() {
}

void UNG_GameInstance::HandleLevelPreLoad(FNG_LevelLoadingData CurrentLevel, FNG_LevelLoadingData NextLevel) {
}

void UNG_GameInstance::HandleLevelPostLoad(FNG_LevelLoadingData CurrentLevel) {
}

void UNG_GameInstance::HandleInvalidSessionAccepted() {
}

TArray<ANG_PlayerState*> UNG_GameInstance::GetPlayers() {
    return TArray<ANG_PlayerState*>();
}

void UNG_GameInstance::ForceCrash() {
}

void UNG_GameInstance::CreateRunEndedWidget() {
}


