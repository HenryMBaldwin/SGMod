#include "NG_TargetComponent.h"
//CROSS-MODULE INCLUDE V2: -ModuleName=UMG -ObjectName=EWidgetSpace -FallbackName=EWidgetSpace

UNG_TargetComponent::UNG_TargetComponent(const FObjectInitializer& ObjectInitializer) : Super(ObjectInitializer) {
    this->bCanEverAffectNavigation = false;
    this->CanCharacterStepUpOn = ECB_No;
    this->Space = EWidgetSpace::Screen;
    this->bIsTargetable = true;
}

void UNG_TargetComponent::SetTargetable_Implementation(bool Targetable) {
}


