#pragma once
#include "CoreMinimal.h"
#include "UObject/Object.h"
#include "GameplayEffect.h"
#include "GameplayTagContainer.h"
#include "NG_GameplayEffectContext.h"
#include "NG_DamagePipelineEventData.generated.h"

UCLASS(Blueprintable)
class NINJAGARDEN_API UNG_DamagePipelineEventData : public UObject {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TArray<FGameplayEffectExecutionScopedModifierInfo> TransientModifiers;
    
    UNG_DamagePipelineEventData();

    UFUNCTION(BlueprintCallable, BlueprintPure)
    void GetGrantedTags(UPARAM(Ref) FGameplayTagContainer& GrantedTags) const;
    
    UFUNCTION(BlueprintCallable)
    FNG_GameplayEffectContext GetContextCopy();
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    void GetAssetTags(UPARAM(Ref) FGameplayTagContainer& AssetTags) const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure=false)
    void AddGrantedTags(const FGameplayTagContainer NewGameplayTags) const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure=false)
    void AddDynamicAssetTags(const FGameplayTagContainer NewGameplayTags) const;
    
};

