#pragma once
#include "CoreMinimal.h"
#include "Kismet/BlueprintFunctionLibrary.h"
#include "GameplayTagContainer.h"
#include "ENG_IsValid.h"
#include "NG_BlueprintFunctionLibrary_Concepts.generated.h"

class UNG_Concept;

UCLASS(Blueprintable)
class NINJAGARDEN_API UNG_BlueprintFunctionLibrary_Concepts : public UBlueprintFunctionLibrary {
    GENERATED_BODY()
public:
    UNG_BlueprintFunctionLibrary_Concepts();

private:
    UFUNCTION(BlueprintCallable)
    static UNG_Concept* GetSafeConceptFromTag(FGameplayTag Tag, ENG_IsValid& Branches);
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    static UNG_Concept* GetConceptFromTag(FGameplayTag Tag);
    
};

