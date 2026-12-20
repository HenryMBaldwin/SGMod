#pragma once
#include "CoreMinimal.h"
#include "ENG_DamageScaling.generated.h"

UENUM(BlueprintType)
enum class ENG_DamageScaling : uint8 {
    None,
    C,
    B,
    A,
    S,
    SS,
};

