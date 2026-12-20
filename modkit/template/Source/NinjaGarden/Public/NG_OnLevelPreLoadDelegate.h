#pragma once
#include "CoreMinimal.h"
#include "NG_LevelLoadingData.h"
#include "NG_OnLevelPreLoadDelegate.generated.h"

UDELEGATE(BlueprintCallable) DECLARE_DYNAMIC_MULTICAST_DELEGATE_TwoParams(FNG_OnLevelPreLoad, FNG_LevelLoadingData, CurrentLevel, FNG_LevelLoadingData, NextLevel);

