#include "NG_AudioFunctionLibrary.h"
#include "Engine/NetDriver.h"
#include "UObject/Object.h"
#include "Sound/SoundAttenuation.h"
#include "Sound/SoundBase.h"
#include "Sound/SoundConcurrency.h"

UNG_AudioFunctionLibrary::UNG_AudioFunctionLibrary() {
}

void UNG_AudioFunctionLibrary::PlaySoundAtLocationWithParameters(const UObject* WorldContextObject, USoundBase* Sound, FVector Location, FRotator Rotation, const TArray<FAudioParameter>& InitialParams, float VolumeMultiplier, float PitchMultiplier, float StartTime, USoundAttenuation* AttenuationSettings, USoundConcurrency* ConcurrencySettings, const AActor* OwningActor) {
}

TSoftObjectPtr<USoundBase> UNG_AudioFunctionLibrary::GetSoftSoundRefFromPath(const FString& SoftObjectPath) {
    return NULL;
}

FName UNG_AudioFunctionLibrary::GetRemotelyControlledAudioParameterName() {
    return NAME_None;
}


