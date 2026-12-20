#include "NG_CombatSubsystem.h"
#include "Engine/NetDriver.h"
#include "NG_NonPlayable_Character.h"
#include "NG_PlayerState.h"

UNG_CombatSubsystem::UNG_CombatSubsystem() {
}

bool UNG_CombatSubsystem::PlayersInCombatWithEnemyWithTags(FGameplayTagContainer MustHaveTags, FGameplayTagContainer MustNotHaveTags) {
    return false;
}

void UNG_CombatSubsystem::HandleNPCSpawned(ANG_NonPlayable_Character* NPC) {
}

void UNG_CombatSubsystem::HandleNPCDespawned(ANG_NonPlayable_Character* NPC) {
}

void UNG_CombatSubsystem::HandleNPCDeAggroed(ANG_NonPlayable_Character* NPC) {
}

void UNG_CombatSubsystem::HandleNPCAggroed(ANG_NonPlayable_Character* NPC, const AActor* Target) {
}

void UNG_CombatSubsystem::HandleLevelPreLoad(FNG_LevelLoadingData CurrentLevel, FNG_LevelLoadingData NextLevel) {
}

void UNG_CombatSubsystem::HandleLevelPostLoad(FNG_LevelLoadingData CurrentLevel) {
}

TArray<ANG_NonPlayable_Character*> UNG_CombatSubsystem::GetEnemiesPlayerIsInCombatWith(ANG_PlayerState* Player, FGameplayTagContainer MustHaveTags, FGameplayTagContainer MustNotHaveTags) {
    return TArray<ANG_NonPlayable_Character*>();
}

TArray<ANG_NonPlayable_Character*> UNG_CombatSubsystem::GetAllEnemiesInCombat(FGameplayTagQuery TagQuery) {
    return TArray<ANG_NonPlayable_Character*>();
}


