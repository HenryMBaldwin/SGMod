#include "NG_TargetComponentWidget.h"
#include "Blueprint/UserWidget.h"

UNG_TargetComponentWidget::UNG_TargetComponentWidget() : UUserWidget(FObjectInitializer::Get()) {
    this->HitFlashDuration = 0.15f;
    this->Image = NULL;
}


