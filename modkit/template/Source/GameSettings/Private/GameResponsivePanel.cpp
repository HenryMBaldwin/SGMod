#include "GameResponsivePanel.h"
#include "GameResponsivePanelSlot.h"
#include "Components/Widget.h"
//CROSS-MODULE INCLUDE V2: -ModuleName=UMG -ObjectName=ESlateVisibility -FallbackName=ESlateVisibility

UGameResponsivePanel::UGameResponsivePanel() {
    this->bIsVariable = false;
    this->Visibility = ESlateVisibility::SelfHitTestInvisible;
    this->bCanStackVertically = true;
}

UGameResponsivePanelSlot* UGameResponsivePanel::AddChildToGameResponsivePanel(UWidget* Content) {
    return NULL;
}


