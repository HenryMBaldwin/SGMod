#pragma once
#include "CoreMinimal.h"
#include "GameSettingListEntry_Setting.h"
#include "NG_SettingListEntry_Gamepad_Unmappable.generated.h"

class UNG_KeybindingInputWidget;
class UNG_SettingGamepadInput_Unmappable;

UCLASS(Abstract, Blueprintable, EditInlineNew)
class NINJAGARDEN_API UNG_SettingListEntry_Gamepad_Unmappable : public UGameSettingListEntry_Setting {
    GENERATED_BODY()
public:
protected:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
    UNG_KeybindingInputWidget* KeyIcon;
    
private:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    UNG_SettingGamepadInput_Unmappable* GamepadSettingUnmapped;
    
public:
    UNG_SettingListEntry_Gamepad_Unmappable();

};

