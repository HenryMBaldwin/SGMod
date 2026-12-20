#pragma once
#include "CoreMinimal.h"
#include "Kismet/BlueprintFunctionLibrary.h"
#include "GameplayTagContainer.h"
#include "NG_QuestPart.h"
#include "NG_QuestBlueprintLibrary.generated.h"

class ANG_PlayerState;
class UNG_QuestAsset;

UCLASS(Blueprintable)
class NINJAGARDEN_API UNG_QuestBlueprintLibrary : public UBlueprintFunctionLibrary {
    GENERATED_BODY()
public:
    UNG_QuestBlueprintLibrary();

    UFUNCTION(BlueprintCallable)
    static void GetCurrentQuestProgress(ANG_PlayerState* PlayerState, UNG_QuestAsset* Quest, FGameplayTag& QuestPartTag, int32& CurrentPartTagCount, bool& QuestIsStarted, bool& QuestIsCompleted);
    
    UFUNCTION(BlueprintCallable)
    static TMap<UNG_QuestAsset*, FNG_QuestPart> GetActiveQuests(ANG_PlayerState* PlayerState);
    
};

