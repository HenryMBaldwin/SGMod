#pragma once
#include "CoreMinimal.h"
#include "Abilities/Tasks/AbilityTask.h"
#include "GameplayAbilitySpecHandle.h"
#include "WaitAbilityLevelUpDelegate.h"
#include "NG_WaitAbilityLevelUp.generated.h"

class UGameplayAbility;
class UNG_WaitAbilityLevelUp;

UCLASS(Blueprintable)
class NINJAGARDEN_API UNG_WaitAbilityLevelUp : public UAbilityTask {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FWaitAbilityLevelUp OnLevelUp;
    
    UNG_WaitAbilityLevelUp();

    UFUNCTION(BlueprintCallable)
    static UNG_WaitAbilityLevelUp* WaitAbilityLevelUp(UGameplayAbility* OwningAbility);
    
    UFUNCTION(BlueprintCallable)
    void OnAbilityLeveledUp(FGameplayAbilitySpecHandle Handle, int32 NewLevel);
    
};

