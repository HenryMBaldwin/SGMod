#include "NG_RevolvingStaircase.h"
#include "Components/InstancedStaticMeshComponent.h"
//CROSS-MODULE INCLUDE V2: -ModuleName=Engine -ObjectName=InstancedStaticMeshComponent -FallbackName=InstancedStaticMeshComponent

ANG_RevolvingStaircase::ANG_RevolvingStaircase(const FObjectInitializer& ObjectInitializer) : Super(ObjectInitializer) {
    this->bReplicates = true;
    const FProperty* p_RemoteRole = GetClass()->FindPropertyByName("RemoteRole");
    (*p_RemoteRole->ContainerPtrToValuePtr<TEnumAsByte<ENetRole>>(this)) = ROLE_SimulatedProxy;
    this->InstancedStaticMeshComponent = CreateDefaultSubobject<UInstancedStaticMeshComponent>(TEXT("InstancedStaticMeshComponent"));
    this->NumberOfSteps = 150;
    this->Radius = 500.00f;
    this->GoalZLocation = -500.00f;
    this->GoalRotation = 180.00f;
    this->TimeBetweenTicks = 0.00f;
    this->DelayPerStepStart = 0.25f;
    this->DelayBeforeGoingOut = 3.00f;
    this->DelayBeforeGoingIn = 10.00f;
    this->TravelTimePerStep = 1.25f;
    this->bIsEnabled = false;
}


void ANG_RevolvingStaircase::MulticastStartGoingOut_Implementation() {
}

void ANG_RevolvingStaircase::MulticastStartGoingIn_Implementation() {
}

void ANG_RevolvingStaircase::MulticastSetStartPosition_Implementation(const bool InIsGoingOut, const float InTimeSinceStart) {
}




