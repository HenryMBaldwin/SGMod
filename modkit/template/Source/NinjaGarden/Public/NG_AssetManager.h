#pragma once
#include "CoreMinimal.h"
#include "Engine/AssetManager.h"
#include "GameplayTagContainer.h"
#include "EnemyData.h"
#include "NG_LootData.h"
#include "Templates/SubclassOf.h"
#include "NG_AssetManager.generated.h"

class ANG_NonPlayable_Character;
class UCurveFloat;
class UCurveTable;
class UEnvQuery;
class UNG_AttributeAsset;
class UNG_AwarenessAsset;
class UNG_ClassAsset;
class UNG_Concept;
class UNG_CurseAsset;
class UNG_InventoryItemAsset;
class UNG_ItemAsset;
class UNG_QuestAsset;
class UNG_QuestLogic;
class UNG_TreeItemAsset;
class UObject;

UCLASS(Blueprintable, Config=Game)
class NINJAGARDEN_API UNG_AssetManager : public UAssetManager {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Transient, meta=(AllowPrivateAccess=true))
    TArray<UNG_QuestAsset*> Quests;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Transient, meta=(AllowPrivateAccess=true))
    TArray<TSubclassOf<UNG_QuestLogic>> CachedQuestLogicClasses;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Transient, meta=(AllowPrivateAccess=true))
    TMap<FGameplayTag, UNG_InventoryItemAsset*> InventoryItems;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Transient, meta=(AllowPrivateAccess=true))
    TMap<FGameplayTag, UNG_Concept*> Concepts;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Transient, meta=(AllowPrivateAccess=true))
    TArray<UNG_AttributeAsset*> AttributeAssets;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Transient, meta=(AllowPrivateAccess=true))
    TMap<FGameplayTag, UNG_ItemAsset*> ItemMap;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Transient, meta=(AllowPrivateAccess=true))
    TArray<UNG_ItemAsset*> Items;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Transient, meta=(AllowPrivateAccess=true))
    TArray<UNG_CurseAsset*> Curses;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Transient, meta=(AllowPrivateAccess=true))
    TArray<UNG_ClassAsset*> Classes;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Transient, meta=(AllowPrivateAccess=true))
    TArray<UNG_TreeItemAsset*> Weapons;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Transient, meta=(AllowPrivateAccess=true))
    TArray<UNG_ItemAsset*> Mushrooms;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Transient, meta=(AllowPrivateAccess=true))
    TArray<UNG_AwarenessAsset*> AwarenessAssets;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Transient, meta=(AllowPrivateAccess=true))
    TArray<UCurveFloat*> ItemCurveFloats;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Transient, meta=(AllowPrivateAccess=true))
    TArray<UCurveTable*> ItemCurveTables;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Transient, meta=(AllowPrivateAccess=true))
    UEnvQuery* AI_MoveToTargetQueryTemplate;
    
private:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TSet<UObject*> LoadedAssets;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Transient, meta=(AllowPrivateAccess=true))
    TMap<TSoftClassPtr<ANG_NonPlayable_Character>, FEnemyData> NPCStatsMap;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Transient, meta=(AllowPrivateAccess=true))
    TArray<FNG_LootData> NPCLoot;
    
public:
    UNG_AssetManager();

};

