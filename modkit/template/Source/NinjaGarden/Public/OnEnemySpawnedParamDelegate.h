#pragma once
#include "CoreMinimal.h"
#include "OnEnemySpawnedParamDelegate.generated.h"

class ANG_NonPlayable_Character;

UDELEGATE(BlueprintCallable) DECLARE_DYNAMIC_DELEGATE_OneParam(FOnEnemySpawnedParam, ANG_NonPlayable_Character*, Enemy);

