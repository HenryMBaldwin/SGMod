#include "NG_PortalAppearanceCondition_SpawnerCleared.h"
#include "NG_EnemySpawnerComponent.h"

UNG_PortalAppearanceCondition_SpawnerCleared::UNG_PortalAppearanceCondition_SpawnerCleared() {
    this->SpawnerToClear = NULL;
}

void UNG_PortalAppearanceCondition_SpawnerCleared::OnSpawnerCleared(UNG_EnemySpawnerComponent* Spawner) {
}


