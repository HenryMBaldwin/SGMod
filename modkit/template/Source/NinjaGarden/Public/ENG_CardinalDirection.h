#pragma once
#include "CoreMinimal.h"
#include "ENG_CardinalDirection.generated.h"

UENUM(BlueprintType)
enum class ENG_CardinalDirection : uint8 {
    Forward,
    Backward,
    Left,
    Right,
};

