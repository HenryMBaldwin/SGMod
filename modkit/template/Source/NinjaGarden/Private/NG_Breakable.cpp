#include "NG_Breakable.h"
#include "Engine/SceneCapture.h"
//CROSS-MODULE INCLUDE V2: -ModuleName=Engine -ObjectName=StaticMeshComponent -FallbackName=StaticMeshComponent

ANG_Breakable::ANG_Breakable(const FObjectInitializer& ObjectInitializer) : Super(ObjectInitializer.SetDefaultSubobjectClass<UStaticMeshComponent>(TEXT("StaticMesh"))) {
    this->StaticMesh = (UStaticMeshComponent*)RootComponent;
    this->MaxLifeSpanAfterBreak = 10.00f;
    this->CanDissolve = false;
    this->Dissolve_TimeOffset = 5.00f;
    this->Dissolve_FadeOutTime = 2.00f;
    this->MeshShrinkDuration = 4.00f;
    this->MeshShrinkDurationLeft = 4.00f;
}



void ANG_Breakable::HandleOnBreakEvent(const FChaosBreakEvent& BreakEvent) {
}


