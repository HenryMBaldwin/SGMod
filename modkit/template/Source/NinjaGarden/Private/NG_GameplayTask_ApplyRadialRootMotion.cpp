#include "NG_GameplayTask_ApplyRadialRootMotion.h"
#include "Net/UnrealNetwork.h"
#include "Engine/NetDriver.h"
#include "Curves/CurveFloat.h"

UNG_GameplayTask_ApplyRadialRootMotion::UNG_GameplayTask_ApplyRadialRootMotion(const FObjectInitializer& ObjectInitializer) : Super(ObjectInitializer) {
    this->LocationActor = NULL;
    this->Strength = 0.00f;
    this->Duration = 0.00f;
    this->Radius = 0.00f;
    this->bIsPush = false;
    this->bIsAdditive = false;
    this->bNoZForce = false;
    this->StrengthDistanceFalloff = NULL;
    this->StrengthOverTime = NULL;
    this->bUseFixedWorldDirection = false;
    this->FinishVelocityMode = ERootMotionFinishVelocityMode::MaintainLastRootMotionVelocity;
    this->FinishClampVelocity = 0.00f;
    this->SelfFilter = ETargetDataFilterSelf::TDFS_Any;
}

UNG_GameplayTask_ApplyRadialRootMotion* UNG_GameplayTask_ApplyRadialRootMotion::ApplyRadialRootMotion(TScriptInterface<IGameplayTaskOwnerInterface> TaskOwner, FVector NewLocation, AActor* NewLocationActor, float NewStrength, float NewDuration, float NewRadius, bool NewBIsPush, bool NewBIsAdditive, bool NewBNoZForce, UCurveFloat* NewStrengthDistanceFalloff, UCurveFloat* NewStrengthOverTime, bool NewBUseFixedWorldDirection, FRotator NewFixedWorldDirection, ERootMotionFinishVelocityMode VelocityOnFinishMode, FVector SetVelocityOnFinish, float ClampVelocityOnFinish, bool HostileTargets, bool FriendlyTargets, bool NeutralTargets, TEnumAsByte<ETargetDataFilterSelf::Type> NewSelfFilter, FGameplayTagContainer NewIgnoreTags, const uint8 Priority) {
    return NULL;
}

void UNG_GameplayTask_ApplyRadialRootMotion::GetLifetimeReplicatedProps(TArray<FLifetimeProperty>& OutLifetimeProps) const {
    Super::GetLifetimeReplicatedProps(OutLifetimeProps);
    
    DOREPLIFETIME(UNG_GameplayTask_ApplyRadialRootMotion, Location);
    DOREPLIFETIME(UNG_GameplayTask_ApplyRadialRootMotion, LocationActor);
    DOREPLIFETIME(UNG_GameplayTask_ApplyRadialRootMotion, Strength);
    DOREPLIFETIME(UNG_GameplayTask_ApplyRadialRootMotion, Duration);
    DOREPLIFETIME(UNG_GameplayTask_ApplyRadialRootMotion, Radius);
    DOREPLIFETIME(UNG_GameplayTask_ApplyRadialRootMotion, bIsPush);
    DOREPLIFETIME(UNG_GameplayTask_ApplyRadialRootMotion, bIsAdditive);
    DOREPLIFETIME(UNG_GameplayTask_ApplyRadialRootMotion, bNoZForce);
    DOREPLIFETIME(UNG_GameplayTask_ApplyRadialRootMotion, StrengthDistanceFalloff);
    DOREPLIFETIME(UNG_GameplayTask_ApplyRadialRootMotion, StrengthOverTime);
    DOREPLIFETIME(UNG_GameplayTask_ApplyRadialRootMotion, bUseFixedWorldDirection);
    DOREPLIFETIME(UNG_GameplayTask_ApplyRadialRootMotion, FixedWorldDirection);
    DOREPLIFETIME(UNG_GameplayTask_ApplyRadialRootMotion, FinishVelocityMode);
    DOREPLIFETIME(UNG_GameplayTask_ApplyRadialRootMotion, FinishSetVelocity);
    DOREPLIFETIME(UNG_GameplayTask_ApplyRadialRootMotion, FinishClampVelocity);
    DOREPLIFETIME(UNG_GameplayTask_ApplyRadialRootMotion, TeamFilter);
    DOREPLIFETIME(UNG_GameplayTask_ApplyRadialRootMotion, SelfFilter);
    DOREPLIFETIME(UNG_GameplayTask_ApplyRadialRootMotion, IgnoreTags);
}


