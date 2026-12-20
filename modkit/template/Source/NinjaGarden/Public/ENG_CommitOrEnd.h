#pragma once
#include "CoreMinimal.h"
#include "ENG_CommitOrEnd.generated.h"

UENUM(BlueprintType)
enum class ENG_CommitOrEnd : uint8 {
    Committed,
    Ended,
};

