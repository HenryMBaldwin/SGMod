#pragma once
#include "CoreMinimal.h"
#include "ENG_TeamId.generated.h"

UENUM(BlueprintType)
enum class ENG_TeamId : uint8 {
    Players,
    PlayersPVP,
    FactionlessNeutral = 10,
    FactionlessFriendly = 13,
    Majin = 11,
    Attaresh,
    Neutral = 50,
    FreeForAll = 100,
    NoTeamId = 255,
};

