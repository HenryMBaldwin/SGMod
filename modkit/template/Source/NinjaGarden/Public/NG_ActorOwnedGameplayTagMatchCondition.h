#pragma once
#include "CoreMinimal.h"
#include "GameplayTagContainer.h"
#include "StateTreeConditionBase.h"
#include "NG_ActorOwnedGameplayTagMatchCondition.generated.h"

USTRUCT(BlueprintType)
struct NINJAGARDEN_API FNG_ActorOwnedGameplayTagMatchCondition : public FStateTreeConditionCommonBase {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    EGameplayContainerMatchType MatchType;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    bool bInvert;
    
    FNG_ActorOwnedGameplayTagMatchCondition();
};

