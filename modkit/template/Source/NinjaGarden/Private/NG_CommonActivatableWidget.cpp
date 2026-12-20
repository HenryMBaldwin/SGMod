#include "NG_CommonActivatableWidget.h"

UNG_CommonActivatableWidget::UNG_CommonActivatableWidget() {
    this->Instigator = NULL;
    this->InputConfig = ENG_WidgetInputMode::Default;
    this->GameMouseCaptureMode = EMouseCaptureMode::CapturePermanently;
    this->bInHideCursorDuringViewportCapture = true;
}


float UNG_CommonActivatableWidget::GetActiveDuration() {
    return 0.0f;
}


