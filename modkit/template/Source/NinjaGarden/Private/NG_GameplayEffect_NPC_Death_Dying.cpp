#include "NG_GameplayEffect_NPC_Death_Dying.h"
//CROSS-MODULE INCLUDE V2: -ModuleName=GameplayAbilities -ObjectName=EGameplayEffectDurationType -FallbackName=EGameplayEffectDurationType
//CROSS-MODULE INCLUDE V2: -ModuleName=GameplayAbilities -ObjectName=EGameplayEffectStackingType -FallbackName=EGameplayEffectStackingType

UNG_GameplayEffect_NPC_Death_Dying::UNG_GameplayEffect_NPC_Death_Dying() {
    this->DurationPolicy = EGameplayEffectDurationType::Infinite;
    this->StackingType = EGameplayEffectStackingType::AggregateByTarget;
    this->GEComponents.AddDefaulted(3);
}


