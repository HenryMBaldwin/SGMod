#include "NG_Spectator.h"
#include "CineCameraComponent.h"

ANG_Spectator::ANG_Spectator(const FObjectInitializer& ObjectInitializer) : Super(ObjectInitializer) {
}

bool ANG_Spectator::ToggleFilmGrain(UCineCameraComponent* CineCamera) {
    return false;
}

void ANG_Spectator::TakeScreenshotSpectator() {
}

void ANG_Spectator::StartScreenshotSession() {
}

void ANG_Spectator::SetMotionBlur(float BlurIntensity, UCineCameraComponent* CineCamera) {
}


void ANG_Spectator::SetFilmGrain(float GrainIntensity, UCineCameraComponent* CineCamera) {
}

void ANG_Spectator::SetDoFRadius(float Radius, UCineCameraComponent* CineCamera) {
}

void ANG_Spectator::SetDoFDistance(float Distance, UCineCameraComponent* CineCamera) {
}


