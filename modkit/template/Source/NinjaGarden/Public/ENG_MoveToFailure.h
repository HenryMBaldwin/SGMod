#pragma once
#include "CoreMinimal.h"
#include "ENG_MoveToFailure.generated.h"

UENUM(BlueprintType)
enum class ENG_MoveToFailure : uint8 {
    NoValidPath,
    TimedOut,
};

