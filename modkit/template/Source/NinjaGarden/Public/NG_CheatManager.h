#pragma once
#include "CoreMinimal.h"
#include "GameFramework/CheatManager.h"
#include "GameplayTagContainer.h"
#include "ENG_Domain.h"
#include "NG_CheatManager.generated.h"

UCLASS(Blueprintable)
class NINJAGARDEN_API UNG_CheatManager : public UCheatManager {
    GENERATED_BODY()
public:
    UNG_CheatManager();

private:
    UFUNCTION(BlueprintCallable, Exec)
    void UnEquipAllItems();
    
    UFUNCTION(BlueprintCallable, Exec)
    void ToggleUILayerVisibility(const FGameplayTag Tag);
    
    UFUNCTION(BlueprintCallable, Exec)
    void Spectate(bool NewSpectate);
    
    UFUNCTION(BlueprintCallable, Exec)
    void SetProgressionTag(FName GameplayTag, int32 Count);
    
    UFUNCTION(BlueprintCallable, Exec)
    void SetPlayerTeamId(const uint8 PlayerId, const uint8 TeamID);
    
    UFUNCTION(BlueprintCallable, Exec)
    void SetAwarenessProgress(int32 Level, ENG_Domain Domain);
    
    UFUNCTION(BlueprintCallable, Exec)
    void SetAllPlayersTeamId(const uint8 TeamID);
    
    UFUNCTION(BlueprintCallable, Exec)
    void SaveRun();
    
    UFUNCTION(BlueprintCallable, Exec)
    void ReviveAllPlayers();
    
    UFUNCTION(BlueprintCallable, Exec)
    void ResetProgression();
    
    UFUNCTION(BlueprintCallable, Exec)
    void ResetAwarenessProgress(ENG_Domain Domain);
    
    UFUNCTION(BlueprintCallable, Exec)
    void RemoveAllCurses();
    
    UFUNCTION(BlueprintCallable, Exec)
    void RemoveAllAwareness();
    
    UFUNCTION(BlueprintCallable, Exec)
    void LoadRun();
    
    UFUNCTION(BlueprintCallable, Exec)
    void ListProgression();
    
    UFUNCTION(BlueprintCallable, Exec)
    void ListActiveCurses();
    
    UFUNCTION(BlueprintCallable, Exec)
    void ListActiveAwareness();
    
    UFUNCTION(BlueprintCallable, Exec)
    void LevelCompleted();
    
    UFUNCTION(BlueprintCallable, Exec)
    void KillAllEnemies();
    
    UFUNCTION(BlueprintCallable, Exec)
    void HideHUD(bool InIsHidden);
    
    UFUNCTION(BlueprintCallable, Exec)
    void HellaStrong();
    
    UFUNCTION(BlueprintCallable, Exec)
    void GiveRandomWeeds(int32 Amount);
    
    UFUNCTION(BlueprintCallable, Exec)
    void GiveRandomUtility();
    
    UFUNCTION(BlueprintCallable, Exec)
    void GiveRandomSeeds(int32 Amount);
    
    UFUNCTION(BlueprintCallable, Exec)
    void GiveRandomMushrooms(int32 Amount);
    
    UFUNCTION(BlueprintCallable, Exec)
    void GiveRandomItemSetup(int32 Weeds, int32 Seeds, int32 AbilityUpgrades, int32 Mushrooms, bool Utility);
    
    UFUNCTION(BlueprintCallable, Exec)
    void GiveRandomBlessings(int32 Amount);
    
    UFUNCTION(BlueprintCallable, Exec)
    void GiveRandomAbilityUpgrade(int32 Amount);
    
    UFUNCTION(BlueprintCallable, Exec)
    void GiveOneOfEveryItem();
    
    UFUNCTION(BlueprintCallable, Exec)
    void GiveItem(const FString& ClassName, int32 Level);
    
    UFUNCTION(BlueprintCallable, Exec)
    void GiveBlood(float Amount);
    
    UFUNCTION(BlueprintCallable, Exec)
    void DebugPSO();
    
    UFUNCTION(BlueprintCallable, Exec)
    void AddProgressionTag(FName GameplayTag, int32 Count);
    
    UFUNCTION(BlueprintCallable, Exec)
    void AddGameplayEffectToAllPawns(const FString& GameplayEffectClass);
    
    UFUNCTION(BlueprintCallable, Exec)
    void AddCurse(const FString& CurseClass);
    
    UFUNCTION(BlueprintCallable, Exec)
    void AddAwareness(const FString& AwarenessClass);
    
};

