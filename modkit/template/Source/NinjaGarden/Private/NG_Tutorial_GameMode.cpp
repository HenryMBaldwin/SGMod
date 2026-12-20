#include "NG_Tutorial_GameMode.h"

ANG_Tutorial_GameMode::ANG_Tutorial_GameMode(const FObjectInitializer& ObjectInitializer) : Super(ObjectInitializer) {
    this->IsOnlineGameMode = true;
    this->FirstTime = false;
}

void ANG_Tutorial_GameMode::ExitTutorial() {
}


