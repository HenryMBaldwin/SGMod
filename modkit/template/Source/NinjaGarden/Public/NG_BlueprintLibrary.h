#pragma once
#include "CoreMinimal.h"
#include "GenericTeamAgentInterface.h"
#include "UObject/NoExportTypes.h"
#include "UObject/NoExportTypes.h"
#include "UObject/NoExportTypes.h"
#include "UObject/NoExportTypes.h"
#include "Kismet/BlueprintFunctionLibrary.h"
#include "Kismet/KismetSystemLibrary.h"
#include "Engine/EngineTypes.h"
#include "Engine/HitResult.h"
#include "ActiveGameplayEffectHandle.h"
#include "Abilities/GameplayAbilityTargetDataFilter.h"
#include "Abilities/GameplayAbilityTargetTypes.h"
#include "GameplayEffectTypes.h"
#include "GameplayEffectTypes.h"
#include "Abilities/GameplayAbilityTypes.h"
#include "GameplayEffectTypes.h"
#include "Abilities/GameplayAbilityTargetDataFilter.h"
#include "GameplayTagContainer.h"
#include "GameplayTagContainer.h"
#include "ENG_Domain.h"
#include "ENG_IsValid.h"
#include "ENG_LevelType.h"
#include "EnemyData.h"
#include "GameplayAbilityTargetData_WeaponHit.h"
#include "NG_DamageEvent.h"
#include "NG_FGameplayTargetTeamFilter.h"
#include "NG_InventoryItem.h"
#include "NG_LevelDataStruct.h"
#include "NG_LootData.h"
#include "NG_ReadyUpGateHandle.h"
#include "NG_ShopItem.h"
#include "NG_WeaponDamageScaling.h"
#include "NG_WeaponDamageStruct.h"
#include "Templates/SubclassOf.h"
#include "NG_BlueprintLibrary.generated.h"

class AActor;
class AController;
class ANG_Character;
class ANG_EnemyManager;
class ANG_Enemy_Character;
class ANG_EventManager;
class ANG_GameMode;
class ANG_GameState;
class ANG_NonPlayable_Character;
class ANG_PlayerState;
class ANG_Player_Character;
class APlayerController;
class UAbilitySystemComponent;
class UCancellableAsyncAction;
class UDataTable;
class UGameplayAbility;
class UGameplayEffect;
class UNG_AbilitySystemComponent;
class UNG_CurseAsset;
class UNG_GameInstance;
class UNG_ItemAsset;
class UNG_TreeItemAsset;
class UObject;
class UPhysicalMaterial;
class USkeletalMeshComponent;
class UUserWidget;

UCLASS(Blueprintable)
class NINJAGARDEN_API UNG_BlueprintLibrary : public UBlueprintFunctionLibrary {
    GENERATED_BODY()
public:
    UNG_BlueprintLibrary();

    UFUNCTION(BlueprintCallable, BlueprintPure)
    static bool TagsMeetsRequirements(const FGameplayTagContainer& Tags, const FGameplayTagRequirements& Requirements);
    
    UFUNCTION(BlueprintCallable, meta=(WorldContext="WorldContextObject"))
    static bool SphereOverlapAbilitySystemActors(const UObject* WorldContextObject, const FVector SpherePos, const float SphereRadius, const TArray<TEnumAsByte<EObjectTypeQuery>>& ObjectTypes, const TArray<AActor*>& ActorsToIgnore, UClass* ActorClassFilter, TArray<AActor*>& OutActors);
    
    UFUNCTION(BlueprintCallable)
    static TArray<FNG_InventoryItem> SortInventoryItems(const TArray<FNG_InventoryItem>& Items);
    
    UFUNCTION(BlueprintCallable)
    static TArray<UNG_CurseAsset*> SortCurses(const TArray<UNG_CurseAsset*>& Items);
    
    UFUNCTION(BlueprintCallable)
    static void SetContextCritData(UPARAM(Ref) FGameplayEffectSpecHandle& SpecHandle, bool IsCrit, float CritMultiplier);
    
    UFUNCTION(BlueprintCallable)
    static void SetContextAbility(UPARAM(Ref) FGameplayEffectSpecHandle& SpecHandle, const UGameplayAbility* InGameplayAbility);
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    static FGameplayTag RequestTagFromString(const FString& String, bool& Success);
    
