#include "NG_AbilityTask_WaitInputAction.h"
#include "Abilities/GameplayAbility.h"
#include "InputAction.h"

UNG_AbilityTask_WaitInputAction::UNG_AbilityTask_WaitInputAction() {
    this->InputAction = NULL;
    this->bTriggerOnce = true;
    this->InputEvent = ETriggerEvent::Triggered;
}

void UNG_AbilityTask_WaitInputAction::RemoveInputBinding() {
}

void UNG_AbilityTask_WaitInputAction::OnTriggerCallback() {
}

UNG_AbilityTask_WaitInputAction* UNG_AbilityTask_WaitInputAction::AbilityTask_WaitInputAction(UGameplayAbility* OwningAbility, UInputAction* InInputAction, bool bInTriggerOnce, ETriggerEvent InInputEvent) {
    return NULL;
}


