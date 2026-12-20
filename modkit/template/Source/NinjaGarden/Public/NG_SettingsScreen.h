#pragma once
#include "CoreMinimal.h"
#include "NG_CommonActivatableWidget.h"
#include "NG_SettingsScreen.generated.h"

class UGameSettingCollection;
class UGameSettingPanel;
class UGameSettingRegistry;
class UInputAction;
class UNG_ConfirmWidget;
class UNG_GameSettingCollection;
class UNG_TabListWidgetBase;

UCLASS(Blueprintable, EditInlineNew)
class NINJAGARDEN_API UNG_SettingsScreen : public UNG_CommonActivatableWidget {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    UInputAction* ResetAction;
    
protected:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    UNG_GameSettingCollection* ActiveCollection;
    
private:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
    UGameSettingPanel* Settings_Panel;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
    UNG_ConfirmWidget* ConfirmResetWidget;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Transient, meta=(AllowPrivateAccess=true))
    UGameSettingRegistry* Registry;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
    UNG_TabListWidgetBase* TopSettingsTabs;
    
public:
    UNG_SettingsScreen();

protected:
    UFUNCTION(BlueprintCallable)
    void OnTabSelected(FName TabId);
    
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    void OnSettingsDirtyStateChanged(bool bSettingsDirty);
    
    UFUNCTION(BlueprintCallable)
    void OnResetConfirmed();
    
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

