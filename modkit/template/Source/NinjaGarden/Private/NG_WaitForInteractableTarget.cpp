#include "NG_WaitForInteractableTarget.h"
#include "Abilities/GameplayAbility.h"

UNG_WaitForInteractableTarget::UNG_WaitForInteractableTarget() {
}

UNG_WaitForInteractableTarget* UNG_WaitForInteractableTarget::WaitForInteractableTarget(UGameplayAbility* OwningAbility, FName TaskInstanceName, FCollisionProfileName TraceProfile, FGameplayTagContainer BlockingGameplayTags, float MaxRange, float PitchAdjustmentAngle, float SphereTraceRadius, bool UseCharacterBasedTrace, float TimerPeriod, TEnumAsByte<EDrawDebugTrace::Type> DrawDebugTrace, float DrawTime) {
    return NULL;
}

void UNG_WaitForInteractableTarget::SetIsPaused(bool InIsPaused) {
}

void UNG_WaitForInteractableTarget::PerformTrace() {
}


