#include "NG_TreeItemAsset.h"

UNG_TreeItemAsset::UNG_TreeItemAsset() {
    this->InstanceType = NULL;
    this->PrimaryAbility = NULL;
    this->PrimarySprintingAbility = NULL;
    this->PrimaryFallingAbility = NULL;
    this->SecondaryAbility = NULL;
    this->UtilityAbility = NULL;
    this->SpecialAbility = NULL;
    this->DefensiveAbility = NULL;
    this->BlockAbility = NULL;
    this->Strength = 10;
    this->Faith = 10;
    this->Intelligence = 10;
    this->Resilience = 10;
    this->Stamina = 10;
    this->Swiftness = 10;
    this->Finesse = 0;
    this->Luck = 0;
    this->BlockDamageScaling_MultiplyAdditive = 0.25f;
    this->FatigueToEnergyBlockEfficiency = 0.75f;
    this->MaxFatigue = 100.00f;
    this->FatigueRegen = 5.00f;
}

FNG_PlayerStats UNG_TreeItemAsset::GetWeaponStats() const {
    return FNG_PlayerStats{};
}

ENG_DamageScaling UNG_TreeItemAsset::GetDamageScaling(float Scalar) {
    return ENG_DamageScaling::None;
}


