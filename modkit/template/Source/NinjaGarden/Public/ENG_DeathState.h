#pragma once
#include "CoreMinimal.h"
#include "ENG_DeathState.generated.h"

UENUM(BlueprintType)
enum class ENG_DeathState : uint8 {
    Alive,
    Death_Downed,
    Death_Dying,
    Death_Dead,
};

