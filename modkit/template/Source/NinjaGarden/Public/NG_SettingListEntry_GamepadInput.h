#pragma once
#include "CoreMinimal.h"
#include "GameSettingListEntry_Setting.h"
#include "Templates/SubclassOf.h"
#include "NG_SettingListEntry_GamepadInput.generated.h"

class UCommonRichTextBlock;
class UEnhancedInputUserSettings;
class UNG_CommonButtonBase;
class UNG_KeyRebindListenerWidgetGamepad;
class UNG_KeybindingInputWidget;
class UNG_SettingGamepadInput;

UCLASS(Abstract, Blueprintable, EditInlineNew)
class NINJAGARDEN_API UNG_SettingListEntry_GamepadInput : public UGameSettingListEntry_Setting {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
    UNG_CommonButtonBase* RebindButton;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
    UNG_CommonButtonBase* ResetButton;
    
protected:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
    UNG_KeybindingInputWidget* KeyIcon;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
    UCommonRichTextBlock* Text_Helper;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    UNG_SettingGamepadInput* GamepadInputSetting;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TSubclassOf<UNG_KeyRebindListenerWidgetGamepad> KeyRebindListenerClass;
    
private:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
    UNG_KeyRebindListenerWidgetGamepad* ActiveListenerWidget;
    
public:
    UNG_SettingListEntry_GamepadInput();

    UFUNCTION(BlueprintCallable)
    void StartKeySelection();
    
    UFUNCTION(BlueprintCallable)
    void ResetToDefault();
    
    UFUNCTION(BlueprintCallable)
    void OnUserSettingsChanged(UEnhancedInputUserSettings* Settings);
    
};

