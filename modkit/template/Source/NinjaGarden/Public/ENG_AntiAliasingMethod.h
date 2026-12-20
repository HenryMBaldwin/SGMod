#pragma once
#include "CoreMinimal.h"
#include "ENG_AntiAliasingMethod.generated.h"

UENUM(BlueprintType)
enum class ENG_AntiAliasingMethod : uint8 {
    None,
    FXAA,
    TAA,
    TSR = 4,
};

