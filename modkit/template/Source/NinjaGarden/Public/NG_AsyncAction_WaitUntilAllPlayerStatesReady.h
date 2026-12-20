#pragma once
#include "CoreMinimal.h"
#include "Kismet/BlueprintAsyncActionBase.h"
#include "Engine/EngineTypes.h"
#include "NG_AsyncAction_WaitUntilAllPlayerStatesReady.generated.h"

class AActor;
class ANG_PlayerState;
class UNG_AsyncAction_WaitUntilAllPlayerStatesReady;
class UObject;

UCLASS(Blueprintable)
class NINJAGARDEN_API UNG_AsyncAction_WaitUntilAllPlayerStatesReady : public UBlueprintAsyncActionBase {
    GENERATED_BODY()
public:
    DECLARE_DYNAMIC_MULTICAST_DELEGATE(FOnAllPlayerStatesReady);
    
    UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FOnAllPlayerStatesReady OnAllReady;
    
private:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    UObject* WorldContextObject;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    bool TriggerOnce;
    
public:
    UNG_AsyncAction_WaitUntilAllPlayerStatesReady();

    UFUNCTION(BlueprintCallable, meta=(WorldContext="InWorldContextObject"))
    static UNG_AsyncAction_WaitUntilAllPlayerStatesReady* WaitUntilAllPlayerStatesReady(UObject* InWorldContextObject, bool NewTriggerOnce);
    
private:
    UFUNCTION(BlueprintCallable)
    void HandleProgressionInitialized(ANG_PlayerState* PlayerState, bool bIsInitialized);
    
    UFUNCTION(BlueprintCallable)
    void HandlePlayerStateAdded(const ANG_PlayerState* AddedPlayer, const TArray<ANG_PlayerState*>& Players);
    
    UFUNCTION(BlueprintCallable)
    void HandleOwnerEndPlay(AActor* Actor, TEnumAsByte<EEndPlayReason::Type> EndPlayReason);
    
};

