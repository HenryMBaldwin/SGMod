#include "NG_AbilityDamageEvent.h"

FNG_AbilityDamageEvent::FNG_AbilityDamageEvent() {
    this->BaseDamageMultiplier = 0.00f;
    this->BaseFatigueDamageMultiplier = 0.00f;
    this->FatigueDamage = 0.00f;
    this->PhysicalDamage = 0.00f;
    this->BlightDamage = 0.00f;
    this->SoulDamage = 0.00f;
    this->SanguineDamage = 0.00f;
    this->FireDamage = 0.00f;
    this->LightningDamage = 0.00f;
    this->AbilityType = ENG_AbilityType::NONE;
    this->TargetBitmask = 0;
    this->RegisterAsHit = false;
    this->HostileTargets = false;
    this->FriendlyTargets = false;
    this->NeutralTargets = false;
    this->SelfFilter = ETargetDataFilterSelf::TDFS_Any;
    this->AbilityLevel = 0;
    this->InternalAbilityLevel = 0;
}

