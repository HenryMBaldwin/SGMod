#pragma once
#include "CoreMinimal.h"
#include "UObject/NoExportTypes.h"
#include "GameFramework/Actor.h"
#include "NG_RevolvingStaircase.generated.h"

class UInstancedStaticMeshComponent;

UCLASS(Blueprintable)
class NINJAGARDEN_API ANG_RevolvingStaircase : public AActor {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
    UInstancedStaticMeshComponent* InstancedStaticMeshComponent;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FVector StepCubeScale;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    int32 NumberOfSteps;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float Radius;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float GoalZLocation;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float GoalRotation;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float TimeBetweenTicks;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float DelayPerStepStart;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float DelayBeforeGoingOut;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float DelayBeforeGoingIn;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float TravelTimePerStep;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    bool bIsEnabled;
    
    ANG_RevolvingStaircase(const FObjectInitializer& ObjectInitializer);

    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    void StepCompleted(int32 StepIndex);
    
    UFUNCTION(BlueprintCallable, NetMulticast, Reliable)
    void MulticastStartGoingOut();
    
    UFUNCTION(BlueprintCallable, NetMulticast, Reliable)
    void MulticastStartGoingIn();
    
    UFUNCTION(BlueprintCallable, NetMulticast, Reliable)
    void MulticastSetStartPosition(const bool InIsGoingOut, const float InTimeSinceStart);
    
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    void GoingOutCompleted();
    
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    void GoingInCompleted();
    
};

