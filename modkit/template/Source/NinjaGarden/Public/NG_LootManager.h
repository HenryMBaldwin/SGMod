#pragma once
#include "CoreMinimal.h"
#include "UObject/NoExportTypes.h"
#include "GameFramework/Actor.h"
#include "NG_LevelLoadingData.h"
#include "Templates/SubclassOf.h"
#include "NG_LootManager.generated.h"

class ANG_LootItem;
class ANG_LootManager;
class UNG_ItemAsset;
class UObject;

UCLASS(Blueprintable)
class NINJAGARDEN_API ANG_LootManager : public AActor {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TSubclassOf<ANG_LootItem> LootItemClass;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TArray<ANG_LootItem*> LootList;
    
    ANG_LootManager(const FObjectInitializer& ObjectInitializer);

    UFUNCTION(BlueprintCallable)
    void SpawnLoot(UNG_ItemAsset* ItemAsset, UPARAM(Ref) FTransform& SpawnTransform, int32 ItemLevel);
    
    UFUNCTION(BlueprintCallable)
    void HandleLevelPreLoad(FNG_LevelLoadingData CurrentLevel, FNG_LevelLoadingData NextLevel);
    
    UFUNCTION(BlueprintCallable)
    FTransform GetLootSpawnTransform(AActor* Source);
    
    UFUNCTION(BlueprintCallable, BlueprintPure, meta=(WorldContext="WorldContextObject"))
    static ANG_LootManager* GetLootManager(const UObject* WorldContextObject);
    
};

