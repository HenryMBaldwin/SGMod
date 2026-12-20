#pragma once
#include "CoreMinimal.h"
#include "Components/CapsuleComponent.h"
#include "NG_HitboxComponent.generated.h"

class AActor;

UCLASS(Blueprintable, EditInlineNew, ClassGroup=Custom, meta=(BlueprintSpawnableComponent))
class NINJAGARDEN_API UNG_HitboxComponent : public UCapsuleComponent {
    GENERATED_BODY()
public:
    UPROPERTY(EditAnywhere, meta=(AllowPrivateAccess=true))
    TMap<AActor*, double> ActorsHit;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float OverlapCooldown;
    
    UNG_HitboxComponent(const FObjectInitializer& ObjectInitializer);

};

