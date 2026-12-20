#pragma once
#include "CoreMinimal.h"
#include "Subsystems/GameInstanceSubsystem.h"
#include "GameplayTagContainer.h"
#include "GameplayTagContainer.h"
#include "NG_AggroStruct.h"
#include "NG_DelegateHandleStruct.h"
#include "NG_LevelLoadingData.h"
#include "NG_CombatSubsystem.generated.h"

class AActor;
class ANG_NonPlayable_Character;
class ANG_PlayerState;
class ANG_Player_Character;

UCLASS(Blueprintable)
class NINJAGARDEN_API UNG_CombatSubsystem : public UGameInstanceSubsystem {
    GENERATED_BODY()
public:
    UPROPERTY(EditAnywhere, meta=(AllowPrivateAccess=true))
    TMap<TWeakObjectPtr<ANG_NonPlayable_Character>, FNG_DelegateHandleStruct> AbilityUseMap;
    
    UPROPERTY(EditAnywhere, meta=(AllowPrivateAccess=true))
    TMap<TWeakObjectPtr<ANG_Player_Character>, FNG_AggroStruct> AggroMap;
    
    UNG_CombatSubsystem();

    UFUNCTION(BlueprintCallable)
    bool PlayersInCombatWithEnemyWithTags(FGameplayTagContainer MustHaveTags, FGameplayTagContainer MustNotHaveTags);
    
    UFUNCTION(BlueprintCallable)
    void HandleNPCSpawned(ANG_NonPlayable_Character* NPC);
    
    UFUNCTION(BlueprintCallable)
    void HandleNPCDespawned(ANG_NonPlayable_Character* NPC);
    
    UFUNCTION(BlueprintCallable)
    void HandleNPCDeAggroed(ANG_NonPlayable_Character* NPC);
    
    UFUNCTION(BlueprintCallable)
    void HandleNPCAggroed(ANG_NonPlayable_Character* NPC, const AActor* Target);
    
    UFUNCTION(BlueprintCallable)
    void HandleLevelPreLoad(FNG_LevelLoadingData CurrentLevel, FNG_LevelLoadingData NextLevel);
    
    UFUNCTION(BlueprintCallable)
    void HandleLevelPostLoad(FNG_LevelLoadingData CurrentLevel);
    
    UFUNCTION(BlueprintCallable)
    TArray<ANG_NonPlayable_Character*> GetEnemiesPlayerIsInCombatWith(ANG_PlayerState* Player, FGameplayTagContainer MustHaveTags, FGameplayTagContainer MustNotHaveTags);
    
    UFUNCTION(BlueprintCallable)
    TArray<ANG_NonPlayable_Character*> GetAllEnemiesInCombat(FGameplayTagQuery TagQuery);
    
};

