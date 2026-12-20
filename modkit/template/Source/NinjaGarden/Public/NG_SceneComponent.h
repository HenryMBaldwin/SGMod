#pragma once
#include "CoreMinimal.h"
#include "Components/SceneComponent.h"
#include "NG_SceneComponent.generated.h"

class UPrimitiveComponent;

UCLASS(Blueprintable, HideDropdown, ClassGroup=Custom, meta=(BlueprintSpawnableComponent))
class NINJAGARDEN_API UNG_SceneComponent : public USceneComponent {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
    UPrimitiveComponent* BoundsComponent;
    
    UNG_SceneComponent(const FObjectInitializer& ObjectInitializer);

};

