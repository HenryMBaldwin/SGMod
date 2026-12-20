#pragma once
#include "CoreMinimal.h"
#include "ENG_VictoryState.generated.h"

UENUM(BlueprintType)
enum class ENG_VictoryState : uint8 {
    Undecided,
    Victory,
    Loss,
    ManuallyExited,
};

