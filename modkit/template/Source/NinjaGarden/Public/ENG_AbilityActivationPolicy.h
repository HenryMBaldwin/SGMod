#pragma once
#include "CoreMinimal.h"
#include "ENG_AbilityActivationPolicy.generated.h"

UENUM(BlueprintType)
enum class ENG_AbilityActivationPolicy : uint8 {
    OnInputTriggered,
    WhileInputActive,
    WhenGranted,
    OnlyPassiveActivation,
};

