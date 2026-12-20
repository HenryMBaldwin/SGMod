#pragma once
#include "CoreMinimal.h"
#include "GameplayEffectComponent.h"
#include "GameplayTagContainer.h"
#include "NG_ReplicatedEffectStackCountComponent.generated.h"

UCLASS(Blueprintable, CollapseCategories, EditInlineNew)
class NINJAGARDEN_API UNG_ReplicatedEffectStackCountComponent : public UGameplayEffectComponent {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FGameplayTag GameplayTag;
    
    UNG_ReplicatedEffectStackCountComponent();

};

