#pragma once
#include "CoreMinimal.h"
#include "Camera/PlayerCameraManager.h"
#include "NG_ActiveCameraShakeInfo.h"
#include "Templates/SubclassOf.h"
#include "NG_PlayerCameraManager.generated.h"

class UCameraShakeBase;

UCLASS(Blueprintable, NonTransient)
class NINJAGARDEN_API ANG_PlayerCameraManager : public APlayerCameraManager {
    GENERATED_BODY()
public:
    ANG_PlayerCameraManager(const FObjectInitializer& ObjectInitializer);

    UFUNCTION(BlueprintCallable)
    void GetActiveCameraShakesOfClass(TSubclassOf<UCameraShakeBase> ShakeClass, TArray<FNG_ActiveCameraShakeInfo>& ActiveCameraShakes);
    
};

