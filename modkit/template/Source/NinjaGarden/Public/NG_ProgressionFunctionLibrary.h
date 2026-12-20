#pragma once
#include "CoreMinimal.h"
#include "Kismet/BlueprintFunctionLibrary.h"
#include "GameplayTagContainer.h"
#include "NG_ProgressionFunctionLibrary.generated.h"

class ANG_PlayerState;
class UObject;

UCLASS(Blueprintable)
class NINJAGARDEN_API UNG_ProgressionFunctionLibrary : public UBlueprintFunctionLibrary {
    GENERATED_BODY()
public:
    UNG_ProgressionFunctionLibrary();

    UFUNCTION(BlueprintCallable, BlueprintPure, meta=(WorldContext="WorldContextObject"))
    static TArray<ANG_PlayerState*> PlayersAtQuestStep(const UObject* WorldContextObject, const FGameplayTag& QuestTag, int32 RequiredValue);
    
    UFUNCTION(BlueprintCallable, BlueprintPure, meta=(WorldContext="WorldContextObject"))
    static TArray<ANG_PlayerState*> PlayerNeedsToVisitBlacksmith(const UObject* WorldContextObject);
    
    UFUNCTION(BlueprintCallable)
    static void GetProgressionUnlocks(const ANG_PlayerState* PlayerState, FGameplayTag ProgressionTag, TMap<FGameplayTag, int32>& Pending, int32& PendingCount, TMap<FGameplayTag, int32>& Unlocked, int32& UnlockedCount);
    
};

