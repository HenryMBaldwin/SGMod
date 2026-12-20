#include "NG_GameplayAbility_Jump.h"
#include "ENG_AbilityActivationPolicy.h"

UNG_GameplayAbility_Jump::UNG_GameplayAbility_Jump() {
    this->ActivationPolicy = ENG_AbilityActivationPolicy::OnInputTriggered;
}

void UNG_GameplayAbility_Jump::CharacterJumpStop() {
}

void UNG_GameplayAbility_Jump::CharacterJumpStart() {
}


