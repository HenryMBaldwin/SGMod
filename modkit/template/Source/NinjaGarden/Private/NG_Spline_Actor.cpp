#include "NG_Spline_Actor.h"
#include "NG_SplineComponent.h"

ANG_Spline_Actor::ANG_Spline_Actor(const FObjectInitializer& ObjectInitializer) : Super(ObjectInitializer) {
    this->SplineComponent = CreateDefaultSubobject<UNG_SplineComponent>(TEXT("NG_SplineComponent"));
}


