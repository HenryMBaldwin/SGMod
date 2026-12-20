#pragma once
#include "CoreMinimal.h"
#include "NG_PlayerStats.h"
#include "NG_PlayerStatsChangedDelegate.generated.h"

class UNG_PlayerAttributeComponent;

UDELEGATE(BlueprintCallable) DECLARE_DYNAMIC_MULTICAST_DELEGATE_TwoParams(FNG_PlayerStatsChanged, UNG_PlayerAttributeComponent*, AttributeComponent, FNG_PlayerStats, Stats);

