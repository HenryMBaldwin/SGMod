#pragma once
#include "CoreMinimal.h"
#include "UObject/Object.h"
#include "GameplayTagContainer.h"
#include "NG_LevelLoadingData.h"
#include "NG_QuestLogic.generated.h"

class ANG_GameMode;
class ANG_PlayerState;
class UNG_QuestAsset;

UCLASS(Abstract, Blueprintable)
class NINJAGARDEN_API UNG_QuestLogic : public UObject {
    GENERATED_BODY()
public:
    UNG_QuestLogic();

    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    void OnPerPlayerLevelStartedForActivePart(ANG_GameMode* GameMode, UNG_QuestAsset* QuestAsset, FNG_LevelLoadingData CurrentLevel, ANG_PlayerState* PlayerState, FGameplayTag Part);
    
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    void OnPerPlayerLevelCompletedForActivePart(ANG_GameMode* GameMode, UNG_QuestAsset* QuestAsset, FNG_LevelLoadingData CurrentLevel, ANG_PlayerState* PlayerState, FGameplayTag Part);
    
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    void OnGlobalLevelStarted(ANG_GameMode* GameMode, UNG_QuestAsset* QuestAsset, FNG_LevelLoadingData CurrentLevel);
    
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    void OnGlobalLevelCompleted(ANG_GameMode* GameMode, UNG_QuestAsset* QuestAsset, FNG_LevelLoadingData CurrentLevel);
    
};

