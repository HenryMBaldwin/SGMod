#pragma once
#include "CoreMinimal.h"
#include "GameFramework/GameModeBase.h"
#include "NG_InitRunInfo.h"
#include "NG_LevelLoadingData.h"
#include "NG_GameMode.generated.h"

class ANG_PlayerController;
class ANG_PlayerState;

UCLASS(Blueprintable, NonTransient)
class NINJAGARDEN_API ANG_GameMode : public AGameModeBase {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TArray<ANG_PlayerState*> InactivePlayerArray;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    int32 MaxInactivePlayers;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float InactivePlayerStateLifeSpan;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    bool IsOnlineGameMode;
    
    ANG_GameMode(const FObjectInitializer& ObjectInitializer);

    UFUNCTION(BlueprintCallable)
    void UnstuckPlayer(ANG_PlayerController* Controller);
    
    UFUNCTION(BlueprintCallable)
    void StartTutorial(bool FirstTime);
    
    UFUNCTION(BlueprintCallable)
    void StartRun(FNG_InitRunInfo RunInfo);
    
    UFUNCTION(BlueprintCallable)
    void LoadRun();
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    bool HasAllClientsLoadedCurrentWorld();
    
    UFUNCTION(BlueprintCallable)
    void HandleLevelPreLoad(FNG_LevelLoadingData InCurrentLevel, FNG_LevelLoadingData InNextLevel);
    
    UFUNCTION(BlueprintCallable)
    void HandleLevelPostLoad(FNG_LevelLoadingData LoadedLevel);
    
    UFUNCTION(BlueprintCallable)
    bool CanLoadRun();
    
};

