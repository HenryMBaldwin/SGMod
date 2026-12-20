#pragma once
#include "CoreMinimal.h"
#include "Engine/EngineTypes.h"
#include "Subsystems/GameInstanceSubsystem.h"
#include "NG_AIMovementSubsystem.generated.h"

class AActor;
class ANG_AI_MovingTarget;
class UWorld;

UCLASS(Blueprintable)
class NINJAGARDEN_API UNG_AIMovementSubsystem : public UGameInstanceSubsystem {
    GENERATED_BODY()
public:
private:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TArray<ANG_AI_MovingTarget*> TargetPool;
    
public:
    UNG_AIMovementSubsystem();

    UFUNCTION(BlueprintCallable)
    void ReturnMovingTarget(ANG_AI_MovingTarget* Target);
    
private:
    UFUNCTION(BlueprintCallable)
    void OnWorldChanged(UWorld* OldWorld, UWorld* NewWorld);
    
    UFUNCTION(BlueprintCallable)
    void OnTargetOwnerDestroyed(AActor* Owner, TEnumAsByte<EEndPlayReason::Type> EndPlayReason);
    
public:
    UFUNCTION(BlueprintCallable)
    ANG_AI_MovingTarget* GetMovingTarget(AActor* Owner);
    
};

