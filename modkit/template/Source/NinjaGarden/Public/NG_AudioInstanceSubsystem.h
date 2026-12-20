#pragma once
#include "CoreMinimal.h"
#include "AudioParameter.h"
#include "Subsystems/GameInstanceSubsystem.h"
#include "NG_AudioInstanceSubsystem.generated.h"

class UAudioComponent;
class UObject;
class USoundWave;

UCLASS(Blueprintable)
class NINJAGARDEN_API UNG_AudioInstanceSubsystem : public UGameInstanceSubsystem {
    GENERATED_BODY()
public:
private:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
    UAudioComponent* WaveAudioComponent;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
    TArray<UAudioComponent*> MetaSoundAudioComponents;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
    UAudioComponent* PlayingAudioComponent;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Transient, meta=(AllowPrivateAccess=true))
    USoundWave* CurrentMusic;
    
public:
    UNG_AudioInstanceSubsystem();

    UFUNCTION(BlueprintCallable, meta=(WorldContext="WorldContextObject"))
    static void PlayMusic(UObject* WorldContextObject, USoundWave* Music, TArray<FAudioParameter> InitialParams, float VolumeMultiplier, float CrossfadeDuration, bool ForceRestart);
    
};

