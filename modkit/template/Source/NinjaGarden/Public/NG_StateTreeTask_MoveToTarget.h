#pragma once
#include "CoreMinimal.h"
#include "StateTreeTaskBase.h"
#include "NG_StateTreeTask_MoveToTarget.generated.h"

USTRUCT(BlueprintType)
struct NINJAGARDEN_API FNG_StateTreeTask_MoveToTarget : public FStateTreeTaskCommonBase {
    GENERATED_BODY()
public:
    FNG_StateTreeTask_MoveToTarget();
};

