#pragma once
#include "CoreMinimal.h"
#include "ActiveGameplayEffectHandle.h"
#include "GameplayAbilitySpecHandle.h"
#include "NG_AbilitySet_GrantedHandles.generated.h"

class UAttributeSet;

USTRUCT(BlueprintType)
struct NINJAGARDEN_API FNG_AbilitySet_GrantedHandles {
    GENERATED_BODY()
public:
protected:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TArray<FGameplayAbilitySpecHandle> AbilitySpecHandles;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TArray<FActiveGameplayEffectHandle> GameplayEffectHandles;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
    TArray<UAttributeSet*> GrantedAttributeSets;
    
public:
    NINJAGARDEN_API FNG_AbilitySet_GrantedHandles();
};

