#pragma once
#include "CoreMinimal.h"
#include "Blueprint/UserWidget.h"
#include "GameSettingDetailExtension.generated.h"

class UGameSetting;

UCLASS(Abstract, Blueprintable, EditInlineNew)
class GAMESETTINGS_API UGameSettingDetailExtension : public UUserWidget {
    GENERATED_BODY()
public:
protected:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Transient, meta=(AllowPrivateAccess=true))
    UGameSetting* Setting;
    
public:
    UGameSettingDetailExtension();

protected:
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    void OnSettingValueChanged(UGameSetting* InSetting);
    
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    void OnSettingAssigned(UGameSetting* InSetting);
    
};

