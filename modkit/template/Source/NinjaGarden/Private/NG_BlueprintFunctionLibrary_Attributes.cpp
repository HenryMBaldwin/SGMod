#include "NG_BlueprintFunctionLibrary_Attributes.h"
#include "NG_AttributeAsset.h"

UNG_BlueprintFunctionLibrary_Attributes::UNG_BlueprintFunctionLibrary_Attributes() {
}

FGameplayTag UNG_BlueprintFunctionLibrary_Attributes::TryGetGameplayTagFromAttribute(FGameplayAttribute Attribute) {
    return FGameplayTag{};
}

UNG_AttributeAsset* UNG_BlueprintFunctionLibrary_Attributes::GetSafeAttributeAssetFromTag(FGameplayTag Tag, ENG_IsValid& Branches) {
    return NULL;
}

UNG_AttributeAsset* UNG_BlueprintFunctionLibrary_Attributes::GetSafeAttributeAssetFromAttribute(FGameplayAttribute Attribute, ENG_IsValid& Branches) {
    return NULL;
}

UNG_AttributeAsset* UNG_BlueprintFunctionLibrary_Attributes::GetAttributeAssetFromTag(FGameplayTag Tag) {
    return NULL;
}

UNG_AttributeAsset* UNG_BlueprintFunctionLibrary_Attributes::GetAttributeAssetFromAttribute(FGameplayAttribute Attribute) {
    return NULL;
}


