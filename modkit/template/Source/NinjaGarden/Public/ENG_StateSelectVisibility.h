#pragma once
#include "CoreMinimal.h"
#include "ENG_StateSelectVisibility.generated.h"

UENUM(BlueprintType)
enum class ENG_StateSelectVisibility : uint8 {
    Ignore,
    InLineOfSight,
    NotInLineOfSight,
};

