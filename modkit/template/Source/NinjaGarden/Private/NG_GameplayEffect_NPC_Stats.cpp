#include "NG_GameplayEffect_NPC_Stats.h"
//CROSS-MODULE INCLUDE V2: -ModuleName=GameplayAbilities -ObjectName=EGameplayEffectDurationType -FallbackName=EGameplayEffectDurationType
//CROSS-MODULE INCLUDE V2: -ModuleName=GameplayAbilities -ObjectName=EGameplayEffectStackingType -FallbackName=EGameplayEffectStackingType

UNG_GameplayEffect_NPC_Stats::UNG_GameplayEffect_NPC_Stats() {
    this->DurationPolicy = EGameplayEffectDurationType::Infinite;
    this->Modifiers.AddDefaulted(6);
    this->StackingType = EGameplayEffectStackingType::AggregateByTarget;
}


