#pragma once
#include "CoreMinimal.h"
#include "UObject/NoExportTypes.h"
#include "AlphaBlend.h"
#include "RootMotionModifier.h"
#include "RootMotionModifier.h"
#include "NG_RootMotionModifier_MeleeWarp.generated.h"

class UAnimSequenceBase;
class UCurveFloat;
class UMotionWarpingComponent;
class UNG_RootMotionModifier_MeleeWarp;

UCLASS(Blueprintable, EditInlineNew)
class NINJAGARDEN_API UNG_RootMotionModifier_MeleeWarp : public URootMotionModifier_Warp {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    bool bWarpTranslationWithoutTarget;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float TranslationSpeed;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float AdditionalForwardVelocity;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float PreferredDistanceToTarget;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float TranslationWarpingCutOffAngle;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float TranslationDelayMultiplier;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float RotationSpeed;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float HaltWarpRotationTimeMultiplier;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    bool bUseRotationAlpha;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    EAlphaBlendOption RotationAlphaEasingFunc;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    UCurveFloat* RotationAlphaEasingCurve;
    
protected:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FTransform CachedForwardTargetTransform;
    
public:
    UNG_RootMotionModifier_MeleeWarp(const FObjectInitializer& ObjectInitializer);

    UFUNCTION(BlueprintCallable)
    static UNG_RootMotionModifier_MeleeWarp* AddRootMotionModifierMeleeWarp(UMotionWarpingComponent* InMotionWarpingComp, const UAnimSequenceBase* InAnimation, float InStartTime, float InEndTime, FName InWarpTargetName, EWarpPointAnimProvider InWarpPointAnimProvider, FTransform InWarpPointAnimTransform, FName InWarpPointAnimBoneName, bool bInWarpTranslation, bool bInWarpTranslationWithoutTarget, float InTranslationSpeed, float InAdditionalForwardVelocity, float InTranslationDelayMultiplier, bool bInIgnoreZAxis, bool bInWarpRotation, float InRotationSpeed, bool bInUseRotationAlpha, float InHaltWarpRotationTimeMultiplier, float InPreferredDistanceToTarget, float InTranslationWarpingCutOffAngle);
    
};

