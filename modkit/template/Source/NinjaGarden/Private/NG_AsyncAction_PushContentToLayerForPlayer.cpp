#include "NG_AsyncAction_PushContentToLayerForPlayer.h"
#include "GameFramework/PlayerController.h"
#include "CommonActivatableWidget.h"
#include "UObject/Object.h"

UNG_AsyncAction_PushContentToLayerForPlayer::UNG_AsyncAction_PushContentToLayerForPlayer() {
    this->Instigator = NULL;
}

UNG_AsyncAction_PushContentToLayerForPlayer* UNG_AsyncAction_PushContentToLayerForPlayer::PushContentToLayerForPlayer(APlayerController* OwningPlayer, TSoftClassPtr<UCommonActivatableWidget> WidgetClass, FGameplayTag LayerName, bool bSuspendInputUntilComplete, UObject* NewInstigator, FGameplayTagContainer OnInitTags) {
    return NULL;
}


