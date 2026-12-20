#pragma once
#include "CoreMinimal.h"
#include "Subsystems/GameInstanceSubsystem.h"
#include "NG_LevelLoadingData.h"
#include "NG_QuestSubsystem.generated.h"

UCLASS(Blueprintable)
class NINJAGARDEN_API UNG_QuestSubsystem : public UGameInstanceSubsystem {
    GENERATED_BODY()
public:
    UNG_QuestSubsystem();

private:
    UFUNCTION(BlueprintCallable)
    void HandleLevelStarted(FNG_LevelLoadingData CurrentLevel);
    
    UFUNCTION(BlueprintCallable)
    void HandleLevelCompleted(FNG_LevelLoadingData CurrentLevel);
    
};

