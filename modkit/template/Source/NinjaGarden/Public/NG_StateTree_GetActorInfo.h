#pragma once
#include "CoreMinimal.h"
#include "StateTreeEvaluatorBase.h"
#include "NG_StateTree_GetActorInfo.generated.h"

USTRUCT(BlueprintType)
struct NINJAGARDEN_API FNG_StateTree_GetActorInfo : public FStateTreeEvaluatorCommonBase {
    GENERATED_BODY()
public:
    FNG_StateTree_GetActorInfo();
};

