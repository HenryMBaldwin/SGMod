#include "NG_GameMode_Startup.h"

ANG_GameMode_Startup::ANG_GameMode_Startup(const FObjectInitializer& ObjectInitializer) : Super(ObjectInitializer) {
    this->HUDClass = NULL;
    this->DefaultPawnClass = NULL;
    this->SpectatorClass = NULL;
    this->ReplaySpectatorPlayerControllerClass = NULL;
    this->ServerStatReplicatorClass = NULL;
    this->bPauseable = false;
}