    UFUNCTION(BlueprintCallable)
    static bool RemoveActiveGameplayEffect(FActiveGameplayEffectHandle EffectHandle, int32 StacksToRemove);
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    static void PushScreenSpacePositionToEdge(const APlayerController* Player, FVector2D InScreenLocation, FVector2D& ScreenLocation);
    
    UFUNCTION(BlueprintCallable, meta=(WorldContext="WorldContextObject"))
    static bool MultiSphereTraceAbilityActors(const UObject* WorldContextObject, const FVector Start, const FVector End, float Radius, const TArray<TEnumAsByte<EObjectTypeQuery>>& ObjectTypes, bool bTraceComplex, const TArray<AActor*>& ActorsToIgnore, TEnumAsByte<EDrawDebugTrace::Type> DrawDebugType, TArray<FHitResult>& OutHits, bool bIgnoreSelf, bool bOneHitPerActor, FLinearColor TraceColor, FLinearColor TraceHitColor, float DrawTime);
    
    UFUNCTION(BlueprintCallable, meta=(WorldContext="WorldContextObject"))
    static bool MultiConeTraceAbilityActors(const UObject* WorldContextObject, const FVector Origin, const FVector Direction, const float Length, float Angle, const TArray<TEnumAsByte<EObjectTypeQuery>>& ObjectTypes, bool bTraceComplex, const TArray<AActor*>& ActorsToIgnore, TEnumAsByte<EDrawDebugTrace::Type> DrawDebugType, TArray<FHitResult>& OutHits, bool bIgnoreSelf, bool bOneHitPerActor, FLinearColor TraceColor, FLinearColor TraceHitColor, float DrawTime);
    
    UFUNCTION(BlueprintCallable, meta=(WorldContext="WorldContextObject"))
    static bool MultiBoxTraceAbilityActors(const UObject* WorldContextObject, const FVector Start, const FVector End, const FVector HalfSize, const FRotator Orientation, const TArray<TEnumAsByte<EObjectTypeQuery>>& ObjectTypes, bool bTraceComplex, const TArray<AActor*>& ActorsToIgnore, TEnumAsByte<EDrawDebugTrace::Type> DrawDebugType, TArray<FHitResult>& OutHits, bool bIgnoreSelf, bool bOneHitPerActor, FLinearColor TraceColor, FLinearColor TraceHitColor, float DrawTime);
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    static FGameplayEventData MakeWeaponSwingEventData(ANG_Character* Instigator, float EventMagnitude);
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    static FGameplayEventData MakeWeaponHitEventDataFromTargetData(AActor* Instigator, UPARAM(Ref) FGameplayAbilityTargetData_WeaponHit& TargetData, float EventMagnitude);
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    static FGameplayEventData MakeWeaponHitEventData(AActor* Instigator, AActor* Target, bool bInitialHit, float EventMagnitude, const FHitResult& HitResult);
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    static FGameplayTargetDataFilterHandle MakeTeamFilterHandle(FNG_FGameplayTargetTeamFilter Filter, AActor* FilterActor);
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    static FGameplayEventData MakePlayerOnKillEventData(ANG_Player_Character* Player, ANG_Enemy_Character* Enemy, float EventMagnitude);
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    static FGameplayEventData MakeAbilityUseEventData(FGameplayTag AbilityUseTag, AActor* Instigator, const FGameplayTagContainer& AbilityTags, float EnergyCost, bool IsCrit, float EventMagnitude);
    
    UFUNCTION(BlueprintCallable)
    static bool ItemIsEquipped(AActor* Actor, UNG_ItemAsset* Item);
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    static bool IsValidName(const FName& Name);
    
    UFUNCTION(BlueprintCallable)
    static bool IsValidGameplayTeamTarget(const AActor* Instigator, const AActor* Target, const bool HostileTargets, const bool FriendlyTargets, const bool NeutralTargets, TSubclassOf<AActor> RequiredActorClass, TEnumAsByte<ETargetDataFilterSelf::Type> SelfFilter, bool RemoveUntargetables);
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    static bool IsShopItemsEqual(const FNG_ShopItem& A, const FNG_ShopItem& B);
    
