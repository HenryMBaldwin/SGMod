#pragma once
#include "CoreMinimal.h"
#include "NG_LevelUpsChangedDelegate.generated.h"

UDELEGATE(BlueprintCallable) DECLARE_DYNAMIC_MULTICAST_DELEGATE_TwoParams(FNG_LevelUpsChanged, int32, OldLevelUps, int32, NewLevelUps);

