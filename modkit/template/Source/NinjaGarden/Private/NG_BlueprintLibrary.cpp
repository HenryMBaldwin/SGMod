#include "NG_BlueprintLibrary.h"
#include "Templates/SubclassOf.h"
#include "Engine/NetDriver.h"
#include "GameFramework/Controller.h"
#include "NG_Character.h"
#include "NG_EnemyManager.h"
#include "NG_Enemy_Character.h"
#include "NG_EventManager.h"
#include "NG_GameMode.h"
#include "NG_GameState.h"
#include "NG_NonPlayable_Character.h"
#include "NG_PlayerState.h"
#include "NG_Player_Character.h"
#include "GameFramework/PlayerController.h"
#include "AbilitySystemComponent.h"
#include "Engine/CancellableAsyncAction.h"
#include "UObject/Class.h"
#include "Engine/DataTable.h"
#include "Abilities/GameplayAbility.h"
#include "GameplayEffect.h"
#include "NG_AbilitySystemComponent.h"
#include "NG_CurseAsset.h"
#include "NG_GameInstance.h"
#include "NG_ItemAsset.h"
#include "NG_TreeItemAsset.h"
#include "UObject/Object.h"
#include "PhysicalMaterials/PhysicalMaterial.h"
#include "PlayMontageCallbackProxy.h"
#include "Blueprint/UserWidget.h"

UNG_BlueprintLibrary::UNG_BlueprintLibrary() {
}

bool UNG_BlueprintLibrary::TagsMeetsRequirements(const FGameplayTagContainer& Tags, const FGameplayTagRequirements& Requirements) {
    return false;
}

bool UNG_BlueprintLibrary::SphereOverlapAbilitySystemActors(const UObject* WorldContextObject, const FVector SpherePos, const float SphereRadius, const TArray<TEnumAsByte<EObjectTypeQuery>>& ObjectTypes, const TArray<AActor*>& ActorsToIgnore, UClass* ActorClassFilter, TArray<AActor*>& OutActors) {
    return false;
}

TArray<FNG_InventoryItem> UNG_BlueprintLibrary::SortInventoryItems(const TArray<FNG_InventoryItem>& Items) {
    return TArray<FNG_InventoryItem>();
}

TArray<UNG_CurseAsset*> UNG_BlueprintLibrary::SortCurses(const TArray<UNG_CurseAsset*>& Items) {
    return TArray<UNG_CurseAsset*>();
}

void UNG_BlueprintLibrary::SetContextCritData(FGameplayEffectSpecHandle& SpecHandle, bool IsCrit, float CritMultiplier) {
}

void UNG_BlueprintLibrary::SetContextAbility(FGameplayEffectSpecHandle& SpecHandle, const UGameplayAbility* InGameplayAbility) {
}

FGameplayTag UNG_BlueprintLibrary::RequestTagFromString(const FString& String, bool& Success) {
    return FGameplayTag{};
}

bool UNG_BlueprintLibrary::RemoveActiveGameplayEffect(FActiveGameplayEffectHandle EffectHandle, int32 StacksToRemove) {
    return false;
}

void UNG_BlueprintLibrary::PushScreenSpacePositionToEdge(const APlayerController* Player, FVector2D InScreenLocation, FVector2D& ScreenLocation) {
}

bool UNG_BlueprintLibrary::MultiSphereTraceAbilityActors(const UObject* WorldContextObject, const FVector Start, const FVector End, float Radius, const TArray<TEnumAsByte<EObjectTypeQuery>>& ObjectTypes, bool bTraceComplex, const TArray<AActor*>& ActorsToIgnore, TEnumAsByte<EDrawDebugTrace::Type> DrawDebugType, TArray<FHitResult>& OutHits, bool bIgnoreSelf, bool bOneHitPerActor, FLinearColor TraceColor, FLinearColor TraceHitColor, float DrawTime) {
    return false;
}

