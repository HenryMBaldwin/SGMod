#pragma once
#include "CoreMinimal.h"
#include "Abilities/Async/AbilityAsync.h"
#include "ActiveGameplayEffectHandle.h"
#include "GameplayEffectTypes.h"
#include "GameplayEffectTypes.h"
#include "Abilities/GameplayAbilityTargetDataFilter.h"
#include "NG_AbilityTask_WaitActiveGameplayEffectAdded.generated.h"

class AActor;
class UNG_AbilityTask_WaitActiveGameplayEffectAdded;

UCLASS(Blueprintable)
class NINJAGARDEN_API UNG_AbilityTask_WaitActiveGameplayEffectAdded : public UAbilityAsync {
    GENERATED_BODY()
public:
    DECLARE_DYNAMIC_MULTICAST_DELEGATE_ThreeParams(FNG_OnActiveEffectAddedDelegate, AActor*, Source, FGameplayEffectSpecHandle, SpecHandle, FActiveGameplayEffectHandle, ActiveHandle);
    
    UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FNG_OnActiveEffectAddedDelegate OnAdded;
    
    UNG_AbilityTask_WaitActiveGameplayEffectAdded();

    UFUNCTION(BlueprintCallable)
    static UNG_AbilityTask_WaitActiveGameplayEffectAdded* WaitActiveGameplayEffectAddedToActor(AActor* TargetActor, const FGameplayTargetDataFilterHandle SourceFilter, FGameplayTagRequirements AssetTagRequirements, bool TriggerOnce);
    
};

