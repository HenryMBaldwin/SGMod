#pragma once
#include "CoreMinimal.h"
#include "Abilities/Tasks/AbilityTask.h"
#include "GameplayTagContainer.h"
#include "NG_WaitReplicatedGameplayEventDelegateDelegate.h"
#include "NG_AbilityTask_WaitReplicatedClientGameplayEvent.generated.h"

class AActor;
class UGameplayAbility;
class UNG_AbilitySystemComponent;
class UNG_AbilityTask_WaitReplicatedClientGameplayEvent;

UCLASS(Blueprintable)
class NINJAGARDEN_API UNG_AbilityTask_WaitReplicatedClientGameplayEvent : public UAbilityTask {
    GENERATED_BODY()
public:
private:
    UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FNG_WaitReplicatedGameplayEventDelegate EventReceived;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
    UNG_AbilitySystemComponent* OptionalExternalTarget;
    
public:
    UNG_AbilityTask_WaitReplicatedClientGameplayEvent();

private:
    UFUNCTION(BlueprintCallable)
    static UNG_AbilityTask_WaitReplicatedClientGameplayEvent* WaitReplicatedClientGameplayEvent(UGameplayAbility* OwningAbility, FGameplayTag EventTag, AActor* NewOptionalExternalTarget, bool OnlyTriggerOnce);
    
};

