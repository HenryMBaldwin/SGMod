#pragma once
#include "CoreMinimal.h"
#include "Abilities/Tasks/AbilityTask.h"
#include "WaitForReceiveFatigueDelegateDelegate.h"
#include "NG_WaitForReceiveFatigue.generated.h"

class AActor;
class UGameplayAbility;
class UNG_SharedAttributeComponent;
class UNG_WaitForReceiveFatigue;

UCLASS(Blueprintable)
class NINJAGARDEN_API UNG_WaitForReceiveFatigue : public UAbilityTask {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FWaitForReceiveFatigueDelegate OnFatigue;
    
    UNG_WaitForReceiveFatigue();

    UFUNCTION(BlueprintCallable)
    static UNG_WaitForReceiveFatigue* WaitForReceiveFatigue(UGameplayAbility* OwningAbility);
    
    UFUNCTION(BlueprintCallable)
    void OnFatigueChanged(UNG_SharedAttributeComponent* SharedAttributeComponent, float OldValue, float NewValue, AActor* Instigator);
    
};

