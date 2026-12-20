#pragma once
#include "CoreMinimal.h"
#include "Engine/CancellableAsyncAction.h"
#include "Engine/EngineTypes.h"
#include "NG_OnPlayerStateReadyDelegate.h"
#include "NG_AsyncAction_WaitUntilPlayerStateIsReady.generated.h"

class AActor;
class ANG_PlayerController;
class ANG_PlayerState;
class APlayerController;
class UNG_AsyncAction_WaitUntilPlayerStateIsReady;
class UObject;
class UUserWidget;

UCLASS(Blueprintable)
class NINJAGARDEN_API UNG_AsyncAction_WaitUntilPlayerStateIsReady : public UCancellableAsyncAction {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FNG_OnPlayerStateReady OnPlayerStateReady;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Transient, meta=(AllowPrivateAccess=true))
    UObject* WorldContextObject;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Transient, meta=(AllowPrivateAccess=true))
    ANG_PlayerController* PlayerController;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Transient, meta=(AllowPrivateAccess=true))
    TWeakObjectPtr<ANG_PlayerState> CachedPlayerState;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Transient, meta=(AllowPrivateAccess=true))
    bool TriggerOnce;
    
    UNG_AsyncAction_WaitUntilPlayerStateIsReady();

    UFUNCTION(BlueprintCallable, BlueprintCosmetic, meta=(WorldContext="InWorldContextObject"))
    static UNG_AsyncAction_WaitUntilPlayerStateIsReady* WaitUntilPlayerStateIsReady(UObject* InWorldContextObject, APlayerController* NewPlayerController, bool NewTriggerOnce);
    
    UFUNCTION(BlueprintCallable)
    void HandleProgressionInitialized(ANG_PlayerState* PlayerState, bool IsInitalized);
    
    UFUNCTION(BlueprintCallable)
    void HandleOwningWidgetDestruct(UUserWidget* Widget);
    
    UFUNCTION(BlueprintCallable)
    void HandleOwnerEndPlay(AActor* ColliderOwner, TEnumAsByte<EEndPlayReason::Type> EndPlayReason);
    
    UFUNCTION(BlueprintCallable)
    void HandleOnPlayerStateChanged(ANG_PlayerState* PlayerState);
    
};

