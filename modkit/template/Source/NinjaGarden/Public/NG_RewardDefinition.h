#pragma once
#include "CoreMinimal.h"
#include "GameplayTagContainer.h"
#include "NG_RewardDefinition.generated.h"

class UNG_Reward;
class UNG_RewardCondition;

USTRUCT(BlueprintType)
struct NINJAGARDEN_API FNG_RewardDefinition {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
    UNG_Reward* Reward;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
    TArray<UNG_RewardCondition*> Conditions;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FGameplayTagContainer Tags;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FText Text;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TArray<FText> OrderedTextFormatArguments;
    
    NINJAGARDEN_API FNG_RewardDefinition();
};

