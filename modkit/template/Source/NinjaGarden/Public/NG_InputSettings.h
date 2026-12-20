#pragma once
#include "CoreMinimal.h"
#include "Engine/DeveloperSettings.h"
#include "EnhancedInputDeveloperSettings.h"
#include "NG_InputSettings.generated.h"

class UInputAction;
class UInputMappingContext;

UCLASS(Blueprintable, DefaultConfig, Config=Game)
class NINJAGARDEN_API UNG_InputSettings : public UDeveloperSettings {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, Config, EditAnywhere, meta=(AllowPrivateAccess=true))
    TSoftObjectPtr<UInputMappingContext> UIMappingContext;
    
    UPROPERTY(Config, EditAnywhere, meta=(AllowPrivateAccess=true))
    TArray<FDefaultContextSetting> DefaultMappingContexts;
    
    UPROPERTY(BlueprintReadWrite, Config, EditAnywhere, meta=(AllowPrivateAccess=true))
    TSoftObjectPtr<UInputMappingContext> SpectatorMappingContext;
    
    UPROPERTY(BlueprintReadWrite, Config, EditAnywhere, meta=(AllowPrivateAccess=true))
    TSoftObjectPtr<UInputAction> AdvancedNumbersInputAction;
    
    UNG_InputSettings();

};

