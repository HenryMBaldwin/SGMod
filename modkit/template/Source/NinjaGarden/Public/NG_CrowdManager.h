#pragma once
#include "CoreMinimal.h"
#include "Navigation/CrowdManager.h"
#include "NG_CrowdManager.generated.h"

UCLASS(Blueprintable, NonTransient)
class NINJAGARDEN_API UNG_CrowdManager : public UCrowdManager {
    GENERATED_BODY()
public:
    UNG_CrowdManager();

};

