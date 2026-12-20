#pragma once
#include "CoreMinimal.h"
#include "GameFramework/GameUserSettings.h"
#include "ENG_AntiAliasingMethod.h"
#include "ENG_Difficulty.h"
#include "ENG_Domain.h"
#include "ENG_PlayerColor.h"
#include "NG_OnBoolUserSettingChangedDelegate.h"
#include "NG_OnEnableNinjaFluidChangedDelegate.h"
#include "NG_SettingsLocal.generated.h"

class UObject;
class USoundControlBus;
class USoundControlBusMix;

UCLASS(Blueprintable, Config=Engine)
class NINJAGARDEN_API UNG_SettingsLocal : public UGameUserSettings {
    GENERATED_BODY()
public:
    DECLARE_DYNAMIC_MULTICAST_DELEGATE_OneParam(FNG_OnPlayerColorChanged, ENG_PlayerColor, Color);
    
    UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FNG_OnEnableNinjaFluidChanged OnEnableNinjaFluidChanged;
    
    UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FNG_OnBoolUserSettingChanged OnShowInputIconsChanged;
    
    UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FNG_OnBoolUserSettingChanged OnEnablePlayerNamesChanged;
    
    UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FNG_OnPlayerColorChanged OnPlayerColorChanged;
    
    UPROPERTY(BlueprintReadWrite, Config, EditAnywhere, meta=(AllowPrivateAccess=true))
    ENG_Difficulty Difficulty;
    
    UPROPERTY(BlueprintReadWrite, Config, EditAnywhere, meta=(AllowPrivateAccess=true))
    ENG_Domain Domain;
    
    UPROPERTY(BlueprintReadWrite, Config, EditAnywhere, meta=(AllowPrivateAccess=true))
    ENG_AntiAliasingMethod AntiAliasingMethod;
    
private:
    UPROPERTY(BlueprintReadWrite, Config, EditAnywhere, meta=(AllowPrivateAccess=true))
    float OverallVolume;
    
    UPROPERTY(BlueprintReadWrite, Config, EditAnywhere, meta=(AllowPrivateAccess=true))
    float MusicVolume;
    
    UPROPERTY(BlueprintReadWrite, Config, EditAnywhere, meta=(AllowPrivateAccess=true))
    float SoundFXVolume;
    
    UPROPERTY(BlueprintReadWrite, Config, EditAnywhere, meta=(AllowPrivateAccess=true))
    float DialogueVolume;
    
    UPROPERTY(BlueprintReadWrite, Config, EditAnywhere, meta=(AllowPrivateAccess=true))
    float AmbienceVolume;
    
    UPROPERTY(BlueprintReadWrite, Config, EditAnywhere, meta=(AllowPrivateAccess=true))
    bool bAllowAudioWhenBackgrounded;
    
    UPROPERTY(BlueprintReadWrite, Config, EditAnywhere, meta=(AllowPrivateAccess=true))
    float FrameRateLimit_WhenBackgrounded;
    
    UPROPERTY(BlueprintReadWrite, Config, EditAnywhere, meta=(AllowPrivateAccess=true))
    float FrameRateLimit_OnBattery;
    
    UPROPERTY(BlueprintReadWrite, Config, EditAnywhere, meta=(AllowPrivateAccess=true))
    bool bInvertGamepadVerticalAxis;
    
    UPROPERTY(BlueprintReadWrite, Config, EditAnywhere, meta=(AllowPrivateAccess=true))
    bool bInvertGamepadHorizontalAxis;
    
    UPROPERTY(BlueprintReadWrite, Config, EditAnywhere, meta=(AllowPrivateAccess=true))
    bool bInvertMouseVerticalAxis;
    
    UPROPERTY(BlueprintReadWrite, Config, EditAnywhere, meta=(AllowPrivateAccess=true))
    bool bInvertMouseHorizontalAxis;
    
    UPROPERTY(BlueprintReadWrite, Config, EditAnywhere, meta=(AllowPrivateAccess=true))
    float GamepadCameraSensitivity;
    
