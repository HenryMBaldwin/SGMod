#include "NG_GameplayEffect_Revive_GracePeriod.h"
//CROSS-MODULE INCLUDE V2: -ModuleName=GameplayAbilities -ObjectName=EGameplayEffectDurationType -FallbackName=EGameplayEffectDurationType
//CROSS-MODULE INCLUDE V2: -ModuleName=GameplayAbilities -ObjectName=EGameplayEffectStackingType -FallbackName=EGameplayEffectStackingType

UNG_GameplayEffect_Revive_GracePeriod::UNG_GameplayEffect_Revive_GracePeriod() {
    this->DurationPolicy = EGameplayEffectDurationType::HasDuration;
    this->StackingType = EGameplayEffectStackingType::AggregateByTarget;
    this->GEComponents.AddDefaulted(2);
}


