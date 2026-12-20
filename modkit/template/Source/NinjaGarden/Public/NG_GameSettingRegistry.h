#pragma once
#include "CoreMinimal.h"
#include "GameSettingRegistry.h"
#include "NG_GameSettingRegistry.generated.h"

class UGameSettingCollection;

UCLASS(Blueprintable)
class NINJAGARDEN_API UNG_GameSettingRegistry : public UGameSettingRegistry {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    UGameSettingCollection* GameplaySettings;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    UGameSettingCollection* VideoSettings;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    UGameSettingCollection* AudioSettings;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    UGameSettingCollection* GamepadSettings;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    UGameSettingCollection* MouseAndKeyboardSettings;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    UGameSettingCollection* AccessibilitySettings;
    
    UNG_GameSettingRegistry();

};

