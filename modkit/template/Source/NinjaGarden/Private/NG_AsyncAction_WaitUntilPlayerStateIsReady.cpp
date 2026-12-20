#include "NG_AsyncAction_WaitUntilPlayerStateIsReady.h"
#include "Engine/NetDriver.h"
#include "NG_PlayerState.h"
#include "GameFramework/PlayerController.h"
#include "UObject/Object.h"
#include "Blueprint/UserWidget.h"

UNG_AsyncAction_WaitUntilPlayerStateIsReady::UNG_AsyncAction_WaitUntilPlayerStateIsReady() {
    this->WorldContextObject = NULL;
    this->PlayerController = NULL;
    this->TriggerOnce = false;
}

UNG_AsyncAction_WaitUntilPlayerStateIsReady* UNG_AsyncAction_WaitUntilPlayerStateIsReady::WaitUntilPlayerStateIsReady(UObject* InWorldContextObject, APlayerController* NewPlayerController, bool NewTriggerOnce) {
    return NULL;
}

void UNG_AsyncAction_WaitUntilPlayerStateIsReady::HandleProgressionInitialized(ANG_PlayerState* PlayerState, bool IsInitalized) {
}

void UNG_AsyncAction_WaitUntilPlayerStateIsReady::HandleOwningWidgetDestruct(UUserWidget* Widget) {
}

void UNG_AsyncAction_WaitUntilPlayerStateIsReady::HandleOwnerEndPlay(AActor* ColliderOwner, TEnumAsByte<EEndPlayReason::Type> EndPlayReason) {
}

void UNG_AsyncAction_WaitUntilPlayerStateIsReady::HandleOnPlayerStateChanged(ANG_PlayerState* PlayerState) {
}


