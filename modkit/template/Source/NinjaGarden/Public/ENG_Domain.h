#pragma once
#include "CoreMinimal.h"
#include "ENG_Domain.generated.h"

UENUM(BlueprintType)
enum class ENG_Domain : uint8 {
    Majin,
    Attaresh,
    Neutral,
    Debug = 255,
};

