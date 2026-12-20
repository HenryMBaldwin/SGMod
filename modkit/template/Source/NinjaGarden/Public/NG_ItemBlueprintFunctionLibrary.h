#pragma once
#include "CoreMinimal.h"
#include "Kismet/BlueprintFunctionLibrary.h"
#include "GameplayTagContainer.h"
#include "GameplayTagContainer.h"
#include "ENG_IsValid.h"
#include "NG_ItemBlueprintFunctionLibrary.generated.h"

class AActor;
class ANG_PlayerState;
class UNG_InventoryItemAsset;
class UNG_ItemAsset;

UCLASS(Blueprintable)
class NINJAGARDEN_API UNG_ItemBlueprintFunctionLibrary : public UBlueprintFunctionLibrary {
    GENERATED_BODY()
public:
    UNG_ItemBlueprintFunctionLibrary();

    UFUNCTION(BlueprintCallable)
    static void SortItems(ANG_PlayerState* PlayerState, UPARAM(Ref) TArray<UNG_ItemAsset*>& Array);
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    static UNG_ItemAsset* GetRandomItem(const AActor* Instigator, const FGameplayTagContainer RequireTags, const FGameplayTagContainer IgnoreTags, bool CanDropOnly, bool UseItemRarity);
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    static TArray<UNG_ItemAsset*> GetItems(const AActor* Instigator, const FGameplayTagContainer RequireTags, const FGameplayTagContainer IgnoreTags, bool CanDropOnly, bool IgnoreDropAndProgressionRequirements);
    
    UFUNCTION(BlueprintCallable)
    static UNG_ItemAsset* GetItemFromName(FName Name, ENG_IsValid& Branches);
    
    UFUNCTION(BlueprintCallable)
    static UNG_ItemAsset* GetItemAssetFromProgressionTag(FGameplayTag Tag, ENG_IsValid& Branches);
    
    UFUNCTION(BlueprintCallable)
    static UNG_InventoryItemAsset* GetInventoryItemAssetFromTag(FGameplayTag Tag, ENG_IsValid& Branches);
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    static void FilterItemsByDropRequirements(const AActor* Instigator, UPARAM(Ref) TArray<UNG_ItemAsset*>& Items);
    
};

