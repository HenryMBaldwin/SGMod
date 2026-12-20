#include "NG_SettingsLocal.h"
#include "UObject/Object.h"

UNG_SettingsLocal::UNG_SettingsLocal() {
    this->DisplayID = TEXT("MONITOR\\DELA10D\\{4D36E96E-E325-11CE-BFC1-08002BE10318}\\0000");
    this->LastUserConfirmedDisplayID = TEXT("MONITOR\\DELA10D\\{4D36E96E-E325-11CE-BFC1-08002BE10318}\\0000");
    this->Difficulty = ENG_Difficulty::Normal;
    this->Domain = ENG_Domain::Majin;
    this->AntiAliasingMethod = ENG_AntiAliasingMethod::TAA;
    this->OverallVolume = 0.30f;
    this->MusicVolume = 0.44f;
    this->SoundFXVolume = 1.00f;
    this->DialogueVolume = 1.00f;
    this->AmbienceVolume = 1.00f;
    this->bAllowAudioWhenBackgrounded = false;
    this->FrameRateLimit_WhenBackgrounded = 60.00f;
    this->FrameRateLimit_OnBattery = 30.00f;
    this->bInvertGamepadVerticalAxis = false;
    this->bInvertGamepadHorizontalAxis = false;
    this->bInvertMouseVerticalAxis = false;
    this->bInvertMouseHorizontalAxis = false;
    this->GamepadCameraSensitivity = 1.00f;
    this->MouseCameraSensitivity = 1.00f;
    this->CameraAutoRotationSpeed = 1.00f;
    this->bEnableOutOfEnergySound = true;
    this->bEnableOutOfEnergyBarFlash = true;
    this->bEnableMotionBlur = true;
    this->bEnableNinjaFluid = true;
    this->DisplayGamma = 2.20f;
    this->ResolutionQuality = 2;
    this->EnableCameraShake = true;
    this->EnableWeaponSwingCameraShake = true;
    this->EnableWeaponHitCameraShake = true;
    this->EnableOnHitScreenEffects = true;
    this->EnableCameraPitchAutoCorrection = true;
    this->ControllerVibrationValue = 1.00f;
    this->EnableAutoTargetNextEnemy = true;
    this->EnableFloatingCombatText = true;
    this->EnablePlayerNames = false;
    this->bShowInputIcons = false;
    this->PlayerColor = ENG_PlayerColor::Red;
    this->bShowAdvancedInfo = true;
    this->AwarenessLevel_Majin = 0;
    this->AwarenessLevel_Attaresh = 4;
    this->AwarenessLevel_Keeper = 0;
    this->ControlBusMix = NULL;
    this->bSoundControlBusMixLoaded = false;
}

void UNG_SettingsLocal::SetSoundFXVolume(float InVolume) {
}

void UNG_SettingsLocal::SetShowInputIcons(bool InShowInputIcons) {
}

void UNG_SettingsLocal::SetShowAdvancedInfo(bool InShowAdvancedInfo) {
}

void UNG_SettingsLocal::SetResolutionScaleQuality(int32 InResolutionScaleQuality) {
}

void UNG_SettingsLocal::SetPlayerColor(ENG_PlayerColor InPlayerColor) {
}

void UNG_SettingsLocal::SetOverallVolume(float InVolume) {
}

void UNG_SettingsLocal::SetMusicVolume(float InVolume) {
}

void UNG_SettingsLocal::SetMouseCameraSensitivity(float InMouseCameraSensitivity) {
}

void UNG_SettingsLocal::SetMotionBlurEnabled(bool Enable) {
}

void UNG_SettingsLocal::SetInvertMouseVerticalAxis(bool InInvertMouseVerticalAxis) {
}

void UNG_SettingsLocal::SetInvertMouseHorizontalAxis(bool InInvertMouseHorizontalAxis) {
}

void UNG_SettingsLocal::SetInvertGamepadVerticalAxis(bool InInvertGamepadVerticalAxis) {
}

void UNG_SettingsLocal::SetInvertGamepadHorizontalAxis(bool InInvertGamepadHorizontalAxis) {
}

void UNG_SettingsLocal::SetGIQuality(int32 Value) {
}

void UNG_SettingsLocal::SetGamepadCameraSensitivity(float InGamepadCameraSensitivity) {
}

void UNG_SettingsLocal::SetFrameRateLimit_WhenBackgrounded(float NewLimitFPS) {
}

void UNG_SettingsLocal::SetFrameRateLimit_OnBattery(float NewLimitFPS) {
}

void UNG_SettingsLocal::SetFrameRateLimit_Always(float NewLimitFPS) {
}

void UNG_SettingsLocal::SetEnableWeaponSwingCameraShake(bool InEnableWeaponSwingCameraShake) {
}

void UNG_SettingsLocal::SetEnableWeaponHitCameraShake(bool InEnableWeaponHitCameraShake) {
}

void UNG_SettingsLocal::SetEnablePlayerNames(bool InEnablePlayerNames) {
}

void UNG_SettingsLocal::SetEnableOutOfEnergySound(bool InEnableOutOfEnergySound) {
}

void UNG_SettingsLocal::SetEnableOutOfEnergyBarFlash(bool InEnableOutOfEnergyBarFlash) {
}

void UNG_SettingsLocal::SetEnableOnHitScreenEffects(bool InEnableOnHitScreenEffects) {
}

void UNG_SettingsLocal::SetEnableNinjaFluid(bool InEnableNinjaFluid) {
}

