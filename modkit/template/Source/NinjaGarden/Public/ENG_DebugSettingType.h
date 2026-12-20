#pragma once
#include "CoreMinimal.h"
#include "ENG_DebugSettingType.generated.h"

UENUM(BlueprintType)
enum class ENG_DebugSettingType : uint8 {
    Float,
    Bool,
    Int,
    String,
};

