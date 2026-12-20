#include "NG_WaitForReceiveDamage.h"
#include "Engine/NetDriver.h"
#include "Abilities/GameplayAbility.h"
#include "NG_SharedAttributeComponent.h"

UNG_WaitForReceiveDamage::UNG_WaitForReceiveDamage() {
}

UNG_WaitForReceiveDamage* UNG_WaitForReceiveDamage::WaitForReceiveDamage(UGameplayAbility* OwningAbility) {
    return NULL;
}

void UNG_WaitForReceiveDamage::OnHealthChanged(UNG_SharedAttributeComponent* SharedAttributeComponent, float OldValue, float NewValue, AActor* Instigator) {
}


