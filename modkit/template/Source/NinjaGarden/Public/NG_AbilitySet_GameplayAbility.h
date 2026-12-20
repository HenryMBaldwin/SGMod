#pragma once
#include "CoreMinimal.h"
#include "GameplayTagContainer.h"
#include "Templates/SubclassOf.h"
#include "NG_AbilitySet_GameplayAbility.generated.h"

class UNG_GameplayAbility;

USTRUCT(BlueprintType)
struct NINJAGARDEN_API FNG_AbilitySet_GameplayAbility {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TSubclassOf<UNG_GameplayAbility> Ability;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FGameplayTag InputTag;
    
    NINJAGARDEN_API FNG_AbilitySet_GameplayAbility();
};

