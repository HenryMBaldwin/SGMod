#pragma once
#include "CoreMinimal.h"
#include "GameSettingListEntry_Setting.h"
#include "GameSettingListEntrySetting_Scalar.generated.h"

class UAnalogSlider;
class UCommonTextBlock;
class UGameSettingValueScalar;
class UPanelWidget;

UCLASS(Abstract, Blueprintable, EditInlineNew)
class GAMESETTINGS_API UGameSettingListEntrySetting_Scalar : public UGameSettingListEntry_Setting {
    GENERATED_BODY()
public:
protected:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    UGameSettingValueScalar* ScalarSetting;
    
private:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
    UPanelWidget* Panel_Value;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
    UAnalogSlider* Slider_SettingValue;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
    UCommonTextBlock* Text_SettingValue;
    
public:
    UGameSettingListEntrySetting_Scalar();

protected:
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    void OnValueChanged(float Value);
    
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    void OnDefaultValueChanged(float DefaultValue);
    
    UFUNCTION(BlueprintCallable)
    void HandleSliderValueChanged(float Value);
    
    UFUNCTION(BlueprintCallable)
    void HandleSliderCaptureEnded();
    
};

