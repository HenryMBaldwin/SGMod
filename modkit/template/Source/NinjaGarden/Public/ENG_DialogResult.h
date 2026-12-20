#pragma once
#include "CoreMinimal.h"
#include "ENG_DialogResult.generated.h"

UENUM(BlueprintType)
enum class ENG_DialogResult : uint8 {
    Confirmed,
    Declined,
    Cancelled,
    Killed,
    Unknown,
};

