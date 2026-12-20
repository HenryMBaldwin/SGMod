#pragma once
#include "CoreMinimal.h"
#include "Abilities/Tasks/AbilityTask.h"
#include "WaitForReceiveDamageDelegateDelegate.h"
#include "NG_WaitForReceiveDamage.generated.h"

class AActor;
class UGameplayAbility;
class UNG_SharedAttributeComponent;
class UNG_WaitForReceiveDamage;

UCLASS(Blueprintable)
class NINJAGARDEN_API UNG_WaitForReceiveDamage : public UAbilityTask {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FWaitForReceiveDamageDelegate OnDamage;
    
    UNG_WaitForReceiveDamage();

    UFUNCTION(BlueprintCallable)
    static UNG_WaitForReceiveDamage* WaitForReceiveDamage(UGameplayAbility* OwningAbility);
    
    UFUNCTION(BlueprintCallable)
    void OnHealthChanged(UNG_SharedAttributeComponent* SharedAttributeComponent, float OldValue, float NewValue, AActor* Instigator);
    
};

