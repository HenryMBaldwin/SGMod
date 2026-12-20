#pragma once
#include "CoreMinimal.h"
#include "GameFramework/Actor.h"
#include "NG_Spline_Actor.generated.h"

class UNG_SplineComponent;

UCLASS(Blueprintable)
class NINJAGARDEN_API ANG_Spline_Actor : public AActor {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
    UNG_SplineComponent* SplineComponent;
    
    ANG_Spline_Actor(const FObjectInitializer& ObjectInitializer);

};

