#include "NG_EnemySpawnerComponent.h"
#include "NG_NonPlayable_Character.h"

UNG_EnemySpawnerComponent::UNG_EnemySpawnerComponent(const FObjectInitializer& ObjectInitializer) : Super(ObjectInitializer) {
    this->bAutoDestroyOwnerWhenCleared = true;
}

void UNG_EnemySpawnerComponent::SetSpawnDone() {
}

void UNG_EnemySpawnerComponent::OnEnemySpawned(ANG_NonPlayable_Character* SpawnedEnemy) {
}

bool UNG_EnemySpawnerComponent::IsSpawnDone() const {
    return false;
}

bool UNG_EnemySpawnerComponent::IsCleared() const {
    return false;
}


