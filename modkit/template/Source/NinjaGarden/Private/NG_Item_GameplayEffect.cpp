#include "NG_Item_GameplayEffect.h"
//CROSS-MODULE INCLUDE V2: -ModuleName=GameplayAbilities -ObjectName=EGameplayEffectDurationType -FallbackName=EGameplayEffectDurationType
//CROSS-MODULE INCLUDE V2: -ModuleName=GameplayAbilities -ObjectName=EGameplayEffectStackingType -FallbackName=EGameplayEffectStackingType

UNG_Item_GameplayEffect::UNG_Item_GameplayEffect() {
    this->DurationPolicy = EGameplayEffectDurationType::Infinite;
    this->StackingType = EGameplayEffectStackingType::AggregateByTarget;
}


