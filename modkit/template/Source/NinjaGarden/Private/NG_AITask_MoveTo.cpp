#include "NG_AITask_MoveTo.h"
#include "AIController.h"
#include "Engine/NetDriver.h"
#include "Tasks/AITask.h"

UNG_AITask_MoveTo::UNG_AITask_MoveTo() : UAITask(FObjectInitializer::Get()) {
}

UNG_AITask_MoveTo* UNG_AITask_MoveTo::NG_AIMoveTo(AAIController* Controller, FVector GoalLocation, AActor* GoalActor, float AcceptanceRadius, TEnumAsByte<EAIOptionFlag::Type> StopOnOverlap, TEnumAsByte<EAIOptionFlag::Type> AcceptPartialPath, bool bUsePathfinding, bool bLockAILogic, bool bUseContinuousGoalTracking, bool CanStrafe, TEnumAsByte<EAIOptionFlag::Type> ProjectGoalOnNavigation, TEnumAsByte<EAIOptionFlag::Type> RequireNavigableEndLocation) {
    return NULL;
}

TEnumAsByte<EPathFollowingResult::Type> UNG_AITask_MoveTo::GetMoveResult() const {
    return TEnumAsByte<EPathFollowingResult::Type>();
}


