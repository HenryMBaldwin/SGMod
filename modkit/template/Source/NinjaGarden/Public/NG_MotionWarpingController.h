#pragma once
#include "CoreMinimal.h"
#include "AnimNotifyState_MotionWarping.h"
#include "NG_MotionWarpingController.generated.h"

UCLASS(Blueprintable, CollapseCategories, EditInlineNew)
class NINJAGARDEN_API UNG_MotionWarpingController : public UAnimNotifyState_MotionWarping {
    GENERATED_BODY()
public:
    UNG_MotionWarpingController(const FObjectInitializer& ObjectInitializer);

};

