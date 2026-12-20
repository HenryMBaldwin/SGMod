#include "NG_GameplayEffect_MovementSpeed.h"
//CROSS-MODULE INCLUDE V2: -ModuleName=GameplayAbilities -ObjectName=EGameplayEffectDurationType -FallbackName=EGameplayEffectDurationType

UNG_GameplayEffect_MovementSpeed::UNG_GameplayEffect_MovementSpeed() {
    this->DurationPolicy = EGameplayEffectDurationType::Infinite;
    this->Modifiers.AddDefaulted(1);
}