bool UNG_BlueprintLibrary::MultiConeTraceAbilityActors(const UObject* WorldContextObject, const FVector Origin, const FVector Direction, const float Length, float Angle, const TArray<TEnumAsByte<EObjectTypeQuery>>& ObjectTypes, bool bTraceComplex, const TArray<AActor*>& ActorsToIgnore, TEnumAsByte<EDrawDebugTrace::Type> DrawDebugType, TArray<FHitResult>& OutHits, bool bIgnoreSelf, bool bOneHitPerActor, FLinearColor TraceColor, FLinearColor TraceHitColor, float DrawTime) {
    return false;
}

bool UNG_BlueprintLibrary::MultiBoxTraceAbilityActors(const UObject* WorldContextObject, const FVector Start, const FVector End, const FVector HalfSize, const FRotator Orientation, const TArray<TEnumAsByte<EObjectTypeQuery>>& ObjectTypes, bool bTraceComplex, const TArray<AActor*>& ActorsToIgnore, TEnumAsByte<EDrawDebugTrace::Type> DrawDebugType, TArray<FHitResult>& OutHits, bool bIgnoreSelf, bool bOneHitPerActor, FLinearColor TraceColor, FLinearColor TraceHitColor, float DrawTime) {
    return false;
}

FGameplayEventData UNG_BlueprintLibrary::MakeWeaponSwingEventData(ANG_Character* Instigator, float EventMagnitude) {
    return FGameplayEventData{};
}

FGameplayEventData UNG_BlueprintLibrary::MakeWeaponHitEventDataFromTargetData(AActor* Instigator, FGameplayAbilityTargetData_WeaponHit& TargetData, float EventMagnitude) {
    return FGameplayEventData{};
}

FGameplayEventData UNG_BlueprintLibrary::MakeWeaponHitEventData(AActor* Instigator, AActor* Target, bool bInitialHit, float EventMagnitude, const FHitResult& HitResult) {
    return FGameplayEventData{};
}

FGameplayTargetDataFilterHandle UNG_BlueprintLibrary::MakeTeamFilterHandle(FNG_FGameplayTargetTeamFilter Filter, AActor* FilterActor) {
    return FGameplayTargetDataFilterHandle{};
}

FGameplayEventData UNG_BlueprintLibrary::MakePlayerOnKillEventData(ANG_Player_Character* Player, ANG_Enemy_Character* Enemy, float EventMagnitude) {
    return FGameplayEventData{};
}

FGameplayEventData UNG_BlueprintLibrary::MakeAbilityUseEventData(FGameplayTag AbilityUseTag, AActor* Instigator, const FGameplayTagContainer& AbilityTags, float EnergyCost, bool IsCrit, float EventMagnitude) {
    return FGameplayEventData{};
}

bool UNG_BlueprintLibrary::ItemIsEquipped(AActor* Actor, UNG_ItemAsset* Item) {
    return false;
}

bool UNG_BlueprintLibrary::IsValidName(const FName& Name) {
    return false;
}

bool UNG_BlueprintLibrary::IsValidGameplayTeamTarget(const AActor* Instigator, const AActor* Target, const bool HostileTargets, const bool FriendlyTargets, const bool NeutralTargets, TSubclassOf<AActor> RequiredActorClass, TEnumAsByte<ETargetDataFilterSelf::Type> SelfFilter, bool RemoveUntargetables) {
    return false;
}

bool UNG_BlueprintLibrary::IsShopItemsEqual(const FNG_ShopItem& A, const FNG_ShopItem& B) {
    return false;
}

bool UNG_BlueprintLibrary::IsReadyUpGateActive(const UObject* WorldContextObject, FNG_ReadyUpGateHandle Handle) {
    return false;
}

bool UNG_BlueprintLibrary::IsInLineOfSight_MultiCheck(const ANG_Character* Source, const ANG_Character* Target, FHitResult& OutHitResult) {
    return false;
}

bool UNG_BlueprintLibrary::IsInLineOfSight(const AActor* Source, const AActor* Target, FHitResult& OutHitResult) {
    return false;
}

bool UNG_BlueprintLibrary::IsDemo() {
    return false;
}

