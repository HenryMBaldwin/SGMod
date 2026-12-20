#pragma once
#include "CoreMinimal.h"
#include "Templates/SubclassOf.h"
#include "NG_GameplayEffectContainer.generated.h"

class UGameplayEffect;

USTRUCT(BlueprintType)
struct NINJAGARDEN_API FNG_GameplayEffectContainer {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TArray<TSubclassOf<UGameplayEffect>> TargetGameplayEffectClasses;
    
    NINJAGARDEN_API FNG_GameplayEffectContainer();
};

