#pragma once
#include "CoreMinimal.h"
#include "StateTreeTaskBase.h"
#include "NG_StateTreeRunEQSQueryTask.generated.h"

USTRUCT(BlueprintType)
struct NINJAGARDEN_API FNG_StateTreeRunEQSQueryTask : public FStateTreeTaskCommonBase {
    GENERATED_BODY()
public:
    FNG_StateTreeRunEQSQueryTask();
};

