#include "NG_AsyncAction_WaitUntilAllPlayerStatesReady.h"
#include "Engine/NetDriver.h"
#include "NG_PlayerState.h"
#include "UObject/Object.h"

UNG_AsyncAction_WaitUntilAllPlayerStatesReady::UNG_AsyncAction_WaitUntilAllPlayerStatesReady() {
    this->WorldContextObject = NULL;
    this->TriggerOnce = false;
}

UNG_AsyncAction_WaitUntilAllPlayerStatesReady* UNG_AsyncAction_WaitUntilAllPlayerStatesReady::WaitUntilAllPlayerStatesReady(UObject* InWorldContextObject, bool NewTriggerOnce) {
    return NULL;
}

void UNG_AsyncAction_WaitUntilAllPlayerStatesReady::HandleProgressionInitialized(ANG_PlayerState* PlayerState, bool bIsInitialized) {
}

void UNG_AsyncAction_WaitUntilAllPlayerStatesReady::HandlePlayerStateAdded(const ANG_PlayerState* AddedPlayer, const TArray<ANG_PlayerState*>& Players) {
}

void UNG_AsyncAction_WaitUntilAllPlayerStatesReady::HandleOwnerEndPlay(AActor* Actor, TEnumAsByte<EEndPlayReason::Type> EndPlayReason) {
}


