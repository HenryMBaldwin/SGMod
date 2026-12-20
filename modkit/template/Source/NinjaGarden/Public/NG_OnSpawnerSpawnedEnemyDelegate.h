#pragma once
#include "CoreMinimal.h"
#include "NG_OnSpawnerSpawnedEnemyDelegate.generated.h"

class ANG_NonPlayable_Character;
class UNG_EnemySpawnerComponent;

UDELEGATE(BlueprintCallable) DECLARE_DYNAMIC_MULTICAST_DELEGATE_TwoParams(FNG_OnSpawnerSpawnedEnemy, UNG_EnemySpawnerComponent*, Spawner, ANG_NonPlayable_Character*, Enemy);

