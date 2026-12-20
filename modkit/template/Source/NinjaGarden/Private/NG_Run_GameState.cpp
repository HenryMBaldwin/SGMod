#include "NG_Run_GameState.h"
#include "Net/UnrealNetwork.h"

ANG_Run_GameState::ANG_Run_GameState(const FObjectInitializer& ObjectInitializer) : Super(ObjectInitializer) {
    this->IsLoadingLevel = false;
    this->NiagaraChaosInterfaceActor = NULL;
    this->NiagaraChaosInterfaceSystem = NULL;
}

void ANG_Run_GameState::OnRep_OnRunInfoChanged(FNG_RunInfo OldRunInfo) {
}

void ANG_Run_GameState::OnLevelShown() {
}

void ANG_Run_GameState::OnLevelHidden() {
}

void ANG_Run_GameState::Multicast_RunEnded_Implementation(ENG_VictoryState VictoryState) {
}


void ANG_Run_GameState::GetLifetimeReplicatedProps(TArray<FLifetimeProperty>& OutLifetimeProps) const {
    Super::GetLifetimeReplicatedProps(OutLifetimeProps);
    
    DOREPLIFETIME(ANG_Run_GameState, RunInfo);
}


