#include "NG_SettingsScreen.h"
#include "GameSettingCollection.h"

UNG_SettingsScreen::UNG_SettingsScreen() {
    this->ResetAction = NULL;
    this->ActiveCollection = NULL;
    this->Settings_Panel = NULL;
    this->ConfirmResetWidget = NULL;
    this->Registry = NULL;
    this->TopSettingsTabs = NULL;
}

void UNG_SettingsScreen::OnTabSelected(FName TabId) {
}

void UNG_SettingsScreen::OnSettingsDirtyStateChanged_Implementation(bool bSettingsDirty) {
}

void UNG_SettingsScreen::OnResetConfirmed() {
}

void UNG_SettingsScreen::NavigateToSettings(const TArray<FName>& SettingDevNames) {
}

void UNG_SettingsScreen::NavigateToSetting(FName SettingDevName) {
}

bool UNG_SettingsScreen::HaveSettingsBeenChanged() const {
    return false;
}

UGameSettingCollection* UNG_SettingsScreen::GetSettingCollection(FName SettingDevName, bool& HasAnySettings) {
    return NULL;
}

void UNG_SettingsScreen::CancelChanges() {
}

bool UNG_SettingsScreen::AttemptToPopNavigation() {
    return false;
}

void UNG_SettingsScreen::ApplyChanges() {
}


