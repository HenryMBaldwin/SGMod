#pragma once
#include "CoreMinimal.h"
#include "Engine/CancellableAsyncAction.h"
#include "GameplayTagContainer.h"
#include "ENG_MessageMatch.h"
#include "NG_AsyncMessageDelegateDelegate.h"
#include "NG_AsyncAction_ListenForMessage.generated.h"

class UNG_AsyncAction_ListenForMessage;
class UObject;

UCLASS(Blueprintable)
class NINJAGARDEN_API UNG_AsyncAction_ListenForMessage : public UCancellableAsyncAction {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FNG_AsyncMessageDelegate OnMessageReceived;
    
    UNG_AsyncAction_ListenForMessage();

    UFUNCTION(BlueprintCallable, meta=(WorldContext="WorldContextObject"))
    static UNG_AsyncAction_ListenForMessage* ListenForMessages(UObject* WorldContextObject, FGameplayTag Channel, ENG_MessageMatch MatchType);
    
};

