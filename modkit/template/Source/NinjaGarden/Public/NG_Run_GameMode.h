#pragma once
#include "CoreMinimal.h"
#include "Engine/TimerHandle.h"
#include "ENG_VictoryState.h"
#include "NG_GameMode.h"
#include "NG_Run_GameMode.generated.h"

class ANG_NonPlayable_Character;
class ANG_Run_GameState;
class UNG_AwarenessAsset;
class UNG_CorruptionCard;

UCLASS(Blueprintable, NonTransient)
class NINJAGARDEN_API ANG_Run_GameMode : public ANG_GameMode {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TArray<FName> QueuedSpecialLevels;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    int32 LevelIndex;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    bool HasTriggeredBlacksmithEvent;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FTimerHandle ExitRunTimerHandle;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float ExitDuration;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Transient, meta=(AllowPrivateAccess=true))
    TMap<UNG_AwarenessAsset*, UNG_CorruptionCard*> AppliedAwareness;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    bool FromTutorial;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    ANG_Run_GameState* Run_GameState;
    
    ANG_Run_GameMode(const FObjectInitializer& ObjectInitializer);

    UFUNCTION(BlueprintCallable)
    void LevelCompleted();
    
    UFUNCTION(BlueprintCallable)
    void HandleNPCDeath(ANG_NonPlayable_Character* NPC);
    
    UFUNCTION(BlueprintCallable)
    void HandleLevelHidden();
    
    UFUNCTION(BlueprintCallable)
    void EndRun(ENG_VictoryState VictoryState);
    
protected:
    UFUNCTION(BlueprintCallable)
    void CheckIfReadyToStart();
    
};

