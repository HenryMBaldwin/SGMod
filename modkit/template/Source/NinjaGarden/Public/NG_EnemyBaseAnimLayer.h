#pragma once
#include "CoreMinimal.h"
#include "NG_AnimInstance.h"
#include "NG_EnemyBaseAnimLayer.generated.h"

class UBlendSpace;

UCLASS(Blueprintable, NonTransient)
class NINJAGARDEN_API UNG_EnemyBaseAnimLayer : public UNG_AnimInstance {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    UBlendSpace* Blendspace_IdleRun;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    UBlendSpace* Blendspace_IdleRun_Combat;
    
    UNG_EnemyBaseAnimLayer();

};

