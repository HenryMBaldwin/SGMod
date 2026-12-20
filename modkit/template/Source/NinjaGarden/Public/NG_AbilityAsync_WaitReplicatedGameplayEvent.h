#pragma once
#include "CoreMinimal.h"
#include "Abilities/Async/AbilityAsync.h"
#include "GameplayTagContainer.h"
#include "NG_ReplicatedGameplayEventData.h"
#include "NG_AbilityAsync_WaitReplicatedGameplayEvent.generated.h"

class AActor;
class UNG_AbilityAsync_WaitReplicatedGameplayEvent;

UCLASS(Blueprintable)
class NINJAGARDEN_API UNG_AbilityAsync_WaitReplicatedGameplayEvent : public UAbilityAsync {
    GENERATED_BODY()
public:
    DECLARE_DYNAMIC_MULTICAST_DELEGATE_OneParam(FNG_ReplicatedGameplayEventReceivedDelegate, FNG_ReplicatedGameplayEventData, Payload);
    
    UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FNG_ReplicatedGameplayEventReceivedDelegate EventReceived;
    
    UNG_AbilityAsync_WaitReplicatedGameplayEvent();

    UFUNCTION(BlueprintCallable)
    static UNG_AbilityAsync_WaitReplicatedGameplayEvent* WaitReplicatedGameplayEventToActor(AActor* TargetActor, FGameplayTag EventTag, bool OnlyTriggerOnce);
    
};

