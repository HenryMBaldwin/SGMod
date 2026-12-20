#pragma once
#include "CoreMinimal.h"
#include "EN_AbilityTaskNetSyncType.generated.h"

UENUM(BlueprintType)
enum class EN_AbilityTaskNetSyncType : uint8 {
    BothWait,
    OnlyServerWait,
    OnlyClientWait,
    None,
};

