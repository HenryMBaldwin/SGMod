#pragma once
#include "CoreMinimal.h"
#include "Kismet/BlueprintFunctionLibrary.h"
#include "AttributeSet.h"
#include "GameplayTagContainer.h"
#include "ENG_IsValid.h"
#include "NG_BlueprintFunctionLibrary_Attributes.generated.h"

class UNG_AttributeAsset;

UCLASS(Blueprintable)
class NINJAGARDEN_API UNG_BlueprintFunctionLibrary_Attributes : public UBlueprintFunctionLibrary {
    GENERATED_BODY()
public:
    UNG_BlueprintFunctionLibrary_Attributes();

private:
    UFUNCTION(BlueprintCallable)
    static FGameplayTag TryGetGameplayTagFromAttribute(FGameplayAttribute Attribute);
    
    UFUNCTION(BlueprintCallable)
    static UNG_AttributeAsset* GetSafeAttributeAssetFromTag(FGameplayTag Tag, ENG_IsValid& Branches);
    
    UFUNCTION(BlueprintCallable)
    static UNG_AttributeAsset* GetSafeAttributeAssetFromAttribute(FGameplayAttribute Attribute, ENG_IsValid& Branches);
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    static UNG_AttributeAsset* GetAttributeAssetFromTag(FGameplayTag Tag);
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    static UNG_AttributeAsset* GetAttributeAssetFromAttribute(FGameplayAttribute Attribute);
    
};

