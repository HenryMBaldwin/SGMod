#pragma once
#include "CoreMinimal.h"
#include "ENG_InputCategory.generated.h"

UENUM(BlueprintType)
enum class ENG_InputCategory : uint8 {
    Movement,
    Abilities,
    Misc,
};

