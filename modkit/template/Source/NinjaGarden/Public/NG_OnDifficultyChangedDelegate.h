#pragma once
#include "CoreMinimal.h"
#include "ENG_Difficulty.h"
#include "NG_OnDifficultyChangedDelegate.generated.h"

UDELEGATE(BlueprintCallable) DECLARE_DYNAMIC_MULTICAST_DELEGATE_OneParam(FNG_OnDifficultyChanged, ENG_Difficulty, NewDifficulty);

