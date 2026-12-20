#include "NG_ClassAsset.h"

UNG_ClassAsset::UNG_ClassAsset() {
    this->UtilityItem = NULL;
    this->Strength = 10;
    this->Faith = 10;
    this->Intelligence = 10;
    this->Resilience = 10;
    this->Stamina = 10;
    this->Swiftness = 10;
    this->Finesse = 0;
    this->Luck = 0;
}

FNG_PlayerStats UNG_ClassAsset::GetClassStats() const {
    return FNG_PlayerStats{};
}

int32 UNG_ClassAsset::GetAttributeValue(const FGameplayAttribute& Attribute) const {
    return 0;
}


