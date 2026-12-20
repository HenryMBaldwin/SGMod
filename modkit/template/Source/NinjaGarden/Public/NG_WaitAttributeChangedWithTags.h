#pragma once
#include "CoreMinimal.h"
#include "Abilities/Async/AbilityAsync.h"
#include "AttributeSet.h"
#include "GameplayTagContainer.h"
#include "NG_WaitAttributeChangedWithTags.generated.h"

class AActor;
class UNG_WaitAttributeChangedWithTags;

UCLASS(Blueprintable)
class NINJAGARDEN_API UNG_WaitAttributeChangedWithTags : public UAbilityAsync {
    GENERATED_BODY()
public:
    DECLARE_DYNAMIC_MULTICAST_DELEGATE_ThreeParams(FAsyncWaitForAttributeChangedWithTagsDelegate, FGameplayAttribute, Attribute, float, NewValue, float, OldValue);
    
    UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FAsyncWaitForAttributeChangedWithTagsDelegate Changed;
    
    UNG_WaitAttributeChangedWithTags();

    UFUNCTION(BlueprintCallable)
    static UNG_WaitAttributeChangedWithTags* WaitForAttributeChangedWithTags(AActor* TargetActor, FGameplayAttribute Attribute, FGameplayTagContainer SourceTags, FGameplayTagContainer TargetTags, bool OnlyTriggerOnce, bool TriggerOnceOnActivation, bool EvaluateWithBase, float CustomBase);
    
};

