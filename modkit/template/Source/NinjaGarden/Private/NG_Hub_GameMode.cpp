#include "NG_Hub_GameMode.h"

ANG_Hub_GameMode::ANG_Hub_GameMode(const FObjectInitializer& ObjectInitializer) : Super(ObjectInitializer) {
    this->IsOnlineGameMode = true;
    this->ReviveDelay = 5.00f;
}


