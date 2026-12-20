#include "NG_AbilityTask_WaitReplicatedClientGameplayEvent.h"
#include "Engine/NetDriver.h"
#include "Abilities/GameplayAbility.h"

UNG_AbilityTask_WaitReplicatedClientGameplayEvent::UNG_AbilityTask_WaitReplicatedClientGameplayEvent() {
    this->OptionalExternalTarget = NULL;
}

UNG_AbilityTask_WaitReplicatedClientGameplayEvent* UNG_AbilityTask_WaitReplicatedClientGameplayEvent::WaitReplicatedClientGameplayEvent(UGameplayAbility* OwningAbility, FGameplayTag EventTag, AActor* NewOptionalExternalTarget, bool OnlyTriggerOnce) {
    return NULL;
}


