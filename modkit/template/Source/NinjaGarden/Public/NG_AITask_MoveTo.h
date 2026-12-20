#pragma once
#include "CoreMinimal.h"
#include "AITypes.h"
#include "Tasks/AITask.h"
#include "AITypes.h"
#include "AIController.h"
#include "UObject/NoExportTypes.h"
#include "NG_MoveTaskCompletedSignatureDelegate.h"
#include "NG_AITask_MoveTo.generated.h"

class AAIController;
class AActor;
class UNG_AITask_MoveTo;

UCLASS(Blueprintable)
class NINJAGARDEN_API UNG_AITask_MoveTo : public UAITask {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FNG_MoveTaskCompletedSignature OnRequestFailed;
    
    UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FNG_MoveTaskCompletedSignature OnMoveFinished;
    
protected:
    UPROPERTY(EditAnywhere, meta=(AllowPrivateAccess=true))
    FAIMoveRequest MoveRequest;
    
public:
    UNG_AITask_MoveTo();

    UFUNCTION(BlueprintCallable)
    static UNG_AITask_MoveTo* NG_AIMoveTo(AAIController* Controller, FVector GoalLocation, AActor* GoalActor, float AcceptanceRadius, TEnumAsByte<EAIOptionFlag::Type> StopOnOverlap, TEnumAsByte<EAIOptionFlag::Type> AcceptPartialPath, bool bUsePathfinding, bool bLockAILogic, bool bUseContinuousGoalTracking, bool CanStrafe, TEnumAsByte<EAIOptionFlag::Type> ProjectGoalOnNavigation, TEnumAsByte<EAIOptionFlag::Type> RequireNavigableEndLocation);
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    TEnumAsByte<EPathFollowingResult::Type> GetMoveResult() const;
    
};

