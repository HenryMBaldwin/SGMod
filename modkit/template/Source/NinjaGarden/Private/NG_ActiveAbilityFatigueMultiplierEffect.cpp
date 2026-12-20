#include "NG_ActiveAbilityFatigueMultiplierEffect.h"
//CROSS-MODULE INCLUDE V2: -ModuleName=GameplayAbilities -ObjectName=EGameplayEffectDurationType -FallbackName=EGameplayEffectDurationType
//CROSS-MODULE INCLUDE V2: -ModuleName=GameplayAbilities -ObjectName=EGameplayEffectStackingType -FallbackName=EGameplayEffectStackingType

UNG_ActiveAbilityFatigueMultiplierEffect::UNG_ActiveAbilityFatigueMultiplierEffect() {
    this->DurationPolicy = EGameplayEffectDurationType::Infinite;
    this->Modifiers.AddDefaulted(1);
    this->StackingType = EGameplayEffectStackingType::AggregateByTarget;
    this->GEComponents.AddDefaulted(2);
}


