#pragma once
#include "CoreMinimal.h"
#include "Engine/LevelScriptActor.h"
#include "NG_Level_Startup.generated.h"

class UNG_SaveFormat_Base;

UCLASS(Blueprintable)
class NINJAGARDEN_API ANG_Level_Startup : public ALevelScriptActor {
    GENERATED_BODY()
public:
    ANG_Level_Startup(const FObjectInitializer& ObjectInitializer);

    UFUNCTION(BlueprintCallable)
    void HandleProgressionLoaded(UNG_SaveFormat_Base* Save);
    
    UFUNCTION(BlueprintCallable)
    void HandleLoginComplete(int32 LocalUserNum, bool bWasSuccessful, const FString& UserId, const FString& Error);
    
};