bool UNG_BlueprintLibrary::IsActiveGameplayEffectHandleValid(FActiveGameplayEffectHandle ActiveHandle) {
    return false;
}

bool UNG_BlueprintLibrary::HasActiveGameplayEffectWithTag(const AActor* Actor, const FGameplayTag Tag) {
    return false;
}

bool UNG_BlueprintLibrary::HasActiveGameplayEffectOfClass(const AActor* Actor, const TSubclassOf<UGameplayEffect> EffectClass) {
    return false;
}

void UNG_BlueprintLibrary::GetWorldPositionAsScreenPositionWithMirroring(const APlayerController* Player, FVector WorldLocation, FVector2D& ScreenLocation, bool& bIsMirrored) {
}

void UNG_BlueprintLibrary::GetTotalDamage(const FNG_DamageEvent& DamageDealtStruct, float& Value, bool ExcludeFatigue) {
}

TEnumAsByte<ETeamAttitude::Type> UNG_BlueprintLibrary::GetTeamAttitudeBetween(const AActor* A, const AActor* B) {
    return ETeamAttitude::Friendly;
}

UAbilitySystemComponent* UNG_BlueprintLibrary::GetSourceAbilitySystemComponent(FActiveGameplayEffectHandle ActiveHandle) {
    return NULL;
}

void UNG_BlueprintLibrary::GetRandomWeaponUpgrades(ANG_PlayerState* PlayerState, TArray<UNG_ItemAsset*>& RandomUpgrades, const int32 NumberOfUpgrades) {
}

void UNG_BlueprintLibrary::GetPlayerAndTargetables(TArray<TEnumAsByte<EObjectTypeQuery>>& ObjectTypes) {
}

UPhysicalMaterial* UNG_BlueprintLibrary::GetPhysMaterialFromMesh(USkeletalMeshComponent* Mesh) {
    return NULL;
}

UNG_AbilitySystemComponent* UNG_BlueprintLibrary::GetOwningAbilitySystemComponent(UUserWidget* Widget, ENG_IsValid& Branches) {
    return NULL;
}

FEnemyData UNG_BlueprintLibrary::GetNPCStatsDataFromSoftClass(const TSoftClassPtr<ANG_NonPlayable_Character>& Class) {
    return FEnemyData{};
}

FEnemyData UNG_BlueprintLibrary::GetNPCStatsDataFromObject(const ANG_NonPlayable_Character* NPC) {
    return FEnemyData{};
}

FNG_LootData UNG_BlueprintLibrary::GetNPCLootDataFromObject(const ANG_NonPlayable_Character* NPC) {
    return FNG_LootData{};
}

ANG_GameState* UNG_BlueprintLibrary::GetNGGameState(const UObject* WorldContextObject, ENG_IsValid& Branches) {
    return NULL;
}

ANG_GameMode* UNG_BlueprintLibrary::GetNGGameMode(const UObject* WorldContextObject, ENG_IsValid& Branches) {
    return NULL;
}

UNG_GameInstance* UNG_BlueprintLibrary::GetNGGameInstance(const UObject* WorldContextObject, ENG_IsValid& Branches) {
    return NULL;
}

void UNG_BlueprintLibrary::GetLevelDataFromDomain(ENG_Domain Domain, int32 LevelIndex, ENG_LevelType Type, FNG_LevelDataStruct& LevelDataStruct) {
}

UNG_ItemAsset* UNG_BlueprintLibrary::GetItemWithTag(FGameplayTag ItemTag) {
    return NULL;
}

void UNG_BlueprintLibrary::GetItemsWithTag(TArray<UNG_ItemAsset*>& OutItemList, FGameplayTag ItemTag, const FGameplayTagContainer IgnoreTags, bool CanDropOnly) {
}

int32 UNG_BlueprintLibrary::GetHighestLocallyAchievedAwarenessForDomain(const UObject* WorldContextObject, ENG_Domain Domain) {
    return 0;
}

FLinearColor UNG_BlueprintLibrary::GetGlobalVectorParameterValue(const UObject* WorldContextObject, FGameplayTag Tag, ENG_IsValid& Branches) {
    return FLinearColor{};
}

