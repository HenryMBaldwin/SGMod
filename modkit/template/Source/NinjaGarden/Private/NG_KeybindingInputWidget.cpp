#include "NG_KeybindingInputWidget.h"
#include "InputAction.h"

UNG_KeybindingInputWidget::UNG_KeybindingInputWidget() {
    this->InputMappingContext = NULL;
    this->InputType = ECommonInputType::MouseAndKeyboard;
}

void UNG_KeybindingInputWidget::SetKey(const FKey& InKey, UInputAction* InAction) {
}


