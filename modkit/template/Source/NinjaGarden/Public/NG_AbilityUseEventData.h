#pragma once
#include "CoreMinimal.h"
#include "UObject/Object.h"
#include "GameplayEffect.h"
#include "GameplayTagContainer.h"
#include "NG_AbilityUseEventData.generated.h"

UCLASS(Blueprintable)
class NINJAGARDEN_API UNG_AbilityUseEventData : public UObject {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FGameplayTagContainer AbilityTags;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float EnergyCost;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    bool IsCrit;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TArray<FGameplayEffectExecutionScopedModifierInfo> TransientModifiers;
    
    UNG_AbilityUseEventData();

};

