#pragma once
#include "CoreMinimal.h"
#include "OnEnemySpawnedDelegate.generated.h"

class ANG_NonPlayable_Character;

UDELEGATE(BlueprintCallable) DECLARE_DYNAMIC_MULTICAST_DELEGATE_OneParam(FOnEnemySpawned, ANG_NonPlayable_Character*, Enemy);

