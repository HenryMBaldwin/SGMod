#pragma once
#include "CoreMinimal.h"
#include "Animation/AnimNotifies/AnimNotify.h"
#include "Templates/SubclassOf.h"
#include "NG_AnimNotify_WeaponSwingersCameraShake.generated.h"

class UCameraShakeBase;

UCLASS(Blueprintable, CollapseCategories, EditInlineNew)
class NINJAGARDEN_API UNG_AnimNotify_WeaponSwingersCameraShake : public UAnimNotify {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TSubclassOf<UCameraShakeBase> CameraShakeClass;
    
    UNG_AnimNotify_WeaponSwingersCameraShake();

};

