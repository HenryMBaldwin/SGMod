#pragma once
#include "CoreMinimal.h"
#include "Abilities/Tasks/AbilityTask.h"
#include "GameplayTagContainer.h"
#include "NG_WaitForGameplayEventDelegateDelegate.h"
#include "NG_WaitForGameplayEvent.generated.h"

class UGameplayAbility;
class UNG_WaitForGameplayEvent;

UCLASS(Blueprintable)
class NINJAGARDEN_API UNG_WaitForGameplayEvent : public UAbilityTask {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FNG_WaitForGameplayEventDelegate EventReceived;
    
private:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FGameplayTagContainer EventTags;
    
public:
    UNG_WaitForGameplayEvent();

    UFUNCTION(BlueprintCallable)
    static UNG_WaitForGameplayEvent* WaitForGameplayEvent(UGameplayAbility* OwningAbility, FName TaskInstanceName, FGameplayTagContainer NewEventTags);
    
};

