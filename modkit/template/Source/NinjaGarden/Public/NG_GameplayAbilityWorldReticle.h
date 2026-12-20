#pragma once
#include "CoreMinimal.h"
#include "Abilities/GameplayAbilityWorldReticle.h"
#include "NG_GameplayAbilityWorldReticle.generated.h"

class AActor;

UCLASS(Blueprintable)
class NINJAGARDEN_API ANG_GameplayAbilityWorldReticle : public AGameplayAbilityWorldReticle {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    AActor* TargetedActor;
    
    ANG_GameplayAbilityWorldReticle(const FObjectInitializer& ObjectInitializer);

};

