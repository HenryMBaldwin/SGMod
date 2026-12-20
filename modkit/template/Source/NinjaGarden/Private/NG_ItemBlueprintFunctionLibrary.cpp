#include "NG_ItemBlueprintFunctionLibrary.h"
#include "Engine/NetDriver.h"
#include "NG_PlayerState.h"
#include "NG_InventoryItemAsset.h"
#include "NG_ItemAsset.h"

UNG_ItemBlueprintFunctionLibrary::UNG_ItemBlueprintFunctionLibrary() {
}

void UNG_ItemBlueprintFunctionLibrary::SortItems(ANG_PlayerState* PlayerState, TArray<UNG_ItemAsset*>& Array) {
}

UNG_ItemAsset* UNG_ItemBlueprintFunctionLibrary::GetRandomItem(const AActor* Instigator, const FGameplayTagContainer RequireTags, const FGameplayTagContainer IgnoreTags, bool CanDropOnly, bool UseItemRarity) {
    return NULL;
}

TArray<UNG_ItemAsset*> UNG_ItemBlueprintFunctionLibrary::GetItems(const AActor* Instigator, const FGameplayTagContainer RequireTags, const FGameplayTagContainer IgnoreTags, bool CanDropOnly, bool IgnoreDropAndProgressionRequirements) {
    return TArray<UNG_ItemAsset*>();
}

UNG_ItemAsset* UNG_ItemBlueprintFunctionLibrary::GetItemFromName(FName Name, ENG_IsValid& Branches) {
    return NULL;
}

UNG_ItemAsset* UNG_ItemBlueprintFunctionLibrary::GetItemAssetFromProgressionTag(FGameplayTag Tag, ENG_IsValid& Branches) {
    return NULL;
}

UNG_InventoryItemAsset* UNG_ItemBlueprintFunctionLibrary::GetInventoryItemAssetFromTag(FGameplayTag Tag, ENG_IsValid& Branches) {
    return NULL;
}

void UNG_ItemBlueprintFunctionLibrary::FilterItemsByDropRequirements(const AActor* Instigator, TArray<UNG_ItemAsset*>& Items) {
}


