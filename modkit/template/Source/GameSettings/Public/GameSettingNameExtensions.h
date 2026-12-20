#pragma once
#include "CoreMinimal.h"
#include "GameSettingNameExtensions.generated.h"

class UGameSettingDetailExtension;

USTRUCT(BlueprintType)
struct GAMESETTINGS_API FGameSettingNameExtensions {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    bool bIncludeClassDefaultExtensions;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TArray<TSoftClassPtr<UGameSettingDetailExtension>> Extensions;
    
    GAMESETTINGS_API FGameSettingNameExtensions();
};

