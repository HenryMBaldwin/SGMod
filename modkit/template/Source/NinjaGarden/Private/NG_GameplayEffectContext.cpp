#include "NG_GameplayEffectContext.h"

FNG_GameplayEffectContext::FNG_GameplayEffectContext() {
    this->PhysicalDamage = 0.00f;
    this->BlightDamage = 0.00f;
    this->SoulDamage = 0.00f;
    this->SanguineDamage = 0.00f;
    this->FireDamage = 0.00f;
    this->LightningDamage = 0.00f;
    this->FatigueDamage = 0.00f;
    this->Healing = 0.00f;
    this->IsAbilityHit = false;
    this->bIsCrit = false;
    this->CritMultiplier = 0.00f;
    this->CritDamage = 0.00f;
}

