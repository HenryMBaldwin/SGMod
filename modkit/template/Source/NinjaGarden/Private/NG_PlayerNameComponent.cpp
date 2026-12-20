#include "NG_PlayerNameComponent.h"

UNG_PlayerNameComponent::UNG_PlayerNameComponent(const FObjectInitializer& ObjectInitializer) : Super(ObjectInitializer) {
    this->bOwnerNoSee = true;
    this->bCastDynamicShadow = false;
    this->bCastStaticShadow = false;
    this->bCastContactShadow = false;
}

void UNG_PlayerNameComponent::HandleEnablePlayerNamesChanged(bool ShowPlayerNames) {
}


