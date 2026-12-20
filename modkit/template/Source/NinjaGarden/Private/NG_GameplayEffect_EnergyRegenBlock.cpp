#include "NG_GameplayEffect_EnergyRegenBlock.h"
//CROSS-MODULE INCLUDE V2: -ModuleName=GameplayAbilities -ObjectName=EGameplayEffectDurationType -FallbackName=EGameplayEffectDurationType

UNG_GameplayEffect_EnergyRegenBlock::UNG_GameplayEffect_EnergyRegenBlock() {
    this->DurationPolicy = EGameplayEffectDurationType::HasDuration;
    this->GEComponents.AddDefaulted(1);
}


