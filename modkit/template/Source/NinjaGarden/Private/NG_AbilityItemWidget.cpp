#include "NG_AbilityItemWidget.h"
#include "NG_GameplayAbility.h"

UNG_AbilityItemWidget::UNG_AbilityItemWidget() {
    this->CooldownText = NULL;
    this->CurrentChargesText = NULL;
    this->MaxCharges = 0;
    this->CurrentCharges = 0;
    this->NormalizedCooldown = 0.00f;
    this->CooldownRemaining = -1.00f;
    this->FullCooldown = -1.00f;
    this->ShowCooldown = false;
    this->AbilityInstance = NULL;
}

void UNG_AbilityItemWidget::UpdateShowCooldown(bool InShowCooldown) {
}




void UNG_AbilityItemWidget::Init() {
}

void UNG_AbilityItemWidget::HandleCooldownTagChanged(const FGameplayTag GameplayTag, int32 Count) {
}

void UNG_AbilityItemWidget::HandleAbilityChanged(UNG_GameplayAbility* Ability) {
}


