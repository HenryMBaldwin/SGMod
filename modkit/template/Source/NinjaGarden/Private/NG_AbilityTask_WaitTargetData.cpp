#include "NG_AbilityTask_WaitTargetData.h"
#include "Templates/SubclassOf.h"
#include "Abilities/GameplayAbilityTargetActor.h"
#include "Abilities/GameplayAbility.h"

UNG_AbilityTask_WaitTargetData::UNG_AbilityTask_WaitTargetData() {
}

UNG_AbilityTask_WaitTargetData* UNG_AbilityTask_WaitTargetData::NG_WaitTargetDataUsingActor(UGameplayAbility* OwningAbility, FName TaskInstanceName, TEnumAsByte<EGameplayTargetingConfirmation::Type> ConfirmationType, AGameplayAbilityTargetActor* InTargetActor) {
    return NULL;
}

UNG_AbilityTask_WaitTargetData* UNG_AbilityTask_WaitTargetData::NG_WaitTargetData(UGameplayAbility* OwningAbility, FName TaskInstanceName, TEnumAsByte<EGameplayTargetingConfirmation::Type> ConfirmationType, TSubclassOf<AGameplayAbilityTargetActor> Class) {
    return NULL;
}

void UNG_AbilityTask_WaitTargetData::ExternalConfirm(bool bEndTask) {
}

void UNG_AbilityTask_WaitTargetData::ExternalCancel() {
}