float UNG_BlueprintLibrary::GetGlobalScalarParameterValue(const UObject* WorldContextObject, FGameplayTag Tag, ENG_IsValid& Branches) {
    return 0.0f;
}

ANG_EventManager* UNG_BlueprintLibrary::GetEventManager(const UObject* WorldContextObject, ENG_IsValid& Branches) {
    return NULL;
}

int32 UNG_BlueprintLibrary::GetEquippedItemLevel(AActor* Actor, UNG_ItemAsset* Item) {
    return 0;
}

ANG_EnemyManager* UNG_BlueprintLibrary::GetEnemyManager(const UObject* WorldContextObject, ENG_IsValid& Branches) {
    return NULL;
}

void UNG_BlueprintLibrary::GetEnemyDataRows(const UDataTable* Table, TArray<FEnemyData>& EnemyData) {
}

void UNG_BlueprintLibrary::GetCurrentTotalDamage(const FNG_WeaponDamageScaling& Scaling, UAbilitySystemComponent* ASC, float& Value) {
}

float UNG_BlueprintLibrary::GetCurrentPathLength(AController* Controller) {
    return 0.0f;
}

FVector UNG_BlueprintLibrary::GetCurrentMoveFocus(AController* Controller, bool AllowStrafe) {
    return FVector{};
}

FNG_WeaponDamageStruct UNG_BlueprintLibrary::GetBaseWeaponDamage(UNG_TreeItemAsset* Weapon) {
    return FNG_WeaponDamageStruct{};
}

float UNG_BlueprintLibrary::GetActiveGameplayEffectSetByCallerMagnitude(FActiveGameplayEffectHandle ActiveHandle, FGameplayTag SetByCallerTag, float DefaultIfNotFound) {
    return 0.0f;
}

float UNG_BlueprintLibrary::GetActiveGameplayEffectLevel(FActiveGameplayEffectHandle ActiveHandle) {
    return 0.0f;
}

FGameplayTag UNG_BlueprintLibrary::FindLargestDamageType(const FNG_DamageEvent& DamageDealtStruct, float& Value, bool& Found, bool ExcludeFatigue) {
    return FGameplayTag{};
}

bool UNG_BlueprintLibrary::FilterValidGameplayTeamTargetsFromHits(const AActor* Instigator, const TArray<FHitResult>& Hits, const bool HostileTargets, const bool FriendlyTargets, const bool NeutralTargets, TSubclassOf<AActor> RequiredActorClass, TArray<FHitResult>& FilteredHits, TEnumAsByte<ETargetDataFilterSelf::Type> SelfFilter, bool RemoveUntargetables) {
    return false;
}

bool UNG_BlueprintLibrary::FilterValidGameplayTeamTargets(const AActor* Instigator, const TArray<AActor*>& Targets, const bool HostileTargets, const bool FriendlyTargets, const bool NeutralTargets, TSubclassOf<AActor> RequiredActorClass, TArray<AActor*>& FilteredActors, TEnumAsByte<ETargetDataFilterSelf::Type> SelfFilter, bool RemoveUntargetables) {
    return false;
}

void UNG_BlueprintLibrary::ExecuteGameplayCueLocal(AActor* Target, const FGameplayTag GameplayCueTag, const FGameplayCueParameters& GameplayCueParameters) {
}

void UNG_BlueprintLibrary::EndIfValid(UCancellableAsyncAction* Action) {
}

void UNG_BlueprintLibrary::ClearTargetData(FGameplayAbilityTargetDataHandle& TargetData) {
}

bool UNG_BlueprintLibrary::ActorOwnedTagsMeetsRequirements(const AActor* Actor, const FGameplayTagRequirements& Requirements) {
    return false;
}

FGameplayAbilityTargetDataHandle UNG_BlueprintLibrary::AbilityTargetDataFromHitResults(const TArray<FHitResult>& HitResults) {
    return FGameplayAbilityTargetDataHandle{};
}


