#pragma once
#include "CoreMinimal.h"
#include "Components/DirectionalLightComponent.h"
#include "NG_DirectionalLightComponent.generated.h"

UCLASS(Blueprintable, EditInlineNew, ClassGroup=Custom, meta=(BlueprintSpawnableComponent))
class NINJAGARDEN_API UNG_DirectionalLightComponent : public UDirectionalLightComponent {
    GENERATED_BODY()
public:
    UNG_DirectionalLightComponent(const FObjectInitializer& ObjectInitializer);

};

