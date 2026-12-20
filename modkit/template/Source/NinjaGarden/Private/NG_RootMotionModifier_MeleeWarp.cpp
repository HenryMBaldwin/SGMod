#include "NG_RootMotionModifier_MeleeWarp.h"
#include "Animation/AnimSequenceBase.h"
#include "MotionWarpingComponent.h"
//CROSS-MODULE INCLUDE V2: -ModuleName=MotionWarping -ObjectName=EMotionWarpRotationType -FallbackName=EMotionWarpRotationType

UNG_RootMotionModifier_MeleeWarp::UNG_RootMotionModifier_MeleeWarp(const FObjectInitializer& ObjectInitializer) : Super(ObjectInitializer) {
    this->WarpTargetName = TEXT("Target");
    this->RotationType = EMotionWarpRotationType::Facing;
    this->bWarpTranslationWithoutTarget = true;
    this->TranslationSpeed = 600.00f;
    this->AdditionalForwardVelocity = 0.00f;
    this->PreferredDistanceToTarget = 125.00f;
    this->TranslationWarpingCutOffAngle = 25.00f;
    this->TranslationDelayMultiplier = 0.00f;
    this->RotationSpeed = 1000.00f;
    this->HaltWarpRotationTimeMultiplier = -1.00f;
    this->bUseRotationAlpha = false;
    this->RotationAlphaEasingFunc = EAlphaBlendOption::Linear;
    this->RotationAlphaEasingCurve = NULL;
}

UNG_RootMotionModifier_MeleeWarp* UNG_RootMotionModifier_MeleeWarp::AddRootMotionModifierMeleeWarp(UMotionWarpingComponent* InMotionWarpingComp, const UAnimSequenceBase* InAnimation, float InStartTime, float InEndTime, FName InWarpTargetName, EWarpPointAnimProvider InWarpPointAnimProvider, FTransform InWarpPointAnimTransform, FName InWarpPointAnimBoneName, bool bInWarpTranslation, bool bInWarpTranslationWithoutTarget, float InTranslationSpeed, float InAdditionalForwardVelocity, float InTranslationDelayMultiplier, bool bInIgnoreZAxis, bool bInWarpRotation, float InRotationSpeed, bool bInUseRotationAlpha, float InHaltWarpRotationTimeMultiplier, float InPreferredDistanceToTarget, float InTranslationWarpingCutOffAngle) {
    return NULL;
}


