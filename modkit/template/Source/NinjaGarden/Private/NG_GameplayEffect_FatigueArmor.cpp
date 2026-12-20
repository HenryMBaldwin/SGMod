#include "NG_GameplayEffect_FatigueArmor.h"
//CROSS-MODULE INCLUDE V2: -ModuleName=GameplayAbilities -ObjectName=EGameplayEffectDurationType -FallbackName=EGameplayEffectDurationType

UNG_GameplayEffect_FatigueArmor::UNG_GameplayEffect_FatigueArmor() {
    this->DurationPolicy = EGameplayEffectDurationType::HasDuration;
    this->Modifiers.AddDefaulted(1);
    this->GEComponents.AddDefaulted(1);
}


