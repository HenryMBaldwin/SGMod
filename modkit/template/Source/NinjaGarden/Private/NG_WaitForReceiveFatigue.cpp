#include "NG_WaitForReceiveFatigue.h"
#include "Engine/NetDriver.h"
#include "Abilities/GameplayAbility.h"
#include "NG_SharedAttributeComponent.h"

UNG_WaitForReceiveFatigue::UNG_WaitForReceiveFatigue() {
}

UNG_WaitForReceiveFatigue* UNG_WaitForReceiveFatigue::WaitForReceiveFatigue(UGameplayAbility* OwningAbility) {
    return NULL;
}

void UNG_WaitForReceiveFatigue::OnFatigueChanged(UNG_SharedAttributeComponent* SharedAttributeComponent, float OldValue, float NewValue, AActor* Instigator) {
}


