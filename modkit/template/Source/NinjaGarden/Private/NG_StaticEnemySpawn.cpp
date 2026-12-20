#include "NG_StaticEnemySpawn.h"
#include "NG_EnemySpawnerComponent.h"
#include "NG_SceneComponent.h"

ANG_StaticEnemySpawn::ANG_StaticEnemySpawn(const FObjectInitializer& ObjectInitializer) : Super(ObjectInitializer) {
    this->RootComponent = CreateDefaultSubobject<UNG_SceneComponent>(TEXT("Root"));
    this->SceneRootComponent = (UNG_SceneComponent*)RootComponent;
    this->PlayerCountActivation = 1;
    this->SpawnerComponent = CreateDefaultSubobject<UNG_EnemySpawnerComponent>(TEXT("SpawnerComponent"));
}


