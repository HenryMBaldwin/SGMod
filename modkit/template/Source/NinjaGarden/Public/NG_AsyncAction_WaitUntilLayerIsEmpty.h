#pragma once
#include "CoreMinimal.h"
#include "Engine/CancellableAsyncAction.h"
#include "GameplayTagContainer.h"
#include "WaitUntilLayerIsEmptyAsyncDelegateDelegate.h"
#include "NG_AsyncAction_WaitUntilLayerIsEmpty.generated.h"

class APlayerController;
class UNG_AsyncAction_WaitUntilLayerIsEmpty;

UCLASS(Blueprintable)
class NINJAGARDEN_API UNG_AsyncAction_WaitUntilLayerIsEmpty : public UCancellableAsyncAction {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FWaitUntilLayerIsEmptyAsyncDelegate OnComplete;
    
    UNG_AsyncAction_WaitUntilLayerIsEmpty();

    UFUNCTION(BlueprintCallable, BlueprintCosmetic)
    static UNG_AsyncAction_WaitUntilLayerIsEmpty* WaitUntilLayerIsEmpty(APlayerController* OwningPlayer, FGameplayTag LayerName, bool InOnlyTriggerOnce);
    
};