void UNG_SettingsLocal::SetEnableFloatingCombatText(bool InEnableFloatingCombatText) {
}

void UNG_SettingsLocal::SetEnableCameraShake(bool InEnableCameraShake) {
}

void UNG_SettingsLocal::SetEnableCameraPitchAutoCorrection(bool InEnableCameraPitchAutoCorrection) {
}

void UNG_SettingsLocal::SetEnableAutoTargetNextEnemy(bool InEnableAutoTargetNextEnemy) {
}

void UNG_SettingsLocal::SetDomain(const UObject* WorldContextObject, ENG_Domain InDomain) {
}

void UNG_SettingsLocal::SetDisplayGamma(float InBrightness) {
}

void UNG_SettingsLocal::SetDifficulty(const UObject* WorldContextObject, ENG_Difficulty InDifficulty) {
}

void UNG_SettingsLocal::SetDialogueVolume(float InVolume) {
}

void UNG_SettingsLocal::SetControllerVibrationValue(float InEnableControllerVibration) {
}

void UNG_SettingsLocal::SetCameraAutoRotationSpeed(float InCameraAutoRotationSpeed) {
}

void UNG_SettingsLocal::SetAwarenessLevelForDomain(const UObject* WorldContextObject, int32 InAwarenessLevel, ENG_Domain InDomain) {
}

void UNG_SettingsLocal::SetAntiAliasingMethod(ENG_AntiAliasingMethod InAntiAliasingMethod) {
}

void UNG_SettingsLocal::SetAmbienceVolume(float InVolume) {
}

void UNG_SettingsLocal::SetAllowAudioWhenBackgrounded(bool InAllowAudioWhenBackgrounded) {
}

float UNG_SettingsLocal::GetSoundFXVolume() const {
    return 0.0f;
}

bool UNG_SettingsLocal::GetShowInputIcons() const {
    return false;
}

bool UNG_SettingsLocal::GetShowAdvancedInfo() const {
    return false;
}

int32 UNG_SettingsLocal::GetResolutionScaleQuality() const {
    return 0;
}

ENG_PlayerColor UNG_SettingsLocal::GetPlayerColor() {
    return ENG_PlayerColor::White;
}

float UNG_SettingsLocal::GetOverallVolume() const {
    return 0.0f;
}

float UNG_SettingsLocal::GetMusicVolume() const {
    return 0.0f;
}

float UNG_SettingsLocal::GetMouseCameraSensitivity() const {
    return 0.0f;
}

bool UNG_SettingsLocal::GetMotionBlurEnabled() const {
    return false;
}

bool UNG_SettingsLocal::GetInvertMouseVerticalAxis() const {
    return false;
}

bool UNG_SettingsLocal::GetInvertMouseHorizontalAxis() const {
    return false;
}

bool UNG_SettingsLocal::GetInvertGamepadVerticalAxis() const {
    return false;
}

bool UNG_SettingsLocal::GetInvertGamepadHorizontalAxis() const {
    return false;
}

int32 UNG_SettingsLocal::GetGIQuality() const {
    return 0;
}

float UNG_SettingsLocal::GetGamepadCameraSensitivity() const {
    return 0.0f;
}

float UNG_SettingsLocal::GetFrameRateLimit_WhenBackgrounded() const {
    return 0.0f;
}

float UNG_SettingsLocal::GetFrameRateLimit_OnBattery() const {
    return 0.0f;
}

float UNG_SettingsLocal::GetFrameRateLimit_Always() const {
    return 0.0f;
}

bool UNG_SettingsLocal::GetEnableWeaponSwingCameraShake() const {
    return false;
}

bool UNG_SettingsLocal::GetEnableWeaponHitCameraShake() const {
    return false;
}

bool UNG_SettingsLocal::GetEnablePlayerNames() const {
    return false;
}

bool UNG_SettingsLocal::GetEnableOutOfEnergySound() const {
    return false;
}

bool UNG_SettingsLocal::GetEnableOutOfEnergyBarFlash() const {
    return false;
}

bool UNG_SettingsLocal::GetEnableOnHitScreenEffects() const {
    return false;
}

bool UNG_SettingsLocal::GetEnableNinjaFluid() const {
    return false;
}

bool UNG_SettingsLocal::GetEnableFloatingCombatText() const {
    return false;
}

bool UNG_SettingsLocal::GetEnableCameraShake() const {
    return false;
}

bool UNG_SettingsLocal::GetEnableCameraPitchAutoCorrection() const {
    return false;
}

bool UNG_SettingsLocal::GetEnableAutoTargetNextEnemy() const {
    return false;
}

float UNG_SettingsLocal::GetDisplayGamma() const {
    return 0.0f;
}

float UNG_SettingsLocal::GetDialogueVolume() const {
    return 0.0f;
}

float UNG_SettingsLocal::GetControllerVibrationValue() const {
    return 0.0f;
}

float UNG_SettingsLocal::GetCameraAutoRotationSpeed() const {
    return 0.0f;
}

int32 UNG_SettingsLocal::GetAwarenessLevelForDomain(const UObject* WorldContextObject, ENG_Domain InDomain) {
    return 0;
}

ENG_AntiAliasingMethod UNG_SettingsLocal::GetAntiAliasingMethod() {
    return ENG_AntiAliasingMethod::None;
}

float UNG_SettingsLocal::GetAmbienceVolume() const {
    return 0.0f;
}

bool UNG_SettingsLocal::GetAllowAudioWhenBackgrounded() const {
    return false;
}

void UNG_SettingsLocal::ApplyControllerVibrationValue() {
}


