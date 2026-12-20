#include "NG_GameState.h"
#include "NG_Run_GameMode.h"
#include "Net/UnrealNetwork.h"
#include "Templates/SubclassOf.h"
#include "NG_GameMode.h"
#include "NG_NonPlayable_Character.h"
#include "NG_PlayerState.h"
#include "UObject/Object.h"

ANG_GameState::ANG_GameState(const FObjectInitializer& ObjectInitializer) : Super(ObjectInitializer) {
    this->LevelTargetBloodOverride = -1.00f;
    this->LevelIndex = -1;
    this->CurrentLevelStreamingObject = NULL;
    this->bServerIsLoadingLevel = false;
    this->SelectedGameMode = ANG_Run_GameMode::StaticClass();
    this->Difficulty = ENG_Difficulty::Normal;
    this->AwarenessLevel = 0;
    this->Domain = ENG_Domain::Majin;
    this->CurseManager = NULL;
    this->BreakableManager = NULL;
    this->EnemyManager = NULL;
    this->EventManager = NULL;
    this->LootManager = NULL;
    this->EventManagerClass = NULL;
    this->LootManagerClass = NULL;
    this->BreakableManagerClass = NULL;
}

FNG_ReadyUpGateHandle ANG_GameState::StartReadyUpGate(float MaxWaitDuration, float MaxWaitDurationAfterFirstReady) {
    return FNG_ReadyUpGateHandle{};
}

void ANG_GameState::SetReadyUpGateEndsIn(FNG_ReadyUpGateHandle Handle, float EndsIn) {
}

void ANG_GameState::ServerLoadLevel(FNG_LevelLoadingData LevelDataStruct) {
}

void ANG_GameState::OnRep_SelectedGameMode(TSubclassOf<ANG_GameMode> PreviousGameMode) {
}

void ANG_GameState::OnRep_Domain() {
}

void ANG_GameState::OnRep_Difficulty() {
}

void ANG_GameState::OnRep_CurrentLevel(FNG_LevelLoadingData PreviousLevel) {
}

void ANG_GameState::OnRep_CurrentGate(FNG_ReadyUpGate OldGate) {
}

void ANG_GameState::OnRep_Awareness() {
}

void ANG_GameState::MulticastLevelStarted_Implementation() {
}

void ANG_GameState::MulticastHandleNPCDeath_Implementation(ANG_NonPlayable_Character* NPC) {
}

void ANG_GameState::HandleNPCDeath(ANG_NonPlayable_Character* NPC) {
}

int32 ANG_GameState::GetNumPlayersAlive() {
    return 0;
}

int32 ANG_GameState::GetNumPlayers(const UObject* WorldContextObject) {
    return 0;
}

void ANG_GameState::GetNGPlayerArray(TArray<ANG_PlayerState*>& OutArray) {
}

void ANG_GameState::GetLifetimeReplicatedProps(TArray<FLifetimeProperty>& OutLifetimeProps) const {
    Super::GetLifetimeReplicatedProps(OutLifetimeProps);
    
    DOREPLIFETIME(ANG_GameState, CurrentLevelStruct);
    DOREPLIFETIME(ANG_GameState, bServerIsLoadingLevel);
    DOREPLIFETIME(ANG_GameState, SelectedGameMode);
    DOREPLIFETIME(ANG_GameState, Difficulty);
    DOREPLIFETIME(ANG_GameState, AwarenessLevel);
    DOREPLIFETIME(ANG_GameState, Domain);
    DOREPLIFETIME(ANG_GameState, CurrentGate);
    DOREPLIFETIME(ANG_GameState, CurseManager);
    DOREPLIFETIME(ANG_GameState, InitRunInfo);
    DOREPLIFETIME(ANG_GameState, BreakableManager);
    DOREPLIFETIME(ANG_GameState, EnemyManager);
    DOREPLIFETIME(ANG_GameState, EventManager);
    DOREPLIFETIME(ANG_GameState, LootManager);
}


