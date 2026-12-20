#pragma once
#include "CoreMinimal.h"
#include "Engine/CollisionProfile.h"
#include "Abilities/GameplayAbilityTargetActor_Trace.h"
#include "NG_GameplayAbilityTargetActor_PingTrace.generated.h"

UCLASS(Blueprintable, Config=Engine)
class NINJAGARDEN_API ANG_GameplayAbilityTargetActor_PingTrace : public AGameplayAbilityTargetActor_Trace {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float ForwardCollisionRadius;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float TopDownCollisionRadius;
    
    UPROPERTY(BlueprintReadWrite, Config, EditAnywhere, meta=(AllowPrivateAccess=true))
    FCollisionProfileName PingTraceProfile;
    
    ANG_GameplayAbilityTargetActor_PingTrace(const FObjectInitializer& ObjectInitializer);

};

