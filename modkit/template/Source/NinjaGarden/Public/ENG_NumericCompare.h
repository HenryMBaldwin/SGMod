#pragma once
#include "CoreMinimal.h"
#include "ENG_NumericCompare.generated.h"

UENUM(BlueprintType)
enum class ENG_NumericCompare : uint8 {
    Less,
    LessOrEqual,
    Equal,
    NotEqual,
    GreaterOrEqual,
    Greater,
    MAX,
};

