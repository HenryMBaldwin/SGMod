#include "NG_LootManager.h"
#include "Engine/NetDriver.h"
#include "NG_ItemAsset.h"
#include "UObject/Object.h"

ANG_LootManager::ANG_LootManager(const FObjectInitializer& ObjectInitializer) : Super(ObjectInitializer) {
    this->LootItemClass = NULL;
}

void ANG_LootManager::SpawnLoot(UNG_ItemAsset* ItemAsset, FTransform& SpawnTransform, int32 ItemLevel) {
}

void ANG_LootManager::HandleLevelPreLoad(FNG_LevelLoadingData CurrentLevel, FNG_LevelLoadingData NextLevel) {
}

FTransform ANG_LootManager::GetLootSpawnTransform(AActor* Source) {
    return FTransform{};
}

ANG_LootManager* ANG_LootManager::GetLootManager(const UObject* WorldContextObject) {
    return NULL;
}


