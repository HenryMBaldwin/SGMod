#pragma once
#include "CoreMinimal.h"
#include "ENG_RunState.generated.h"

UENUM(BlueprintType)
enum class ENG_RunState : uint8 {
    WaitingToStart,
    InProgress,
    Ending,
    Finished,
};

