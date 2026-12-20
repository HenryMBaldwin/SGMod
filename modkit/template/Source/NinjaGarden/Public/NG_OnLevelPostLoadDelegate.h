#pragma once
#include "CoreMinimal.h"
#include "NG_LevelLoadingData.h"
#include "NG_OnLevelPostLoadDelegate.generated.h"

UDELEGATE(BlueprintCallable) DECLARE_DYNAMIC_MULTICAST_DELEGATE_OneParam(FNG_OnLevelPostLoad, FNG_LevelLoadingData, CurrentLevel);

