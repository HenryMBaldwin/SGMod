#include "NG_HealthBarWidget.h"
//CROSS-MODULE INCLUDE V2: -ModuleName=UMG -ObjectName=ESlateVisibility -FallbackName=ESlateVisibility

UNG_HealthBarWidget::UNG_HealthBarWidget() {
    this->Visibility = ESlateVisibility::Collapsed;
    this->AttitudeTowardsPlayer = ETeamAttitude::Hostile;
    this->HitDamageEventUpdateFrequency = 0.10f;
    this->DotDamageEventUpdateFrequency = 0.50f;
}





