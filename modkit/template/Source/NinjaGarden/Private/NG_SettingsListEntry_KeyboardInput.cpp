#include "NG_SettingsListEntry_KeyboardInput.h"
#include "UserSettings/EnhancedInputUserSettings.h"

UNG_SettingsListEntry_KeyboardInput::UNG_SettingsListEntry_KeyboardInput() {
    this->RebindButton = NULL;
    this->ResetButton = NULL;
    this->KeyIcon = NULL;
    this->Text_Helper = NULL;
    this->KeyboardInputSetting = NULL;
    this->KeyRebindListenerClass = NULL;
    this->ActiveListenerWidget = NULL;
}

void UNG_SettingsListEntry_KeyboardInput::StartKeySelection() {
}

void UNG_SettingsListEntry_KeyboardInput::ResetToDefault() {
}

void UNG_SettingsListEntry_KeyboardInput::OnUserSettingsChanged(UEnhancedInputUserSettings* Settings) {
}


