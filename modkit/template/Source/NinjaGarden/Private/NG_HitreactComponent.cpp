#include "NG_HitreactComponent.h"
#include "Engine/NetDriver.h"
#include "GameFramework/Controller.h"
#include "GameFramework/Pawn.h"

UNG_HitreactComponent::UNG_HitreactComponent(const FObjectInitializer& ObjectInitializer) : Super(ObjectInitializer) {
    this->JiggleRootBones.AddDefaulted(1);
    this->IgnoreBones.AddDefaulted(2);
    this->IsEnabled = true;
    this->SkeletalMesh = NULL;
}

void UNG_HitreactComponent::Player_HandleDamageReceived(FNG_DamageEvent DamageReceived, AActor* SourceActor) {
}

void UNG_HitreactComponent::NPC_HandleDamageReceived(FNG_DamageEvent Damage) {
}

void UNG_HitreactComponent::HitReact(FVector Impulse, float InDuration, float InBlendWeight) {
}

void UNG_HitreactComponent::HandlePlayerControllerChanged(APawn* Pawn, AController* OldController, AController* NewController) {
}


