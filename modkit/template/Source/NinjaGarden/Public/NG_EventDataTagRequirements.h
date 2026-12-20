#pragma once
#include "CoreMinimal.h"
#include "GameplayTagContainer.h"
#include "NG_EventDataTagRequirements.generated.h"

USTRUCT(BlueprintType)
struct NINJAGARDEN_API FNG_EventDataTagRequirements {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FGameplayTagContainer Run;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FGameplayTagContainer PlayerOwned;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    bool RequireAllPlayersHaveOwnedTags;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FGameplayTagContainer PlayerProgression;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    bool RequireAllPlayersHaveProgression;
    
    NINJAGARDEN_API FNG_EventDataTagRequirements();
};

