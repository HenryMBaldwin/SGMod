#include "NG_LootSettings.h"

UNG_LootSettings::UNG_LootSettings() {
    this->Common = 9.00f;
    this->Rare = 4.00f;
    this->Legendary = 1.00f;
}

TEnumAsByte<EItemRarity> UNG_LootSettings::GetRandomRarityOfSubset(const TSet<TEnumAsByte<EItemRarity>>& Rarities) {
    return TEnumAsByte<EItemRarity>();
}

TEnumAsByte<EItemRarity> UNG_LootSettings::GetRandomRarity() {
    return TEnumAsByte<EItemRarity>();
}


