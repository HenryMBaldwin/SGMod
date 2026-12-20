#pragma once
#include "CoreMinimal.h"
#include "EWeaponAbilityType.generated.h"

UENUM(BlueprintType)
enum EWeaponAbilityType {
    None,
    Primary,
    Secondary,
    Special,
    Utility,
    heal,
    Defensive,
};

