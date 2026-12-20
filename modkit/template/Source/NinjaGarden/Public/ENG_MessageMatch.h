#pragma once
#include "CoreMinimal.h"
#include "ENG_MessageMatch.generated.h"

UENUM(BlueprintType)
enum class ENG_MessageMatch : uint8 {
    ExactMatch,
    PartialMatch,
};

