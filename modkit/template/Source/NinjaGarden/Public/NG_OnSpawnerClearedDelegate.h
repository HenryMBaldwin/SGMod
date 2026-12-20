#pragma once
#include "CoreMinimal.h"
#include "NG_OnSpawnerClearedDelegate.generated.h"

class UNG_EnemySpawnerComponent;

UDELEGATE(BlueprintCallable) DECLARE_DYNAMIC_MULTICAST_DELEGATE_OneParam(FNG_OnSpawnerCleared, UNG_EnemySpawnerComponent*, Spawner);

