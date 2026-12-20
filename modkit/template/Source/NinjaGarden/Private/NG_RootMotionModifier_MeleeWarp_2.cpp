#include "NG_RootMotionModifier_MeleeWarp_2.h"
#include "Animation/AnimSequenceBase.h"
#include "MotionWarpingComponent.h"

UNG_RootMotionModifier_MeleeWarp_2::UNG_RootMotionModifier_MeleeWarp_2(const FObjectInitializer& ObjectInitializer) : Super(ObjectInitializer) {
    this->WarpTargetName = TEXT("Target");
    this->bWarpTranslation = true;
    this->bWarpTranslationWithoutTarget = true;
    this->bOnlyWarpTranslationOvershoot = false;
    this->OvershootCorrectionMaxDistance = 100.00f;
    this->bIgnoreZAxis = true;
    this->TranslationSpeed = 600.00f;
    this->AdditionalForwardVelocity = 0.00f;
    this->PreferredDistanceToTarget = 80.00f;
    this->TranslationWarpingCutOffAngle = 25.00f;
    this->TranslationDelayMultiplier = 0.00f;
    this->bWarpRotation = true;
    this->RotationSpeed = 350.00f;
    this->RotationDirectionOffset = 0.00f;
    this->RotationEasingFunc = EAlphaBlendOption::CircularIn;
    this->RotationEasingCurve = NULL;
    this->RotationEasingCurveDelayMultiplier = 0.20f;
}

UNG_RootMotionModifier_MeleeWarp_2* UNG_RootMotionModifier_MeleeWarp_2::AddRootMotionModifierMeleeWarp(UMotionWarpingComponent* InMotionWarpingComp, const UAnimSequenceBase* InAnimation, float InStartTime, float InEndTime, FName InWarpTargetName, bool bInWarpTranslation, bool bInWarpTranslationWithoutTarget, float InTranslationSpeed, float InAdditionalForwardVelocity, float InTranslationDelayMultiplier, bool bInIgnoreZAxis, bool bInWarpRotation, float InRotationSpeed, float InRotationDirectionOffset, float InPreferredDistanceToTarget, float InTranslationWarpingCutOffAngle) {
    return NULL;
}


