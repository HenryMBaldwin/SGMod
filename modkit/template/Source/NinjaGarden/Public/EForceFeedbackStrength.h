#pragma once
#include "CoreMinimal.h"
#include "EForceFeedbackStrength.generated.h"

UENUM(BlueprintType)
enum class EForceFeedbackStrength : uint8 {
    Light,
    Medium,
    Heavy,
};

