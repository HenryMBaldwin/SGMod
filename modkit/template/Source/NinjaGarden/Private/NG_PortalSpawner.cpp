#include "NG_PortalSpawner.h"
#include "Components/SceneComponent.h"
//CROSS-MODULE INCLUDE V2: -ModuleName=Engine -ObjectName=SceneComponent -FallbackName=SceneComponent

ANG_PortalSpawner::ANG_PortalSpawner(const FObjectInitializer& ObjectInitializer) : Super(ObjectInitializer) {
    this->bNetLoadOnClient = false;
    this->RootComponent = CreateDefaultSubobject<USceneComponent>(TEXT("Root"));
    this->Portals.AddDefaulted(1);
}

void ANG_PortalSpawner::ForceShowPortals() {
}

void ANG_PortalSpawner::ForceHidePortals() {
}


