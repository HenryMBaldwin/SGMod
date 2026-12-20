#pragma once
#include "CoreMinimal.h"
#include "UObject/NoExportTypes.h"
#include "Components/SplineComponent.h"
#include "Components/SplineComponent.h"
#include "NG_SplineComponent.generated.h"

UCLASS(Blueprintable, ClassGroup=Custom, meta=(BlueprintSpawnableComponent))
class NINJAGARDEN_API UNG_SplineComponent : public USplineComponent {
    GENERATED_BODY()
public:
    UNG_SplineComponent(const FObjectInitializer& ObjectInitializer);

    UFUNCTION(BlueprintCallable, BlueprintPure)
    void FindLocationAndKeyClosestToWorldLocation(const FVector& WorldLocation, FVector& Location, float& InputKey, TEnumAsByte<ESplineCoordinateSpace::Type> CoordinateSpace, float DeltaInputKey) const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    void FindLocationAndDistanceClosestToWorldLocation(const FVector& WorldLocation, FVector& Location, float& Distance, TEnumAsByte<ESplineCoordinateSpace::Type> CoordinateSpace) const;
    
};

