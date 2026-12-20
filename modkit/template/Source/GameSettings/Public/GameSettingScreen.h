#pragma once
#include "CoreMinimal.h"
#include "CommonActivatableWidget.h"
#include "GameSettingScreen.generated.h"

class UGameSettingCollection;
class UGameSettingPanel;
class UGameSettingRegistry;

UCLASS(Abstract, Blueprintable, EditInlineNew)
class GAMESETTINGS_API UGameSettingScreen : public UCommonActivatableWidget {
    GENERATED_BODY()
public:
private:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
    UGameSettingPanel* Settings_Panel;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Transient, meta=(AllowPrivateAccess=true))
    UGameSettingRegistry* Registry;
    
public:
    UGameSettingScreen();

protected:
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    void OnSettingsDirtyStateChanged(bool bSettingsDirty);
    
    UFUNCTION(BlueprintCallable)
    void NavigateToSettings(const TArray<FName>& SettingDevNames);
    
    UFUNCTION(BlueprintCallable)
    void NavigateToSetting(FName SettingDevName);
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    bool HaveSettingsBeenChanged() const;
    
    UFUNCTION(BlueprintCallable)
    UGameSettingCollection* GetSettingCollection(FName SettingDevName, bool& HasAnySettings);
    
    UFUNCTION(BlueprintCallable)
    void CancelChanges();
    
    UFUNCTION(BlueprintCallable)
    bool AttemptToPopNavigation();
    
    UFUNCTION(BlueprintCallable)
    void ApplyChanges();
    
};

