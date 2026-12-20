#include "NG_ListView.h"
#include "Components/ListView.h"
//CROSS-MODULE INCLUDE V2: -ModuleName=UMG -ObjectName=ESlateVisibility -FallbackName=ESlateVisibility

UNG_ListView::UNG_ListView() : UListView(FObjectInitializer::Get()) {
    this->Visibility = ESlateVisibility::SelfHitTestInvisible;
}


