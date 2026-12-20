#pragma once
#include "CoreMinimal.h"
#include "GameSettingClassExtensions.generated.h"

class UGameSettingDetailExtension;

USTRUCT(BlueprintType)
struct GAMESETTINGS_API FGameSettingClassExtensions {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TArray<TSoftClassPtr<UGameSettingDetailExtension>> Extensions;
    
    GAMESETTINGS_API FGameSettingClassExtensions();
};

