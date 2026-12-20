#pragma once
#include "CoreMinimal.h"
#include "GameplayTagContainer.h"
#include "ActorOwnedGameplayTagMatchConditionInstanceData.generated.h"

USTRUCT(BlueprintType)
struct NINJAGARDEN_API FActorOwnedGameplayTagMatchConditionInstanceData {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FGameplayTagContainer TagContainer;
    
    FActorOwnedGameplayTagMatchConditionInstanceData();
};

