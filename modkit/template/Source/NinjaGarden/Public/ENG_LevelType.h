#pragma once
#include "CoreMinimal.h"
#include "ENG_LevelType.generated.h"

UENUM(BlueprintType)
enum class ENG_LevelType : uint8 {
    Default,
    Event,
    Special,
};

