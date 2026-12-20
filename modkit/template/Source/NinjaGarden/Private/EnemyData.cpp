#include "EnemyData.h"

FEnemyData::FEnemyData() {
    this->MaxHealth = 0.00f;
    this->MaxEnergy = 0.00f;
    this->EnergyRegen = 0.00f;
    this->MaxFatigue = 0.00f;
    this->FatigueRegen = 0.00f;
    this->FatigueArmorGainedWhenFocused = 0.00f;
    this->BaseFatigueDamage = 0.00f;
    this->MovementSpeed = 0.00f;
    this->Blood = 0.00f;
    this->TeamID = ENG_TeamId::Players;
    this->BasePhysicalDamage = 0.00f;
    this->BaseBlightDamage = 0.00f;
    this->BaseSoulDamage = 0.00f;
    this->BaseSanguineDamage = 0.00f;
    this->BaseFireDamage = 0.00f;
    this->BaseLightningDamage = 0.00f;
    this->PhysicalResistance = 0.00f;
    this->BlightResistance = 0.00f;
    this->SoulResistance = 0.00f;
    this->SanguineResistance = 0.00f;
    this->FireResistance = 0.00f;
    this->LightningResistance = 0.00f;
}

