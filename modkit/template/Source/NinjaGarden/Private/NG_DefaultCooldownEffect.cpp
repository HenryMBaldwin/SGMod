#include "NG_DefaultCooldownEffect.h"
//CROSS-MODULE INCLUDE V2: -ModuleName=GameplayAbilities -ObjectName=EGameplayEffectDurationType -FallbackName=EGameplayEffectDurationType

UNG_DefaultCooldownEffect::UNG_DefaultCooldownEffect() {
    this->DurationPolicy = EGameplayEffectDurationType::HasDuration;
}


