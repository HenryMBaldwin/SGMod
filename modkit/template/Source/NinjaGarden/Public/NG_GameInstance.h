#pragma once
#include "CoreMinimal.h"
#include "UObject/NoExportTypes.h"
#include "Engine/GameInstance.h"
#include "NG_LevelLoadingData.h"
#include "NG_OnLevelHiddenDelegate.h"
#include "NG_OnLevelPostLoadDelegate.h"
#include "NG_OnLevelPreLoadDelegate.h"
#include "NG_OnNPCAggroedDelegate.h"
#include "NG_OnNPCEventDelegate.h"
#include "NG_OnPlayerAddedOrRemovedDelegate.h"
#include "NG_OnSaveRunStartedDelegate.h"
#include "NG_OnSpawnsInitializedDelegate.h"
#include "NG_ReadyUpGate_EndTimeChangedDelegateDelegate.h"
#include "NG_ReadyUpGate_FinishedDelegateDelegate.h"
#include "NG_ReadyUpGate_PlayerReadyDelegateDelegate.h"
#include "NG_ReadyUpGate_StartedDelegateDelegate.h"
#include "NG_GameInstance.generated.h"

class ANG_PlayerState;
class UCommonActivatableWidget;
class UDataTable;

UCLASS(Blueprintable, NonTransient)
class NINJAGARDEN_API UNG_GameInstance : public UGameInstance {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    UDataTable* LevelData;
    
    UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FNG_OnLevelPreLoad OnLevelPreLoad;
    
    UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FNG_OnLevelHidden OnLevelHidden;
    
    UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FNG_OnLevelPostLoad OnLevelPostLoad;
    
    UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FNG_OnLevelPostLoad OnLevelStarted;
    
    UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FNG_OnLevelPostLoad OnLevelCompleted;
    
    UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FNG_OnNPCEvent OnNPCSpawned;
    
    UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FNG_OnNPCEvent OnNPCDespawned;
    
    UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FNG_OnNPCAggroed OnNPCAggroed;
    
    UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FNG_OnNPCEvent OnNPCDeAggroed;
    
    UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FNG_OnNPCEvent OnNPCDeath;
    
    UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FNG_OnPlayerAddedOrRemoved OnPlayerAdded;
    
    UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FNG_OnPlayerAddedOrRemoved OnPlayerRemoved;
    
    UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FNG_OnSpawnsInitialized OnSpawnsInitialized;
    
    UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FNG_OnSaveRunStarted OnSaveRunStarted;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Transient, meta=(AllowPrivateAccess=true))
    bool FromTutorial;
    
    UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FNG_ReadyUpGate_StartedDelegate OnReadyUpGate_Started;
    
    UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FNG_ReadyUpGate_FinishedDelegate OnReadyUpGate_Finished;
    
    UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FNG_ReadyUpGate_EndTimeChangedDelegate OnReadyUpGate_EndTimeChanged;
    
    UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FNG_ReadyUpGate_PlayerReadyDelegate OnReadyUpGate_PlayerReady;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, Transient, meta=(AllowPrivateAccess=true))
    UCommonActivatableWidget* RunEndedWidget;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
    UCommonActivatableWidget* BuildVersionWidget;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TMap<FName, FLinearColor> GlobalColorCollectionMap;
    
    UNG_GameInstance();

    UFUNCTION(BlueprintCallable)
    void ResetRunEndedWidgets();
    
    UFUNCTION(BlueprintCallable)
    void HandleLevelPreLoad(FNG_LevelLoadingData CurrentLevel, FNG_LevelLoadingData NextLevel);
    
    UFUNCTION(BlueprintCallable)
    void HandleLevelPostLoad(FNG_LevelLoadingData CurrentLevel);
    
    UFUNCTION(BlueprintCallable)
    void HandleInvalidSessionAccepted();
    
    UFUNCTION(BlueprintCallable)
    TArray<ANG_PlayerState*> GetPlayers();
    
    UFUNCTION(BlueprintCallable)
    void ForceCrash();
    
    UFUNCTION(BlueprintCallable)
    void CreateRunEndedWidget();
    
};

