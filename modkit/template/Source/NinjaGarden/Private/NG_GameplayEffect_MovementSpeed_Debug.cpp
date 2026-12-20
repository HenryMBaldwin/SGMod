#include "NG_GameplayEffect_MovementSpeed_Debug.h"
//CROSS-MODULE INCLUDE V2: -ModuleName=GameplayAbilities -ObjectName=EGameplayEffectDurationType -FallbackName=EGameplayEffectDurationType

UNG_GameplayEffect_MovementSpeed_Debug::UNG_GameplayEffect_MovementSpeed_Debug() {
    this->DurationPolicy = EGameplayEffectDurationType::Infinite;
    this->Modifiers.AddDefaulted(1);
}


