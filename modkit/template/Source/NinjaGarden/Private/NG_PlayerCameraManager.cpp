#include "NG_PlayerCameraManager.h"
#include "Templates/SubclassOf.h"
#include "Camera/CameraShakeBase.h"

ANG_PlayerCameraManager::ANG_PlayerCameraManager(const FObjectInitializer& ObjectInitializer) : Super(ObjectInitializer) {
    this->DefaultModifiers.AddDefaulted(1);
}

void ANG_PlayerCameraManager::GetActiveCameraShakesOfClass(TSubclassOf<UCameraShakeBase> ShakeClass, TArray<FNG_ActiveCameraShakeInfo>& ActiveCameraShakes) {
}


