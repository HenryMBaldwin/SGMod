#pragma once
#include "CoreMinimal.h"
#include "GameplayTagContainer.h"
#include "NG_ReplicatedStackCount.generated.h"

class UNG_AbilitySystemComponent;

USTRUCT(BlueprintType)
struct NINJAGARDEN_API FNG_ReplicatedStackCount {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FGameplayTag Tag;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    int32 Count;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
    UNG_AbilitySystemComponent* Instigator;
    
    NINJAGARDEN_API FNG_ReplicatedStackCount();
};

