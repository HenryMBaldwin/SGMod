#pragma once
#include "CoreMinimal.h"
#include "UObject/Object.h"
#include "GameplayTaskOwnerInterface.h"
#include "NG_LevelLoadingData.h"
#include "NG_CorruptionCard.generated.h"

class AActor;
class ANG_NonPlayable_Character;
class ANG_PlayerState;

UCLASS(Abstract, Blueprintable)
class NINJAGARDEN_API UNG_CorruptionCard : public UObject, public IGameplayTaskOwnerInterface {
    GENERATED_BODY()
public:
    UNG_CorruptionCard();

protected:
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    void OnSpawnsInitialized();
    
public:
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    void OnRemoved();
    
protected:
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    void OnPlayerRemoved(ANG_PlayerState* Player);
    
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    void OnPlayerAdded(ANG_PlayerState* Player);
    
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    void OnNPCSpawned(ANG_NonPlayable_Character* NPC, bool IsPlayerHostile);
    
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    void OnNPCDeath(ANG_NonPlayable_Character* NPC, bool IsPlayerHostile);
    
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    void OnNPCDeAggroed(ANG_NonPlayable_Character* NPC, bool IsPlayerHostile);
    
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    void OnNPCAggroed(ANG_NonPlayable_Character* NPC, bool IsPlayerHostile, const AActor* Target);
    
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    void OnLevelStarted(FNG_LevelLoadingData CurrentLevel);
    
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    void OnLevelPreLoad(FNG_LevelLoadingData CurrentLevel, FNG_LevelLoadingData NextLevel);
    
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    void OnLevelLoaded(FNG_LevelLoadingData CurrentLevel);
    
public:
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    void OnActivated();
    
protected:
    UFUNCTION(BlueprintCallable)
    void HandleSpawnsInitialized();
    
    UFUNCTION(BlueprintCallable)
    void HandlePlayerRemoved(ANG_PlayerState* Player);
    
    UFUNCTION(BlueprintCallable)
    void HandlePlayerAdded(ANG_PlayerState* Player);
    
    UFUNCTION(BlueprintCallable)
    void HandleNPCSpawned(ANG_NonPlayable_Character* NPC);
    
    UFUNCTION(BlueprintCallable)
    void HandleNPCDeath(ANG_NonPlayable_Character* NPC);
    
    UFUNCTION(BlueprintCallable)
    void HandleNPCDeAggroed(ANG_NonPlayable_Character* NPC);
    
    UFUNCTION(BlueprintCallable)
    void HandleNPCAggroed(ANG_NonPlayable_Character* NPC, const AActor* Target);
    
    UFUNCTION(BlueprintCallable)
    void HandleLevelStarted(FNG_LevelLoadingData CurrentLevel);
    
    UFUNCTION(BlueprintCallable)
    void HandleLevelPreLoad(FNG_LevelLoadingData CurrentLevel, FNG_LevelLoadingData NextLevel);
    
    UFUNCTION(BlueprintCallable)
    void HandleLevelLoaded(FNG_LevelLoadingData CurrentLevel);
    

    // Fix for true pure virtual functions not being implemented
};

