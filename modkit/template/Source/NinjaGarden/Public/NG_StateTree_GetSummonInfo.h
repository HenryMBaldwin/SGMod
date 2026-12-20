#pragma once
#include "CoreMinimal.h"
#include "StateTreeEvaluatorBase.h"
#include "NG_StateTree_GetSummonInfo.generated.h"

USTRUCT(BlueprintType)
struct NINJAGARDEN_API FNG_StateTree_GetSummonInfo : public FStateTreeEvaluatorCommonBase {
    GENERATED_BODY()
public:
    FNG_StateTree_GetSummonInfo();
};

