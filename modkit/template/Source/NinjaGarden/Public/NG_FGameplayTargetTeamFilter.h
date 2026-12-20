#pragma once
#include "CoreMinimal.h"
#include "GenericTeamAgentInterface.h"
#include "Abilities/GameplayAbilityTargetDataFilter.h"
#include "NG_FGameplayTargetTeamFilter.generated.h"

USTRUCT(BlueprintType)
struct NINJAGARDEN_API FNG_FGameplayTargetTeamFilter : public FGameplayTargetDataFilter {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TArray<TEnumAsByte<ETeamAttitude::Type>> TeamFilter;
    
    FNG_FGameplayTargetTeamFilter();
};

