#include "NG_GameSettingListEntrySetting_Keybind.h"

UNG_GameSettingListEntrySetting_Keybind::UNG_GameSettingListEntrySetting_Keybind() {
    this->KeySetting = NULL;
}

bool UNG_GameSettingListEntrySetting_Keybind::GetIsGamepad() const {
    return false;
}

FGameplayTag UNG_GameSettingListEntrySetting_Keybind::GetInputTag() const {
    return FGameplayTag{};
}

FString UNG_GameSettingListEntrySetting_Keybind::GetHelpText() const {
    return TEXT("");
}


