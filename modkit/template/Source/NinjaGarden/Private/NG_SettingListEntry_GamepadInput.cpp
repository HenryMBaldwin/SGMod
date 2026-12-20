#include "NG_SettingListEntry_GamepadInput.h"
#include "UserSettings/EnhancedInputUserSettings.h"

UNG_SettingListEntry_GamepadInput::UNG_SettingListEntry_GamepadInput() {
    this->RebindButton = NULL;
    this->ResetButton = NULL;
    this->KeyIcon = NULL;
    this->Text_Helper = NULL;
    this->GamepadInputSetting = NULL;
    this->KeyRebindListenerClass = NULL;
    this->ActiveListenerWidget = NULL;
}

void UNG_SettingListEntry_GamepadInput::StartKeySelection() {
}

void UNG_SettingListEntry_GamepadInput::ResetToDefault() {
}

void UNG_SettingListEntry_GamepadInput::OnUserSettingsChanged(UEnhancedInputUserSettings* Settings) {
}


