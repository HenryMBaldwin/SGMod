#pragma once
#include "CoreMinimal.h"
#include "Engine/CollisionProfile.h"
#include "Kismet/KismetSystemLibrary.h"
#include "Abilities/Tasks/AbilityTask.h"
#include "GameplayTagContainer.h"
#include "WaitForInteractableTargetDelegateDelegate.h"
#include "NG_WaitForInteractableTarget.generated.h"

class UGameplayAbility;
class UNG_WaitForInteractableTarget;

UCLASS(Blueprintable)
class NINJAGARDEN_API UNG_WaitForInteractableTarget : public UAbilityTask {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FWaitForInteractableTargetDelegate FoundNewInteractableTarget;
    
    UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FWaitForInteractableTargetDelegate LostInteractableTarget;
    
    UNG_WaitForInteractableTarget();

    UFUNCTION(BlueprintCallable)
    static UNG_WaitForInteractableTarget* WaitForInteractableTarget(UGameplayAbility* OwningAbility, FName TaskInstanceName, FCollisionProfileName TraceProfile, FGameplayTagContainer BlockingGameplayTags, float MaxRange, float PitchAdjustmentAngle, float SphereTraceRadius, bool UseCharacterBasedTrace, float TimerPeriod, TEnumAsByte<EDrawDebugTrace::Type> DrawDebugTrace, float DrawTime);
    
    UFUNCTION(BlueprintCallable)
    void SetIsPaused(bool InIsPaused);
    
protected:
    UFUNCTION(BlueprintCallable)
    void PerformTrace();
    
};

