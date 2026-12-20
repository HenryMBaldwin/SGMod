#pragma once
#include "CoreMinimal.h"
#include "UObject/NoExportTypes.h"
#include "Abilities/GameplayAbilityTargetActor_GroundTrace.h"
#include "NG_GameplayAbilityTargetActor_NavTrace.generated.h"

UCLASS(Blueprintable)
class NINJAGARDEN_API ANG_GameplayAbilityTargetActor_NavTrace : public AGameplayAbilityTargetActor_GroundTrace {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FVector NavProjectionExtent;
    
    ANG_GameplayAbilityTargetActor_NavTrace(const FObjectInitializer& ObjectInitializer);

};

