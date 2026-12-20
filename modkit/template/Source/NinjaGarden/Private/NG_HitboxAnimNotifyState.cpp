#include "NG_HitboxAnimNotifyState.h"
#include "Components/MeshComponent.h"
#include "NG_HitboxComponent.h"

UNG_HitboxAnimNotifyState::UNG_HitboxAnimNotifyState() {
    this->DrawDebug = false;
    this->OverlapCooldown = -1.00f;
}

void UNG_HitboxAnimNotifyState::RemoveAllCollidersWithTag(const UMeshComponent* MeshComp, const FName Tag) {
}

void UNG_HitboxAnimNotifyState::GetSpawnedColliders(const UMeshComponent* MeshComp, TArray<UNG_HitboxComponent*>& MeshComps) const {
}

void UNG_HitboxAnimNotifyState::GetCollidersWithTag(const UMeshComponent* MeshComp, FName Tag, TArray<UNG_HitboxComponent*>& MeshComps) {
}


