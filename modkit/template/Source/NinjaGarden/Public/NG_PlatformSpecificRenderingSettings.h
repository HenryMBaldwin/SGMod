#pragma once
#include "CoreMinimal.h"
#include "Engine/PlatformSettings.h"
#include "ENG_FramePacingMode.h"
#include "NG_PlatformSpecificRenderingSettings.generated.h"

UCLASS(Blueprintable, DefaultConfig, Config=Game)
class NINJAGARDEN_API UNG_PlatformSpecificRenderingSettings : public UPlatformSettings {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, Config, EditAnywhere, meta=(AllowPrivateAccess=true))
    ENG_FramePacingMode FramePacingMode;
    
    UPROPERTY(BlueprintReadWrite, Config, EditAnywhere, meta=(AllowPrivateAccess=true))
    bool bSupportsGranularVideoQualitySettings;
    
    UNG_PlatformSpecificRenderingSettings();

};

