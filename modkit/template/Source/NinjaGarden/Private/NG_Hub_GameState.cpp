#include "NG_Hub_GameState.h"
#include "Net/UnrealNetwork.h"

ANG_Hub_GameState::ANG_Hub_GameState(const FObjectInitializer& ObjectInitializer) : Super(ObjectInitializer) {
    this->IsPostRun = false;
    this->Victory = false;
    this->SelectedIndex = -1;
}

void ANG_Hub_GameState::SetSelectedMapIndex(int32 InSelectedIndex) {
}

void ANG_Hub_GameState::OnRep_SelectedMapIndex() {
}

void ANG_Hub_GameState::GetLifetimeReplicatedProps(TArray<FLifetimeProperty>& OutLifetimeProps) const {
    Super::GetLifetimeReplicatedProps(OutLifetimeProps);
    
    DOREPLIFETIME(ANG_Hub_GameState, IsPostRun);
    DOREPLIFETIME(ANG_Hub_GameState, Victory);
    DOREPLIFETIME(ANG_Hub_GameState, SelectedIndex);
}


