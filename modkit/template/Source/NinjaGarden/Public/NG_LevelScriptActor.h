#pragma once
#include "CoreMinimal.h"
#include "Engine/LevelScriptActor.h"
#include "NG_LevelLoadingData.h"
#include "NG_LevelScriptActor.generated.h"

UCLASS(Blueprintable)
class NINJAGARDEN_API ANG_LevelScriptActor : public ALevelScriptActor {
    GENERATED_BODY()
public:
    ANG_LevelScriptActor(const FObjectInitializer& ObjectInitializer);

    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    void OnLevelPreUnLoad(FNG_LevelLoadingData CurrentLevel);
    
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    void OnLevelPostLoad(FNG_LevelLoadingData CurrentLevel);
    
};