    UFUNCTION(BlueprintCallable, meta=(WorldContext="WorldContextObject"))
    static bool IsReadyUpGateActive(const UObject* WorldContextObject, FNG_ReadyUpGateHandle Handle);
    
    UFUNCTION(BlueprintCallable)
    static bool IsInLineOfSight_MultiCheck(const ANG_Character* Source, const ANG_Character* Target, FHitResult& OutHitResult);
    
    UFUNCTION(BlueprintCallable)
    static bool IsInLineOfSight(const AActor* Source, const AActor* Target, FHitResult& OutHitResult);
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    static bool IsDemo();
    
    UFUNCTION(BlueprintCallable)
    static bool IsActiveGameplayEffectHandleValid(FActiveGameplayEffectHandle ActiveHandle);
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    static bool HasActiveGameplayEffectWithTag(const AActor* Actor, const FGameplayTag Tag);
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    static bool HasActiveGameplayEffectOfClass(const AActor* Actor, const TSubclassOf<UGameplayEffect> EffectClass);
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    static void GetWorldPositionAsScreenPositionWithMirroring(const APlayerController* Player, FVector WorldLocation, FVector2D& ScreenLocation, bool& bIsMirrored);
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    static void GetTotalDamage(const FNG_DamageEvent& DamageDealtStruct, float& Value, bool ExcludeFatigue);
    
    UFUNCTION(BlueprintCallable)
    static TEnumAsByte<ETeamAttitude::Type> GetTeamAttitudeBetween(const AActor* A, const AActor* B);
    
    UFUNCTION(BlueprintCallable)
    static UAbilitySystemComponent* GetSourceAbilitySystemComponent(FActiveGameplayEffectHandle ActiveHandle);
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    static void GetRandomWeaponUpgrades(ANG_PlayerState* PlayerState, TArray<UNG_ItemAsset*>& RandomUpgrades, const int32 NumberOfUpgrades);
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    static void GetPlayerAndTargetables(TArray<TEnumAsByte<EObjectTypeQuery>>& ObjectTypes);
    
    UFUNCTION(BlueprintCallable)
    static UPhysicalMaterial* GetPhysMaterialFromMesh(USkeletalMeshComponent* Mesh);
    
    UFUNCTION(BlueprintCallable)
    static UNG_AbilitySystemComponent* GetOwningAbilitySystemComponent(UUserWidget* Widget, ENG_IsValid& Branches);
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    static FEnemyData GetNPCStatsDataFromSoftClass(const TSoftClassPtr<ANG_NonPlayable_Character>& Class);
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    static FEnemyData GetNPCStatsDataFromObject(const ANG_NonPlayable_Character* NPC);
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    static FNG_LootData GetNPCLootDataFromObject(const ANG_NonPlayable_Character* NPC);
    
    UFUNCTION(BlueprintCallable, meta=(WorldContext="WorldContextObject"))
    static ANG_GameState* GetNGGameState(const UObject* WorldContextObject, ENG_IsValid& Branches);
    
    UFUNCTION(BlueprintCallable, meta=(WorldContext="WorldContextObject"))
    static ANG_GameMode* GetNGGameMode(const UObject* WorldContextObject, ENG_IsValid& Branches);
    
    UFUNCTION(BlueprintCallable, meta=(WorldContext="WorldContextObject"))
    static UNG_GameInstance* GetNGGameInstance(const UObject* WorldContextObject, ENG_IsValid& Branches);
    
    UFUNCTION(BlueprintCallable)
    static void GetLevelDataFromDomain(ENG_Domain Domain, int32 LevelIndex, ENG_LevelType Type, FNG_LevelDataStruct& LevelDataStruct);
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    static UNG_ItemAsset* GetItemWithTag(FGameplayTag ItemTag);
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    static void GetItemsWithTag(TArray<UNG_ItemAsset*>& OutItemList, FGameplayTag ItemTag, const FGameplayTagContainer IgnoreTags, bool CanDropOnly);
    
