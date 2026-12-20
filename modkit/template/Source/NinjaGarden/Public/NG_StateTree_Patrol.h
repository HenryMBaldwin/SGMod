#pragma once
#include "CoreMinimal.h"
#include "StateTreeTaskBase.h"
#include "NG_StateTree_Patrol.generated.h"

USTRUCT(BlueprintType)
struct NINJAGARDEN_API FNG_StateTree_Patrol : public FStateTreeTaskCommonBase {
    GENERATED_BODY()
public:
    FNG_StateTree_Patrol();
};

