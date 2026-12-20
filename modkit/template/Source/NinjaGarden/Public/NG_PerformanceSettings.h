#pragma once
#include "CoreMinimal.h"
#include "Engine/DeveloperSettingsBackedByCVars.h"
#include "Engine/PlatformSettings.h"
#include "NG_PerformanceSettings.generated.h"

UCLASS(Blueprintable, DefaultConfig, Config=Game)
class NINJAGARDEN_API UNG_PerformanceSettings : public UDeveloperSettingsBackedByCVars {
    GENERATED_BODY()
public:
private:
    UPROPERTY(EditAnywhere, meta=(AllowPrivateAccess=true))
    FPerPlatformSettings PerPlatformSettings;
    
public:
    UNG_PerformanceSettings();

};

