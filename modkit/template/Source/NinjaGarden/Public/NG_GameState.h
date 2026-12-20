#pragma once
#include "CoreMinimal.h"
#include "GameFramework/GameStateBase.h"
#include "GameplayTagContainer.h"
#include "GameplayTagAssetInterface.h"
#include "GameplayTagContainer.h"
#include "ENG_Difficulty.h"
#include "ENG_Domain.h"
#include "NG_InitRunInfo.h"
#include "NG_LevelLoadingData.h"
#include "NG_OnAwarenessChangedDelegate.h"
#include "NG_OnDifficultyChangedDelegate.h"
#include "NG_OnDomainChangedDelegate.h"
#include "NG_OnNPCEventDelegate.h"
#include "NG_OnNumPlayersChangedDelegate.h"
#include "NG_OnPlayerStateAddedDelegate.h"
#include "NG_OnPlayerStateRemovedDelegate.h"
#include "NG_ReadyUpGate.h"
#include "NG_ReadyUpGateHandle.h"
#include "Templates/SubclassOf.h"
#include "NG_GameState.generated.h"

class ANG_Breakable_Manager;
class ANG_CurseManager;
class ANG_EnemyManager;
class ANG_EventManager;
class ANG_GameMode;
class ANG_LootManager;
class ANG_NonPlayable_Character;
class ANG_PlayerState;
class ULevelStreamingDynamic;
class UObject;

UCLASS(Blueprintable)
class NINJAGARDEN_API ANG_GameState : public AGameStateBase, public IGameplayTagAssetInterface {
    GENERATED_BODY()
public:
    virtual void GetOwnedGameplayTags(FGameplayTagContainer& TagContainer) const override {}
    UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FNG_OnNumPlayersChanged OnNumPlayersChanged;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float LevelTargetBloodOverride;
    
    UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FNG_OnPlayerStateAdded OnPlayerStateAdded;
    
    UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FNG_OnPlayerStateRemoved OnPlayerStateRemoved;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    int32 LevelIndex;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, ReplicatedUsing=OnRep_CurrentLevel, meta=(AllowPrivateAccess=true))
    FNG_LevelLoadingData CurrentLevelStruct;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    ULevelStreamingDynamic* CurrentLevelStreamingObject;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Replicated, meta=(AllowPrivateAccess=true))
    bool bServerIsLoadingLevel;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Transient, ReplicatedUsing=OnRep_SelectedGameMode, meta=(AllowPrivateAccess=true))
    TSubclassOf<ANG_GameMode> SelectedGameMode;
    
    UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FNG_OnDifficultyChanged OnDifficultyChanged;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Transient, ReplicatedUsing=OnRep_Difficulty, meta=(AllowPrivateAccess=true))
    ENG_Difficulty Difficulty;
    
    UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FNG_OnAwarenessChanged OnAwarenessChanged;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Transient, ReplicatedUsing=OnRep_Awareness, meta=(AllowPrivateAccess=true))
    int32 AwarenessLevel;
    
    UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FNG_OnDomainChanged OnDomainChanged;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Transient, ReplicatedUsing=OnRep_Domain, meta=(AllowPrivateAccess=true))
    ENG_Domain Domain;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, ReplicatedUsing=OnRep_CurrentGate, meta=(AllowPrivateAccess=true))
    FNG_ReadyUpGate CurrentGate;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Replicated, meta=(AllowPrivateAccess=true))
    ANG_CurseManager* CurseManager;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Replicated, meta=(AllowPrivateAccess=true))
    FNG_InitRunInfo InitRunInfo;
    
    UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FNG_OnNPCEvent OnNPCDeath;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FGameplayTagContainer GameStateTagContainer;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Replicated, meta=(AllowPrivateAccess=true))
    ANG_Breakable_Manager* BreakableManager;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Replicated, meta=(AllowPrivateAccess=true))
    ANG_EnemyManager* EnemyManager;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Replicated, meta=(AllowPrivateAccess=true))
    ANG_EventManager* EventManager;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Replicated, meta=(AllowPrivateAccess=true))
    ANG_LootManager* LootManager;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TSubclassOf<ANG_EventManager> EventManagerClass;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TSubclassOf<ANG_LootManager> LootManagerClass;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TSubclassOf<ANG_Breakable_Manager> BreakableManagerClass;
    
    ANG_GameState(const FObjectInitializer& ObjectInitializer);

    virtual void GetLifetimeReplicatedProps(TArray<FLifetimeProperty>& OutLifetimeProps) const override;

    UFUNCTION(BlueprintCallable)
    FNG_ReadyUpGateHandle StartReadyUpGate(float MaxWaitDuration, float MaxWaitDurationAfterFirstReady);
    
    UFUNCTION(BlueprintCallable)
    void SetReadyUpGateEndsIn(FNG_ReadyUpGateHandle Handle, float EndsIn);
    
    UFUNCTION(BlueprintCallable)
    void ServerLoadLevel(FNG_LevelLoadingData LevelDataStruct);
    
    UFUNCTION(BlueprintCallable)
    void OnRep_SelectedGameMode(TSubclassOf<ANG_GameMode> PreviousGameMode);
    
    UFUNCTION(BlueprintCallable)
    void OnRep_Domain();
    
    UFUNCTION(BlueprintCallable)
    void OnRep_Difficulty();
    
    UFUNCTION(BlueprintCallable)
    void OnRep_CurrentLevel(FNG_LevelLoadingData PreviousLevel);
    
    UFUNCTION(BlueprintCallable)
    void OnRep_CurrentGate(FNG_ReadyUpGate OldGate);
    
    UFUNCTION(BlueprintCallable)
    void OnRep_Awareness();
    
    UFUNCTION(BlueprintCallable, NetMulticast, Reliable)
    void MulticastLevelStarted();
    
    UFUNCTION(BlueprintCallable, NetMulticast, Unreliable)
    void MulticastHandleNPCDeath(ANG_NonPlayable_Character* NPC);
    
    UFUNCTION(BlueprintCallable)
    void HandleNPCDeath(ANG_NonPlayable_Character* NPC);
    
    UFUNCTION(BlueprintCallable)
    int32 GetNumPlayersAlive();
    
    UFUNCTION(BlueprintCallable, BlueprintPure, meta=(WorldContext="WorldContextObject"))
    static int32 GetNumPlayers(const UObject* WorldContextObject);
    
    UFUNCTION(BlueprintCallable)
    void GetNGPlayerArray(TArray<ANG_PlayerState*>& OutArray);
    

    // Fix for true pure virtual functions not being implemented
    UFUNCTION(BlueprintCallable)
    bool HasMatchingGameplayTag(FGameplayTag TagToCheck) const override PURE_VIRTUAL(HasMatchingGameplayTag, return false;);
    
    UFUNCTION(BlueprintCallable)
    bool HasAnyMatchingGameplayTags(const FGameplayTagContainer& TagContainer) const override PURE_VIRTUAL(HasAnyMatchingGameplayTags, return false;);
    
    UFUNCTION(BlueprintCallable)
    bool HasAllMatchingGameplayTags(const FGameplayTagContainer& TagContainer) const override PURE_VIRTUAL(HasAllMatchingGameplayTags, return false;);
    
protected:
    UFUNCTION(BlueprintCallable)
    FGameplayTagContainer BP_GetOwnedGameplayTags() const override PURE_VIRTUAL(BP_GetOwnedGameplayTags, return FGameplayTagContainer{};);
    
};