    UFUNCTION(BlueprintCallable, meta=(WorldContext="WorldContextObject"))
    static int32 GetHighestLocallyAchievedAwarenessForDomain(const UObject* WorldContextObject, ENG_Domain Domain);
    
    UFUNCTION(BlueprintCallable, meta=(WorldContext="WorldContextObject"))
    static FLinearColor GetGlobalVectorParameterValue(const UObject* WorldContextObject, FGameplayTag Tag, ENG_IsValid& Branches);
    
    UFUNCTION(BlueprintCallable, meta=(WorldContext="WorldContextObject"))
    static float GetGlobalScalarParameterValue(const UObject* WorldContextObject, FGameplayTag Tag, ENG_IsValid& Branches);
    
    UFUNCTION(BlueprintCallable, meta=(WorldContext="WorldContextObject"))
    static ANG_EventManager* GetEventManager(const UObject* WorldContextObject, ENG_IsValid& Branches);
    
    UFUNCTION(BlueprintCallable)
    static int32 GetEquippedItemLevel(AActor* Actor, UNG_ItemAsset* Item);
    
    UFUNCTION(BlueprintCallable, meta=(WorldContext="WorldContextObject"))
    static ANG_EnemyManager* GetEnemyManager(const UObject* WorldContextObject, ENG_IsValid& Branches);
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    static void GetEnemyDataRows(const UDataTable* Table, TArray<FEnemyData>& EnemyData);
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    static void GetCurrentTotalDamage(const FNG_WeaponDamageScaling& Scaling, UAbilitySystemComponent* ASC, float& Value);
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    static float GetCurrentPathLength(AController* Controller);
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    static FVector GetCurrentMoveFocus(AController* Controller, bool AllowStrafe);
    
    UFUNCTION(BlueprintCallable)
    static FNG_WeaponDamageStruct GetBaseWeaponDamage(UNG_TreeItemAsset* Weapon);
    
    UFUNCTION(BlueprintCallable)
    static float GetActiveGameplayEffectSetByCallerMagnitude(FActiveGameplayEffectHandle ActiveHandle, FGameplayTag SetByCallerTag, float DefaultIfNotFound);
    
    UFUNCTION(BlueprintCallable)
    static float GetActiveGameplayEffectLevel(FActiveGameplayEffectHandle ActiveHandle);
    
    UFUNCTION(BlueprintCallable)
    static FGameplayTag FindLargestDamageType(const FNG_DamageEvent& DamageDealtStruct, float& Value, bool& Found, bool ExcludeFatigue);
    
    UFUNCTION(BlueprintCallable)
    static bool FilterValidGameplayTeamTargetsFromHits(const AActor* Instigator, const TArray<FHitResult>& Hits, const bool HostileTargets, const bool FriendlyTargets, const bool NeutralTargets, TSubclassOf<AActor> RequiredActorClass, TArray<FHitResult>& FilteredHits, TEnumAsByte<ETargetDataFilterSelf::Type> SelfFilter, bool RemoveUntargetables);
    
    UFUNCTION(BlueprintCallable)
    static bool FilterValidGameplayTeamTargets(const AActor* Instigator, const TArray<AActor*>& Targets, const bool HostileTargets, const bool FriendlyTargets, const bool NeutralTargets, TSubclassOf<AActor> RequiredActorClass, TArray<AActor*>& FilteredActors, TEnumAsByte<ETargetDataFilterSelf::Type> SelfFilter, bool RemoveUntargetables);
    
    UFUNCTION(BlueprintCallable)
    static void ExecuteGameplayCueLocal(AActor* Target, const FGameplayTag GameplayCueTag, const FGameplayCueParameters& GameplayCueParameters);
    
    UFUNCTION(BlueprintCallable)
    static void EndIfValid(UCancellableAsyncAction* Action);
    
    UFUNCTION(BlueprintCallable)
    static void ClearTargetData(UPARAM(Ref) FGameplayAbilityTargetDataHandle& TargetData);
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    static bool ActorOwnedTagsMeetsRequirements(const AActor* Actor, const FGameplayTagRequirements& Requirements);
    
    UFUNCTION(BlueprintCallable)
    static FGameplayAbilityTargetDataHandle AbilityTargetDataFromHitResults(const TArray<FHitResult>& HitResults);
    
};

