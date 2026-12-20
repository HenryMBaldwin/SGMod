#include "NG_GameplayEffect_InCombat.h"
//CROSS-MODULE INCLUDE V2: -ModuleName=GameplayAbilities -ObjectName=EGameplayEffectDurationType -FallbackName=EGameplayEffectDurationType
//CROSS-MODULE INCLUDE V2: -ModuleName=GameplayAbilities -ObjectName=EGameplayEffectStackingType -FallbackName=EGameplayEffectStackingType

UNG_GameplayEffect_InCombat::UNG_GameplayEffect_InCombat() {
    this->DurationPolicy = EGameplayEffectDurationType::Infinite;
    this->StackingType = EGameplayEffectStackingType::AggregateByTarget;
    this->GEComponents.AddDefaulted(2);
}


