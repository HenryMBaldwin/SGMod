#include "NG_RunStats.h"

FNG_RunStats::FNG_RunStats() {
    this->MonstersKilled = 0;
    this->BloodGainedFromEnemies = 0;
    this->PlayerDeaths = 0;
    this->PhysicalDamageDealt = 0.00f;
    this->BlightDamageDealt = 0.00f;
    this->SoulDamageDealt = 0.00f;
    this->SanguineDamageDealt = 0.00f;
    this->FireDamageDealt = 0.00f;
    this->LightningDamageDealt = 0.00f;
    this->SummonDamageDealt = 0.00f;
    this->FatigueDamageDealt = 0.00f;
    this->BiggestDamageInstance = 0.00f;
    this->BiggestDamageInstanceWithOverkill = 0.00f;
    this->PhysicalDamageReceived = 0.00f;
    this->BlightDamageReceived = 0.00f;
    this->SoulDamageReceived = 0.00f;
    this->SanguineDamageReceived = 0.00f;
    this->FireDamageReceived = 0.00f;
    this->LightningDamageReceived = 0.00f;
    this->FatigueDamageReceived = 0.00f;
    this->OverkillDamageDealt = 0.00f;
    this->HealingApplied = 0.00f;
    this->OverHealingApplied = 0.00f;
    this->HealingReceived = 0.00f;
}

