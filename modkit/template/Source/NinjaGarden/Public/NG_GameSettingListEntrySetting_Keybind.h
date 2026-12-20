#pragma once
#include "CoreMinimal.h"
#include "GameSettingListEntry_Setting.h"
#include "GameplayTagContainer.h"
#include "OnReadyDelegate.h"
#include "NG_GameSettingListEntrySetting_Keybind.generated.h"

class UNG_GameSettingKeybind;

UCLASS(Blueprintable, EditInlineNew)
class NINJAGARDEN_API UNG_GameSettingListEntrySetting_Keybind : public UGameSettingListEntry_Setting {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FOnReady OnReady;
    
private:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    UNG_GameSettingKeybind* KeySetting;
    
public:
    UNG_GameSettingListEntrySetting_Keybind();

protected:
    UFUNCTION(BlueprintCallable, BlueprintPure)
    bool GetIsGamepad() const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    FGameplayTag GetInputTag() const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    FString GetHelpText() const;
    
};

