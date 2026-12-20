#pragma once
#include "CoreMinimal.h"
#include "GameSettingListEntry_Setting.h"
#include "Templates/SubclassOf.h"
#include "NG_SettingsListEntry_KeyboardInput.generated.h"

class UCommonRichTextBlock;
class UEnhancedInputUserSettings;
class UNG_CommonButtonBase;
class UNG_KeyRebindListenerWidget;
class UNG_KeybindingInputWidget;
class UNG_SettingKeyboardInput;

UCLASS(Abstract, Blueprintable, EditInlineNew)
class NINJAGARDEN_API UNG_SettingsListEntry_KeyboardInput : public UGameSettingListEntry_Setting {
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
    UNG_SettingKeyboardInput* KeyboardInputSetting;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TSubclassOf<UNG_KeyRebindListenerWidget> KeyRebindListenerClass;
    
private:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
    UNG_KeyRebindListenerWidget* ActiveListenerWidget;
    
public:
    UNG_SettingsListEntry_KeyboardInput();

    UFUNCTION(BlueprintCallable)
    void StartKeySelection();
    
    UFUNCTION(BlueprintCallable)
    void ResetToDefault();
    
    UFUNCTION(BlueprintCallable)
    void OnUserSettingsChanged(UEnhancedInputUserSettings* Settings);
    
};

