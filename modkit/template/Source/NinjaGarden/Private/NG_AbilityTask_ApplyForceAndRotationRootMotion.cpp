#include "NG_AbilityTask_ApplyForceAndRotationRootMotion.h"
#include "Net/UnrealNetwork.h"
#include "Curves/CurveFloat.h"
#include "Abilities/GameplayAbility.h"

UNG_AbilityTask_ApplyForceAndRotationRootMotion::UNG_AbilityTask_ApplyForceAndRotationRootMotion() {
    this->Strength = 0.00f;
    this->Duration = 0.00f;
    this->bIsAdditive = false;
    this->StrengthOverTime = NULL;
    this->bEnableGravity = false;
    this->RotationTimeMultiplier = 0.20f;
    this->RotateTowardsDirection = true;
}

UNG_AbilityTask_ApplyForceAndRotationRootMotion* UNG_AbilityTask_ApplyForceAndRotationRootMotion::ApplyForceAndRotationRootMotion(UGameplayAbility* OwningAbility, FName TaskInstanceName, FVector NewWorldDirection, float NewStrength, float NewDuration, bool NewBIsAdditive, UCurveFloat* NewStrengthOverTime, ERootMotionFinishVelocityMode VelocityOnFinishMode, FVector SetVelocityOnFinish, float ClampVelocityOnFinish, bool NewBEnableGravity, float NewRotationTimeMultiplier, bool NewRotateTowardsDirection) {
    return NULL;
}

void UNG_AbilityTask_ApplyForceAndRotationRootMotion::GetLifetimeReplicatedProps(TArray<FLifetimeProperty>& OutLifetimeProps) const {
    Super::GetLifetimeReplicatedProps(OutLifetimeProps);
    
    DOREPLIFETIME(UNG_AbilityTask_ApplyForceAndRotationRootMotion, WorldDirection);
    DOREPLIFETIME(UNG_AbilityTask_ApplyForceAndRotationRootMotion, Strength);
    DOREPLIFETIME(UNG_AbilityTask_ApplyForceAndRotationRootMotion, Duration);
    DOREPLIFETIME(UNG_AbilityTask_ApplyForceAndRotationRootMotion, bIsAdditive);
    DOREPLIFETIME(UNG_AbilityTask_ApplyForceAndRotationRootMotion, StrengthOverTime);
    DOREPLIFETIME(UNG_AbilityTask_ApplyForceAndRotationRootMotion, bEnableGravity);
    DOREPLIFETIME(UNG_AbilityTask_ApplyForceAndRotationRootMotion, RotationTimeMultiplier);
    DOREPLIFETIME(UNG_AbilityTask_ApplyForceAndRotationRootMotion, RotateTowardsDirection);
}