    UPROPERTY(BlueprintReadWrite, Config, EditAnywhere, meta=(AllowPrivateAccess=true))
    float MouseCameraSensitivity;
    
    UPROPERTY(BlueprintReadWrite, Config, EditAnywhere, meta=(AllowPrivateAccess=true))
    float CameraAutoRotationSpeed;
    
    UPROPERTY(BlueprintReadWrite, Config, EditAnywhere, meta=(AllowPrivateAccess=true))
    bool bEnableOutOfEnergySound;
    
    UPROPERTY(BlueprintReadWrite, Config, EditAnywhere, meta=(AllowPrivateAccess=true))
    bool bEnableOutOfEnergyBarFlash;
    
    UPROPERTY(BlueprintReadWrite, Config, EditAnywhere, meta=(AllowPrivateAccess=true))
    bool bEnableMotionBlur;
    
    UPROPERTY(BlueprintReadWrite, Config, EditAnywhere, meta=(AllowPrivateAccess=true))
    bool bEnableNinjaFluid;
    
    UPROPERTY(BlueprintReadWrite, Config, EditAnywhere, meta=(AllowPrivateAccess=true))
    float DisplayGamma;
    
    UPROPERTY(BlueprintReadWrite, Config, EditAnywhere, meta=(AllowPrivateAccess=true))
    int32 ResolutionQuality;
    
    UPROPERTY(BlueprintReadWrite, Config, EditAnywhere, meta=(AllowPrivateAccess=true))
    bool EnableCameraShake;
    
    UPROPERTY(BlueprintReadWrite, Config, EditAnywhere, meta=(AllowPrivateAccess=true))
    bool EnableWeaponSwingCameraShake;
    
    UPROPERTY(BlueprintReadWrite, Config, EditAnywhere, meta=(AllowPrivateAccess=true))
    bool EnableWeaponHitCameraShake;
    
    UPROPERTY(BlueprintReadWrite, Config, EditAnywhere, meta=(AllowPrivateAccess=true))
    bool EnableOnHitScreenEffects;
    
    UPROPERTY(BlueprintReadWrite, Config, EditAnywhere, meta=(AllowPrivateAccess=true))
    bool EnableCameraPitchAutoCorrection;
    
    UPROPERTY(BlueprintReadWrite, Config, EditAnywhere, meta=(AllowPrivateAccess=true))
    float ControllerVibrationValue;
    
    UPROPERTY(BlueprintReadWrite, Config, EditAnywhere, meta=(AllowPrivateAccess=true))
    bool EnableAutoTargetNextEnemy;
    
    UPROPERTY(BlueprintReadWrite, Config, EditAnywhere, meta=(AllowPrivateAccess=true))
    bool EnableFloatingCombatText;
    
    UPROPERTY(BlueprintReadWrite, Config, EditAnywhere, meta=(AllowPrivateAccess=true))
    bool EnablePlayerNames;
    
    UPROPERTY(BlueprintReadWrite, Config, EditAnywhere, meta=(AllowPrivateAccess=true))
    bool bShowInputIcons;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Transient, meta=(AllowPrivateAccess=true))
    FString PendingCulture;
    
    UPROPERTY(BlueprintReadWrite, Config, EditAnywhere, meta=(AllowPrivateAccess=true))
    ENG_PlayerColor PlayerColor;
    
    UPROPERTY(BlueprintReadWrite, Config, EditAnywhere, meta=(AllowPrivateAccess=true))
    bool bShowAdvancedInfo;
    
    UPROPERTY(BlueprintReadWrite, Config, EditAnywhere, meta=(AllowPrivateAccess=true))
    int32 AwarenessLevel_Majin;
    
    UPROPERTY(BlueprintReadWrite, Config, EditAnywhere, meta=(AllowPrivateAccess=true))
    int32 AwarenessLevel_Attaresh;
    
    UPROPERTY(BlueprintReadWrite, Config, EditAnywhere, meta=(AllowPrivateAccess=true))
    int32 AwarenessLevel_Keeper;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Transient, meta=(AllowPrivateAccess=true))
    TMap<FName, USoundControlBus*> ControlBusMap;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Transient, meta=(AllowPrivateAccess=true))
    USoundControlBusMix* ControlBusMix;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Transient, meta=(AllowPrivateAccess=true))
    bool bSoundControlBusMixLoaded;
    
