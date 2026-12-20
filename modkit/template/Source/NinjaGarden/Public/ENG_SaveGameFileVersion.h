#pragma once
#include "CoreMinimal.h"
#include "ENG_SaveGameFileVersion.generated.h"

UENUM(BlueprintType)
enum class ENG_SaveGameFileVersion : uint8 {
    Invalid,
    One,
    Two,
    Three,
    Four,
    VersionPlusOne,
    Latest = Four,
};

