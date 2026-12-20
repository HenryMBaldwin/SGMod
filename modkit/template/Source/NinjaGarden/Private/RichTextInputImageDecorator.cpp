#include "RichTextInputImageDecorator.h"
#include "UserSettings/EnhancedInputUserSettings.h"
#include "Components/RichTextBlockDecorator.h"

URichTextInputImageDecorator::URichTextInputImageDecorator() : URichTextBlockDecorator(FObjectInitializer::Get()) {
}

void URichTextInputImageDecorator::HandleInputSettingsChanged(UEnhancedInputUserSettings* Settings) {
}