public:
    UNG_SettingsLocal();

    UFUNCTION(BlueprintCallable)
    void SetSoundFXVolume(float InVolume);
    
    UFUNCTION(BlueprintCallable)
    void SetShowInputIcons(bool InShowInputIcons);
    
    UFUNCTION(BlueprintCallable)
    void SetShowAdvancedInfo(bool InShowAdvancedInfo);
    
    UFUNCTION(BlueprintCallable)
    void SetResolutionScaleQuality(int32 InResolutionScaleQuality);
    
    UFUNCTION(BlueprintCallable)
    void SetPlayerColor(ENG_PlayerColor InPlayerColor);
    
    UFUNCTION(BlueprintCallable)
    void SetOverallVolume(float InVolume);
    
    UFUNCTION(BlueprintCallable)
    void SetMusicVolume(float InVolume);
    
    UFUNCTION(BlueprintCallable)
    void SetMouseCameraSensitivity(float InMouseCameraSensitivity);
    
    UFUNCTION(BlueprintCallable)
    void SetMotionBlurEnabled(bool Enable);
    
    UFUNCTION(BlueprintCallable)
    void SetInvertMouseVerticalAxis(bool InInvertMouseVerticalAxis);
    
    UFUNCTION(BlueprintCallable)
    void SetInvertMouseHorizontalAxis(bool InInvertMouseHorizontalAxis);
    
    UFUNCTION(BlueprintCallable)
    void SetInvertGamepadVerticalAxis(bool InInvertGamepadVerticalAxis);
    
    UFUNCTION(BlueprintCallable)
    void SetInvertGamepadHorizontalAxis(bool InInvertGamepadHorizontalAxis);
    
    UFUNCTION(BlueprintCallable)
    void SetGIQuality(int32 Value);
    
    UFUNCTION(BlueprintCallable)
    void SetGamepadCameraSensitivity(float InGamepadCameraSensitivity);
    
    UFUNCTION(BlueprintCallable)
    void SetFrameRateLimit_WhenBackgrounded(float NewLimitFPS);
    
    UFUNCTION(BlueprintCallable)
    void SetFrameRateLimit_OnBattery(float NewLimitFPS);
    
    UFUNCTION(BlueprintCallable)
    void SetFrameRateLimit_Always(float NewLimitFPS);
    
    UFUNCTION(BlueprintCallable)
    void SetEnableWeaponSwingCameraShake(bool InEnableWeaponSwingCameraShake);
    
    UFUNCTION(BlueprintCallable)
    void SetEnableWeaponHitCameraShake(bool InEnableWeaponHitCameraShake);
    
    UFUNCTION(BlueprintCallable)
    void SetEnablePlayerNames(bool InEnablePlayerNames);
    
    UFUNCTION(BlueprintCallable)
    void SetEnableOutOfEnergySound(bool InEnableOutOfEnergySound);
    
    UFUNCTION(BlueprintCallable)
    void SetEnableOutOfEnergyBarFlash(bool InEnableOutOfEnergyBarFlash);
    
    UFUNCTION(BlueprintCallable)
    void SetEnableOnHitScreenEffects(bool InEnableOnHitScreenEffects);
    
    UFUNCTION(BlueprintCallable)
    void SetEnableNinjaFluid(bool InEnableNinjaFluid);
    
    UFUNCTION(BlueprintCallable)
    void SetEnableFloatingCombatText(bool InEnableFloatingCombatText);
    
    UFUNCTION(BlueprintCallable)
    void SetEnableCameraShake(bool InEnableCameraShake);
    
    UFUNCTION(BlueprintCallable)
    void SetEnableCameraPitchAutoCorrection(bool InEnableCameraPitchAutoCorrection);
    
    UFUNCTION(BlueprintCallable)
    void SetEnableAutoTargetNextEnemy(bool InEnableAutoTargetNextEnemy);
    
    UFUNCTION(BlueprintCallable, meta=(WorldContext="WorldContextObject"))
    void SetDomain(const UObject* WorldContextObject, ENG_Domain InDomain);
    
    UFUNCTION(BlueprintCallable)
    void SetDisplayGamma(float InBrightness);
    
    UFUNCTION(BlueprintCallable, meta=(WorldContext="WorldContextObject"))
    void SetDifficulty(const UObject* WorldContextObject, ENG_Difficulty InDifficulty);
    
    UFUNCTION(BlueprintCallable)
    void SetDialogueVolume(float InVolume);
    
    UFUNCTION(BlueprintCallable)
    void SetControllerVibrationValue(float InEnableControllerVibration);
    
    UFUNCTION(BlueprintCallable)
    void SetCameraAutoRotationSpeed(float InCameraAutoRotationSpeed);
    
    UFUNCTION(BlueprintCallable, meta=(WorldContext="WorldContextObject"))
    void SetAwarenessLevelForDomain(const UObject* WorldContextObject, int32 InAwarenessLevel, ENG_Domain InDomain);
    
    UFUNCTION(BlueprintCallable)
    void SetAntiAliasingMethod(ENG_AntiAliasingMethod InAntiAliasingMethod);
    
    UFUNCTION(BlueprintCallable)
    void SetAmbienceVolume(float InVolume);
    
    UFUNCTION(BlueprintCallable)
    void SetAllowAudioWhenBackgrounded(bool InAllowAudioWhenBackgrounded);
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    float GetSoundFXVolume() const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    bool GetShowInputIcons() const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    bool GetShowAdvancedInfo() const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    int32 GetResolutionScaleQuality() const;
    
    UFUNCTION(BlueprintCallable)
    ENG_PlayerColor GetPlayerColor();
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    float GetOverallVolume() const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    float GetMusicVolume() const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    float GetMouseCameraSensitivity() const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    bool GetMotionBlurEnabled() const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    bool GetInvertMouseVerticalAxis() const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    bool GetInvertMouseHorizontalAxis() const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    bool GetInvertGamepadVerticalAxis() const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    bool GetInvertGamepadHorizontalAxis() const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    int32 GetGIQuality() const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    float GetGamepadCameraSensitivity() const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    float GetFrameRateLimit_WhenBackgrounded() const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    float GetFrameRateLimit_OnBattery() const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    float GetFrameRateLimit_Always() const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    bool GetEnableWeaponSwingCameraShake() const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    bool GetEnableWeaponHitCameraShake() const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    bool GetEnablePlayerNames() const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    bool GetEnableOutOfEnergySound() const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    bool GetEnableOutOfEnergyBarFlash() const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    bool GetEnableOnHitScreenEffects() const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    bool GetEnableNinjaFluid() const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    bool GetEnableFloatingCombatText() const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    bool GetEnableCameraShake() const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    bool GetEnableCameraPitchAutoCorrection() const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    bool GetEnableAutoTargetNextEnemy() const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    float GetDisplayGamma() const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    float GetDialogueVolume() const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    float GetControllerVibrationValue() const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    float GetCameraAutoRotationSpeed() const;
    
    UFUNCTION(BlueprintCallable, meta=(WorldContext="WorldContextObject"))
    int32 GetAwarenessLevelForDomain(const UObject* WorldContextObject, ENG_Domain InDomain);
    
    UFUNCTION(BlueprintCallable)
    ENG_AntiAliasingMethod GetAntiAliasingMethod();
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    float GetAmbienceVolume() const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    bool GetAllowAudioWhenBackgrounded() const;
    
    UFUNCTION(BlueprintCallable)
    void ApplyControllerVibrationValue();
    
};

