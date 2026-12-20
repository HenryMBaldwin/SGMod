#include "NG_ItemAsset.h"

UNG_ItemAsset::UNG_ItemAsset() {
    this->ItemRarity = Common;
    this->Price = 0;
    this->bCanDrop = true;
    this->GameplayEffect = NULL;
}

float UNG_ItemAsset::GetFirstGrantedAbilityEnergyCost() const {
    return 0.0f;
}

float UNG_ItemAsset::GetFirstGrantedAbilityCooldown() const {
    return 0.0f;
}


