#include "NG_AudioInstanceSubsystem.h"
#include "UObject/Object.h"
#include "Sound/SoundWave.h"

UNG_AudioInstanceSubsystem::UNG_AudioInstanceSubsystem() {
    this->WaveAudioComponent = NULL;
    this->PlayingAudioComponent = NULL;
    this->CurrentMusic = NULL;
}

void UNG_AudioInstanceSubsystem::PlayMusic(UObject* WorldContextObject, USoundWave* Music, TArray<FAudioParameter> InitialParams, float VolumeMultiplier, float CrossfadeDuration, bool ForceRestart) {
}


