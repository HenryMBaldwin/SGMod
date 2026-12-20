#pragma once
#include "CoreMinimal.h"
#include "Engine/DataAsset.h"
#include "NG_AbilitySet_AttributeSet.h"
#include "NG_AbilitySet_GameplayAbility.h"
#include "NG_AbilitySet_GameplayEffect.h"
#include "NG_AbilitySet_GrantedHandles.h"
#include "NG_AbilitySet.generated.h"

class UNG_AbilitySystemComponent;
class UObject;

UCLASS(Blueprintable)
class NINJAGARDEN_API UNG_AbilitySet : public UPrimaryDataAsset {
    GENERATED_BODY()
public:
protected:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TArray<FNG_AbilitySet_GameplayAbility> GrantedGameplayAbilities;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TArray<FNG_AbilitySet_GameplayEffect> GrantedGameplayEffects;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TArray<FNG_AbilitySet_AttributeSet> GrantedAttributes;
    
public:
    UNG_AbilitySet();

    UFUNCTION(BlueprintCallable, BlueprintPure)
    void GiveToAbilitySystem(UNG_AbilitySystemComponent* ASC, FNG_AbilitySet_GrantedHandles& OutGrantedHandles, UObject* SourceObject) const;
    
};

