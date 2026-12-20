#pragma once
#include "CoreMinimal.h"
#include "Abilities/Tasks/AbilityTask_WaitTargetData.h"
#include "Abilities/GameplayAbilityTargetTypes.h"
#include "Templates/SubclassOf.h"
#include "NG_AbilityTask_WaitTargetData.generated.h"

class AGameplayAbilityTargetActor;
class UGameplayAbility;
class UNG_AbilityTask_WaitTargetData;

UCLASS(Blueprintable)
class NINJAGARDEN_API UNG_AbilityTask_WaitTargetData : public UAbilityTask_WaitTargetData {
    GENERATED_BODY()
public:
    UNG_AbilityTask_WaitTargetData();

    UFUNCTION(BlueprintCallable)
    static UNG_AbilityTask_WaitTargetData* NG_WaitTargetDataUsingActor(UGameplayAbility* OwningAbility, FName TaskInstanceName, TEnumAsByte<EGameplayTargetingConfirmation::Type> ConfirmationType, AGameplayAbilityTargetActor* InTargetActor);
    
    UFUNCTION(BlueprintCallable)
    static UNG_AbilityTask_WaitTargetData* NG_WaitTargetData(UGameplayAbility* OwningAbility, FName TaskInstanceName, TEnumAsByte<EGameplayTargetingConfirmation::Type> ConfirmationType, TSubclassOf<AGameplayAbilityTargetActor> Class);
    
    UFUNCTION(BlueprintCallable)
    void ExternalConfirm(bool bEndTask);
    
    UFUNCTION(BlueprintCallable)
    void ExternalCancel();
    
};

