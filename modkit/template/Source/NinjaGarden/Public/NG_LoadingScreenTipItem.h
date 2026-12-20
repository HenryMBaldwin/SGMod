#pragma once
#include "CoreMinimal.h"
#include "GameplayTagContainer.h"
#include "NG_LoadingScreenTipItem.generated.h"

USTRUCT(BlueprintType)
struct NINJAGARDEN_API FNG_LoadingScreenTipItem {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FText Title;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FText Description;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FGameplayTagContainer LevelRequiredTags;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    bool IsEnabled;
    
    NINJAGARDEN_API FNG_LoadingScreenTipItem();
};

