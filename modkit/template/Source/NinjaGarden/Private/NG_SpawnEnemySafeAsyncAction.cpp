#include "NG_SpawnEnemySafeAsyncAction.h"
#include "Engine/NetDriver.h"
#include "NG_NonPlayable_Character.h"
#include "GameFramework/Pawn.h"
#include "Materials/Material.h"
#include "NG_EnemySpawnerComponent.h"
#include "UObject/Object.h"
#include "StateTree.h"

UNG_SpawnEnemySafeAsyncAction::UNG_SpawnEnemySafeAsyncAction() {
}

UNG_SpawnEnemySafeAsyncAction* UNG_SpawnEnemySafeAsyncAction::SpawnEnemySafeWithParams(const UObject* WorldContext, FSpawnEnemyParams InSpawnParams) {
    return NULL;
}

UNG_SpawnEnemySafeAsyncAction* UNG_SpawnEnemySafeAsyncAction::SpawnEnemySafe(const UObject* WorldContext, TSoftClassPtr<ANG_NonPlayable_Character> Class, FTransform SpawnTransform, TArray<FNG_RewardDefinition> Rewards, bool bOverrideRewards, bool bAutoInit, bool bStartInCombat, float BloodValue, float Lifetime, ENG_TeamId TeamID, UStateTree* SpawnStateTree, UMaterial* MaterialOverride, AActor* Owner, APawn* Instigator, UNG_EnemySpawnerComponent* FromSpawner) {
    return NULL;
}

void UNG_SpawnEnemySafeAsyncAction::SpawnCallback(ANG_NonPlayable_Character* SpawnedEnemy) {
}


