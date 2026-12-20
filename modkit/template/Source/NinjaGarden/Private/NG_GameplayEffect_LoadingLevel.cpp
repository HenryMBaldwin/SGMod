#include "NG_GameplayEffect_LoadingLevel.h"
//CROSS-MODULE INCLUDE V2: -ModuleName=GameplayAbilities -ObjectName=EGameplayEffectDurationType -FallbackName=EGameplayEffectDurationType
//CROSS-MODULE INCLUDE V2: -ModuleName=GameplayAbilities -ObjectName=EGameplayEffectStackingType -FallbackName=EGameplayEffectStackingType

UNG_GameplayEffect_LoadingLevel::UNG_GameplayEffect_LoadingLevel() {
    this->DurationPolicy = EGameplayEffectDurationType::Infinite;
    this->StackingType = EGameplayEffectStackingType::AggregateByTarget;
    this->GEComponents.AddDefaulted(2);
}


