#include "NG_PlayMontageAndWaitForEvent.h"
#include "Animation/AnimMontage.h"
#include "Abilities/GameplayAbility.h"

UNG_PlayMontageAndWaitForEvent::UNG_PlayMontageAndWaitForEvent() {
    this->MontageToPlay = NULL;
    this->Rate = 1.00f;
    this->AnimRootMotionTranslationScale = 0.00f;
    this->bStopWhenAbilityEnds = true;
    this->LessBlendOutTime = 0.00f;
    this->NetSyncType = EN_AbilityTaskNetSyncType::None;
    this->SyncPoint = NULL;
}

UNG_PlayMontageAndWaitForEvent* UNG_PlayMontageAndWaitForEvent::PlayMontageAndWaitForEvent(UGameplayAbility* OwningAbility, FName TaskInstanceName, UAnimMontage* NewMontageToPlay, FGameplayTagContainer NewEventTags, float NewRate, FName NewStartSection, bool NewBStopWhenAbilityEnds, float NewAnimRootMotionTranslationScale, float NewLessBlendOutTime, EN_AbilityTaskNetSyncType NewNetSyncType) {
    return NULL;
}

void UNG_PlayMontageAndWaitForEvent::OnSyncPoint() {
}


