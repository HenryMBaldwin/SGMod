#pragma once
#include "CoreMinimal.h"
#include "StateTreeTaskBase.h"
#include "NG_SelectRandomState_Task.generated.h"

USTRUCT(BlueprintType)
struct NINJAGARDEN_API FNG_SelectRandomState_Task : public FStateTreeTaskCommonBase {
    GENERATED_BODY()
public:
    FNG_SelectRandomState_Task();
};

