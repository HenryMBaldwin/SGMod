#include "NG_CommonActionWidget.h"

UNG_CommonActionWidget::UNG_CommonActionWidget() {
    this->ForceHide = false;
    this->OverrideDefaultKeyboardInputFont = false;
}

void UNG_CommonActionWidget::HandleControlMappingsRebuilt() {
}

FSlateFontInfo UNG_CommonActionWidget::GetKeyboardInputFont() const {
    return FSlateFontInfo{};
}

FSlateColor UNG_CommonActionWidget::GetKeyboardFontColorAndOpacity() const {
    return FSlateColor{};
}


