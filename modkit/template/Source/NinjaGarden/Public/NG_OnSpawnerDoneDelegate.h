#pragma once
#include "CoreMinimal.h"
#include "NG_OnSpawnerDoneDelegate.generated.h"

class UNG_EnemySpawnerComponent;

UDELEGATE(BlueprintCallable) DECLARE_DYNAMIC_MULTICAST_DELEGATE_OneParam(FNG_OnSpawnerDone, UNG_EnemySpawnerComponent*, Spawner);

