#pragma once
#include "CoreMinimal.h"
#include "Engine/CancellableAsyncAction.h"
#include "GameplayTagContainer.h"
#include "GameplayTagContainer.h"
#include "PushContentToLayerForPlayerAsyncDelegateDelegate.h"
#include "NG_AsyncAction_PushContentToLayerForPlayer.generated.h"

class APlayerController;
class UCommonActivatableWidget;
class UNG_AsyncAction_PushContentToLayerForPlayer;
class UObject;

UCLASS(Blueprintable)
class NINJAGARDEN_API UNG_AsyncAction_PushContentToLayerForPlayer : public UCancellableAsyncAction {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FPushContentToLayerForPlayerAsyncDelegate BeforePush;
    
    UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FPushContentToLayerForPlayerAsyncDelegate AfterPush;
    
private:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    UObject* Instigator;
    
public:
    UNG_AsyncAction_PushContentToLayerForPlayer();

    UFUNCTION(BlueprintCallable, BlueprintCosmetic)
    static UNG_AsyncAction_PushContentToLayerForPlayer* PushContentToLayerForPlayer(APlayerController* OwningPlayer, TSoftClassPtr<UCommonActivatableWidget> WidgetClass, FGameplayTag LayerName, bool bSuspendInputUntilComplete, UObject* NewInstigator, FGameplayTagContainer OnInitTags);
    
};

