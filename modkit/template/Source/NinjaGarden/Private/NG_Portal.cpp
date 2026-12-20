#include "NG_Portal.h"
//CROSS-MODULE INCLUDE V2: -ModuleName=Engine -ObjectName=SceneComponent -FallbackName=SceneComponent
#include "Net/UnrealNetwork.h"
#include "Components/SceneComponent.h"

ANG_Portal::ANG_Portal(const FObjectInitializer& ObjectInitializer) : Super(ObjectInitializer) {
    this->bReplicates = true;
    const FProperty* p_RemoteRole = GetClass()->FindPropertyByName("RemoteRole");
    (*p_RemoteRole->ContainerPtrToValuePtr<TEnumAsByte<ENetRole>>(this)) = ROLE_SimulatedProxy;
    this->RootComponent = CreateDefaultSubobject<USceneComponent>(TEXT("Root"));
    this->IsEnabled = true;
}

void ANG_Portal::SetIsEnabled(bool InIsEnabled) {
}

void ANG_Portal::OnRep_IsEnabled(bool OldIsEnabled) {
}


void ANG_Portal::GetLifetimeReplicatedProps(TArray<FLifetimeProperty>& OutLifetimeProps) const {
    Super::GetLifetimeReplicatedProps(OutLifetimeProps);
    
    DOREPLIFETIME(ANG_Portal, GameplayTags);
    DOREPLIFETIME(ANG_Portal, IsEnabled);
}


