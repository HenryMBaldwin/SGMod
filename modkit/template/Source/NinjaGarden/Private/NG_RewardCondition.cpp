#include "NG_RewardCondition.h"
#include "NG_Player_Character.h"

UNG_RewardCondition::UNG_RewardCondition() {
    this->IsEnabled = true;
}

bool UNG_RewardCondition::IsFulfilledBy_Implementation(ANG_Player_Character* Player) {
    return false;
}


