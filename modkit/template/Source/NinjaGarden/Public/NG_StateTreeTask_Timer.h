#pragma once
#include "CoreMinimal.h"
#include "StateTreeTaskBase.h"
#include "NG_StateTreeTask_Timer.generated.h"

USTRUCT(BlueprintType)
struct NINJAGARDEN_API FNG_StateTreeTask_Timer : public FStateTreeTaskCommonBase {
    GENERATED_BODY()
public:
    FNG_StateTreeTask_Timer();
};

