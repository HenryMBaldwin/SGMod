#pragma once
#include "CoreMinimal.h"
#include "ENG_AbilityType.generated.h"

UENUM(BlueprintType)
enum class ENG_AbilityType : uint8 {
    NONE,
    Primary,
    Secondary,
    Special,
    Utility,
};

