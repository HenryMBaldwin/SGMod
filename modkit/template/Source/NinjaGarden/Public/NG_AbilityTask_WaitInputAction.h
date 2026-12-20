#pragma once
#include "CoreMinimal.h"
#include "InputTriggers.h"
#include "Abilities/Tasks/AbilityTask.h"
#include "NG_InputTriggerDelegateDelegate.h"
#include "NG_AbilityTask_WaitInputAction.generated.h"

class UGameplayAbility;
class UInputAction;
class UNG_AbilityTask_WaitInputAction;

UCLASS(Blueprintable)
class NINJAGARDEN_API UNG_AbilityTask_WaitInputAction : public UAbilityTask {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FNG_InputTriggerDelegate OnTrigger;
    
protected:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    UInputAction* InputAction;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    bool bTriggerOnce;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    ETriggerEvent InputEvent;
    
public:
    UNG_AbilityTask_WaitInputAction();

    UFUNCTION(BlueprintCallable)
    void RemoveInputBinding();
    
    UFUNCTION(BlueprintCallable)
    void OnTriggerCallback();
    
    UFUNCTION(BlueprintCallable)
    static UNG_AbilityTask_WaitInputAction* AbilityTask_WaitInputAction(UGameplayAbility* OwningAbility, UInputAction* InInputAction, bool bInTriggerOnce, ETriggerEvent InInputEvent);
    
};

