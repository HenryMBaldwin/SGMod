#pragma once
#include "CoreMinimal.h"
#include "GameplayTagContainer.h"
#include "StateTreeConditionBase.h"
#include "NG_StateTreeCondition_HasIncapacitatedTags.generated.h"

USTRUCT(BlueprintType)
struct NINJAGARDEN_API FNG_StateTreeCondition_HasIncapacitatedTags : public FStateTreeConditionCommonBase {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FGameplayTagContainer IncapacitatedTags;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    bool Invert;
    
    FNG_StateTreeCondition_HasIncapacitatedTags();
};

