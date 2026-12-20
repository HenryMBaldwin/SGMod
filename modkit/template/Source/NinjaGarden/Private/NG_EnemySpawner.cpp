#include "NG_EnemySpawner.h"
#include "NG_EnemySpawnerComponent.h"

ANG_EnemySpawner::ANG_EnemySpawner(const FObjectInitializer& ObjectInitializer) : Super(ObjectInitializer) {
    this->SpawnerComponent = CreateDefaultSubobject<UNG_EnemySpawnerComponent>(TEXT("SpawnerComponent"));
}


